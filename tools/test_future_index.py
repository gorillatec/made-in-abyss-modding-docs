from pathlib import Path
import json, subprocess, sys, tempfile

root=Path(tempfile.mkdtemp(prefix='future-reference-'))
kit=root/'sdk';out=root/'site';doc=kit/'Documentation';bindings=out/'Documentation/RecoveredBindings';logic=out/'Documentation/RecoveredLogic';props=out/'Documentation/RecoveredProperties'
for d in (doc/'RecoveredLogic',bindings/'classes',logic,props,out/'Script'):d.mkdir(parents=True,exist_ok=True)
def js(p,prefix,data,suffix=';\n'):p.write_text(prefix+json.dumps(data)+suffix,'utf8')
js(bindings/'classes.js','window.sdkClasses=',[['/Script/MadeInAbyss.Existing','Class','both','00',1,1,0,0,'AExisting','','ExistingField ExistingMethod']])
js(bindings/'classes/00.js','window.receiveTypes("00",',{'/Script/MadeInAbyss.Existing':{'fields':[['ExistingField','int32','IntProperty']],'methods':[['ExistingMethod',None,None,[],[],None,None,'void ExistingMethod()']] }},');\n')
js(bindings/'recovery.js','// Generated from local native method catalogs. Status and notes belong to each pass.\nwindow.sdkRecovery=',{'/Script/MadeInAbyss.Existing':{'ExistingMethod':[{'catalog':'Future','status':'reconstructed','note':'ok'}]},'/Script/MadeInAbyss.Future':{'NewMethod':[{'catalog':'Future','status':'adapter','note':'new'}]}})
(bindings/'classes.html').write_text('<html></html>','utf8')
js(logic/'index-data.js','window.logicIndex=',[['/Game/BP_A','Blueprint','00','',[['Func',2]]]])
js(props/'packages.js','window.packageIndex=',[[1,'/Game/Asset','Texture2D']])
js(doc/'RecoveredLogic/script-sources.js.ja','window.scriptSources=',{'Script/Test.as':{'file':'Script/Test.as','scope':'Core','text':''}})
(out/'Script/Test.as').write_text('void Test() {}','utf8')
finish=Path(__file__).resolve().parent/'finish.py'
r=subprocess.run([sys.executable,'-B',str(finish),'--sdk',str(kit),'--out',str(out)],capture_output=True,text=True)
assert r.returncode==0,(r.stdout,r.stderr)
search=json.loads((out/'search-index.js').read_text('utf8').split('=',1)[1].rstrip(';\n'))
def found(kind,title):return any(e['kind']==kind and e['title']==title for e in search)
assert found('Classes','Future') and found('Native methods','Future:NewMethod')
assert found('Fields','Existing:ExistingField')
assert found('Blueprint functions','BP_A:Func')
print('PASS future class, recovered method, reflected field and Blueprint function indexed')
