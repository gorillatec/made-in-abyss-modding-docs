"""Attach concise summaries to the searchable index and reflected member browser."""
from pathlib import Path
from urllib.parse import unquote, urlsplit, parse_qs, quote
from collections import Counter
import json, re, hashlib
import csv

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'summary-data'
PUBLIC=ROOT/'public-data'
assert DATA.is_dir() and PUBLIC.is_dir(), 'Summary inputs or exported SDK reference are missing.'

def read(name):
    p=DATA/name
    if not p.exists():return {}
    return json.loads(p.read_text('utf-8-sig'))
def summary(v):
    if isinstance(v,str):return v
    if isinstance(v,dict):return str(v.get('summary') or '')
    return ''
def words(text):
    return re.sub(r'(?<=[a-z0-9])(?=[A-Z])',' ',str(text)).replace('_',' ').strip()
def infer(prefix,name,typ=''):
    clean=words(name)
    if prefix=='class':return 'Engine or game type named '+clean+'. Purpose is inferred from its type name.'
    if prefix=='field':
        kind=words(typ or 'reflected data')
        return 'Stores '+kind.lower()+' named '+clean+'. Purpose is inferred from its declaration.'
    verb=clean.split(' ',1)[0].lower() if clean else 'processes'
    return 'Function named '+clean+'. Purpose is inferred from its reflected signature.'

bundle=read('summaries.json')
classes=bundle.get('types',{});native=bundle.get('methods',{})
blueprints=bundle.get('blueprints',{}).get('packages',{});bpfns=bundle.get('blueprints',{}).get('functions',{})
assets=bundle.get('assets',{});scripts=bundle.get('scripts',{});glossary=bundle.get('glossary',{})
glossary.update(read('glossary-additions.json'))
modules={};docs_sections={}
_class_index_path=PUBLIC/'Documentation/RecoveredBindings/classes.js'
_class_index_text=_class_index_path.read_text('utf-8-sig');_class_index_prefix='window.sdkClasses='
_reflected_paths={row[0].casefold() for row in json.loads(_class_index_text[len(_class_index_prefix):].rstrip(';\r\n '))}
for key,value in bundle.get('modules',{}).items():
    if key.startswith('/Script/'):modules[key.rsplit('/',1)[-1].split('.',1)[-1]]=value
    elif key.startswith('docs:'):docs_sections[key.split(':',1)[-1]]=value
class_index=PUBLIC/'Documentation/RecoveredBindings/classes.js';index_text=class_index.read_text('utf-8-sig');index_prefix='window.sdkClasses='
indexed=json.loads(index_text[len(index_prefix):].rstrip(';\r\n '));indexed_paths={row[0] for row in indexed}
for file in (ROOT/'docs/reference').glob('*/*.md'):
    module=file.parent.name
    if module=='functions':continue
    head=re.search(r'^#\s+([A-Za-z_][A-Za-z0-9_:]*)\s*$',file.read_text('utf-8-sig'),re.M)
    if not head:continue
    display=head.group(1)
    if not display.startswith('F') or not file.name.endswith('DelegateDelegate.md'):continue
    owner='/Script/'+module+'.'+display[1:]+'__DelegateSignature'
    if owner in classes and owner not in indexed_paths:classes[owner]['displayName']=display
_folded_maps={}
def lookup(mapping,key,default=None):
    if key in mapping:return mapping[key]
    ident=id(mapping)
    if ident not in _folded_maps:_folded_maps[ident]={str(name).casefold():value for name,value in mapping.items()}
    return _folded_maps[ident].get(str(key).casefold(),default)

def brief_catalog_note(note):
    note=' '.join(str(note or '').split())
    if not note or re.search(r'\bRVA\s+0x[0-9a-f]+|0x[0-9a-f]{6,}',note,re.I):return ''
    note=re.split(r'(?<=[.!?])\s+',note,1)[0]
    words=note.split()
    return note if len(words)<=20 else ' '.join(words[:19]).rstrip(' ,;:')+'…'

def catalog_value(row,*names):
    folded={str(key).casefold():value for key,value in row.items()}
    for name in names:
        value=folded.get(name.casefold())
        if value:return value
    return ''

# Future recovery CSVs supply entries for newly documented methods without
# requiring changes to the original static reflection survey.
recovery_only=set()
for catalog in ('Native522','GameplayNative','NativeBlueprints','MultiplayerNative','NativeEnemyCore'):
    path=PUBLIC/'Documentation'/catalog/'methods.csv'
    if not path.is_file():continue
    with path.open(encoding='utf-8-sig',newline='') as f:
        for row in csv.DictReader(f):
            label=catalog_value(row,'method','name')
            if ':' not in label:continue
            symbol=catalog_value(row,'symbol')
            if catalog=='MultiplayerNative' and symbol.count(':'):
                owner,name=symbol.rsplit(':',1)
            else:
                short,name=label.rsplit(':',1)
                owner='/Script/'+str(catalog_value(row,'module') or 'MadeInAbyss')+'.'+short
            key=owner.split('.')[-1]+':'+name
            if lookup(native,key,None):continue
            description=brief_catalog_note(catalog_value(row,'annotation','note','caveat','Recovered behavior'))
            if not description:description=infer('method',name)
            native[key]={'summary':description,'evidence':catalog+' catalog summary'}
            record=classes.setdefault(owner,{'summary':'Recovered class '+owner.split('.')[-1]+'; reflection survey entry unavailable.','evidence':'recovery catalog','fields':{},'methods':{}})
            record.setdefault('methods',{}).setdefault(name,description)
            if owner.casefold() not in _reflected_paths:
                record.setdefault('displayName',owner.split('.')[-1]);recovery_only.add(owner)

search_path=PUBLIC/'search-index.js';raw=search_path.read_text('utf-8-sig');prefix='window.MIA_SEARCH='
assert raw.startswith(prefix),'Unexpected search-index format.'
search=json.loads(raw[len(prefix):].rstrip(';\r\n '))
# Remove categories generated by this script before rebuilding them so repeated
# builds update descriptions without accumulating stale duplicate links.
generated_kinds={'Scripts','Script types','Script functions','Script fields','Glossary','Modules','Guide sections'}
search=[item for item in search if item.get('kind') not in generated_kinds]
reflected=_reflected_paths
for file in (ROOT/'docs/reference').glob('*/*.md'):
    if 'Delegate' not in file.name:continue
    heading=re.search(r'^#\s+([A-Za-z_][A-Za-z0-9_:]*)\s*$',file.read_text('utf-8-sig'),re.M)
    if not heading:continue
    display=heading.group(1)
    if not display.startswith('F'):continue
    owner='/Script/'+file.parent.name+'.'+display[1:]+'__DelegateSignature'
    if owner in classes and owner.casefold() not in reflected:classes[owner]['displayName']=display
for owner,record in classes.items():
    display=record.get('displayName')
    if not display or owner.casefold() in reflected:continue
    search.append({'title':display,'kind':'Classes','path':'Documentation/RecoveredBindings/classes.html#'+quote(owner,safe=''),'subtitle':owner+' · Delegate','terms':record.get('summary',''),'summary':record.get('summary',''),'summary_evidence':record.get('evidence','delegate signature')})
    for method,description in record.get('methods',{}).items():
        search.append({'title':display+':'+method,'kind':'Methods','path':'Documentation/RecoveredBindings/classes.html#'+quote(owner,safe='')+'?tab=methods&member='+quote(method,safe=''),'subtitle':owner+' · delegate callback','terms':description,'summary':description,'summary_evidence':record.get('method_evidence',{}).get(method,'delegate signature')})
for owner,record in classes.items():
    if owner in indexed_paths or not record.get('displayName'):continue
    label=record['displayName']
    search.append({'title':label,'kind':'Classes','path':'Documentation/RecoveredBindings/classes.html#'+quote(owner,safe=''),'subtitle':owner+' · Delegate','summary':record.get('summary',''),'summary_evidence':record.get('evidence','delegate signature')})
    for member,description in record.get('methods',{}).items():
        search.append({'title':label+':'+member,'kind':'Methods','path':'Documentation/RecoveredBindings/classes.html#'+quote(owner,safe='')+'?tab=methods&member='+quote(member,safe=''),'subtitle':owner+' · delegate callback','summary':description,'summary_evidence':record.get('method_evidence',{}).get(member,'delegate signature')})
def owner_from_path(item):
    try:
        fragment=unquote(urlsplit(item['path']).fragment)
        return fragment.split('?',1)[0]
    except Exception:return ''
def member_name(item,title):
    try:
        fragment=unquote(urlsplit(item['path']).fragment)
        if '?' in fragment:
            args=parse_qs(fragment.split('?',1)[1])
            if args.get('member'):return args['member'][0]
    except Exception:pass
    return title.split(':',1)[-1]
def pick_summary(item):
    title=item['title'];kind=item['kind'];owner=owner_from_path(item)
    if kind=='Classes':
        record=lookup(classes,owner,{})
        return record.get('summary',''),record.get('evidence','reflected class and member declarations')
    if kind=='Fields':
        name=member_name(item,title)
        record=lookup(classes,owner,{})
        return lookup(record.get('fields',{}),name,'') or item.get('subtitle',''),lookup(record.get('field_evidence',{}),name,'reflected property type and class context')
    if kind in ('Methods','Native methods'):
        name=member_name(item,title)
        val=lookup(lookup(classes,owner,{}).get('methods',{}),name,'')
        key=owner.split('.')[-1]+':'+name
        catalog=lookup(native,key,'')
        selected=summary(catalog) if kind=='Native methods' else summary(val) or summary(catalog)
        record=lookup(classes,owner,{})
        evidence=('Recovery status · '+item.get('subtitle','')) if kind=='Native methods' else ('SDK/native method summary' if catalog else lookup(record.get('method_evidence',{}),name,'reflected signature and context'))
        return selected,evidence
    if kind=='Blueprints':
        key=owner or item.get('subtitle','')
        val=lookup(blueprints,key,{})
        return val.get('summary',''),'Blueprint package · '+str(val.get('evidence','index'))
    if kind=='Blueprint functions':
        key=owner or item.get('subtitle','')
        val=lookup(bpfns,key,{})
        return val.get('summary',''),'Blueprint graph · '+str(val.get('evidence','index'))
    if kind=='Game assets':
        key=owner or item.get('subtitle','').split(' · ',1)[0]
        return lookup(assets,key,''),'asset class and package metadata'
    if kind=='Scripts':
        parts=urlsplit(item['path']).fragment.split('/')
        key=unquote(parts[1]) if len(parts)>1 and parts[0]=='source' else ''
        val=scripts.get(key,{})
        return val.get('summary',''),'AngelScript file summary'
    if kind.startswith('Script '):
        parts=urlsplit(item['path']).fragment.split('/')
        path=unquote(parts[1]) if len(parts)>1 and parts[0]=='source' else ''
        name=title.split(':',1)[-1];record=scripts.get(path,{})
        simple=name.rsplit('::',1)[-1]
        section={'Script types':'classes','Script functions':'methods','Script fields':'variables'}.get(kind,'')
        if section:
            found=lookup(record.get(section,{}),name,'') or lookup(record.get(section,{}),simple,'')
            if found:return found,'readable AngelScript '+section[:-1]+' source'
        return '','AngelScript declaration'
    if kind in ('Guides','Guide sections'):
        title_key=title
        return summary(docs_sections.get(title_key,'')),'guide section'
    if kind=='Glossary':
        value=glossary.get(title,{})
        if isinstance(value,str):return value,'glossary expansion'
        return value.get('summary','') or value.get('expansion',''),'glossary'
    if kind=='Modules':
        value=modules.get(title) or modules.get(owner.split('.')[-1],{})
        return summary(value),'module summary'
    return item.get('summary',''),'index entry'

counts=Counter();uncovered=[]
for path,record in scripts.items():
    file_path='Documentation/RecoveredLogic/scripts.html#source/'+quote(path,safe='')+'/1'
    search.append({'title':path.split('/')[-1],'kind':'Scripts','path':file_path,'subtitle':path,'terms':record.get('summary',''),'summary':record.get('summary','')})
    for section,kind in [('classes','Script types'),('methods','Script functions'),('variables','Script fields')]:
        for name,summary_text in record.get(section,{}).items():
            line=record.get('lines',{}).get(name,1)
            search.append({'title':path.split('/')[-1]+':'+name,'kind':kind,'path':'Documentation/RecoveredLogic/scripts.html#source/'+quote(path,safe='')+'/'+str(line),'subtitle':path+' · '+section[:-1],'terms':summary_text,'summary':summary_text})
for term,item in glossary.items():
    expansion=item if isinstance(item,str) else item.get('expansion','')
    description='' if isinstance(item,str) else item.get('summary','') or item.get('evidence','')
    search.append({'title':term,'kind':'Glossary','path':'glossary.html#'+quote(term,safe=''),'subtitle':expansion,'terms':description,'summary':description or expansion})
for module,description in modules.items():
    module_text=summary(description)
    search.append({'title':module,'kind':'Modules','path':'reference/'+module+'/index.html','subtitle':'SDK module','terms':module_text,'summary':module_text})
for name,description in docs_sections.items():
    section_text=summary(description)
    search.append({'title':name,'kind':'Guide sections','path':'guides-home.html','subtitle':'Documentation','terms':section_text,'summary':section_text})
unique=[];seen=set()
for item in search:
    ident=(item.get('kind'),item.get('title'),item.get('path'))
    if ident not in seen:seen.add(ident);unique.append(item)
search=unique
for item in search:
    text,evidence=pick_summary(item)
    if not text:
        if item['kind']=='Fields':text=infer('field',item['title'],item.get('subtitle','').rsplit(' · ',1)[-1])
        elif item['kind']=='Methods':text=infer('method',item['title'])
        elif item['kind']=='Classes':text=infer('class',item['title'])
        else:text=item.get('subtitle') or 'Indexed reference entry.'
        evidence+=' · inferred from identifier and declaration'
        uncovered.append((item['kind'],item['title']))
    if not isinstance(text,str):raise TypeError(f"Non-text summary for {item['kind']} {item['title']}: {type(text).__name__} {str(text)[:120]}")
    item['summary']=text.strip()
    item['summary_evidence']=evidence
    counts[item['kind']]+=1

def writejs(path,var,obj):
    body='window.'+var+'='+json.dumps(obj,ensure_ascii=True,separators=(',',':')).replace('<','\\u003c').replace('>','\\u003e')+';\n'
    path.write_text(body,'utf8',newline='\n')
writejs(search_path,'MIA_SEARCH',search)
class_map={'classes':classes,'glossary':glossary}
writejs(PUBLIC/'Documentation/RecoveredBindings/class-summaries.js','MIA_CLASS_SUMMARIES',class_map)

# Keep short summaries adjacent to the declaration so inherited summaries travel with their owner.
page=PUBLIC/'Documentation/RecoveredBindings/classes.html';html=page.read_text('utf-8-sig')
if '<script src="class-summaries.js"></script>' not in html:
    needle='<script src="recovery-renderer.js"></script>'
    assert html.count(needle)==1
    html=html.replace(needle,needle+'\n<script src="class-summaries.js"></script>')
if 'id="type-summary"' not in html:
    needle='<h2 id="title"></h2><div id="path"></div><div id="chain"'
    assert html.count(needle)==1
    html=html.replace(needle,'<h2 id="title"></h2><div id="path"></div><p id="type-summary" class="type-summary"></p><div id="chain"')
if 'const classSummaryData=window.MIA_CLASS_SUMMARIES?.classes||{};' not in html:
    needle="const label={runtime:"
    assert html.count(needle)==1
    html=html.replace(needle,'const classSummaryData=window.MIA_CLASS_SUMMARIES?.classes||{};\n'+needle)
needle="$('module').textContent=row.module+' / '+r.kind;$('title').textContent=r.alias||short(r.path);$('path').textContent=r.path;$('evidence').textContent=label[r.source];"
if "$('type-summary').textContent" not in html:
    assert html.count(needle)==1
    html=html.replace(needle,needle+"const typeRecord=classSummaryData[r.path]||{};const typeText=typeRecord.summary||'';$('type-summary').textContent=typeText;$('type-summary').hidden=!typeText;const typeEvidence=typeRecord.evidence||'';if(typeEvidence)$('type-summary').title='Summary source: '+typeEvidence;")
fieldneedle="const title=el('div',null,'member-heading');title.append(inherited?sourceMember(owner.path,'fields',name):el('span',name));if(inherited)title.append(el('div','Inherited from '+(owner.alias||short(owner.path)),'declared-from'));const tiny="
if 'classSummaryData[owner.path]?.fields?.[name]' not in html:
    assert html.count(fieldneedle)==1
    html=html.replace(fieldneedle,fieldneedle.replace('const tiny=',"const fieldText=classSummaryData[owner.path]?.fields?.[name];if(fieldText){const node=el('div',fieldText,'member-summary');node.title='Summary source: '+(classSummaryData[owner.path]?.field_evidence?.[name]||'reflected field declaration');title.append(node)}const tiny="))
methodneedle="if(decl)box.append(el('pre',decl));"
if 'classSummaryData[owner.path]?.methods?.[name]' not in html:
    assert html.count(methodneedle)==1
    html=html.replace(methodneedle,methodneedle+"const methodText=classSummaryData[owner.path]?.methods?.[name];if(methodText){const node=el('p',methodText,'member-summary');node.title='Summary source: '+(classSummaryData[owner.path]?.method_evidence?.[name]||'reflected method declaration');box.append(node)}")
css='''
.type-summary{margin:10px 0 0;padding:11px 14px;background:#eef4f1;border-left:3px solid #056960;color:#293f47;font-size:15px}.type-summary[hidden]{display:none}.member-summary{margin:6px 0 0;color:#31454d;font-size:14px;font-weight:400;line-height:1.45}.method .member-summary{padding:8px 11px;background:#eef4f1;border-left:2px solid #7aa99d}.inherited-member .member-summary{color:#45555c}.type-glossary{margin-top:18px;border-top:1px solid var(--line);padding-top:8px}.type-glossary h3{margin:8px 0;font-size:15px}.type-glossary dt{font-weight:700;color:var(--ink)}.type-glossary dd{margin:0 0 8px;color:var(--dim)}
'''
if '.type-summary{' not in html:
    needle='</style>'
    assert html.count(needle)==1
    html=html.replace(needle,css+needle)
# Expose exact glossary definitions on the relevant class page.
if 'id="class-glossary"' not in html:
    needle='<div id="tabs" class="row" aria-label="Class members"></div>'
    assert html.count(needle)==1
    html=html.replace(needle,needle+'<section id="class-glossary" class="type-glossary" hidden></section>')
needle="const typeText=classSummaryData[r.path]?.summary||'';$('type-summary').textContent=typeText;$('type-summary').hidden=!typeText;"
if 'drawClassGlossary(r.path)' not in html:
    assert html.count(needle)==1
    html=html.replace(needle,needle+'drawClassGlossary(r.path);')
insert="function listEntry(x,tabName){"
if 'function drawClassGlossary' not in html:
    assert html.count(insert)==1
    helper="""function drawClassGlossary(path){
 const target=$('class-glossary'),terms=window.MIA_CLASS_SUMMARIES?.glossary||{};target.replaceChildren();
 const relevant=Object.entries(terms).filter(([term])=>/\\b[A-Z]{2,8}\\b/.test(term)&&new RegExp('\\\\b'+term.replace(/[.*+?^${}()|[\\]\\\\]/g,'\\\\$&')+'\\\\b').test(path.split('.').pop()));
 if(!relevant.length){target.hidden=true;return}target.hidden=false;target.append(el('h3','Terms used by this type'));const dl=el('dl');
 for(const [term,value]of relevant){const dt=el('dt',term+' — '+(value.expansion||''));const dd=el('dd',value.summary||value.evidence||'');dl.append(dt,dd)}target.append(dl)
}
"""
    html=html.replace(insert,helper+insert)
page.write_text(html,'utf8')

# Put the class and member summaries on the generated Markdown reference pages too.
for page in (ROOT/'docs/reference').glob('*/*.md'):
    if page.name.lower()=='readme.md' or page.parent.name=='functions':continue
    body=page.read_text('utf-8-sig')
    marker='<!-- auto-summary:class -->'
    match=re.search(r'classes\.html#([^"\s]+)',body)
    owner=unquote(match.group(1)) if match else ''
    if not owner:
        candidate='/Script/'+page.parent.name+'.'+page.stem
        owner=candidate if candidate in classes else ''
    record=classes.get(owner,{})
    if record.get('summary'):
        block=marker+'\n\n> **Summary.** '+record['summary']+'\n'
        if marker in body:body=re.sub(re.escape(marker)+r'\n.*?(?=\n\n|$)',block.strip(),body,count=1,flags=re.S)
        else:
            anchor=re.search(r'^\*\*[^\n]+\*\*.*$',body,re.M)
            if anchor:body=body[:anchor.end()]+ '\n\n'+block.rstrip() + body[anchor.end():]
    for section in ('fields','methods'):
        for name,description in record.get(section,{}).items():
            if not description:continue
            name_quoted=re.escape(name)
            marker_member='<!-- auto-summary:'+section+':'+name+' -->'
            pattern=r'^(#{2,4})\s+'+name_quoted+r'\s*$'
            section_head=re.search(pattern,body,re.M)
            if not section_head:continue
            block=marker_member+'\n\n> **Summary.** '+description+'\n'
            next_line=section_head.end()
            trailing=re.match(r'(\r?\n)',body[next_line:])
            insertion=next_line+(len(trailing.group(1)) if trailing else 0)
            if marker_member in body:
                pattern_existing=re.escape(marker_member)+r'\n.*?(?=\n\n|$)'
                body=re.sub(pattern_existing,block.strip(),body,count=1,flags=re.S)
            else:body=body[:insertion]+'\n'+block.rstrip()+'\n'+body[insertion:]
    page.write_text(body,'utf8')

# Publish one short module description on each module's reference index.
for mname,module in modules.items():
    msummary=summary(module)
    if not mname or not msummary:continue
    folder=ROOT/'docs/reference'/mname
    target=folder/'README.md'
    if target.is_file():
        s=target.read_text('utf-8-sig')
        marker=f'<!-- Generated module summary: {mname} -->'
        summary_line=f'\n{marker}\n\n> {msummary}\n'
        if marker in s:s=re.sub(re.escape(marker)+r'\n\n> .*?(?=\n\n|$)',summary_line.strip(),s,count=1,flags=re.S)
        else:
            match=re.search(r'\n\n(?=Every reflected|)',s)
            pos=match.start() if match else s.find('\n',s.find('\n')+1)
            s=s[:pos]+summary_line+s[pos:]
        target.write_text(s,'utf8')
glossary_path=ROOT/'docs/glossary.md'
glossary_created=not glossary_path.exists()
if glossary_created:
    glossary_path.write_text('# Terms and acronyms\n\nShort explanations for names used throughout the reference.\n','utf8',newline='\n')
glossary_text=glossary_path.read_text('utf-8-sig')
start_marker='<!-- Generated technical glossary starts -->'
end_marker='<!-- Generated technical glossary ends -->'
lines=[start_marker,'','## Additional technical abbreviations','']
for term,value in sorted(read('glossary-additions.json').items()):
    if not isinstance(value,dict):continue
    lines.append(f'### {term}');lines.append('')
    if value.get('expansion'):lines.append('**'+value['expansion']+'**.')
    desc=value.get('summary') or value.get('evidence') or ''
    if desc:lines.extend(['',desc])
    lines.append('')
lines.append(end_marker)
generated='\n'.join(lines)
if start_marker in glossary_text and end_marker in glossary_text:
    glossary_text=glossary_text[:glossary_text.index(start_marker)]+generated+glossary_text[glossary_text.index(end_marker)+len(end_marker):]
else:
    glossary_text=glossary_text.rstrip()+'\n\n'+generated+'\n'
glossary_path.write_text(glossary_text,'utf8',newline='\n')
if glossary_created:
    config=ROOT/'mkdocs.yml';s=config.read_text('utf-8-sig')
    if 'Terms and acronyms: glossary.md' not in s:
        needle='  - API Reference:\n'
        assert s.count(needle)==1
        config.write_text(s.replace(needle,'  - Terms and acronyms: glossary.md\n'+needle),'utf8',newline='\n')

evidence_counts=Counter()
for record in classes.values():
    evidence_counts['types · '+str(record.get('evidence','not specified'))]+=1
    for name in record.get('fields',{}):evidence_counts['fields · '+str(record.get('field_evidence',{}).get(name,'not specified'))]+=1
    for name in record.get('methods',{}):evidence_counts['methods · '+str(record.get('method_evidence',{}).get(name,'not specified'))]+=1
report={'class_summaries':len(classes),'field_summaries':sum(len(v['fields'])for v in classes.values()),'declared_method_summaries':sum(len(v['methods'])for v in classes.values()),'native_catalog_summaries':sum(1 for v in search if v.get('summary')),'search_entries':len(search),'summary_coverage':counts,'summary_evidence':evidence_counts,'fallbacks':len(uncovered),'fallback_examples':uncovered[:80], 'glossary_terms':len(glossary)}
(DATA/'summary-report.json').write_text(json.dumps(report,ensure_ascii=True,indent=2)+'\n','utf8',newline='\n')
print(json.dumps(report,ensure_ascii=True))
