from pathlib import Path
import argparse,json,html,urllib.parse,sqlite3,re
parser=argparse.ArgumentParser()
parser.add_argument('--sdk',type=Path,required=True)
parser.add_argument('--out',type=Path,required=True)
args=parser.parse_args();KIT=args.sdk.resolve();DOC=KIT/'Documentation';OUT=args.out.resolve()
assert (OUT/'Documentation').is_dir() and not OUT.is_relative_to(KIT),'Invalid export path'
def loadjs(p,prefix):
 s=p.read_text('utf-8-sig');assert s.startswith(prefix),p
 return json.JSONDecoder().raw_decode(s[len(prefix):])[0]
def quote(s):return urllib.parse.quote(s,safe='')
def writejs(p,key,value):
 text='window.'+key+'='+json.dumps(value,ensure_ascii=True,separators=(',',':')).replace('<','\\u003c').replace('>','\\u003e')+';\n'
 if re.search(r'(?i)(?:ghp_[a-z0-9]{30,}|github_pat_[a-z0-9_]{40,}|authorization:\s*bearer\s+\S+)',text):raise RuntimeError('Sensitive content in '+str(p))
 p.write_text(private.sub('[local path]',text),'utf8')
# Repair translated source strings that contain unescaped quotes in the SDK's JS.
scripts=loadjs(DOC/'RecoveredLogic/script-sources.js.ja','window.scriptSources=')
private=re.compile(r'(?i)(?:(?<![A-Z0-9])[A-Z]:[\\/]{1,2}[A-Z0-9 _.-]{2,}[^\r\n"\']{0,180}|/Users/[A-Za-z0-9._-]+[^\r\n"\']{0,120}|/home/[A-Za-z0-9._-]+[^\r\n"\']{0,120})')
for name,record in scripts.items():
 p=OUT/name
 if not p.is_file():raise RuntimeError('Missing script '+name)
 record['text']=private.sub('[local path]',p.read_text('utf-8-sig'))
writejs(OUT/'Documentation/RecoveredLogic/script-sources.js','scriptSources',scripts)
# Published site is a snapshot and does not depend on a Windows updater.
p=OUT/'Documentation/RecoveredBindings/classes.html';s=p.read_text('utf8')
if 'const refreshState=window.sdkRecoveryStatus;' in s:
 start=s.index('const refreshState=window.sdkRecoveryStatus;')
 end=s.index('for(const s of [...new Set',start)
 s=s[:start]+"$('recovery-status').textContent='Recovery references are updated with this website.';\n"+s[end:]
s=s.replace('<a href="AutomaticRecovery.html">Auto updates</a>','')
p.write_text(s,'utf8')
search=[]
def add(title,kind,path,subtitle='',terms=''):
 search.append(dict(title=title,kind=kind,path=path,subtitle=subtitle,terms=terms))
seen_classes=set()
for r in loadjs(OUT/'Documentation/RecoveredBindings/classes.js','window.sdkClasses='):
 path,kind,source,key,fields,methods,entries,diff,alias,header,terms=r
 seen_classes.add(path.casefold())
 add(alias or path.split('.')[-1],'Classes','Documentation/RecoveredBindings/classes.html#'+quote(path),path+' · '+kind,terms)
rec=loadjs(OUT/'Documentation/RecoveredBindings/recovery.js','// Generated from local native method catalogs. Status and notes belong to each pass.\nwindow.sdkRecovery=')
for owner,methods in rec.items():
 if owner.casefold() not in seen_classes:
  add(owner.split('.')[-1],'Classes','Documentation/RecoveredBindings/classes.html#'+quote(owner),owner+' · recovery catalog, reflection unavailable',' '.join(methods))
for shard in sorted((OUT/'Documentation/RecoveredBindings/classes').glob('*.js')):
 text=shard.read_text('utf8');prefix=text.find(',')
 assert text.startswith('window.receiveTypes(') and prefix>0
 payload=json.loads(text[prefix+1:].rstrip().removesuffix(');'))
 for owner,record in payload.items():
  for f in record['fields']:
   name,cpp,kind=f[:3]
   add(owner.split('.')[-1]+':'+name,'Fields','Documentation/RecoveredBindings/classes.html#'+quote(owner)+'?tab=fields&member='+quote(name),owner+' · '+str(cpp or kind or ''),str(kind or '')+' '+str(cpp or ''))
  for method in record['methods']:
   name=method[0]
   if name in rec.get(owner,{}):continue
   declaration=method[7] or ''
   add(owner.split('.')[-1]+':'+name,'Methods','Documentation/RecoveredBindings/classes.html#'+quote(owner)+'?tab=methods&member='+quote(name),owner+' · reflected declaration',declaration)
for owner,methods in rec.items():
 for name,entries in methods.items():
  e=entries[0];title=owner.split('.')[-1]+':'+name
  add(title,'Native methods','Documentation/RecoveredBindings/classes.html#'+quote(owner)+'?tab=methods&member='+quote(name),e['catalog']+' · '+e['status'],str(e.get('note','')))
for item in loadjs(OUT/'Documentation/RecoveredLogic/index-data.js','window.logicIndex='):
 path,kind,key,note,functions,*_=item
 add(path.split('/')[-1],'Blueprints','Documentation/RecoveredLogic/index.html#'+quote(path),path,' '.join(str(x[0]) for x in functions))
 for func in functions:
  name=func[0]
  generated=path+'.'+path.split('/')[-1]+'_C:'+name
  add(path.split('/')[-1]+':'+name,'Blueprint functions','Documentation/RecoveredLogic/index.html#'+quote(generated),path+' · '+str(func[1])+' expressions',name)
for item in loadjs(OUT/'Documentation/RecoveredProperties/packages.js','window.packageIndex='):
 ident,path,kind,*_=item
 add(path.split('/')[-1],'Game assets','Documentation/RecoveredProperties/index.html#'+quote(path),path+' · '+kind,'')
for path,item in scripts.items():add(path.split('/')[-1],'Scripts','Documentation/RecoveredLogic/scripts.html#source/'+quote(path)+'/1',path,'')
writejs(OUT/'search-index.js','MIA_SEARCH',search)
from collections import Counter
print('search',len(search),dict(Counter(x['kind'] for x in search)),'repaired script sources',len(scripts))
