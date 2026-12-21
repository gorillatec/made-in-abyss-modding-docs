"""Exercise the built site in a headless Chromium browser on a project subpath."""
from functools import partial
from http.server import SimpleHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse,re,subprocess,threading

ROOT=Path(__file__).resolve().parents[1];SITE=ROOT/'site';PREFIX='/made-in-abyss-modding-docs/'
HARNESS=r'''<script>
(async()=>{
 const errors=[];const ok=(v,n)=>{if(!v)errors.push(n)};
 const wait=ms=>new Promise(r=>setTimeout(r,ms));
 const until=async f=>{for(let i=0;i<500;i++){try{if(f())return true}catch{}await wait(40)}return false};
 await until(()=>document.getElementById('results').getAttribute('aria-busy')==='false');
 const search=document.getElementById('search');
 search.value='CustomTimeDilation';search.dispatchEvent(new Event('input'));
 ok(await until(()=>document.getElementById('results').textContent.includes('CustomTimeDilation')),'search actor field');
 let field=[...document.querySelectorAll('#results a')].find(a=>a.textContent.includes('Actor:CustomTimeDilation'));
 ok(!!field&&field.href.includes('Engine.Actor')&&field.href.includes('member=CustomTimeDilation'),'field target');
 ok(document.getElementById('results').textContent.toLowerCase().includes('actor\'s tick')&&document.getElementById('results').textContent.includes('movement and animation'),'field description');
 search.value='BP_Sky_Sphere:UserConstructionScript';search.dispatchEvent(new Event('input'));
 ok(await until(()=>document.getElementById('results').textContent.includes('BP_Sky_Sphere:UserConstructionScript')),'blueprint function search');
 let bp=[...document.querySelectorAll('#results a')].find(a=>a.textContent.includes('BP_Sky_Sphere:UserConstructionScript'));
 ok(!!bp&&bp.href.includes('BP_Sky_Sphere_C%3AUserConstructionScript'),'blueprint target');
 const frame=document.createElement('iframe');frame.style.display='none';document.body.append(frame);
 if(field){frame.src=field.href;ok(await until(()=>frame.contentDocument?.querySelector('#title')?.textContent==='AActor'&&frame.contentDocument?.querySelector('#records')?.textContent.includes('CustomTimeDilation')),'field page');}
 if(bp){frame.src=bp.href;ok(await until(()=>frame.contentDocument?.querySelector('#function')?.selectedOptions[0]?.textContent.includes('UserConstructionScript')),'blueprint page');}
 frame.src='Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEnemyBase';
 ok(await until(()=>frame.contentDocument?.querySelector('#title')?.textContent==='AMIAEnemyBase'&&frame.contentDocument?.querySelector('#detail')?.getAttribute('aria-busy')==='false'),'enemy class');
 if(frame.contentDocument?.querySelector('#title')?.textContent==='AMIAEnemyBase')ok(!!frame.contentDocument?.querySelector('#type-summary')?.textContent,'class summary');
 if(frame.contentDocument?.querySelector('#title')?.textContent==='AMIAEnemyBase'){
   const d=frame.contentDocument,q=d.querySelector('#filter');q.value='CustomTimeDilation';q.dispatchEvent(new Event('input',{bubbles:true}));
   ok(!![...d.querySelectorAll('#records a')].find(a=>a.textContent==='CustomTimeDilation'),'inherited field');
 }
 frame.src='Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEnemyBase?tab=methods&member=IsSignOfPlayer';
 ok(await until(()=>frame.contentDocument?.querySelector('#title')?.textContent==='AMIAEnemyBase'&&frame.contentDocument?.querySelector('#filter')?.value==='IsSignOfPlayer'&&frame.contentDocument?.querySelector('#records')?.textContent.includes('IsSignOfPlayer')),'method summary page');
 if(frame.contentDocument?.querySelector('#title')?.textContent==='AMIAEnemyBase'){
  const methods=frame.contentDocument.querySelector('#records');ok(methods.textContent.includes('IsSignOfPlayer')&&methods.textContent.toLowerCase().includes('spawner'),'recovered method summary: '+methods.textContent.slice(0,240));
 }
 search.value='QTE';search.dispatchEvent(new Event('input'));ok(await until(()=>document.getElementById('results').textContent.includes('Quick Time Event')),'QTE glossary search');
 document.body.dataset.test=errors.length?'FAIL '+errors.join(', '):'PASS';
})().catch(e=>document.body.dataset.test='ERROR '+e.stack);
</script>'''

class Handler(SimpleHTTPRequestHandler):
    def do_GET(self):
        if not self.path.startswith(PREFIX):self.send_error(404);return
        self.path='/'+self.path[len(PREFIX):]
        if self.path=='/__test.html':
            data=(SITE/'index.html').read_text('utf8').replace('</body>',HARNESS+'</body>').encode('utf8')
            self.send_response(200);self.send_header('Content-Type','text/html; charset=utf-8');self.send_header('Content-Length',str(len(data)));self.end_headers();self.wfile.write(data);return
        super().do_GET()
    def log_message(self,*a):pass

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--browser',required=True);args=parser.parse_args()
    server=ThreadingHTTPServer(('127.0.0.1',0),partial(Handler,directory=str(SITE)))
    thread=threading.Thread(target=server.serve_forever,daemon=True);thread.start()
    with TemporaryDirectory(prefix='mia-site-browser-') as profile:
        cmd=[args.browser,'--headless=new','--disable-gpu','--no-first-run','--no-default-browser-check','--user-data-dir='+profile,'--virtual-time-budget=45000','--dump-dom',f'http://127.0.0.1:{server.server_port}{PREFIX}__test.html']
        result=subprocess.run(cmd,capture_output=True,timeout=90)
    server.shutdown();html=result.stdout.decode('utf8','replace')
    match=re.search(r'<body[^>]*data-test="([^"]+)"',html)
    message=match.group(1) if match else 'NO RESULT'
    print('Browser test:',message)
    if result.returncode or message!='PASS':raise SystemExit(1)
if __name__=='__main__':main()
