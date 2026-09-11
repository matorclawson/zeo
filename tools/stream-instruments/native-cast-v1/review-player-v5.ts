// PROVES: Interactive poses and equipment use the product resolver, including native SVG print and material.
// PAID-FAILURE: A prerendered whole-sheet movie concealed missing limb resolution.
// proven-at: pending native cast browser parity gate
import { createNativeCharacterPlayer } from 'PRODUCT/packages/rigging/src/native-character.ts';
import { createNativeVectorPlayback } from 'PRODUCT/packages/rigging/src/native-vector.ts';
async function start() {
const kits = window.CAST_KITS, players = {}, stage = document.querySelector('#stage');
const state = { character: 'quackster', action: 'gesture-demo', timing: 'smooth', equipment: true, time: 0, playing: false };
let initialized = '', origin = 0, busy = false, queue = Promise.resolve();
for (const [id, kit] of Object.entries(kits)) players[id] = await createNativeCharacterPlayer(kit);
function selection(all = false) { return { view: 'canonical', action: state.action, timing: state.timing, equipment: state.character === 'quackster' && (all || state.equipment) ? ['staff'] : [] }; }
function duration() { return kits[state.character].views[0].actions.find(a => a.id === state.action).duration; }
async function refresh() {
 busy = true; try {
 const player = players[state.character];
 const identity = state.character + '/' + state.equipment;
 if (initialized !== identity) {
  const scene = player.compile(selection(), 24, 1), playback = await createNativeVectorPlayback(scene);
  stage.innerHTML = playback.sample(0).svg; initialized = identity;
 }
 const sampled = player.sample({ ...selection(), time: state.time });
 const present = new Set(sampled.parts.map(p => p.id));
 for (const el of stage.querySelectorAll('[data-part]')) el.style.opacity = present.has(el.getAttribute('data-part')) ? '' : '0';
 for (const part of sampled.parts) {
  const el = stage.querySelector('[data-part="' + part.id + '"]');
  if (!el) throw Error('Missing painted part ' + part.id);
  el.setAttribute('transform', 'matrix(' + part.frame.join(' ') + ')');
  el.querySelector('use').setAttribute('href', part.tree.children[0].attrs.href);
 }
 document.querySelector('#time').max = String(duration());
 document.querySelector('#time').value = String(state.time);
 document.querySelector('#stamp').textContent = state.time.toFixed(2) + ' s';
 document.querySelector('#staff-label').hidden = state.character !== 'quackster';
 document.querySelector('#play').textContent = state.playing ? 'Pause' : 'Play';
 document.querySelector('#character').value = state.character;
 document.querySelector('#action').value = state.action;
 document.querySelector('#timing').value = state.timing;
 document.querySelector('#staff').checked = state.equipment;
 document.querySelector('#title').textContent = state.character === 'quackster' ? 'Quackster' : 'Mator';
 document.querySelector('#reference').src = state.character + '-source.png';
 } finally { busy = false; }
}
function update(patch) { queue = queue.then(async () => { const playing = patch.playing ?? state.playing; state.playing = false; Object.assign(state, patch, {playing:false}); await refresh(); state.playing = playing; origin = performance.now() - state.time * 1000; document.querySelector('#play').textContent = playing ? 'Pause' : 'Play'; }); return queue; }
window.nativeCastReview = { state, refresh: () => update({}), set: update, async exact() { const scene = players[state.character].compile(selection(), 24, 1); scene.frames = [players[state.character].sample({...selection(),time:state.time}).tree]; return (await createNativeVectorPlayback(scene)).sample(0).svg; } };
for (const id of ['character', 'action', 'timing']) document.querySelector('#' + id).addEventListener('change', async e => { await update({[id]:e.target.value,time:0}); });
document.querySelector('#staff').addEventListener('change', async e => { await update({equipment:e.target.checked}); });
document.querySelector('#time').addEventListener('input', async e => { await update({playing:false,time:Number(e.target.value)}); });
document.querySelector('#play').addEventListener('click', async () => { await update({playing:!state.playing}); });
await refresh();window.nativeCastReview.ready = true;
async function tick(now) { if (!busy && state.playing) { const time = Math.floor((Math.max(0, now - origin) / 1000 % duration()) * 24) / 24; if (time !== state.time) { state.time = time; await refresh(); } } requestAnimationFrame(tick); } requestAnimationFrame(tick);

}
start().catch(error => { document.querySelector("#stage").textContent = "Preview failed: " + error.message; throw error; });
