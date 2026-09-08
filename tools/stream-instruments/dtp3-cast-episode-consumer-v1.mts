// PROVES: Three cast candidates pass actual episode admission with rebuilt debug data.
// PAID-FAILURE: A first-character render cannot prove cross-cast consumer wiring.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import { readFile, writeFile, mkdir } from 'node:fs/promises';
import { pathToFileURL } from 'node:url';
import path from 'node:path';
const [code, media, output] = process.argv.slice(2);
if (!code || !media || !output) throw new Error('CODE MEDIA FRESH_OUTPUT required');
const { CompiledEpisodeSchema } = await import(pathToFileURL(path.join(code,'packages/episode-ir/src/index.ts')).href);
const { buildDebugSummary } = await import(pathToFileURL(path.join(code,'packages/episode-compiler/src/stages/06-debug-summary.ts')).href);
const template = JSON.parse(await readFile(path.join(code,'.llm/rigging/direct-speech-props-v1.json'),'utf8'));
await mkdir(output);
for (const id of ['mator','profrod','quackster']) {
 const d = structuredClone(template);
 const candidate = JSON.parse(await readFile(path.join(media,'cast-speech-demo-v1',id,'moment.json'),'utf8'));
 const moment = {...d.episode.moments[0],...candidate.timing, id:`${id}-bound-speech`, index:0,act:`${id}-speech`,articulated:candidate.input};
 moment.audio.register = id === 'profrod' ? 'explainer' : id === 'mator' ? 'confused' : 'default';
 d.episode.moments = [moment];
 d.episode.meta.totalDurationMs = moment.durationMs;
 d.episode.meta.characters = [id];
 d.episode.warnings = [];
 d.episode.audioTimeline = [{...d.episode.audioTimeline[0],...moment.audio,kind:'voice',type:'speech',momentId:moment.id,startMs:0,endMs:moment.endMs,durationMs:moment.durationMs}];
 d.episode.debug = buildDebugSummary(d.episode);
 CompiledEpisodeSchema.parse(d.episode);
 await writeFile(path.join(output,`${id}.props.json`),JSON.stringify(d,null,2)+'\n',{flag:'wx'});
}
await writeFile(path.join(output,'root.tsx'),`import React from 'react';
import {Composition,registerRoot} from 'remotion';
import {EpisodeComposition} from '${code}/packages/comic-episodes/src/EpisodeComposition';
registerRoot(() => <Composition id="CastSpeech" component={EpisodeComposition} width={1024} height={1024} fps={12} durationInFrames={300} defaultProps={{episodeIRPath:'unused'}} />);
`,{flag:'wx'});
console.log(JSON.stringify({output,characters:3,admission:'PASS',qualification:'UNKNOWN',metadataPath:'explicit controlled composition; no calculateMetadata'}));
