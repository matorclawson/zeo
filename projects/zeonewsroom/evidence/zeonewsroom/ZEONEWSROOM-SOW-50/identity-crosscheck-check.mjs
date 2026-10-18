import {readFileSync} from 'node:fs';
import {identityFromFiles} from './scripts/cms/render-artifact-v1.mjs';
const c=JSON.parse(readFileSync('../case.json','utf8'));
const files=new Map(Object.entries(c.files).map(([k,v])=>[k,Buffer.from(v,'base64')]));
const js=identityFromFiles(c.manifest,files,c.config);
console.log(js, js===c.py?'EQUAL':'DIFFERENT', c.py);
