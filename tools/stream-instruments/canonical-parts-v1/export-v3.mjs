// PROVES: The browser, full-resolution clips and comparison consume the same authored kit.
// PAID-FAILURE: A benchmark page was mistaken for a finished character review in SOW73.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import { readFile, writeFile, mkdir, copyFile, cp } from "node:fs/promises";
import { createRequire } from "node:module";
import { createHash } from "node:crypto";
import { spawn } from "node:child_process";
import { once } from "node:events";
import { sceneSVG } from "./player-v12.mjs";
const [code, build, out] = process.argv.slice(2);
if (!code || !build || !out)
  throw Error("Usage: export-v1.mjs PRODUCT BUILD NEW_OUTPUT");
const sharp = createRequire(code + "/package.json")("sharp");
const kit = JSON.parse(await readFile(build + "/kit.json"));
const player = await readFile(
  new URL("./player-v12.mjs", import.meta.url),
  "utf8",
);
await mkdir(out);
await cp(build + "/parts", out + "/parts", {
  recursive: true,
  errorOnExist: true,
});
for (const file of ["kit.json", "reference.png"])
  await copyFile(build + "/" + file, out + "/" + file);
await writeFile(out + "/player.mjs", player, { flag: "wx" });
const plainKit = JSON.stringify(kit).replaceAll("<", "\\u003c");
const partLinks = kit.parts
  .map(
    (p) =>
      `<figure><img src="parts/${p.id}.png" alt="${p.id}" loading="lazy"><figcaption>${p.id}<br><a download href="parts/${p.id}.png">PNG</a> · <a download href="parts/${p.id}.svg">SVG</a></figcaption></figure>`,
  )
  .join("");
const html = `<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>ProfRod — canonical paper movement</title><style>
*{box-sizing:border-box}body{margin:0;background:#ede7dc;color:#292824;font:16px/1.5 system-ui,sans-serif}main{max-width:1500px;margin:auto;padding:28px}h1{font-size:clamp(26px,3vw,40px);margin:4px 0 6px;line-height:1.15}p{margin:0 0 18px}.tag{font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:#6b6251}.gallery{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:16px}.card{background:#f4f0e7;border:1px solid #d4ccbc;border-radius:16px;overflow:hidden}.card h2{font-size:17px;padding:15px 18px 0;margin:0}.stage{aspect-ratio:1;line-height:0}.stage svg,.stage img{width:100%;height:100%;display:block}.caption{font-size:13px;color:#655d50;padding:0 18px 15px;margin:0}.controls{display:flex;align-items:center;gap:14px;padding:18px 0}button{border:0;background:#292824;color:#fff;border-radius:8px;padding:10px 18px;font:inherit;cursor:pointer}input[type=range]{flex:1;min-width:40px;accent-color:#8c372d}output{font-variant-numeric:tabular-nums;min-width:75px}a{color:#7b3027;text-underline-offset:3px}.downloads{display:flex;gap:12px;flex-wrap:wrap;margin:8px 0 24px}.downloads a{border:1px solid #c7bba7;padding:8px 12px;border-radius:8px;background:#f8f5ee}details{border-top:1px solid #c9beaa;padding:18px 0}summary{cursor:pointer}.parts{display:grid;grid-template-columns:repeat(5,1fr);gap:16px}.parts figure{margin:0;text-align:center;background:#f4f0e7;padding:12px;border-radius:10px}.parts img{width:100%;height:160px;object-fit:contain}.parts figcaption{font-size:13px}.note{font-size:13px;color:#645c50;margin-top:16px}@media(max-width:700px){main{padding:18px}.gallery{display:flex;gap:12px;overflow-x:auto;scroll-snap-type:x mandatory;padding-bottom:8px}.card{flex:0 0 88%;scroll-snap-align:start}.card h2{font-size:14px;padding:10px 8px 0}.caption{padding:0 8px 10px;font-size:11px}.parts{grid-template-columns:repeat(3,1fr)}.parts img{height:110px}}
</style><main><div class="tag">Candidate · 10 September 2026</div><h1>ProfRod, from the original artwork</h1><p>The original character and two movement styles, side by side.</p><div class="gallery"><article class="card"><h2>Canonical</h2><div class="stage"><img src="${kit.source.data}" alt="Original approved ProfRod artwork"></div><p class="caption">Original proportions and artwork.</p></article><article class="card"><h2>Paper cutout</h2><div class="stage" id="cutout"></div><p class="caption">Held poses and stepped transitions.</p></article><article class="card"><h2>Natural timing</h2><div class="stage" id="natural"></div><p class="caption">Smooth motion with the same pieces.</p></article></div><div class="controls"><button id="play" type="button">Pause</button><input id="time" aria-label="Animation time" type="range" min="0" max="8" step="0.0416666667" value="0"><output id="clock">0.00 / 8s</output></div><div class="downloads"><a href="profrod-comparison-8s.mp4" download>Download comparison</a><a href="profrod-cutout-8s.mp4" download>Download cutout video</a><a href="profrod-natural-8s.mp4" download>Download natural video</a><a href="reference.png" download>Download canonical image</a></div><details><summary>Character pieces</summary><p class="note">Nine movable pieces with completed joint surfaces and individual paper backings.</p><div class="parts">${partLinks}</div><p class="note"><a download href="kit.json">Editable character kit</a> · <a download href="player.mjs">Animation player</a></p></details><p class="note">New candidate; visual approval remains pending. The face, lettering and clothing use the canonical artwork. Hidden surfaces and the paper backing are authored additions.</p></main><script>
${player.replaceAll("export ", "")}
const kit=${plainKit};
const views={};let playing=true, time=0, origin=performance.now();
for(const style of ['cutout','natural']){const root=document.getElementById(style);root.innerHTML=sceneSVG(kit,0,style,{blink:true});views[style]={root,parts:Object.fromEntries([...root.querySelectorAll('[data-part]')].map(n=>[n.dataset.part,n])),backings:Object.fromEntries([...root.querySelectorAll('[data-backing]')].map(n=>[n.dataset.backing,n])),blink:root.querySelector('[data-expression="blink"]')};}
function render(t){time=Math.max(0,Math.min(8,t));for(const style of ['cutout','natural']){const state=resolve(kit,time,style),view=views[style];for(const n of state.nodes){const m='matrix('+n.matrix.join(' ')+')';view.parts[n.part.id].setAttribute('transform',m);view.backings[n.part.id].setAttribute('transform',m);}view.blink.style.display=state.pose.blink?'':'none';}document.getElementById('time').value=time;document.getElementById('clock').textContent=time.toFixed(2)+' / 8s';}
function setPlaying(value){playing=value;origin=performance.now()-time*1000;document.getElementById('play').textContent=value?'Pause':'Play';}
document.getElementById('play').onclick=()=>setPlaying(!playing);document.getElementById('time').oninput=e=>{setPlaying(false);render(Number(e.target.value));};
window.__review={kit,views,setTime:t=>{setPlaying(false);render(t);},setPlaying,getTime:()=>time};render(0);function tick(now){if(playing)render(((now-origin)/1000)%8);requestAnimationFrame(tick);}requestAnimationFrame(tick);
</script></html>`;
await writeFile(out + "/index.html", html, { flag: "wx" });
const fps = 24,
  frames = 8 * fps;
function encoder(name, w, h) {
  const p = spawn(
    "/opt/homebrew/bin/ffmpeg",
    [
      "-hide_banner",
      "-loglevel",
      "error",
      "-n",
      "-f",
      "rawvideo",
      "-pixel_format",
      "rgba",
      "-video_size",
      `${w}x${h}`,
      "-framerate",
      String(fps),
      "-i",
      "pipe:0",
      "-an",
      "-c:v",
      "libx264",
      "-preset",
      "medium",
      "-crf",
      "18",
      "-pix_fmt",
      "yuv420p",
      "-movflags",
      "+faststart",
      out + "/" + name,
    ],
    { stdio: ["pipe", "ignore", "pipe"] },
  );
  let errors = "";
  p.stderr.on("data", (d) => (errors += d));
  p.on("error", () => {});
  const done = new Promise((res, rej) => {
    p.once("error", rej);
    p.once("close", (n) =>
      n === 0 ? res() : rej(Error(`${name} ffmpeg exit ${n}: ${errors}`)),
    );
  });
  done.catch(() => {});
  return { p, done };
}
const cutout = encoder("profrod-cutout-8s.mp4", 1024, 1024),
  natural = encoder("profrod-natural-8s.mp4", 1024, 1024),
  comparison = encoder("profrod-comparison-8s.mp4", 1536, 576);
const original = await sharp(await readFile(build + "/reference.png"))
  .flatten({ background: "#f4f0e7" })
  .resize(512, 512)
  .png()
  .toBuffer();
const title = await sharp(
  Buffer.from(
    '<svg xmlns="http://www.w3.org/2000/svg" width="1536" height="576"><rect width="1536" height="576" fill="#f4f0e7"/><g font-family="sans-serif" font-size="22" fill="#292824"><text x="24" y="36">Canonical</text><text x="536" y="36">Paper cutout</text><text x="1048" y="36">Natural timing</text></g></svg>',
  ),
)
  .png()
  .toBuffer();
async function send(e, buffer) {
  if (!e.p.stdin.write(buffer)) await once(e.p.stdin, "drain");
}
try {
  for (let f = 0; f < frames; f++) {
    const t = f / fps;
    const [c, n] = await Promise.all(
      ["cutout", "natural"].map((style) =>
        sharp(Buffer.from(sceneSVG(kit, t, style)))
          .ensureAlpha()
          .raw()
          .toBuffer(),
      ),
    );
    const [smallC, smallN] = await Promise.all(
      [c, n].map((buffer) =>
        sharp(buffer, { raw: { width: 1024, height: 1024, channels: 4 } })
          .resize(512, 512)
          .png()
          .toBuffer(),
      ),
    );
    const triple = await sharp(title)
      .composite([
        { input: original, left: 0, top: 56 },
        { input: smallC, left: 512, top: 56 },
        { input: smallN, left: 1024, top: 56 },
      ])
      .ensureAlpha()
      .raw()
      .toBuffer();
    await Promise.all([
      send(cutout, c),
      send(natural, n),
      send(comparison, triple),
    ]);
    if (f % 48 === 0) console.log(`Encoded frame ${f}/${frames}`);
  }
  for (const e of [cutout, natural, comparison]) e.p.stdin.end();
  await Promise.all([cutout.done, natural.done, comparison.done]);
} catch (error) {
  for (const e of [cutout, natural, comparison]) e.p.kill("SIGTERM");
  throw error;
}
for (const [name, t, style] of [
  ["neutral", 0, "cutout"],
  ["explain", 1.5, "cutout"],
  ["gesture", 3, "cutout"],
  ["blink", 2, "cutout"],
  ["step", 6, "cutout"],
])
  await sharp(Buffer.from(sceneSVG(kit, t, style)))
    .png()
    .toFile(out + "/" + name + ".png");
const manifest = {
  schema: "canonical-paper-delivery/1",
  created: new Date().toISOString(),
  character: "ProfRod",
  status: "CANDIDATE_VISUAL_APPROVAL_PENDING",
  sourceSha256: kit.source.sha256,
  parts: kit.parts.length,
  player: "player-v12.mjs",
  durationSeconds: 8,
  fps,
  files: {},
};
for (const name of [
  "index.html",
  "kit.json",
  "player.mjs",
  "reference.png",
  "profrod-cutout-8s.mp4",
  "profrod-natural-8s.mp4",
  "profrod-comparison-8s.mp4",
]) {
  const data = await readFile(out + "/" + name);
  manifest.files[name] = {
    bytes: data.length,
    sha256: createHash("sha256").update(data).digest("hex"),
  };
}
await writeFile(
  out + "/manifest.json",
  JSON.stringify(manifest, null, 2) + "\n",
  { flag: "wx" },
);
console.log(JSON.stringify({ out, manifest }));
