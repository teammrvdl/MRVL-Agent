<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Brand Building Course — Progress</title>
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link href="https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@1&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet" />
<link rel="preconnect" href="https://api.fontshare.com" crossorigin />
<link href="https://api.fontshare.com/v2/css?f[]=clash-display@400,500,600&display=swap" rel="stylesheet" />
<style>
  :root{
    --bg:#000; --s1:#0a0a0a; --s2:#141414;
    --bsub:rgba(255,255,255,.06); --bemp:rgba(255,255,255,.12);
    --t1:#fff; --t2:rgba(255,255,255,.65); --t3:rgba(255,255,255,.40);
    --acc:#10b981; --blue:#1e3a8a; --purple:#5b21b6;
    --mono:"JetBrains Mono",ui-monospace,monospace;
    --serif:"Instrument Serif",Georgia,serif;
    --sans:"Clash Display",system-ui,-apple-system,sans-serif;
  }
  *{margin:0;padding:0;box-sizing:border-box}
  body{background:var(--bg);color:var(--t1);font-family:var(--sans);min-height:100vh;overflow-x:hidden;-webkit-font-smoothing:antialiased}
  .glow{position:fixed;border-radius:50%;filter:blur(110px);pointer-events:none;z-index:0}
  .wrap{position:relative;z-index:2;max-width:760px;margin:0 auto;padding:56px 28px 80px}
  .eyebrow{font-family:var(--mono);font-size:11px;letter-spacing:.24em;text-transform:uppercase;color:var(--t3);display:flex;align-items:center;gap:12px}
  .eyebrow::before{content:"";width:7px;height:7px;border-radius:50%;background:var(--acc);box-shadow:0 0 0 0 rgba(16,185,129,.6);animation:pulse 2.4s infinite}
  @keyframes pulse{0%{box-shadow:0 0 0 0 rgba(16,185,129,.5)}70%{box-shadow:0 0 0 9px rgba(16,185,129,0)}100%{box-shadow:0 0 0 0 rgba(16,185,129,0)}}
  h1{font-weight:600;font-size:clamp(34px,5vw,52px);line-height:1.05;letter-spacing:-.02em;margin:18px 0 8px}
  h1 em{font-family:var(--serif);font-style:italic;font-weight:400}
  .sub{color:var(--t2);font-size:16px;max-width:520px;line-height:1.5}
  .bar-wrap{margin:34px 0 8px;display:flex;align-items:center;gap:16px}
  .bar{flex:1;height:8px;border-radius:99px;background:var(--s2);overflow:hidden;border:1px solid var(--bsub)}
  .bar .fill{height:100%;background:linear-gradient(90deg,var(--acc),#34d399);width:0;transition:width .6s cubic-bezier(.2,.8,.2,1)}
  .bar-num{font-family:var(--serif);font-style:italic;font-size:30px;color:#fff;min-width:64px;text-align:right}
  .bar-num small{font-size:16px;color:var(--t3)}
  .meta{font-family:var(--mono);font-size:11px;letter-spacing:.1em;text-transform:uppercase;color:var(--t3);margin-bottom:30px}
  .lessons{display:flex;flex-direction:column;gap:12px}
  .lesson{display:grid;grid-template-columns:46px 1fr auto;gap:18px;align-items:center;background:var(--s1);border:1px solid var(--bsub);border-radius:16px;padding:18px 22px;transition:border-color .3s,background .3s}
  .lesson .idx{font-family:var(--serif);font-style:italic;font-size:30px;color:var(--t3);line-height:1}
  .lesson .body .t{font-weight:500;font-size:17px;display:flex;align-items:center;gap:10px}
  .lesson .body .d{color:var(--t2);font-size:13.5px;margin-top:3px}
  .lesson .cmd{font-family:var(--mono);font-size:11px;color:var(--t3);letter-spacing:.04em}
  .lesson .right{text-align:right;display:flex;flex-direction:column;align-items:flex-end;gap:6px}
  .lesson .time{font-family:var(--mono);font-size:10px;letter-spacing:.12em;text-transform:uppercase;color:var(--t3)}
  .pill{font-family:var(--mono);font-size:10px;letter-spacing:.1em;text-transform:uppercase;padding:4px 10px;border-radius:99px;border:1px solid var(--bsub);color:var(--t3)}
  /* states */
  .lesson.done{border-color:rgba(16,185,129,.22)}
  .lesson.done .idx{color:var(--acc)}
  .lesson.done .check{color:var(--acc);font-size:15px}
  .lesson.active{background:var(--s2);border-color:var(--bemp);box-shadow:0 0 40px rgba(30,58,138,.18)}
  .lesson.active .idx{color:#fff}
  .lesson.active .pill{color:var(--acc);border-color:rgba(16,185,129,.35);background:rgba(16,185,129,.08)}
  .dot-live{width:7px;height:7px;border-radius:50%;background:var(--acc);display:inline-block;animation:pulse 1.6s infinite}
  .ministeps{display:flex;gap:5px;margin-top:2px;justify-content:flex-end}
  .ministeps i{width:18px;height:4px;border-radius:99px;background:var(--bsub);display:block}
  .ministeps i.on{background:var(--acc)}
  .foot{margin-top:40px;font-family:var(--mono);font-size:11px;letter-spacing:.1em;text-transform:uppercase;color:var(--t3);display:flex;justify-content:space-between;flex-wrap:wrap;gap:10px}
  .complete-banner{display:none;margin-top:26px;border:1px solid rgba(16,185,129,.3);background:linear-gradient(180deg,rgba(16,185,129,.08),transparent);border-radius:16px;padding:24px;text-align:center}
  .complete-banner.show{display:block}
  .complete-banner .big{font-family:var(--serif);font-style:italic;font-size:30px;color:#fff}
</style>
</head>
<body>
  <div class="glow" style="width:520px;height:520px;background:var(--blue);opacity:.22;top:-160px;right:-120px"></div>
  <div class="glow" style="width:420px;height:420px;background:var(--purple);opacity:.18;bottom:-160px;left:-140px"></div>

  <div class="wrap">
    <div class="eyebrow">Brand Building Course · Lio The AI Operator</div>
    <h1>Zero to a <em>brand.</em></h1>
    <p class="sub">Read the lesson in Claude Code, run it live, watch it land here. Research → Brand → Hero → Website → Live — all in Claude Code.</p>

    <div class="bar-wrap">
      <div class="bar"><div class="fill" id="fill"></div></div>
      <div class="bar-num"><span id="doneCount">0</span><small>/10</small></div>
    </div>
    <div class="meta" id="status">Waiting for your first lesson… run <span style="color:var(--t2)">/brand:00-intro</span></div>

    <div class="lessons" id="lessons"></div>

    <div class="complete-banner" id="banner"><div class="big">Course complete. Go build. 🎉</div></div>

    <div class="foot">
      <span>localhost:8766</span>
      <span id="updated">—</span>
    </div>
  </div>

<script>
const LESSONS = [
  {id:"00", title:"Intro",          d:"Welcome + what you'll build + setup",   cmd:"/brand:00-intro",        time:"4 min"},
  {id:"01", title:"Deep Research",  d:"Multi-source research → 6 foundation docs", cmd:"/brand:01-deep-research", time:"30 min"},
  {id:"02", title:"Brand Guide",    d:"Brand Story + Brand Book → PDF",        cmd:"/brand:02-brand-guide",  time:"25 min"},
  {id:"03", title:"Design.md",      d:"Your brand as a reusable design fundament", cmd:"/brand:03-design-md",    time:"10 min"},
  {id:"04", title:"Hero Video",     d:"ChatGPT image tool → Seedance",         cmd:"/brand:04-hero-video",   time:"12 min"},
  {id:"05", title:"Website",        d:"Built from scratch in Claude Code",     cmd:"/brand:05-website",      time:"40 min"},
  {id:"06", title:"AI Agents",      d:"Voice-trained agents on your workflows", cmd:"/brand:06-agents",       time:"45 min"},
  {id:"07", title:"Custom Dashboard", d:"Mission Control — one owned view",     cmd:"/brand:07-dashboard",    time:"35 min"},
  {id:"08", title:"Hermes",         d:"Operations layer, live 24/7",           cmd:"/brand:08-hermes",       time:"40 min"},
  {id:"09", title:"Launch",         d:"Ship it + what you can build",          cmd:"/brand:09-launch",       time:"15 min"},
];

function render(p){
  const done = new Set(p.completed_lessons || []);
  const cur = p.current_lesson;
  const el = document.getElementById('lessons');
  el.innerHTML = LESSONS.map(L => {
    const isDone = done.has(L.id);
    const isActive = cur === L.id && !isDone;
    let cls = "lesson" + (isDone ? " done" : isActive ? " active" : "");
    let right = `<div class="time">${L.time}</div>`;
    if(isDone) right += `<span class="pill"><span class="check">✓</span> Done</span>`;
    else if(isActive){
      const tot = p.total_steps || 0, st = p.current_step || 0;
      let mini = "";
      for(let i=1;i<=tot;i++) mini += `<i class="${i<=st?'on':''}"></i>`;
      right += `<span class="pill"><span class="dot-live"></span> Step ${st}/${tot}</span><div class="ministeps">${mini}</div>`;
    } else right += `<span class="pill">Locked</span>`;
    const titleExtra = isActive ? ' <span style="color:var(--acc);font-family:var(--mono);font-size:11px;letter-spacing:.1em">LIVE</span>' : '';
    return `<div class="${cls}">
      <div class="idx">${L.id}</div>
      <div class="body"><div class="t">${L.title}${titleExtra}</div><div class="d">${L.d}</div><div class="cmd">${L.cmd}</div></div>
      <div class="right">${right}</div>
    </div>`;
  }).join('');

  const n = done.size;
  document.getElementById('doneCount').textContent = n;
  document.getElementById('fill').style.width = (n/LESSONS.length*100) + '%';
  const banner = document.getElementById('banner');
  const status = document.getElementById('status');
  if(n >= LESSONS.length){ banner.classList.add('show'); status.textContent = "All 10 lessons complete."; }
  else if(cur){ const L = LESSONS.find(x=>x.id===cur); status.innerHTML = `In progress: <span style="color:var(--t1)">${L?L.title:cur}</span> · step ${p.current_step||0}/${p.total_steps||0}`; }
  if(p.last_updated){ try{ document.getElementById('updated').textContent = 'updated ' + new Date(p.last_updated).toLocaleTimeString(); }catch(e){} }
}

async function poll(){
  try{
    const r = await fetch('progress.json?t=' + Date.now(), {cache:'no-store'});
    if(r.ok){ render(await r.json()); }
  }catch(e){ /* server not up yet */ }
}
render({completed_lessons:[],current_lesson:null,current_step:0,total_steps:0});
poll();
setInterval(poll, 2000);
</script>
</body>
</html>
