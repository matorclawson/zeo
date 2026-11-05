import {readFileSync,writeFileSync} from 'node:fs';
import {createRequire,registerHooks} from 'node:module';
import {pathToFileURL} from 'node:url';
const S=process.env.DIAG_SOURCE,D=process.env.DIAG_DIR;
const require=createRequire(S+'/package.json');
const {transformSync}=require('esbuild');
const target=S+'/packages/comic-slides/src/compositions/helpers/c3Ladder.ts';
const needle='const frame = (cell: Cell) => {\n    const { w, h, font } = geometry(cell);';
const hook=registerHooks({load(url,ctx,next){if(url.split('?')[0]!==pathToFileURL(target).href)return next(url,ctx);
let src=readFileSync(target,'utf8');if(src.split(needle).length!==2)throw Error('TRACE_NEEDLE_MISMATCH');
src=src.replace(needle,needle+` globalThis.__C3_CONTEXT={slideIndex, slideId:input.slides[slideIndex].id, panelIndex:cell.index,layout:cell.layout,frame:{w,h,font},panel:cell.panel}; console.log('C3_FRAME',JSON.stringify(globalThis.__C3_CONTEXT));`);
return {format:'module',source:transformSync(src,{loader:'ts',format:'esm',target:'node24',sourcefile:target}).code,shortCircuit:true};}});
const {loadProtocol}=await import(pathToFileURL(S+'/packages/image/src/cli/commands/loadProtocol.ts'));
const {planProtocolCarousel}=await import(pathToFileURL(S+'/packages/covers/src/protocolCarousel/render.ts'));
const {applyC3LadderForRender}=await import(pathToFileURL(target));
const {frameDeckCharacters}=await import(pathToFileURL(S+'/packages/comic-slides/src/compositions/helpers/figureFraming.ts'));
const {paintedStagedKeyCovers,paintedCharacterIdentityCovers}=await import(pathToFileURL(S+'/packages/comic-slides/src/compositions/helpers/stagedKeyCoverage.ts'));
const {protocol}=await loadProtocol('1003-profrod-document-pipelines');
try{planProtocolCarousel({protocol,format:'instagram-post',brand:'profrod',repairSlides:input=>{writeFileSync(D+'/C3-INPUT.json',JSON.stringify(input,null,2));return applyC3LadderForRender({...input,keyCovers:paintedStagedKeyCovers,identityCovers:paintedCharacterIdentityCovers},{legacyLayout:false});},frameCharacters:frameDeckCharacters});writeFileSync(D+'/RESULT.json',JSON.stringify({outcome:'PLAN_PASS_UNEXPECTED'}));process.exitCode=2;}
catch(e){const result={outcome:'ORIGINAL_REFUSAL' ,error:String(e),stack:e.stack,lastFrame:globalThis.__C3_CONTEXT};writeFileSync(D+'/RESULT.json',JSON.stringify(result,null,2));console.log('DIAGNOSTIC_RESULT',JSON.stringify(result));if(!String(e).includes('Explanatory subject conflicts'))process.exitCode=3;}
hook.deregister();
