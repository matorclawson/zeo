import {
  panelH,
  panelW,
} from "@sa/comic-slides/src/compositions/helpers/panelGeometry";
import { baseFontPx } from "@sa/comic-slides/src/compositions/helpers/fontSize";
import {
  nativeEvidenceFontSize,
  nativeSpeechFontSize,
  allocateExplanation,
} from "@sa/comic-slides/src/compositions/helpers/explanationAllocation";
import {
  R1_FLOOR_FONT_PX,
  FACE_FLOOR_HEAD_PX,
} from "@sa/comic-primitives/legibility";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import { PANEL_GAP } from "@sa/comic-primitives/tokens";
import { describe, expect, it, vi } from "vitest";
import { readFileSync } from "node:fs";
import { renderToStaticMarkup } from "react-dom/server";
import React from "react";
import { BubbleRenderer } from "../../comic-primitives/src/BubbleRenderer";
import { PanelDataSchema, SlideDataSchema } from "@sa/comic-slides/src/schemas";
import { computePlacements } from "@sa/comic-slides/src/compositions/helpers/panelPlacements";
import { panelWorldGeometry } from "@sa/comic-slides/src/compositions/helpers/panelWorld";
import { loadAnchors } from "@sa/comic-primitives/layout/anchors";
import { loadBrandTypeSpec } from "@sa/comic-primitives/brand/brandTypeSpec";
import {
  computeSolverSpecHash,
  edgeReadingBox,
  solveSlide,
  type SlideSpec,
} from "@sa/comic-primitives/layout/solver";
import {
  SharedExplanation,
  materializeRelationship,
  SHARED_VISUALS_COMMIT,
  evidenceCardLayout,
  type ExplanatoryRelationship,
} from "@sa/episode-visuals/shared";

// Supply the exact committed brand YAML at the production bundler seam.
vi.mock("virtual-active-brand.brand.yaml", () => ({
  default: readFileSync(
    new URL("../../../brands/profrod/profrod.brand.yaml", import.meta.url),
    "utf8",
  ),
}));

const original = "XQUX te gustX mks?";
const evidence: ExplanatoryRelationship = {
  sourceCommit: SHARED_VISUALS_COMMIT,
  relationshipIds: ["damaged-question"],
  title: "The damaged question",
  caption: "Keep the original.",
  layout: "comparison",
  nodes: [{ id: "original", label: "Survey question", kind: "prompt" }],
  edges: [],
  contextIds: ["original"],
  steps: [
    {
      title: "The source",
      caption: "Keep the original.",
      focusIds: ["original"],
      edgeIndexes: [],
      framing: "whole",
    },
  ],
  staticStep: 0,
  evidence: [
    {
      nodeId: "original",
      sourceId: "source-1",
      quote: original,
      content: original,
      status: "source-quotation",
    },
  ],
};
const anchors = loadAnchors("profrod", "default");
const typeSpec = loadBrandTypeSpec("profrod");
const panel = () =>
  PanelDataSchema.parse({
    characters: [
      {
        id: "profrod",
        variant: "default",
        lane: "mid",
        x: "centre",
        size: "sm",
        entrance: "none",
      },
    ],
    dialogue: [
      {
        character: "profrod",
        text: "The question is damaged.",
        type: "speech",
      },
    ],
    explanation: evidence,
    background: { variant: "void" },
  });

describe("native source evidence and reaction foreground", () => {
  it.each(["profrod", "mator", "quackster"])(
    "keeps fallback speaking faces readable: %s",
    (id) => {
      const value = PanelDataSchema.parse({
        ...panel(),
        characters: [
          {
            id,
            variant: "default",
            lane: "mid",
            x: "centre",
            size: "md",
            entrance: "none",
          },
        ],
        dialogue: [
          {
            character: id,
            text: "What did she ask?",
            type: "speech",
            contentRole: "utterance",
          },
        ],
        evidencePresentation: "mobile",
      });
      const before = JSON.stringify(value);
      const frame = { w: 537, h: 1262 };
      const measured = loadAnchors(id, "default");
      const place = () =>
        computePlacements(
          value,
          frame.w,
          frame.h,
          "4x5",
          31,
          { [id + "/default"]: measured },
          typeSpec,
        );
      if (id === "quackster") {
        // This narrow frame has no legal existing speech camera. The old
        // fallback silently returned an undersized face instead of refusing.
        expect(place).toThrow(/existing lettering and face floors/);
        expect(JSON.stringify(value)).toBe(before);
        return;
      }
      const placed = place();
      const actor = placed.resolvedSpeakerPlacements.find(
        (entry) => entry.characterId === id,
      )!;
      const actual = resolve(
        { lane: actor.lane, x: actor.x },
        measured,
        DEFAULT_GROUND_PLANE,
        frame,
        actor.scale,
      );
      const camera = placed.camera ?? { s: 1, dy: 0 };
      expect(actual.head.h * camera.s).toBeGreaterThanOrEqual(
        FACE_FLOOR_HEAD_PX - 1e-6,
      );
      expect(actual.head.y * camera.s + camera.dy).toBeGreaterThanOrEqual(
        -1e-6,
      );
      expect(
        (actual.head.y + actual.head.h) * camera.s + camera.dy,
      ).toBeLessThanOrEqual(frame.h + 1e-6);
      expect(JSON.stringify(value)).toBe(before);
      expect(nativeEvidenceFontSize(value, 31)).toBe(48);
      expect(nativeSpeechFontSize(value, 31)).toBe(R1_FLOOR_FONT_PX);
    },
  );

  it("selects an explicit mobile evidence profile without changing standard or human roles", () => {
    const standard = panel();
    const mobile = PanelDataSchema.parse({
      ...standard,
      evidencePresentation: "mobile",
    });
    expect(nativeEvidenceFontSize(standard, 31)).toBe(31);
    expect(nativeEvidenceFontSize(mobile, 31)).toBe(48);
    expect(nativeSpeechFontSize(mobile, 31)).toBe(R1_FLOOR_FONT_PX);
    expect(mobile.explanation).toEqual(standard.explanation);
    expect(
      PanelDataSchema.safeParse({
        characters: [],
        dialogue: [],
        evidencePresentation: "mobile",
      }).success,
    ).toBe(false);
  });

  it("refuses an impossible mobile reaction without dropping its evidence or lettering", () => {
    const value = PanelDataSchema.parse({
      ...panel(),
      evidencePresentation: "mobile",
    });
    const before = JSON.stringify(value);
    expect(() =>
      computePlacements(
        value,
        160,
        150,
        "4x5",
        31,
        { "profrod/default": anchors },
        typeSpec,
      ),
    ).toThrow();
    expect(JSON.stringify(value)).toBe(before);
    expect(nativeEvidenceFontSize(value, 31)).toBe(48);
    expect(nativeSpeechFontSize(value, 31)).toBe(R1_FLOOR_FONT_PX);
  });

  it("keeps a readable mobile speaking head and shoulders in an adequate frame", () => {
    const value = PanelDataSchema.parse({
      ...panel(),
      evidencePresentation: "mobile",
    });
    const before = JSON.stringify(value);
    const frame = { w: 1080, h: 1250 };
    const placed = computePlacements(
      value,
      frame.w,
      frame.h,
      "4x5",
      31,
      { "profrod/default": anchors },
      typeSpec,
    );
    const actor = placed.resolvedSpeakerPlacements[0] ?? {
      lane: "mid" as const,
      x: "centre" as const,
      scale: "sm" as const,
    };
    const actual = resolve(
      { lane: actor.lane, x: actor.x },
      anchors,
      DEFAULT_GROUND_PLANE,
      frame,
      actor.scale,
    );
    const camera = placed.camera ?? { s: 1, dy: 0 };
    expect(actual.head.h * camera.s).toBeGreaterThanOrEqual(
      FACE_FLOOR_HEAD_PX - 1e-6,
    );
    expect(actual.head.y * camera.s + camera.dy).toBeGreaterThanOrEqual(-1e-6);
    const shoulder =
      actual.tight.y +
      ((anchors.shoulder!.y - anchors.tight.y) * actual.tight.h) /
        anchors.tight.h;
    expect(
      Math.max(shoulder, actual.head.y + actual.head.h) * camera.s + camera.dy,
    ).toBeLessThanOrEqual(frame.h + 1e-6);
    expect(nativeEvidenceFontSize(value, 31)).toBe(48);
    expect(nativeSpeechFontSize(value, 31)).toBe(R1_FLOOR_FONT_PX);
    expect(JSON.stringify(value)).toBe(before);
  });

  it("shows a single exact source without inventing a comparison or connector", () => {
    expect(materializeRelationship(evidence).spec.nodes).toHaveLength(1);
    const html = renderToStaticMarkup(
      React.createElement(SharedExplanation, {
        explanation: evidence,
        bounds: { x: 24, y: 24, w: 480, h: 600 },
        minimumLabelPx: 31,
        compactEvidence: true,
      }),
    );
    expect(html).toContain(original);
    expect(html).toContain('data-dt-source-id="source-1"');
    expect(html).not.toContain("Parsed text");
    expect(() =>
      materializeRelationship({ ...evidence, evidence: undefined }),
    ).toThrow(/relationship needs two subjects/);
  });

  it("keeps the source reservation clear of actual solved reaction art and speech", () => {
    const value = panel();
    const before = JSON.stringify(value);
    const placed = computePlacements(
      value,
      1080,
      681.5,
      "4x5",
      31,
      { "profrod/default": anchors },
      typeSpec,
      { slideType: "hook", isFirstSlide: true },
    );
    expect(nativeEvidenceFontSize(value, 31)).toBe(31);
    expect(nativeSpeechFontSize(value, 31)).toBe(
      value.characters.length ? R1_FLOOR_FONT_PX : 31,
    );
    const subject = placed.explanationBounds!;
    expect(subject).toBeDefined();
    const world = panelWorldGeometry(value, 1080, 681.5, "4x5", placed, {
      "profrod/default": anchors,
    });
    const overlaps = (r: { x: number; y: number; w: number; h: number }) =>
      r.x < subject.x + subject.w &&
      r.x + r.w > subject.x &&
      r.y < subject.y + subject.h &&
      r.y + r.h > subject.y;
    expect(world.characterRects.some(overlaps)).toBe(false);
    expect(
      placed.placements.filter(Boolean).some((r) => overlaps(r!.rect)),
    ).toBe(false);
    expect(JSON.stringify(value)).toBe(before);
  });

  it("refuses impossible space without altering quotes or lowering type", () => {
    const value = panel();
    const before = JSON.stringify(value);
    expect(() =>
      computePlacements(
        value,
        160,
        150,
        "4x5",
        31,
        { "profrod/default": anchors },
        typeSpec,
      ),
    ).toThrow(/existing lettering and face floors/);
    expect(JSON.stringify(value)).toBe(before);
  });

  it("binds reserved evidence into solver identity and rejects a fully occupied foreground", () => {
    const spec: SlideSpec = {
      frame: { w: 1080, h: 900 },
      speaker: {
        characterId: "profrod",
        variant: "default",
        anchors,
        text: "Keep it.",
        fontSize: 31,
      },
    };
    const full = {
      ...spec,
      foregroundReservations: [{ x: 0, y: 0, w: 1080, h: 900 }],
    };
    expect(computeSolverSpecHash(full)).not.toBe(computeSolverSpecHash(spec));
    expect(() => solveSlide(full)).toThrow();
  });
  it("preserves three full-width object-only source beats through native row geometry", () => {
    const rows = ["profrod", "mator", "quackster"] as const;
    const castAnchors = Object.fromEntries(
      rows.map((id) => [`${id}/default`, loadAnchors(id, "default")]),
    );
    const panels = rows.map((id) =>
      PanelDataSchema.parse({
        ...panel(),
        characters: [],
        dialogue: [{ character: id, text: evidence.caption, type: "caption" }],
      }),
    );
    const slide = {
      id: 1,
      type: "hook",
      layout: "stack-3",
      camera: "static",
      panels,
    };
    expect(SlideDataSchema.safeParse(slide).success).toBe(true);
    expect(
      SlideDataSchema.safeParse({ ...slide, panels: panels.slice(0, 2) })
        .success,
    ).toBe(false);
    expect(baseFontPx(1080, "stack-3")).toBe(baseFontPx(1080, "trio"));
    const height = panelH("stack-3", 0, 1250);
    expect(3 * height + 2 * PANEL_GAP).toBeCloseTo(1250);
    for (const [index, value] of panels.entries()) {
      expect(panelW("stack-3", index, 1080)).toBe(1080);
      const result = computePlacements(
        value,
        1080,
        height,
        "4x5",
        31,
        castAnchors,
        typeSpec,
        { slideType: "hook", isFirstSlide: true },
      );
      expect(result.placements).toEqual([null]);
      expect(nativeEvidenceFontSize(value, 31)).toBe(31);
      expect(nativeSpeechFontSize(value, 31)).toBe(
        value.characters.length ? R1_FLOOR_FONT_PX : 31,
      );
    }
  });
  it("uses exact font ink for compact source without reducing glyph size or losing labels", () => {
    const layout = evidenceCardLayout(evidence, { w: 1032, h: 600 }, 57, true);
    expect(layout.fontPx).toBe(57);
    expect(layout.cards[0].lines.join(" ")).toContain(original);
    expect(layout.cards[0].lines.join(" ")).toContain("Source quotation");
    expect(layout.links.join(" ")).toContain(evidence.caption);
    expect(layout.lineHeight).toBeGreaterThan(57 * 0.9);
    expect(layout.usedHeight).toBeLessThan(364);
  });
  it("keeps attributed no-tail utterances in body type while reserving their real edge box", () => {
    const value = PanelDataSchema.parse({
      ...panel(),
      characters: [],
      dialogue: [
        {
          character: "caption",
          type: "caption",
          contentRole: "utterance",
          text: "Prof Rod: “The question is damaged.”",
        },
      ],
    });
    const speech = nativeSpeechFontSize(value, 31);
    expect(speech).toBe(57);
    expect(nativeEvidenceFontSize(value, 31)).toBe(31);
    const frame = { w: 1080, h: 681.5 };
    const bounds = allocateExplanation(value, frame, 31, typeSpec)!;
    const edge = edgeReadingBox({
      text: value.dialogue[0].text,
      type: "caption",
      utterance: true,
      instructional: true,
      position: "bottom",
      fontSize: speech,
      frame,
      typeSpec,
    });
    expect(bounds.y + bounds.h).toBeLessThanOrEqual(frame.h - edge.h);
    const html = renderToStaticMarkup(
      React.createElement(BubbleRenderer, {
        text: value.dialogue[0].text,
        bubbleStyle: "caption",
        utterance: true,
        fontSize: speech,
        placement: null,
        popProgress: 1,
        fadeoutOpacity: 1,
        revealProgress: undefined,
        cursorVisible: false,
        frame: 0,
        zIndex: 1,
      }),
    );
    expect(html).toContain("font-size:57px");
    expect(html).not.toContain("font-size:47px");
    expect(html).toContain("The question is damaged.");
  });
  it.each(["caption", "narrator"] as const)(
    "honors a declared %s utterance without an explanatory subject",
    (type) => {
      const value = PanelDataSchema.parse({
        characters: [],
        dialogue: [
          {
            character: "caption",
            type,
            contentRole: "utterance",
            text: "Quackster: “Wrong.”",
          },
        ],
      });
      expect(nativeSpeechFontSize(value, 31)).toBe(57);
      const unmarked = PanelDataSchema.parse({
        ...value,
        dialogue: [{ ...value.dialogue[0], contentRole: undefined }],
      });
      expect(nativeSpeechFontSize(unmarked, 31)).toBe(31);
      const result = computePlacements(
        value,
        1080,
        540,
        "4x5",
        31,
        {},
        typeSpec,
      );
      expect(result.placements).toEqual([null]);
    },
  );
  it("fits a complete three-object comparison in one source row without shrinking", () => {
    const ids = ["unused", "original", "proposal"];
    const three = {
      ...evidence,
      layout: "comparison" as const,
      nodes: ids.map((id) => ({ id, label: id, kind: "prompt" as const })),
      contextIds: ids,
      evidence: ids.map((nodeId, i) => ({
        ...evidence.evidence![0],
        nodeId,
        sourceId: `source-${i + 1}`,
        quote: nodeId,
        content: nodeId,
      })),
      steps: [{ ...evidence.steps[0], focusIds: ids }],
    };
    const before = JSON.stringify(three);
    const result = evidenceCardLayout(
      three,
      { w: 1032, h: 268.666667 },
      31,
      true,
    );
    expect(result.columns).toBe(3);
    expect(new Set(result.cards.map((card) => card.y)).size).toBe(1);
    expect(result.cards.map((card) => card.sourceId)).toEqual([
      "source-1",
      "source-2",
      "source-3",
    ]);
    expect(result.fontPx).toBe(31);
    expect(result.usedHeight).toBeLessThanOrEqual(268.666667);
    expect(JSON.stringify(three)).toBe(before);
    const long = "MMMMMMMMMMMMMMMM";
    const fallback = {
      ...three,
      evidence: three.evidence.map((entry, i) =>
        i === 0 ? { ...entry, quote: long, content: long } : entry,
      ),
    };
    const wider = evidenceCardLayout(fallback, { w: 1032, h: 1000 }, 31, true);
    expect(wider.columns).toBe(2);
    expect(wider.cards[0].lines).toContain(long);
    expect(wider.fontPx).toBe(31);
  });
  it("measures covered Spanish source glyphs for the three-object comparison", () => {
    const ids = ["unused", "original", "proposal"];
    const words = [
      "unused crop frame",
      "XQUX te gustX mks?",
      "¿Qué te gusta más?",
    ];
    const labels = ["Set aside", "Original text", "Proposed correction"];
    const three = {
      ...evidence,
      layout: "comparison" as const,
      caption: "Can this step go?",
      nodes: ids.map((id, i) => ({
        id,
        label: labels[i],
        kind: "prompt" as const,
      })),
      contextIds: ids,
      evidence: ids.map((nodeId, i) => ({
        ...evidence.evidence![0],
        nodeId,
        sourceId: `source-${i + 1}`,
        quote: words[i],
        content: words[i],
        status:
          i === 2
            ? ("observed-result" as const)
            : ("source-quotation" as const),
      })),
      steps: [
        { ...evidence.steps[0], caption: "Can this step go?", focusIds: ids },
      ],
    };
    const layout = evidenceCardLayout(
      three,
      { w: 1032, h: 268.666667 },
      31,
      true,
    );
    expect(layout.columns).toBe(3);
    expect(layout.fontPx).toBe(31);
    expect(layout.usedHeight).toBeLessThanOrEqual(268.666667);
    expect(layout.cards[2].lines.join(" ")).toContain("¿Qué te gusta más?");
  });
});
