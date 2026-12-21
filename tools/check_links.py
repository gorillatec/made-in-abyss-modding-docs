from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit,unquote
from collections import Counter
import re,sys
root=Path(sys.argv[1]).resolve()
allfiles={p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file()}
miss=Counter()
class Links(HTMLParser):
 def __init__(self,src):super().__init__();self.src=src
 def handle_starttag(self,tag,attrs):
  if tag not in ('a','script','link','img'):return
  d=dict(attrs);link=d.get('href') or d.get('src')
  if not link or link.startswith(('#','data:','mailto:','javascript:','http:','https:')):return
  parsed=urlsplit(link)
  if not parsed.path:return
  dest=(self.src.parent / unquote(parsed.path)).resolve()
  if not dest.is_relative_to(root):miss[(self.src.name,'outside-root')]+=1;return
  rel=dest.relative_to(root).as_posix()
  if rel not in allfiles and rel!='index.html':miss[(self.src.relative_to(root).as_posix(),rel)]+=1
for f in root.rglob('*.html'):
 try:Links(f).feed(f.read_text('utf8'))
 except UnicodeDecodeError:raise RuntimeError('Invalid HTML '+str(f))
print('missing static links',sum(miss.values()),'kinds',len(miss))
for (p,t),n in miss.most_common(35):print(p,'->',t,n)
