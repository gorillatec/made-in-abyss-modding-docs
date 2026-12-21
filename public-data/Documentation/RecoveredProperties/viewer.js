'use strict';
const $=id=>document.getElementById(id),el=(tag,value,cls)=>{const v=document.createElement(tag);if(value!=null)v.textContent=String(value);if(cls)v.className=cls;return v};
const link=(text,href,cls)=>{const a=el('a',text,cls);a.href=href;return a};
const button=(label,handler,cls)=>{const b=el('button',label,cls);b.onclick=handler;return b};
const fmt=n=>Number(n).toLocaleString('en-US'),label=p=>p.split('/').pop(),pathKey=p=>p.toLowerCase(),sh=n=>String(n).padStart(4,'0'),shortClass=t=>t.split('.').pop().split(':').pop();
const pkg=window.packageIndex.map(([id,path,kind,count,fields,links,key,actors,usedBy,logic])=>({id,path,kind,count,fields,links,key,actors,usedBy,logic,name:label(path),query:(path+' '+kind).toLowerCase()}));
const paths=new Map(pkg.map(p=>[pathKey(p.path),p]));
const makeURL=(p,i=0,menu='object')=>'#'+encodeURIComponent(p.path)+'!'+i+'!'+menu;
const findPackage=s=>paths.get(pathKey(s));
const byID=id=>pkg[id-1],nonzero=v=>v!=null&&v!=='None'&&v!=='';
const buckets=new Map(),inFlight=new Map(),perPage=50;
let rows=pkg,page=0,current,records,heads,incoming,meta,choice=0,tab='object',generation=0,ready,allNames,queryVersion=0,activeFilter='';
const relNames={};
function unpack(data){
 const raw=atob(data),bytes=new Uint8Array(raw.length);
 for(let i=0;i<raw.length;i++)bytes[i]=raw.charCodeAt(i);
 return new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))).json();
}
function getScript(key,url){
 if(inFlight.has(key))return inFlight.get(key).promise;
 let resolve,reject;const promise=new Promise((a,b)=>{resolve=a;reject=b});
 inFlight.set(key,{promise,resolve,reject});
 const scr=el('script');scr.src=url;
 scr.onerror=()=>{inFlight.delete(key);reject(new Error('Data file unavailable. Keep the viewer and its data folder together.'))};
 scr.onload=()=>scr.remove();document.head.append(scr);return promise
}
window.receiveExports=(key,data)=>{
 buckets.set(key,data);while(buckets.size>3)buckets.delete(buckets.keys().next().value);
 inFlight.get(key)?.resolve(data);inFlight.delete(key)
};
window.receiveNames=async data=>{
 const request=inFlight.get('names');
 try{allNames=await unpack(data);request.resolve(allNames)}catch(e){request.reject(e)}
 finally{inFlight.delete('names')}
};
function load(key){return buckets.has(key)?Promise.resolve(buckets.get(key)):getScript(key,'data/'+sh(key)+'.js')}
function showError(reason){$('res').textContent=String(reason.message||reason)}
function visibleList(){
 $('status').textContent=fmt(rows.length)+(rows.length===1?' package':' packages');
 $('page').textContent=rows.length?(page+1)+' / '+Math.ceil(rows.length/perPage):'';
 $('prev').disabled=page===0;$('next').disabled=(page+1)*perPage>=rows.length;
 const dst=$('packages');dst.replaceChildren();
 if(!rows.length)dst.append(el('div','No matches. Try another type or a shorter query.','empty'));
 for(const p of rows.slice(page*perPage,page*perPage+perPage)){
  const a=link('',makeURL(p),current===p?'active':'');a.title=p.path;a.dataset.id=String(p.id);
  a.append(el('b',p.name),el('small',p.kind+' · '+fmt(p.count)+(p.count===1?' export':' exports')));
  dst.append(a)
 }
 dst.scrollTop=0;
}
async function search(){
 const id=++queryVersion;let q=$('query').value.trim().toLowerCase(),kind=$('kind').value,deep=$('deep').checked;
 if(deep&&!allNames){$('status').textContent='Opening the object index…';try{await getScript('names','names.js')}catch(e){showError(e);return}}
 if(id!==queryVersion)return;
 const terms=q.split(/\s+/);
 rows=pkg.filter(p=>(kind==='*'||p.kind===kind)&&terms.every(word=>p.query.includes(word)||deep&&allNames[p.id-1].includes(word)));
 if(q){
  const score=p=>p.name.toLowerCase()===q?0:p.name.toLowerCase().startsWith(q)?1:p.query.includes(q)?2:3;
  rows.sort((a,b)=>score(a)-score(b)||a.path.length-b.path.length||a.id-b.id)
 }
 page=0;visibleList()
}
function count(text,n){const box=el('div');box.append(el('b',fmt(n)),el('small',text));$('stats').append(box)}
function setTab(){for(const b of document.querySelectorAll('[data-tab]')){b.hidden=b.dataset.tab==='map'&&current.kind!=='World';b.setAttribute('aria-selected',String(b.dataset.tab===tab))}}
function describe(path,objectName=''){
 if(!nonzero(path)||typeof path!=='string')return null;
 const canonical=path.replace(/^MadeInAbyss-BSFD\/Content\//,'/Game/');
 if(canonical.startsWith('/Script/')){
  let token=canonical.includes('.')?canonical:canonical+'.'+(objectName.split("'")[1]||'');
  if(!token.endsWith('.'))return link(token,'../RecoveredBindings/classes.html#'+encodeURIComponent(token.split(':')[0]))
 }
 if(!canonical.startsWith('/Game/'))return null;
 const [name,suffix]=canonical.split('.',2);const p=findPackage(name);if(!p)return null;
 const i=suffix&&/^\d+$/.test(suffix)&&Number(suffix)<p.count?Number(suffix):0;
 const text=p===current&&suffix!=null?'#'+i+' · '+(records[i]?.Name||p.name):p.name+(i?' · #'+i:'');
 const a=link(text,makeURL(p,i));a.title=path;return a
}
function refValue(q){if(Number.isInteger(q))return link('#'+q+' · '+heads[q][0],makeURL(current,q));return describe(q)||el('code',q)}
function box(label,expanded=false){const x=el('details',null,'box');x.open=expanded;x.append(el('summary',label));return x}
function line(name,value){const row=el('div',null,'kv');row.append(el('div',name,'key'));const dst=el('div',null,'val');dst.append(value);row.append(dst);return row}
function cell(data){
 if(data===null)return el('span','null','nil');
 if(typeof data!=='object'){
  if(typeof data==='string'&&data.length>360){const box0=el('details');box0.append(el('summary',data.slice(0,125)+'…  ·  '+fmt(data.length)+' characters'));box0.ontoggle=()=>{if(box0.open&&!box0.querySelector('code'))box0.append(el('code',data,'str'))};return box0}
  return el('span',typeof data==='string'?(data||'""'):data,typeof data==='number'?'num':typeof data==='string'?'str':'bool')
 }
 const n=Array.isArray(data)?data.length:Object.keys(data).length;
 const v=el('div');
 const a=describe(data.ObjectPath||data.AssetPathName,data.ObjectName);
 if(a){v.append(a,el('div',data.ObjectName||data.AssetPathName,'meta'))}
 if(!a&&['X','Y','Z','Pitch','Roll','Yaw','R','G','B','A'].some(k=>Object.hasOwn(data,k))&&n<=5&&Object.values(data).every(x=>typeof x==='number'||typeof x==='string')){
  return el('code',Object.entries(data).map(([k,t])=>k+' '+t).join('   '),'num')
 }
 if(data.LocalizedString)v.append(el('div',data.LocalizedString,'str'));
 const dt=el('details');dt.append(el('summary',a?'Reference details':Array.isArray(data)?fmt(n)+' items':fmt(n)+' fields'));
 dt.ontoggle=()=>{if(dt.open&&!dt.querySelector(':scope > div'))dt.append(fields(data))};
 v.append(dt);return v
}
function fields(obj){
 const panel=el('div',null,'fields');let i=0;const array=Array.isArray(obj),keys=array?null:Object.keys(obj),n=array?obj.length:keys.length;
 if(!n){panel.append(el('div','No values.','empty'));return panel}
 function more(){
  panel.querySelector(':scope > .see')?.remove();
  const stop=Math.min(n,i+50);
  for(;i<stop;i++){let key=array?i:keys[i];panel.append(line(array?'['+key+']':key,cell(obj[key])))}
  if(i<n)panel.append(button('Show more · '+fmt(n-i)+' remaining',more,'see'))
 }
 more();return panel
}
function allReferences(node,path='',out=[]){
 if(!node||typeof node!=='object')return out;
 if(typeof node.ObjectPath==='string'||typeof node.AssetPathName==='string')out.push([path,node]);
 if(Array.isArray(node)){
  if(node.length&&typeof node[0]==='number')return out;
  node.forEach((v,i)=>{if(v&&typeof v==='object')allReferences(v,path+'['+i+']',out)})
 }else for(const [k,v]of Object.entries(node))if(v&&typeof v==='object')allReferences(v,path?path+'.'+k:k,out);
 return out
}
function labelSelect(name,placeholder){const d=el('label',name);const q=el('input');q.type='search';q.placeholder=placeholder;d.append(q);return [d,q]}
function itemList(){
 const dst=$('items');dst.replaceChildren();
 const words=activeFilter.trim().toLowerCase().split(/\s+/);let n=0;
 const set=[];
 for(const [i,h] of heads.entries()){
  const fieldLabels=Object.keys(records[i].Properties||{}).join(' ');
  const s=('#'+i+' '+h[0]+' '+h[1]+' '+fieldLabels).toLowerCase();
  if(!words.every(t=>s.includes(t)))continue;
  const a=link('',makeURL(current,i),'item'+(i===choice?' active':''));a.dataset.object=i;
  const col=el('div');col.append(el('b',h[0]),el('small',shortClass(h[1])));a.append(el('span',i,'index'),col);set.push(a);n++
 }
 dst.append(...set.slice(0,400));
 if(n>400)dst.append(el('div','Showing 400 matches. Filter by name, field, type or export number.','empty'));
 if(!n)dst.append(el('div','No matching exports.','empty'));
 $('objectStatus').textContent=fmt(n)+' of '+fmt(heads.length)+' exports';
 const selected=dst.querySelector('.active');
 if(selected)dst.scrollTop=Math.max(0,selected.offsetTop-dst.offsetTop-32)
}
function inspect(){
 const v=$('viewer');v.replaceChildren();const h=heads[choice],o=records[choice];
 const top=el('div',null,'row');top.append(el('span','Export '+choice,'badge'),el('small',fmt(h[7])+' bytes · offset '+fmt(h[6])));
 v.append(top,el('h3',h[0]));
 const desc=describe(h[1]);const cls=el('div',null,'mono');cls.append(desc||h[1]);v.append(cls);
 if(h[0]!==o.Name)v.append(el('div','This name ends with whitespace in the original header. The decoded text is trimmed.','banner'));
 const links=el('div',null,'linkrow');
 for(const [i,title]of [[2,'Outer'],[3,'Template'],[4,'Parent']])if(h[i]!=null){const node=el('span');node.append(title+'  ',refValue(h[i]));links.append(node)}
 if(links.childNodes.length)v.append(links);
 const props=o.Properties||{},keys=Object.keys(props);
 const extras=Object.fromEntries(Object.entries(o).filter(([key])=>!['Name','Type','Class','Properties','Package','Outer','Flags'].includes(key)));
 if(keys.length){v.append(el('h4','Properties · '+fmt(keys.length)),fields(props))}
 else v.append(el('p','No explicit property tags on this export. Check the template and other serialized data.','meta'));
 if(Object.keys(extras).length){const dt=box('Other serialized data',!keys.length);dt.append(fields(extras));v.append(dt)}
 const items=allReferences(o);
 if(items.length){
  const dt=box('References · '+fmt(items.length));dt.ontoggle=()=>{if(dt.open&&!dt.querySelector('.fields')){const group=el('div',null,'fields');for(const [p,ref]of items.slice(0,200))group.append(line(p,cell(ref)));dt.append(group);if(items.length>200)dt.append(el('p','First 200 shown. All references are indexed in SQLite.','meta'))}};v.append(dt)
 }
 const raw=box('Decoded JSON');raw.ontoggle=()=>{if(raw.open&&!raw.querySelector('pre')){
  const text=JSON.stringify(o,null,2);
  raw.append(el('pre',text.length>175000?text.slice(0,175000)+'\n…  Full record in the database.':text,'mono'))
 }};v.append(raw);
 const foot=el('div',null,'meta');foot.style.marginTop='12px';foot.textContent=(o.Flags||'')+'  ·  Flags '+h[5];v.append(foot)
}
function exportsTab(){
 const grid=el('div');grid.id='objects';const outer=el('div');outer.id='navigator';const shelf=el('div',null,'shelf');
 const [label0,input]=labelSelect('Find an export','Object, type, field or #');input.id='objectQ';input.value=activeFilter;input.oninput=()=>{activeFilter=input.value;itemList()};
 const list=el('div');list.id='items';const info=el('div',null,'meta');info.id='objectStatus';
 shelf.append(label0,info,list);outer.append(shelf);const v=el('section');v.id='viewer';
 grid.append(outer,v);$('body').append(grid);itemList();inspect()
}
function table(headers,weights){
 const holder=el('div',null,'tablebox'),t=el('table'),hd=el('thead'),hr=el('tr'),bd=el('tbody');
 headers.forEach((h,i)=>{const th=el('th',h);th.style.width=weights[i]+'%';th.scope='col';hr.append(th)});
 hd.append(hr);t.append(hd,bd);holder.append(t);
 return {holder,line:(cells)=>{const tr=el('tr');cells.forEach((v,i)=>{const td=el('td');td.dataset.label=headers[i];for(const item of Array.isArray(v)?v:[v])td.append(item);tr.append(td)});bd.append(tr)}}
}
function inbound(){
 const top=el('p','Other packages with explicit object or soft-path references to this package. References stored only in code or implicit templates can add more callers.','meta');
 $('body').append(top);
 const t=table(['Package','Kind','References'],[65,20,15]);
 for(const [id,n] of incoming){const q=byID(id);t.line([link(q.path,makeURL(q)),q.kind,fmt(n)])}
 $('body').append(incoming.length?t.holder:el('p','No incoming property references in the project index.','empty'))
}
function evidence(){
 const dest=$('body');
 const items={'Game build':'Steam 10136809 · Unreal 4.25.4','Header archive':meta[4],'Payload archive':meta[5],'Header SHA-1':meta[2],'Payload SHA-1':meta[3],'Decoded JSON SHA-256':meta[1],'Editor file':meta[6],'Decoder result':meta[0]};
 dest.append(fields(items));
 if(meta[0]==='supplemented')dest.append(el('p','Three Niagara tracks use a separate verified property read. See parse_notes in the database.','banner'));
 if(meta[7])dest.append(el('p',meta[7]+' long lighting buffers have previews here. The complete buffers are preserved in Properties.sqlite.','banner'));
 dest.append(el('p','Export numbers count from zero. Offsets refer to the starts of the corresponding data in the cooked .uexp payload. Header spelling is authoritative.','note'));
 dest.append(link('Open the agent query guide','README.md'))
}
function local(o){
 const p=o?.ObjectPath;if(!p)return null;
 const k=p.replace(/^MadeInAbyss-BSFD\/Content\//,'/Game/'),j=k.lastIndexOf('.'),v=Number(k.slice(j+1));
 return j>=0&&k.slice(0,j).toLowerCase()===current.path.toLowerCase()&&Number.isInteger(v)&&v>=0&&v<records.length?v:null
}
function mapView(){
 const placed=[],levelLinks=[];
 for(const [idx,q] of records.entries()){
  if(q.Type==='Level'&&Array.isArray(q.Actors)){
   for(const x of q.Actors){const i=local(x);if(i==null)continue;
    const root=local(records[i].Properties?.RootComponent),cfg=root==null?{}:records[root].Properties||{};
    const point=cfg.RelativeLocation;
    placed.push({idx:i,root,actor:heads[i][0],cls:shortClass(heads[i][1]),position:point,parent:!!cfg.AttachParent,ref:q.Name})
   }
  }
  if(q.Type==='World')for(const v of q.StreamingLevels||[]){
   const id=local(v);if(id==null)continue;
   const s=records[id].Properties||{},target=s.WorldAsset?.AssetPathName||s.PackageNameToLoad;
   if(target)levelLinks.push(target)
  }
 }
 const dst=$('body');dst.append(el('h3','Actor placements · '+fmt(placed.length)));
 if(levelLinks.length){const d=box('Streaming links · '+levelLinks.length);for(const target of levelLinks){const q=el('p');q.append(describe(target)||target);d.append(q)}dst.append(d)}
 if(!placed.length){dst.append(el('p','There are no local actor placements in this package.','meta'));return}
 const [search,input]=labelSelect('Filter placements','Actor name or class');search.style.marginTop='12px';dst.append(search);
 const area=el('section');dst.append(area);
 function draw(){
  area.replaceChildren();const words=input.value.toLowerCase().split(/\s+/),rows=placed.filter(x=>words.every(t=>(x.actor+' '+x.cls).toLowerCase().includes(t)));
  const pts=rows.filter(v=>!v.parent&&Number.isFinite(v.position?.X)&&Number.isFinite(v.position?.Y));
  const status=el('div',fmt(rows.length)+' actors  ·  '+fmt(pts.length)+' unparented roots with explicit XY coordinates','meta');area.append(status);
  if(pts.length){
   const ns='http://www.w3.org/2000/svg',svg=(name,props)=>{const n=document.createElementNS(ns,name);for(const [k,v]of Object.entries(props))n.setAttribute(k,v);return n};
   const px=pts.map(t=>t.position.X),py=pts.map(t=>t.position.Y);
   const min=[Math.min(...px),Math.min(...py)],max=[Math.max(...px),Math.max(...py)],xm=(max[0]+min[0])/2,ym=(max[1]+min[1])/2;
   const scale=Math.min(740/Math.max(1,max[0]-min[0]),270/Math.max(1,max[1]-min[1]));
   const plot=svg('svg',{id:'plot',viewBox:'0 0 800 330',role:'group','aria-label':'Actor roots in XY space'});
   for(let x=0;x<=800;x+=50)plot.append(svg('path',{d:'M'+x+',0 V330',stroke:'#dce9e5','stroke-width':1}));
   for(let y=15;y<=330;y+=50)plot.append(svg('path',{d:'M0,'+y+' H800',stroke:'#dce9e5','stroke-width':1}));
   const cap=svg('text',{x:10,y:19,fill:'#41656b','font-size':13});cap.textContent='Y ↑   ·   X →   ·   cm';plot.append(cap);
   const readout=el('div','Choose a point or actor name to open its export.','meta');
   for(const p of pts){
    const {X,Y,Z}=p.position;const g=svg('a',{href:makeURL(current,p.idx),'aria-label':p.actor,tabindex:0});
    const node=svg('circle',{cx:400+(X-xm)*scale,cy:165-(Y-ym)*scale,r:pts.length>190?4:6});
    const txt=p.actor+' · '+p.cls+' · ('+[X,Y,Z].map(t=>Number.isFinite(t)?Math.round(t*100)/100:'—').join(', ')+')';
    const title=svg('title',{});title.textContent=txt;node.append(title);g.append(node);plot.append(g);
    for(const name of ['pointerenter','focus'])g.addEventListener(name,()=>readout.textContent=txt)
   }
   area.append(plot,readout)
  }
  const tbl=table(['Actor','Class','Root','Relative XYZ · cm'],[32,24,20,24]);
  for(const p of rows){
   const pos=p.position?['X','Y','Z'].map(axis=>p.position[axis]??'—').join(', '):'—';
   tbl.line([link(p.actor,makeURL(current,p.idx)),p.cls,p.root==null?'—':link(heads[p.root][0],makeURL(current,p.root)),[el('code',pos),p.parent?el('div','Attached','meta'):'']])
  }
  area.append(tbl.holder)
 }
 input.oninput=draw;draw()
}
function display(){
 setTab();$('body').replaceChildren();$('res').textContent='';
 if(tab==='map')mapView();else if(tab==='input')inbound();else if(tab==='origin')evidence();else exportsTab()
}
function banner(p){
 $('type').textContent=p.kind;$('name').textContent=p.name;$('path').textContent=p.path;
 $('proof').textContent=meta[0]==='supplemented'?'Supplementary track check':'Shipped property data';
 const tools=$('tools');tools.replaceChildren();if(p.logic)tools.append(link('View script logic','../RecoveredLogic/index.html#'+encodeURIComponent(p.path)));
 if(p.actors)tools.append(link('View '+fmt(p.actors)+(p.actors===1?' placement':' placements'),makeURL(p,0,'map')));
 if(p.links)tools.append(link('Referenced by '+fmt(p.usedBy)+(p.usedBy===1?' package':' packages'),makeURL(p,choice,'input')));
 tools.append(link('Source evidence',makeURL(p,choice,'origin')));
 if(meta[7])tools.append(el('span','Large lighting buffers available in SQLite','meta'));
 $('stats').replaceChildren();count('Exports',p.count);count('Stored properties',p.fields);count('References',p.links);count('Referring packages',p.usedBy)
}
async function navigate(scroll=true){
 const parts=location.hash.slice(1).split('!');let token;
 try{token=decodeURIComponent(parts[0])}catch{token=''}
 let p=findPackage(token);
 if(!p&&token){$('res').textContent='Unknown package. Choose one from the list.';return}
 if(!p)p=findPackage('/Game/MadeInAbyss/Maps/02/Map02')||pkg[0];
 const old=current,version=++generation;
 $('sheet').setAttribute('aria-busy','true');
 try{
  if(!ready||p!==current){
   const d=await load(p.key),record=d[p.id];
   const [o,h]=await Promise.all([unpack(record[0]),unpack(record[1])]);
   if(version!==generation)return;
   if(o.length!==p.count||h.length!==p.count)throw Error('Export data is incomplete');
   current=p;records=o;heads=h;incoming=record[2];meta=record[3];activeFilter='';ready=true
  }
  choice=Number(parts[1])||0;if(!Number.isInteger(choice)||choice<0||choice>=p.count)choice=0;
  tab=['input','origin','map'].includes(parts[2])?parts[2]:'object';
  if(tab==='map'&&p.kind!=='World')tab='object';
  if(old!==p){
   let i=rows.indexOf(p);
   if(i===-1){$('query').value='';$('kind').value='*';await search();i=rows.indexOf(p)}
   if(i>=0){page=Math.floor(i/perPage);visibleList();const active=$('packages').querySelector('.active');if(active)$('packages').scrollTop=Math.max(0,active.offsetTop-$('packages').offsetTop-18)}
  }
  if(version!==generation)return;
  banner(p);display();
  if(scroll){
   const dest=old===current&&tab==='object'&&$('viewer')?$('viewer'):$('sheet');
   const y=dest.getBoundingClientRect().top+window.scrollY-15;
   if(innerWidth<=960||window.scrollY>y)window.scrollTo(0,Math.max(0,y))
  }
 }catch(error){showError(error)}
 finally{if(version===generation)$('sheet').setAttribute('aria-busy','false')}
}
for(const kind of [...new Set(pkg.map(p=>p.kind))].sort())$('kind').append(new Option(kind,kind));
for(const [name,text,screen]of [['Map02','Map 02','map'],['BP_Player','Player'],['WBP_Menu_ItemList','Items UI'],['ABP_EnemyBird','Bird graph']]){
 const p=pkg.find(q=>q.name===name);if(p)$('examples').append(link(text,makeURL(p,0,screen)))
}
for(const b of document.querySelectorAll('[data-tab]'))b.onclick=()=>{if(!current)return;location.hash=makeURL(current,choice,b.dataset.tab)};
$('prev').onclick=()=>{page--;visibleList()};$('next').onclick=()=>{page++;visibleList()};
$('query').onkeydown=e=>{if(e.key==='Enter'&&rows.length)location.hash=makeURL(rows[0])};
let pendingQuery;$('query').oninput=()=>{clearTimeout(pendingQuery);pendingQuery=setTimeout(search,120)};
$('kind').onchange=search;$('deep').onchange=search;
window.onhashchange=()=>navigate(true);visibleList();navigate(false);
