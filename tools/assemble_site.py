"""Combine the existing MkDocs guides with the public SDK reference browsers."""
from pathlib import Path
import json, re, shutil
import os

ROOT=Path(__file__).resolve().parents[1]
SITE=ROOT/'site'
DATA=ROOT/'public-data'
WEB=ROOT/'web'

def main():
    index=SITE/'index.html'
    if not index.is_file():raise SystemExit('Build MkDocs before assembling the site.')
    required=[DATA/'search-index.js',DATA/'Documentation/RecoveredBindings/classes.html',
              DATA/'Documentation/Native522/index.html',DATA/'Documentation/RecoveredLogic/index.html',
              DATA/'Documentation/RecoveredProperties/index.html',WEB/'index.html',WEB/'style.css',WEB/'app.js',
              WEB/'site-nav.js',WEB/'site-nav.css']
    missing=[str(p.relative_to(ROOT)) for p in required if not p.is_file()]
    if missing:raise SystemExit('Missing site inputs: '+', '.join(missing))
    for p in (DATA,WEB):
        if p.is_symlink() or any(x.is_symlink() for x in p.rglob('*')):raise SystemExit('The site inputs contain a symlink.')
    if '<title>Made in Abyss Modding Reference</title>' in index.read_text('utf-8-sig'):
        if not (SITE/'guides-home.html').is_file():raise SystemExit('The guide home is missing. Rebuild MkDocs.')
    else:
        shutil.copy2(index,SITE/'guides-home.html')
    shutil.copytree(DATA,SITE,dirs_exist_ok=True)
    for p in WEB.iterdir():
        if p.is_file():shutil.copy2(p,SITE/p.name)
    nav_asset=SITE/'site-nav.js'
    for page in SITE.rglob('*.html'):
        html=page.read_text('utf-8-sig')
        if 'data-mia-site-nav' in html:continue
        relative=Path(os.path.relpath(nav_asset,page.parent)).as_posix()
        snippet=f'<script src="{relative}" data-mia-site-nav></script>'
        if html.count('</body>')==1:
            html=html.replace('</body>',snippet+'\n</body>')
        elif html.count('</html>')==1:
            html=html.replace('</html>',snippet+'\n</html>')
        else:
            raise SystemExit('Expected one body or html close tag in '+page.relative_to(SITE).as_posix())
        page.write_text(html,encoding='utf8',newline='\n')
    search=SITE/'search-index.js';raw=search.read_text('utf-8-sig');prefix='window.MIA_SEARCH='
    if not raw.startswith(prefix):raise SystemExit('Unrecognized search index.')
    entries=json.loads(raw[len(prefix):].rstrip(';\r\n '))
    for category in ('angelscript','blueprints','catalog','guides','info'):
        for md in sorted((ROOT/'docs'/category).rglob('*.md')):
            body=md.read_text('utf-8-sig');heading=re.search(r'^#\s+(.+)',body,re.M)
            if not heading:continue
            relative=md.relative_to(ROOT/'docs')
            path=relative.parent/'index.html' if md.name.lower()=='readme.md' else relative.with_suffix('.html')
            if not (SITE/path).is_file():raise SystemExit('Guide output missing: '+path.as_posix())
            paragraphs=[p.strip() for p in re.split(r'\n\s*\n',body) if p.strip() and not p.lstrip().startswith('#')]
            lead=paragraphs[0] if paragraphs else heading.group(1).strip()
            lead=re.sub(r'\[([^]]+)\]\([^)]+\)',r'\1',lead)
            lead=re.sub(r'[*_`>#|]',' ',lead);lead=' '.join(lead.split())
            summary=' '.join(lead.split()[:24]);summary=summary+'…' if len(lead.split())>24 else summary
            entries.append(dict(title=heading.group(1).strip(),kind='Guides',path=path.as_posix(),subtitle=category.title(),terms=body,summary=summary,summary_evidence='guide introduction'))
    search.write_text(prefix+json.dumps(entries,ensure_ascii=True,separators=(',',':')).replace('<','\\u003c').replace('>','\\u003e')+';\n',encoding='utf8')
    (SITE/'.nojekyll').write_text('',encoding='utf8')
    print('Assembled the searchable reference and existing guides.')

if __name__=='__main__':main()
