from pathlib import Path
import argparse, html, re, sys
import markdown
parser=argparse.ArgumentParser()
parser.add_argument('--sdk',type=Path,required=True)
parser.add_argument('--out',type=Path,required=True)
args=parser.parse_args();KIT=args.sdk.resolve();DOC=KIT/'Documentation'
OUT=args.out.resolve()/'Documentation'
assert OUT.is_dir() and not OUT.is_relative_to(KIT),'Invalid export path'
folders=[p.name for p in OUT.iterdir() if p.is_dir() and (DOC/p.name).is_dir()]
exclude={'HANDOFF.md','AutomaticRecovery.md'}
private=re.compile(r'(?i)(?:(?<![A-Z0-9])[A-Z]:[\\/]{1,2}[A-Z0-9 _.-]{2,}[^\r\n"\']{0,180}|/Users/[A-Za-z0-9._-]+[^\r\n"\']{0,120}|/home/[A-Za-z0-9._-]+[^\r\n"\']{0,120})')
count=0
for folder in folders:
 for src in (DOC/folder).rglob('*.md'):
  if src.name in exclude:continue
  body=private.sub('[local path]',src.read_text('utf-8-sig'))
  body=re.sub(r'(?i)(\]\([^)]*)\.md([#?][^)]*)?\)',r'\1.html\2)',body)
  # The public site contains no source databases, executable helper scripts or individual test logs.
  body=re.sub(r'\[([^]]+)\]\([^)]*(?:\.(?:sqlite|json|py|ps1)|HANDOFF\.html|followup\.csv|frame-review\.csv|sites\.csv)(?:#[^)]*)?\)',r'\1',body,flags=re.I)
  out=OUT/folder/src.relative_to(DOC/folder).with_suffix('.html')
  out.parent.mkdir(parents=True,exist_ok=True)
  rendered=markdown.markdown(body,extensions=['fenced_code','tables','toc'])
  back='<a href="index.html">Return to reference</a> · ' if (OUT/folder/'index.html').is_file() else ''
  page='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Reference notes</title><style>body{max-width:1040px;margin:40px auto;padding:0 24px;background:#f4f6f3;color:#15313b;font:16px/1.6 system-ui}a{color:#00695d}pre{overflow:auto;padding:18px;background:#e8f1ed}code{font-family:Consolas,monospace}table{border-collapse:collapse;display:block;overflow:auto}th,td{border:1px solid #abc4bd;padding:8px}</style><nav>'''+back+'''<a href="../../index.html">Search all docs</a></nav><main>'''+rendered+'</main></html>'
  out.write_text(page,'utf8');count+=1
print('readable notes',count)
