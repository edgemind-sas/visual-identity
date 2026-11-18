// Local preview of one slide, one PNG per click. Run from a folder holding deck/project/{deck.css,slides/}.
// Usage: node preview.js <slide-id>:<steps, comma separated>   (output in prev/, W=<ms> to wait longer)
// Adapt the playwright-core path below to an install available on the machine.
const {chromium}=require('/home/roland/Work/EdgeMind/Projets/COD3S/cod3s-platform/frontend/node_modules/playwright-core');
const fs=require('fs');
(async()=>{
 const css=fs.readFileSync('deck/project/deck.css','utf8');
 const b=await chromium.launch({channel:'chrome'});
 const pg=await b.newPage({viewport:{width:1920,height:1080}});
 for(const spec of process.argv.slice(2)){
  const [id,steps]=spec.split(':');
  const html=fs.readFileSync(`deck/project/slides/${id}.html`,'utf8');
  await pg.setContent(`<link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700;800&display=swap" rel="stylesheet"><style>*{margin:0;box-sizing:border-box}h1,h2{margin:0}section{position:relative;width:1920px;height:1080px;overflow:hidden}aside{display:none}x-shape{display:block}${css}</style>${html}`,{waitUntil:'networkidle'});
  for(const k of steps.split(',').map(Number)){
   await pg.evaluate(k=>document.querySelectorAll('.fragment').forEach(e=>e.classList.toggle('visible',+e.dataset.fragmentIndex<=k)),k);
   await pg.waitForTimeout(+process.env.W||700);
   await pg.screenshot({path:`prev/${id}-${k}.png`});
  }
 }
 await b.close();
})();
