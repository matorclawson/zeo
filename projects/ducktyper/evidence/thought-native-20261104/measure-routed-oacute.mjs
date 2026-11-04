import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { createRequire } from "node:module";
import { renderPublicDir } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/render-cli/src/paths.mjs";
const repo="/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair";const require=createRequire(repo+"/package.json"),opentype=require("opentype.js");
const metrics=JSON.parse(fs.readFileSync(repo+"/content/fonts/metrics/routed-gothic.json","utf8"));const file=path.join(renderPublicDir(repo),"fonts",metrics.sourceFile);const bytes=fs.readFileSync(file);const sha=crypto.createHash("sha256").update(bytes).digest("hex");if(sha!==metrics.sha256)throw new Error("registered font digest mismatch");const font=opentype.parse(bytes.buffer.slice(bytes.byteOffset,bytes.byteOffset+bytes.byteLength));const glyph=font.charToGlyph("ó");if(!glyph.index)throw new Error("actual font glyph missing");const k=1000/font.unitsPerEm,b=glyph.getBoundingBox();const round=x=>Math.round(x*k*1000)/1000;
console.log(JSON.stringify({stage:"REGISTERED_FONT_GLYPH_MEASUREMENT_ONLY",char:"ó",fontFile:file,fontSha256:sha,glyphIndex:glyph.index,advance:round(glyph.advanceWidth),ink:{top:round(b.y2),bottom:round(b.y1)},existingAdvance:metrics.advances["ó"]??null,existingInk:metrics.inkBounds["ó"]??null,fontBytesChanged:false,metricsWritten:false}));
