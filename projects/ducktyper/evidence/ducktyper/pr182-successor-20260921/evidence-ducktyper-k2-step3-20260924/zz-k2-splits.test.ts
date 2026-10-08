import { it } from "vitest";
import { readFileSync } from "node:fs";
import { parse as parseYaml } from "yaml";
import { ProtocolDataSchema } from "./schemas";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { anchorsKey } from "./compositions/helpers/solverBridge";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW } from "./compositions/helpers/panelGeometry";
const cam = (x: any) => (x.ok ? `s=${x.camera.s.toFixed(2)} ${x.camera.shot}/${x.camera.bound}` : x.reason);
it("splits", () => {
  for (const spec of process.env.SPECS!.split(";")) {
    const [md, si, pi] = spec.split(",");
    const fm = parseYaml(readFileSync(md, "utf8").split(/^---$/m)[1]);
    const slide = (ProtocolDataSchema.shape as any).slides.parse(fm.slides)[+si]; const panel = slide.panels[+pi];
    const a: any = {}; for (const c of panel.characters) a[anchorsKey(c.id, c.variant)] = loadAnchors(c.id, c.variant);
    const font = (layout: string) => Math.round(baseFontPx(1080, layout) * (layout === "single" ? 1.05 : 0.9));
    const run = (p: any, layout: string, i: number) => trySolveComicChatPanel(p, panelW(layout, i, 1080), panelH(layout, i, 992), font(layout), a);
    const edge = panel.dialogue.filter((d: any) => d.type === "caption" || d.type === "narrator");
    const lines = panel.dialogue.filter((d: any) => d.type !== "caption" && d.type !== "narrator");
    const per = (layout: string, i: number) => lines.map((d: any) => cam(run({ ...panel, characters: panel.characters.filter((c: any) => c.id === d.character).map((c: any) => ({ ...c, x: "centre" })), dialogue: [...edge, d] }, layout, i))).join(" | ");
    console.log(`SPLIT ${md.split("/").pop()!.slice(0, 3)} S${si}P${+pi + 1} ${slide.layout}: as authored ${cam(run(panel, slide.layout, +pi))}; per speaker, centred, same cell: ${per(slide.layout, +pi)}; per speaker, own single slide: ${per("single", 0)}; heads ${JSON.stringify(panel.characters.map((c: any) => c.size))}`);
  }
});
