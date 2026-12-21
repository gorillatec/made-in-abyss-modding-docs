const fs = require('fs');
const path = require('path');
const vm = require('vm');
const root = process.argv[2];
let count = 0;
const bad = [];
function walk(dir) {
 for (const item of fs.readdirSync(dir,{withFileTypes:true})) {
  const p=path.join(dir,item.name);
  if(item.isDirectory()) walk(p);
  else if(p.endsWith('.js')) {
   try { new vm.Script(fs.readFileSync(p,'utf8'),{filename:p});count++; }
   catch(error) { bad.push(path.relative(root,p)+': '+error.message); }
  }
 }
}
walk(root);
console.log('checked JS',count,'errors',bad.length);
if(bad.length){console.log(bad.slice(0,20).join('\n'));process.exitCode=1}
