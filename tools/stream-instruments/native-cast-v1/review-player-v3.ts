// PROVES: Interactive poses and equipment use the product resolver, including native SVG print and material.
// PAID-FAILURE: A prerendered whole-sheet movie concealed missing limb resolution.
// proven-at: pending native cast browser parity gate
import { createNativeCharacterPlayer } from 'PRODUCT/packages/rigging/src/native-character.ts';
import { createNativeVectorPlayback } from 'PRODUCT/packages/rigging/src/native-vector.ts';
async function start() {
const kits = window.CAST_KITS, players = {}, stage = document.querySelector('#stage');
const state = { character: 'quackster', action: 'gesture-demo', timing: 'smooth', equipment: true, time: 0, playing: false };
let initialized = '', origin = 0;
for (const [id, kit] of Object.entries(kits)) players[id] = await createNativeCharacterPlayer(kit);
function selection(all = false) { return { view: 'canonical', action: state.action, timing: state.timing, equipment: state.character === 'quackster' && (all || state.equipment) ? ['staff'] : [] }; }
function duration() { return kits[state.character].views[0].actions.find(a => a.id === state.action).duration; }
async function refresh() {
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
}
window.nativeCastReview = { state, refresh, async set(patch) { Object.assign(state, patch); origin = performance.now() - state.time * 1000; await refresh(); }, async exact() { const scene = players[state.character].compile(selection(), 24, 1); scene.frames = [players[state.character].sample({...selection(),time:state.time}).tree]; return (await createNativeVectorPlayback(scene)).sample(0).svg; } };
for (const id of ['character', 'action', 'timing']) document.querySelector('#' + id).addEventListener('change', async e => { state[id] = e.target.value; state.time = 0; origin = performance.now(); await refresh(); });
document.querySelector('#staff').addEventListener('change', async e => { state.equipment = e.target.checked; await refresh(); });
document.querySelector('#time').addEventListener('input', async e => { state.playing = false; state.time = Number(e.target.value); await refresh(); });
document.querySelector('#play').addEventListener('click', async () => { state.playing = !state.playing; origin = performance.now() - state.time * 1000; await refresh(); });
await refresh();window.nativeCastReview.ready = true;
async function tick(now) { if (state.playing) { const time = Math.floor(((now - origin) / 1000 % duration()) * 24) / 24; if (time !== state.time) { state.time = time; await refresh(); } } requestAnimationFrame(tick); } requestAnimationFrame(tick);

}
start().catch(error => { document.querySelector("#stage").textContent = "Preview failed: " + error.message; throw error; });
