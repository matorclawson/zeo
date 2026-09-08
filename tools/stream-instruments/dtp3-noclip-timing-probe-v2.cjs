// PROVES: Selected original noclip methods have the reported history dependence on synthetic inputs, without a GPU or game assets.
// PAID-FAILURE: DTP3 SOW23 source recon found exact-frame mutation and integer-frame caching unsuitable for arbitrary-time production resolution.
// proven-at: magcius/noclip.website@6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const crypto = require('node:crypto');
const assert = require('node:assert/strict');
const [root, compiler] = process.argv.slice(2);
assert(root && compiler, 'Usage: node probe.cjs NOCLIP_ROOT EXISTING_TYPESCRIPT_MODULE');
const ts = require(path.resolve(compiler));
const hashes = {};
function read(relative) {
  const bytes = fs.readFileSync(path.join(root, relative));
  hashes[relative] = crypto.createHash('sha256').update(bytes).digest('hex');
  return ts.createSourceFile(relative, bytes.toString('utf8'), ts.ScriptTarget.Latest, true);
}
function member(source, className, name) {
  const classes = source.statements.filter(n => ts.isClassDeclaration(n) && n.name.text === className);
  assert.equal(classes.length, 1);
  const matches = classes[0].members.filter(n => n.name?.getText(source) === name);
  assert.equal(matches.length, 1);
  return matches[0].getText(source);
}
function compile(source, bindings = {}) {
  const context = vm.createContext(bindings);
  vm.runInContext(ts.transpileModule(source, {compilerOptions: {target: ts.ScriptTarget.ES2022}}).outputText, context);
  return context.Probe;
}
const origami = read('src/PaperMarioTheOrigamiKing/render.ts');
const constants = origami.statements.filter(ts.isVariableStatement).flatMap(n => [...n.declarationList.declarations]);
const frameTime = constants.filter(n => n.name.getText(origami) === 'FRAME_TIME');
assert.equal(frameTime.length, 1);
const frameTimeValue = Number(frameTime[0].initializer.getText(origami));
assert.equal(frameTimeValue, 0.03);
const Origami = compile(`class Probe {${member(origami, 'OrigamiModelRenderer', 'runBVS')}\n${member(origami, 'OrigamiModelRenderer', 'runSKA')}}; globalThis.Probe = Probe;`, {FRAME_TIME: frameTimeValue});
function runVisibility(deltas) {
  const x = new Origami();
  x.currentBVSFrame = 0;
  x.modelData = {boneVisibilityAnimation: {frameCount: 10}, boneVisibilityFrames: new Map([[1, new Map([[0, true]])]])};
  x.shapeRenderers = [{shapeData: {shape: {boneIndex: 0}, visible: false}}];
  for (const deltaTime of deltas) x.runBVS({deltaTime});
  return {time: x.currentBVSFrame, visible: x.shapeRenderers[0].shapeData.visible};
}
const directVisibility = runVisibility([80]);
const visitedVisibility = runVisibility([40, 40]);
assert.equal(directVisibility.time, visitedVisibility.time);
assert.equal(directVisibility.visible, false);
assert.equal(visitedVisibility.visible, true);
function runSkeleton(deltas) {
  const x = new Origami();
  x.currentSKAFrame = 0;
  x.lastComputedSKAFrame = -1;
  x.modelData = {skeletonAnimation: {frameCount: 10}, computeSmoothRigidMatrices() {}};
  const sampled = [];
  x.computeBonesSRT = t => sampled.push(t);
  for (const deltaTime of deltas) x.runSKA({deltaTime});
  return {time: x.currentSKAFrame, sampled};
}
const directSkeleton = runSkeleton([50]);
const visitedSkeleton = runSkeleton([40, 10]);
assert.equal(directSkeleton.time, visitedSkeleton.time);
assert.deepEqual(directSkeleton.sampled, [1.5]);
assert.deepEqual(visitedSkeleton.sampled, [1.2]);

const ttyd = read('src/PaperMarioTTYD/AnimGroup.ts');
assert.equal(hashes['src/PaperMarioTTYD/AnimGroup.ts'], 'b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1');
const find = ttyd.statements.filter(n => ts.isFunctionDeclaration(n) && n.name.text === 'findKeyframe');
assert.equal(find.length, 1);
const TTYD = compile(`${find[0].getText(ttyd)}\nclass Probe {${['animReset', 'animUpdFrame', 'animUpd'].map(name => member(ttyd, 'AnimGroupInstance', name)).join('\n')}}; globalThis.Probe = Probe;`);
function blank(time) {return {time, vtxPosUpd: [], vtxNrmUpd: [], texMtxUpd: [], visUpd: [], nodeUpd: []};}
function runTTYD(times, changeTime = 1, endTime = 3) {
  const x = new TTYD();
  x.animVtxPos = null;
  x.animVtxNrm = null;
  x.animGroupData = {animGroup: {texMtxs: [{textureIdxAdd: 0, transS: 0, transT: 0}], vis: false, node: new Float32Array([0])}};
  x.animTexMtx = [{copy(o) {Object.assign(this, o);}}];
  x.animVis = {value: false, copy(value) {this.value = value;}, setBit(index, value) {assert.equal(index, 0); this.value = value;}};
  x.animNode = new Float32Array(1);
  const changed = blank(changeTime);
  changed.visUpd.push({indexDelta: 0, value: true});
  changed.texMtxUpd.push({indexDelta: 0, textureIdxDelta: 1, transSDelta: 0, transTDelta: 0});
  const anim = {loop: false, timeStart: 0, timeEnd: endTime, keyframes: [blank(0), changed, blank(endTime)]};
  for (const time of times) x.animUpd(anim, time);
  return {time: times.at(-1), visible: x.animVis.value, textureIndex: x.animTexMtx[0].textureIdxAdd};
}
const ttydDirect = runTTYD([2]);
const ttydVisited = runTTYD([0, 0.5, 1, 2]);
const ttydReverse = runTTYD([2, 0.5, 2]);
assert.deepEqual(ttydDirect, {time: 2, visible: true, textureIndex: 1});
assert.deepEqual(ttydDirect, ttydVisited);
assert.deepEqual(ttydDirect, ttydReverse);
assert.deepEqual(runTTYD([2, 0.5]), {time: 0.5, visible: false, textureIndex: 0});
const ttydEndpoint = runTTYD([0.999], 0.995, 1);
assert.deepEqual(ttydEndpoint, {time: 0.999, visible: false, textureIndex: 0});
console.log(JSON.stringify({
  method: 'AST-extracted original methods transpiled with installed TypeScript; synthetic model/keyframe state; no constructor, GPU or game assets',
  compilerVersion: ts.version,
  hashes,
  origamiVisibility: {direct: directVisibility, visited: visitedVisibility, sameTargetDifferentState: true},
  origamiSkeletonSampling: {direct: directSkeleton, visited: visitedSkeleton, sameTargetDifferentSample: true},
  ttydDiscreteReplay: {direct: ttydDirect, visited: ttydVisited, reverse: ttydReverse, rewind: runTTYD([2, 0.5]), testedHistoryIndependent: true},
  ttydFixedEpsilonEndpoint: {requested: 0.999, changedAt: 0.995, end: 1, observed: ttydEndpoint, lateKeySkipped: true},
  limitations: ['Method-level behavior only, not rendered gameplay', 'Synthetic keys do not establish prevalence in retail assets', 'Selected TTYD discrete replay cases do not certify every channel, loop or endpoint'],
}, null, 2));
