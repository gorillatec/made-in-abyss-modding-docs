"""Check the built static site and its searchable destinations."""
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit
import json,re

ROOT=Path(__file__).resolve().parents[1]
SITE=ROOT/'site'

class Links(HTMLParser):
    def __init__(self):super().__init__();self.links=[]
    def handle_starttag(self,tag,attrs):
        attrs=dict(attrs)
        for key in ('href','src'):
            if key in attrs and tag in ('a','link','script','img'):self.links.append(attrs[key])

def main():
    nav_asset=SITE/'site-nav.js'
    if not nav_asset.is_file() or not (SITE/'site-nav.css').is_file():raise SystemExit('Shared Home/Back menu assets are missing.')
    nav_source=nav_asset.read_text('utf-8-sig')
    if "textContent = 'Home'" not in nav_source or "textContent = '← Back'" not in nav_source:raise SystemExit('Shared menu labels are missing.')
    for page in SITE.rglob('*.html'):
        body=page.read_text('utf-8-sig')
        match=re.search(r'<script\s+src="([^"]+)"\s+data-mia-site-nav></script>',body)
        if not match:raise SystemExit('Shared menu not installed on '+page.relative_to(SITE).as_posix())
        target=(page.parent/unquote(match.group(1))).resolve()
        if target!=nav_asset.resolve():raise SystemExit('Invalid shared menu path on '+page.relative_to(SITE).as_posix())
    raw=(SITE/'search-index.js').read_text('utf-8-sig')
    prefix='window.MIA_SEARCH='
    if not raw.startswith(prefix):raise SystemExit('Invalid search index header')
    entries=json.loads(raw[len(prefix):].rstrip(';\r\n '))
    if not entries:raise SystemExit('Empty search index')
    if any(not str(e.get('summary','')).strip() for e in entries):raise SystemExit('One or more search entries have no summary.')
    field=next((e for e in entries if e['kind']=='Fields' and 'CustomTimeDilation' in e['title']),None)
    if not field or not {'tick','component'}.issubset(set(re.findall(r'[a-z]+',field['summary'].lower()))):raise SystemExit('Missing the CustomTimeDilation summary.')
    missing=[];invalid=[];checked=set()
    for item in entries:
        if not all(item.get(k) for k in ('title','kind','path')):invalid.append(str(item)[:120]);continue
        url=urlsplit(item['path']);path=unquote(url.path)
        if url.scheme or url.netloc or path.startswith(('/','\\')) or '..' in path.replace('\\','/').split('/'):
            invalid.append(item['path']);continue
        if path not in checked:
            checked.add(path)
            if not (SITE/path).is_file():missing.append(path)
    if invalid or missing:raise SystemExit('Invalid search paths: '+str(invalid[:8])+' Missing search pages: '+str(missing[:12]))
    logic=(SITE/'Documentation/RecoveredLogic/index-data.js').read_text('utf-8-sig');lp='window.logicIndex='
    if not logic.startswith(lp):raise SystemExit('Blueprint index is unavailable')
    packages={row[0]:{f[0] for f in row[4]} for row in json.JSONDecoder().raw_decode(logic[len(lp):])[0]}
    for item in entries:
        if item['kind']!='Blueprint functions':continue
        fragment=unquote(urlsplit(item['path']).fragment)
        if ':' not in fragment:raise SystemExit('Blueprint function lacks a name: '+item['path'])
        package=fragment.split('.')[0];name=fragment.rsplit(':',1)[-1]
        if package not in packages or name not in packages[package]:raise SystemExit('Blueprint function link does not resolve: '+item['path'])
    for p in [SITE/'index.html',*(SITE/'Documentation').rglob('*.html')]:
        parser=Links();parser.feed(p.read_text('utf-8-sig'))
        for link in parser.links:
            url=urlsplit(link)
            if url.scheme or url.netloc or not url.path or url.path.startswith('/') or url.path.endswith('/') or '{' in url.path:continue
            target=(p.parent/unquote(url.path)).resolve()
            if not target.is_relative_to(SITE.resolve()) or not target.is_file():
                missing.append(str(p.relative_to(SITE))+': '+link)
    if missing:raise SystemExit('Broken page links: '+str(missing[:24]))
    kinds=Counter(x['kind']for x in entries)
    if not any('CustomTimeDilation' in x['title'] for x in entries):raise SystemExit('Missing actor time-dilation field')
    if not any('MIAEnemyBase' in x['title'] for x in entries):raise SystemExit('Missing enemy class')
    print('Search entries',len(entries),'categories',dict(kinds),'unique destinations',len(checked))
    print('Static reference links verified.')
if __name__=='__main__':main()
