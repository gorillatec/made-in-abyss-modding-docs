"""Export portable, searchable, static SDK references without private machine data."""
from pathlib import Path
import argparse, base64, collections, gzip, hashlib, html, json, os, re, sqlite3, urllib.parse
from concurrent.futures import ThreadPoolExecutor

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--sdk',type=Path,required=True,help='SDK root containing Documentation and Source')
parser.add_argument('--out',type=Path,required=True,help='New output directory')
parser.add_argument('--report',type=Path,required=True,help='Audit report outside the exported site')
args=parser.parse_args()
KIT=args.sdk.resolve();OUT=args.out.resolve();REPORT=args.report.resolve()
assert (KIT/'Documentation').is_dir() and (KIT/'Source').is_dir(), 'Invalid SDK root'
assert not OUT.is_relative_to(KIT) and REPORT!=OUT and not REPORT.is_relative_to(OUT), 'Unsafe output path'
assert not OUT.exists(), 'Refusing to overwrite an existing export.'
OUT.mkdir()
DOC=KIT/'Documentation'
FOLDERS=['RecoveredBindings','RecoveredLogic','RecoveredProperties','Native522','NativeBlueprints','MultiplayerNative','GameplayNative','NativeEnemyCore']
# New recovery passes can introduce new catalog folders. Discover them from the
# database schema. The local databases themselves are never published.
for directory in DOC.iterdir():
    if not directory.is_dir() or directory.name in FOLDERS or directory.name=='RecoveryReport' or not (directory/'index.html').is_file():continue
    for db in directory.glob('*.sqlite'):
        con=sqlite3.connect(db.resolve().as_uri()+'?mode=ro',uri=True)
        try:has_methods=con.execute("select 1 from sqlite_master where type='table' and name='methods'").fetchone()
        finally:con.close()
        if has_methods:
            FOLDERS.append(directory.name);break
# Paths and local account labels have no purpose in the portable public reference.
PRIVATE=re.compile(rb'(?i)(?:(?<![A-Z0-9])[A-Z]:[\\/]{1,2}[A-Z0-9 _.-]{2,}[^\x00\r\n"\']{0,180}|/Users/[A-Za-z0-9._-]+[^\x00\r\n"\']{0,120}|/home/[A-Za-z0-9._-]+[^\x00\r\n"\']{0,120})')
SENSITIVE=re.compile(rb'(?i)\b(?:ghp_[a-z0-9]{30,}|github_pat_[a-z0-9_]{40,}|sk-[a-z0-9]{24,}|authorization:\s*bearer\s+\S+)')
USER=re.compile(rb'(?i)(?:\\{1,2}Users\\{1,2}[^\\/\s"\']+|/Users/[^/\s"\']+)')
ENCODED=re.compile(rb'"(H4sIA[A-Za-z0-9+/=]+)"')
omit_names={'validation.json','frame-review.csv','followup.csv','sites.csv','HANDOFF.md','recovery-status.js','recovery-report.json','recovery-refresh-state.json','class-recovery.js','recovery-autorefresh.stop','AutomaticRecovery.md','source.json','manifest.json','coverage.json','summary.json','README.md'}
allowed={'.html','.js','.css','.csv','.txt'}
stats=collections.Counter();hits=[]
def sanitize(data,relative):
    if SENSITIVE.search(data):raise RuntimeError('Sensitive data requires review: '+relative)
    data,n=PRIVATE.subn(b'[local path]',data)
    if USER.search(data):raise RuntimeError('A user path requires review: '+relative)
    if n:hits.append((relative,'local path',n))
    return data
def packed(m,relative):
    try: decoded=gzip.decompress(base64.b64decode(m.group(1),validate=True))
    except Exception as e:raise RuntimeError('Invalid compressed payload '+relative) from e
    cleaned=sanitize(decoded,relative+' compressed')
    stats['compressed_records']+=1
    if cleaned==decoded:return m.group(0)
    return b'"'+base64.b64encode(gzip.compress(cleaned,compresslevel=9,mtime=0))+b'"'
def one(item):
    p,rel=item;data=p.read_bytes();relative=rel.as_posix()
    data=sanitize(data,relative)
    if b'H4sIA' in data:data=ENCODED.sub(lambda m:packed(m,relative),data)
    if rel.suffix=='.html':
        # A public site has no direct SQLite, local refresh scripts or test logs.
        data=re.sub(rb'<a\b[^>]*href="[^"]*(?:\.sqlite|validation\.json|\.ps1|\.py|recovery-report\.json|HANDOFF\.md|AutomaticRecovery\.md|Bindings\.json|HeaderPaths\.json|manifest\.json|followup\.csv|frame-review\.csv|sites\.csv)"[^>]*>.*?</a>',b'',data,flags=re.I|re.S)
        if relative=='Documentation/RecoveredBindings/classes.html':
            data=data.replace(b'<script src="recovery-status.js"></script>',b'')
        data=re.sub(rb'(href=")([^"#?]+)\.md(?=[#?\"])',rb'\1\2.html',data,flags=re.I)
    dest=OUT/rel;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(data)
    stats['files']+=1;stats['bytes']+=len(data)
def sources():
    for d in FOLDERS:
        for p in (DOC/d).rglob('*'):
            if not p.is_file() or p.name in omit_names or p.suffix.lower() not in allowed:continue
            yield p,Path('Documentation')/p.relative_to(DOC)
    for d in ('Source','Script'):
        for p in (KIT/d).rglob('*'):
            if not p.is_file() or p.suffix.lower() not in ('.h','.cpp','.cs','.as'):continue
            yield p,p.relative_to(KIT)

items=list(sources());print('export files',len(items),flush=True)
with ThreadPoolExecutor(max_workers=6)as pool:
    for i,_ in enumerate(pool.map(one,items),1):
        if i%500==0:print('processed',i,flush=True)

import importlib.util,subprocess,sys
# Rebuild the class evidence in the exported copy from the current catalogs.
# This reads the SDK but does not change its local browser or updater state.
refresher=DOC/'RecoveredBindings/refresh_recovery.py'
if not refresher.is_file():raise RuntimeError('SDK recovery catalog reader is missing')
spec=importlib.util.spec_from_file_location('mia_recovery_reader',refresher)
reader=importlib.util.module_from_spec(spec);spec.loader.exec_module(reader)
snapshot,detail=reader.scan(DOC,DOC/'RecoveredBindings/classes.js')
if detail.get('unmatched'):
    raise RuntimeError('Some recovery methods could not be associated with a class. Review the local catalog report before publishing.')
(OUT/'Documentation/RecoveredBindings/recovery.js').write_bytes(sanitize(snapshot.encode('utf8'),'Documentation/RecoveredBindings/recovery.js'))
for script in ('finish.py','convert_notes.py'):
    subprocess.run([sys.executable,'-B',str(Path(__file__).parent/script),'--sdk',str(KIT),'--out',str(OUT)],check=True)
stats['search_entries']=len(json.loads((OUT/'search-index.js').read_text('utf8').split('=',1)[1].rstrip(';\n')))
stats['path_redactions']=sum(x[2]for x in hits)
REPORT.parent.mkdir(parents=True,exist_ok=True)
REPORT.write_text(json.dumps({'stats':stats,'redactions':hits},indent=2)+'\n','utf8')
print('complete',dict(stats),flush=True)
