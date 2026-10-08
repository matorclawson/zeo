import { it } from "vitest";
import { readFileSync } from "node:fs";
import { trySolveComicChatPanel } from "./compositions/helpers/comicChatBridge";
import { slideShowsCtaLockup } from "./compositions/helpers/chromeOccupancy";
import { baseFontPx } from "./compositions/helpers/fontSize";
import { panelH, panelW, SLIDE_CHROME_BOTTOM_PX, SLIDE_CHROME_TOP_PX } from "./compositions/helpers/panelGeometry";
const MEASURED: Record<string, number> = { "profrod/act-teaching": 500, "mator/default": 460, "profrod/default": 500, "profrod/act-presenting": 505, "quackster/default": 450, "mator/studying": 400 };
it("bind", { timeout: 120000 }, () => {
  for (const f of process.env.RUNS!.split(",")) {
    const req = JSON.parse(readFileSync(`${f}/carousel.inputs.json`, "utf8")).find((r: any) => r.kind === "comic-slide");
    const { protocol, width, height } = req.props;
    const anchors = Object.fromEntries(Object.entries(protocol.anchorsByKey).map(([k, a]: any) => [k, MEASURED[k] !== undefined ? { ...a, shoulder: { y: MEASURED[k] } } : a]));
    const contentH = height - SLIDE_CHROME_TOP_PX - SLIDE_CHROME_BOTTOM_PX;
    protocol.slides.forEach((slide: any, si: number) => slide.panels.forEach((panel: any, pi: number) => {
      if (!panel.dialogue.some((d: any) => d.type !== "caption" && d.type !== "narrator")) return;
      const w = panelW(slide.layout, pi, width), h = panelH(slide.layout, pi, contentH);
      const font = Math.round(baseFontPx(width, slide.layout) * (slide.layout === "single" ? 1.05 : 0.9));
      let diag: any[] | null = null;
      const r = trySolveComicChatPanel(panel, w, h, font, anchors as any, { ctaLockupBand: slideShowsCtaLockup(protocol, si), onCameraRefused: (d) => (diag = d) });
      const legal = (diag ?? []).filter((d: any) => d.sides && d.faceFloor && d.deficitPx !== null).sort((p: any, q: any) => p.deficitPx - q.deficitPx);
      console.log("BIND", f.split("/").pop()!.slice(0, 3), `S${si} P${pi + 1}`, r.ok ? `framed s=${r.camera.s.toFixed(2)} ${r.camera.shot}/${r.camera.bound}` : `refused ${r.reason}`, legal[0] ? JSON.stringify({ s: +legal[0].s.toFixed(2), deficitPx: Math.round(legal[0].deficitPx), upper: legal[0].upper }) : "");
    }));
  }
});
