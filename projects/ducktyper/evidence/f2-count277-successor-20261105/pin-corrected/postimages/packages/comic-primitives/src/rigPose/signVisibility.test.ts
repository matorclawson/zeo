// packages/comic-primitives/src/rigPose/signVisibility.test.ts
//
// M1, the mobile-visibility rule (org#730, the operator 2026-10-02: "you have
// to make sure that they are visible on mobile devices"; the council's Advice
// of 2026-10-02 17:50Z): every registered sign and held prop of every
// character, measured as a 360 css px carousel view shows it at the smallest
// framing a committed deck draws a rig figure at (signVisibility.ts; the spec
// and its PROVISIONAL thresholds are content/rigging/mobile-visibility.json).
// The deck census that pins that framing is `dt rig-sign-visibility --check`
// (it plans every committed deck, so it needs the generated content; verify-ci
// runs it). Here: the measure, the spec, the backlog and 🥳.

import { describe, expect, it } from "vitest";
import type { NativeSvgNode } from "@sa/rigging";
import { paintedShapes } from "./geometry";
import {
  castSignVerdicts,
  convexHull,
  cssPerUnitAt,
  hullMinWidth,
  judgeFeature,
  loadMobileVisibilityKnown,
  loadMobileVisibilitySpec,
  measureShapes,
  signFeature,
  SIGN_CATEGORIES,
} from "./signVisibility";
import {
  loadCharacterEmojiRegistry,
  loadEmojiVocabulary,
} from "../expression/emojiRegistry";

const spec = loadMobileVisibilitySpec();
const node = (
  tag: NativeSvgNode["tag"],
  attrs: Record<string, string> = {},
  children: NativeSvgNode[] = [],
): NativeSvgNode => ({ tag, attrs, children });
/** A cone hat, base 200 × height 240 (figure units), filled or as an outline. */
const hat = (filled: boolean) =>
  node(filled ? "polygon" : "path", {
    ...(filled
      ? { points: "-100,0 100,0 0,-240", fill: "blue" }
      : { d: "M-100 0 L0 -240 L100 0Z", fill: "none" }),
    stroke: "black",
    "stroke-width": "8",
  });

describe("the measure: the meaning-bearing feature, not the bounding box", () => {
  it("a convex hull's narrowest width is rotation-free", () => {
    const corners: [number, number][] = [
      [-50, -20],
      [50, -20],
      [50, 20],
      [-50, 20],
    ];
    const sq = (a: number) =>
      corners.map(([x, y]): [number, number] => [
        x * Math.cos(a) - y * Math.sin(a),
        x * Math.sin(a) + y * Math.cos(a),
      ]);
    for (const a of [0, 0.3, 0.785, 1.2])
      expect(hullMinWidth(convexHull(sq(a)))).toBeCloseTo(40, 6);
  });

  it("a hat drawn as a thin outline fails however large it is; the same hat filled passes", () => {
    const k = 0.06;
    const outline = signFeature(paintedShapes(hat(false)), "shape");
    const filled = signFeature(paintedShapes(hat(true)), "shape");
    // The outline is only its 8-unit stroke as a silhouette: 0.48 css px.
    expect(outline.feature).toBeCloseTo(8, 6);
    expect(judgeFeature(outline, "shape", k, spec).pass).toBe(false);
    // Filled, its silhouette is the cone (its narrowest width, with the ink).
    expect(filled.feature).toBeGreaterThan(180);
    expect(judgeFeature(filled, "shape", k, spec).pass).toBe(true);
  });

  it("confetti reads as a group: a wide scatter of specks fails on its pieces, the same scatter of flecks passes", () => {
    const scatter = (r: number) =>
      node(
        "g",
        {},
        Array.from({ length: 12 }, (_, i) =>
          node("circle", {
            cx: String((i % 4) * 90),
            cy: String(Math.floor(i / 4) * -90),
            r: String(r),
            fill: "red",
          }),
        ),
      );
    const k = 0.06;
    const specks = signFeature(paintedShapes(scatter(10)), "group");
    const flecks = signFeature(paintedShapes(scatter(30)), "group");
    expect(specks.pieces).toBe(12);
    const verdict = judgeFeature(specks, "group", k, spec);
    expect(verdict.pass).toBe(false);
    expect(verdict.why).toMatch(/median piece/);
    expect(judgeFeature(flecks, "group", k, spec).pass).toBe(true);
    // A line is a piece by its length (a motion line), touching shapes are one.
    const m = measureShapes(
      paintedShapes(
        node("g", {}, [
          node("path", {
            d: "M0 0 L0 -100",
            fill: "none",
            stroke: "black",
            "stroke-width": "6",
          }),
          node("circle", { cx: "0", cy: "-200", r: "20", fill: "red" }),
          node("circle", { cx: "30", cy: "-200", r: "20", fill: "blue" }),
        ]),
      ),
    );
    expect(m.pieces.map((p) => [p.kind, Math.round(p.size)])).toEqual([
      ["line", 106],
      ["fill", 40],
    ]);
  });

  it("the stress view is the baseline scaled by 320 / 360", () => {
    const tight = { w: 1100, h: 1250 };
    const { baseline, stress, frameWidthPx } = spec.viewports;
    expect(frameWidthPx).toBe(1080);
    expect(baseline).toBe(360);
    expect(stress).toBe(320);
    expect(
      cssPerUnitAt(tight, 211.91, stress) /
        cssPerUnitAt(tight, 211.91, baseline),
    ).toBeCloseTo(320 / 360, 12);
    // A full-width 1080 slide at 360 css px is shown at one third.
    expect(cssPerUnitAt({ w: 1080, h: 1 }, 1080, baseline)).toBeCloseTo(
      1 / 3,
      12,
    );
  });
});

describe("the spec (content/rigging/mobile-visibility.json)", () => {
  it("is provisional, and every registered sign of every character has a category (none defaults, none is stale)", () => {
    expect(spec.status).toBe("provisional");
    const vocabulary = loadEmojiVocabulary();
    const registered = new Set(
      ["profrod", "mator", "quackster"].flatMap((id) => [
        ...loadCharacterEmojiRegistry(id, vocabulary).signs.keys(),
      ]),
    );
    expect(Object.keys(spec.signs).sort()).toEqual([...registered].sort());
    for (const c of Object.values(spec.signs))
      expect(SIGN_CATEGORIES).toContain(c);
  });

  it("each threshold is derived from its examples: above every rejected one, at most the least accepted, where they were judged", () => {
    const shape = spec.categories.shape;
    const judged = (v: "approved" | "accepted" | "rejected") =>
      shape.derivedFrom
        .filter((e) => e.verdict === v)
        .map((e) => e.cssPx.judged);
    expect(Math.max(...judged("rejected"))).toBeLessThan(shape.minCssPx);
    expect(
      Math.min(...judged("accepted"), ...judged("approved")),
    ).toBeGreaterThanOrEqual(shape.minCssPx);
    // The rejected example (Mator's first hat) fails at the reference too.
    for (const e of shape.derivedFrom.filter((x) => x.verdict === "rejected"))
      expect(e.cssPx.reference).toBeLessThan(shape.minCssPx);
    // A pair inherits shape's floor, until it has examples of its own.
    expect(spec.categories.pair.minCssPx).toBe(shape.minCssPx);
    const group = spec.categories.group;
    expect(group.derivedFrom.length).toBeGreaterThan(0);
    for (const e of group.derivedFrom)
      expect(e.cssPx.judgedExtent).toBeGreaterThanOrEqual(group.extentMinCssPx);
  });

  it("the reference is a subject-lane framing, with the far lane measured independently", () => {
    expect(spec.reference.lane).not.toBe("far");
    expect(spec.reference.framePx).toBeCloseTo(
      spec.reference.charSizePx * spec.reference.cameraScale,
      1,
    );
    // Speakers in a far lane still obey F2; independent lane minima need
    // not be ordered by size. The census reports each actual framing.
    expect(Number.isFinite(spec.reference.far!.framePx)).toBe(true);
    expect(spec.reference.far!.framePx).toBeGreaterThan(0);
  });
});

describe("the cast at the reference framing", () => {
  const verdicts = castSignVerdicts(spec);
  const known = loadMobileVisibilityKnown();

  it("the signs that fail are exactly the known offenders: a new one fails, and so does one that now passes (the backlog only shrinks)", () => {
    const failing = verdicts
      .filter((v) => !v.pass)
      .map((v) => v.key)
      .sort();
    expect(failing).toEqual(Object.keys(known).sort());
  });

  it("🥳 draws only signs that pass at the baseline (org#730, the operator 2026-10-02)", () => {
    const party: Record<string, string[]> = {
      profrod: ["party-hat-large", "confetti-throw"],
      mator: ["party-hat"],
      quackster: ["party-hat", "confetti-throw"],
    };
    for (const [id, kinds] of Object.entries(party))
      for (const kind of kinds) {
        const v = verdicts.find((x) => x.key === `${id}:${kind}`)!;
        expect(v, `${id}:${kind}`).toBeDefined();
        expect(v.pass, `${id}:${kind}: ${v.worst.why ?? ""}`).toBe(true);
        expect(known[`${id}:${kind}`]).toBeUndefined();
      }
    // Mator's hat, "tiny" before, passes the stress view too.
    expect(verdicts.find((x) => x.key === "mator:party-hat")!.stressPass).toBe(
      true,
    );
  });

  it("Prof Rod's old approved hat remains registered, now passes the baseline, and still fails stress", () => {
    const hat = verdicts.find((v) => v.key === "profrod:party-hat")!;
    expect(hat).toBeDefined();
    expect(hat.pass).toBe(true);
    expect(hat.stressPass).toBe(false);
    expect(known[hat.key]).toBeUndefined();
  });
});
