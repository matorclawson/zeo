import { allocatePanelLabels } from "./foregroundLabels";
// org#730 R4 step 3: the Comic Chat construction on the live render path
// (Kurlander, Skelly & Salesin, SIGGRAPH 1996): a per-panel camera (§ camera
// rules; Amendment 8 K2) frames the unchanged world so the balloon region fits
// above the heads, then the balloon layout (§5.2) and planned tails (§5.4).
// A panel with no feasible camera or layout keeps the C1 solver
// (solverBridge.ts) for now: it is C3's case (split the panel or the text),
// and the C3 panel split is not built yet (named interim, org#730).
//
// Scope, named:
// - Characters keep their authored lane/x/size in the world; the camera, not a
//   farther lane, makes the headroom (K3).
// - The region is sized at the R1 type floor (K2 constraint 1); balloons are
//   laid out at the panel's own type size inside it.
// - Only speech and whisper lines: those balloons honour the planned tail
//   reach (tailReachMax). Shout and thought tails are drawn differently.
// - Panels with effect text (sfxText) keep the solver: it is placed against a
//   solved speaker, which this path does not produce yet.
// - A staged prop's key regions are protected as their own box plus a margin
//   and every tail path (org#730 Amendment 27 K2.3): the camera tries the
//   region above the heads first, and the layout slides a balloon along its
//   channel off a key region or fails "layout:key-region"; else the region
//   sits above the key regions too (Amendment 26 J1's full-width rule).

import {
  resolve,
  DEFAULT_GROUND_PLANE,
  type Lane,
  type XSlot,
} from "@sa/core/staging";
import { splitSeed } from "@sa/dynamics";
import type { BubblePlacement } from "@sa/core";
import {
  FACE_FLOOR_HEAD_PX,
  R1_FLOOR_FONT_PX,
} from "@sa/comic-primitives/legibility";

import {
  FRAME_SAFE_MARGIN_FRACTION,
  MIN_TAIL_LENGTH_FRACTION,
  TEXT_WIDTH_FRACTIONS,
  bakeBubble,
  bakedBubbleBounds,
  bakedBubbleClearsBoxes,
  bakeLegacyBubblePlacement,
  chooseCamera,
  diagnoseCamera,
  protectedTop,
  type CameraScaleDiagnosis,
  headBoxVerified,
  keyRegionMarginPx,
  layoutComicChat,
  outlineReachAnyDownTail,
  projectSignBoxes,
  requiredRegion,
  type Camera,
  type CameraCharacter,
  type ChatPanelInput,
  type ScaleKey,
} from "@sa/comic-primitives/layout/solver";

import type { TypeSpec } from "@sa/comic-primitives/brand/typeSpec";
import {
  isStagePropKind,
  stagePropBoxes,
  stagePropGround,
  type StagePropBox,
  type StagePropRequest,
} from "@sa/comic-primitives/paperDiorama/stageProps";

import type { PanelData } from "../../schemas";
import {
  anchorsKeyFor,
  tailDirFromVector,
  type AnchorsByKey,
} from "./solverBridge";

export interface ComicChatSolveResult {
  ok: true;
  /** One entry per dialogue index (null for caption/narrator lines). */
  placements: (BubblePlacement | null)[];
  resolvedPlacements: {
    characterId: string;
    lane: Lane;
    x: XSlot;
    scale: ScaleKey;
  }[];
  /** How the panel's scene layer is framed (K2). */
  camera: Camera;
}

/** Why the construction does not apply (the C1 solver runs) or does not fit
 *  (C3: split the panel or the text; "camera:" and "layout:" name the bound). */
export type ComicChatRefusal =
  | "no-speaking-lines"
  | "cta-lockup-band"
  | "shout-or-thought"
  | "effect-text"
  | "missing-anchors"
  | "head-box-unverified"
  | `camera:${"face-floor" | "region" | "sides" | "shoulders" | "keys"}`
  | `layout:${"no-channel" | "no-room-below" | "no-region" | "key-region"}`
  | "baked-outside-frame-safe";

export type ComicChatOutcome =
  ComicChatSolveResult | { ok: false; reason: ComicChatRefusal };

const isEdge = (t: string) => t === "caption" || t === "narrator";
const TAILED_BY_PLAN = new Set(["speech", "whisper"]);

type Line = { d: PanelData["dialogue"][number]; order: number };
type Box = { x: number; y: number; w: number; h: number };

/** The region's top and floor, from edge boxes and the caption badge. */
function regionLimits(
  panel: PanelData,
  frame: { w: number; h: number },
  safeTop: number,
  fontSize: number,
  typeSpec: TypeSpec,
): { top: number; floor: number | undefined } {
  const allocation = allocatePanelLabels(panel, frame, fontSize, typeSpec);
  return {
    top: Math.max(safeTop, allocation.top),
    floor: allocation.bottom < frame.h ? allocation.bottom : undefined,
  };
}

/** Paint beyond the art's tight box, in the character's own px: the sticker
 *  outline (five stacked 3 px white drop-shadows), its ≤1° tilt, and the art
 *  the anchors' tight box leaves out. Measured from the painted masks against
 *  the symmetric box below, on every character drawn at its authored place
 *  across 973/974/975/999: up to 16.0 px (story slides) and 22.7 px (a
 *  cover) on one side. The raster observer caught the camera short of it
 *  twice (975-S4 at 8 px of margin; 973-S2's split at 8 px, a 9 px cut). */
const STICKER_PAINT_MARGIN_PX = 24;

/** The box the side and top edges must clear: the tight box made symmetric
 *  about the sprite's centre (the render may mirror the art, which reflects
 *  its tight box about that centre) and grown by the sticker paint. */
function paintedBox(
  tight: { x: number; y: number; w: number; h: number },
  screenX: number,
) {
  const half =
    Math.max(screenX - tight.x, tight.x + tight.w - screenX) +
    STICKER_PAINT_MARGIN_PX;
  return {
    x: screenX - half,
    y: tight.y - STICKER_PAINT_MARGIN_PX,
    w: 2 * half,
    h: tight.h + STICKER_PAINT_MARGIN_PX,
  };
}

/** The camera-framed position of every character (panel coordinates). */
function framed(c: CameraCharacter, cam: Camera, w: number) {
  const cx = w / 2;
  return {
    id: c.id,
    faceX: cx + cam.s * (c.head.x + c.head.w / 2 - cx),
    // The head and a figure's signs; on the camera's "keys" floor a staged
    // prop's key regions count as a head too (Amendment 26 J1.2), so the
    // region, and every balloon and tail, stays above them (K2.3).
    headTop: cam.s * protectedTop(c, cam.floor) + cam.dy,
  };
}

/** A world box as the camera frames it (panel px). */
function toPanel(b: Box, cam: Camera, w: number): Box {
  const cx = w / 2;
  return {
    x: cx + cam.s * (b.x - cx),
    y: cam.s * b.y + cam.dy,
    w: cam.s * b.w,
    h: cam.s * b.h,
  };
}

type Inset = { top: number; left: number; right: number };
const NO_INSET: Inset = { top: 0, left: 0, right: 0 };

/** How far the planned balloons' baked outlines cross `bounds` on each side
 *  (≤ 0 inside), after the solver's H2: the engine reasons about nominal boxes
 *  plus the outline budget, which the organic outline outgrows (27–84 px
 *  measured against a 27.25 px budget; the outline-parity gap held on the
 *  N-ii glyph ruling), so the renderer-exact bake is what is checked. */
function bakeOvershoot(
  balloons: ReturnType<typeof layoutComicChat> & { ok: true },
  panel: PanelData,
  fontSize: number,
  bounds: { x: number; y: number; w: number; h: number },
): Inset & { bottom: number } {
  const over = {
    top: -Infinity,
    left: -Infinity,
    right: -Infinity,
    bottom: -Infinity,
  };
  for (const b of balloons.balloons) {
    const { base, tip } = b.tail;
    const o = bakedBubbleBounds(
      bakeBubble({
        rect: b.rect,
        tail: { base, tip, controlA: tip, controlB: tip },
        text: panel.dialogue[b.order].text,
        fontSize,
        headHard: { x: tip.x, y: tip.y, w: 0, h: 0 },
        tailReachMax: Math.max(0, tip.y - (b.rect.y + b.rect.h)),
      }),
    );
    over.top = Math.max(over.top, bounds.y - o.y);
    over.left = Math.max(over.left, bounds.x - o.x);
    over.right = Math.max(over.right, o.x + o.w - (bounds.x + bounds.w));
    over.bottom = Math.max(over.bottom, o.y + o.h - (bounds.y + bounds.h));
  }
  return over;
}

/** Layout passes that feed a bake overshoot back as a tighter region. */
const BAKE_FEEDBACK_PASSES = 3;

/** Every character at its authored placement in the world, or null when an
 *  anchor entry is missing. */
function worldCharacters(
  panel: PanelData,
  frame: { w: number; h: number },
  speakerIds: ReadonlySet<string>,
  anchorsByKey: AnchorsByKey,
): CameraCharacter[] | null {
  const world: CameraCharacter[] = [];
  for (const c of panel.characters) {
    const anchors = anchorsByKey[anchorsKeyFor(c)];
    if (!anchors) return null;
    const r = resolve(
      { lane: c.lane, x: c.x },
      anchors,
      DEFAULT_GROUND_PLANE,
      frame,
      c.size,
    );
    // resolve() projects art space by one scalar from the tight box, so a
    // measured shoulder line projects the same way.
    const k = r.tight.h / anchors.tight.h;
    // A rig figure's body signs (the devil's tail; org#730, 2026-09-28), and
    // its head signs past the baked crop (zzz, the party hat), are
    // protected like a face (K3.4): key regions, which the dialogue region
    // stays above and the frame keeps whole.
    const signs = projectSignBoxes(anchors, r.tight);
    world.push({
      id: c.id,
      head: r.head,
      tight: paintedBox(r.tight, r.screenX),
      feetY: r.feetY,
      ...(panel.explanation?.evidence &&
      panel.evidencePresentation === "mobile" &&
      !speakerIds.has(c.id)
        ? {
            fullFigureBottomY: r.tight.y + r.tight.h + STICKER_PAINT_MARGIN_PX,
          }
        : {}),
      speaker: speakerIds.has(c.id),
      ...(anchors.shoulder
        ? { shoulderY: r.tight.y + (anchors.shoulder.y - anchors.tight.y) * k }
        : {}),
      ...(signs.length ? { keys: signs } : {}),
    });
  }
  return [...world, ...stagedProps(panel, frame, world)];
}

/** org#730 Amendment 21 B5: a paper-diorama metaphor prop (the failing
 *  service, the breaker) is part of the shot, so the camera keeps it inside
 *  the side edges, as it keeps every character. Its KEY REGIONS (the
 *  breaker's lamp and handle, the server's lamp and crack, the envelope's
 *  tag; Amendment 26 J1.2) are protected like a face: the frame keeps them
 *  whole, and no balloon or tail reaches their box plus a margin (Amendment
 *  27 K2.3). The rest of the prop does not set the region: its "head" is
 *  its foot line, so a balloon may overlap a prop's other parts as it
 *  overlaps scenery. The corner props (book, mug) are dressing and the
 *  camera does not keep them. */
function stagedProps(
  panel: PanelData,
  frame: { w: number; h: number },
  cast: readonly CameraCharacter[],
): CameraCharacter[] {
  const staged = panelStageProps(panel, frame, cast);
  return staged.map((b, i) => ({
    id: `prop:${i}:${b.kind}`,
    head: { x: b.x, y: b.y + b.h, w: b.w, h: 0 },
    tight: { x: b.x, y: b.y, w: b.w, h: b.h },
    feetY: b.y + b.h,
    speaker: false,
    keys: b.keys,
    boxKeys: true,
  }));
}

/** A character over a staged prop's key region. */
export interface StagedKeyCover {
  character: string;
  prop: string;
  /** Read from the figure's paint (stagedKeyCoverage.ts): the figure parts
   *  (`data-part`, most samples first) whose paint covers the key region.
   *  Absent when judged by a box. */
  by?: string[];
}

/** org#730 Amendment 27 K4.4, as a bound: the characters whose BOX at their
 *  authored placement (resolve()'s tight box, the solver's character box)
 *  overlaps a staged prop's KEY REGION. Standing in front of the rest of a
 *  prop is diorama staging and is not listed (Amendment 26 J1.5's footprint
 *  rule, withdrawn). The staged props stand behind the cast (on its
 *  farthest feet line), so a character over a key region may hide it. What
 *  a rig figure actually paints there is the render's check
 *  (stagedKeyCoverage.ts, Node-only), which this approximates where no
 *  figure can be read: a box holds the air between a figure's limbs (it
 *  over-refuses), and the figure's cardboard rim reaches a few px past it.
 *  Empty when none does, or the panel stages none. */
export function charactersOverStagedKeys(
  panel: PanelData,
  frame: { w: number; h: number },
  anchorsByKey: AnchorsByKey,
): StagedKeyCover[] {
  const placed = panel.characters.flatMap((c) => {
    const anchors = anchorsByKey[anchorsKeyFor(c)];
    if (!anchors) return [];
    const r = resolve(
      { lane: c.lane, x: c.x },
      anchors,
      DEFAULT_GROUND_PLANE,
      frame,
      c.size,
    );
    return [{ id: c.id, box: r.tight, feetY: r.feetY }];
  });
  const props = panelStageProps(panel, frame, placed);
  const covers: StagedKeyCover[] = [];
  for (const c of placed)
    for (const p of props)
      if (p.keys.some((k) => boxesOverlap(c.box, k)))
        covers.push({ character: c.id, prop: p.kind });
  return covers;
}

const boxesOverlap = (a: Box, b: Box) =>
  a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h;

/** A paper-diorama panel's staged props at their world placement: standing
 *  on the cast's feet line (`cast`), with their key regions. None for any
 *  other set. */
export function panelStageProps(
  panel: PanelData,
  frame: { w: number; h: number },
  cast: readonly { feetY: number }[],
): StagePropBox[] {
  const bg = panel.background;
  if (bg?.variant !== "paper-diorama") return [];
  const staged = (bg.diorama?.props ?? []).filter((p): p is StagePropRequest =>
    isStagePropKind(p.kind),
  );
  if (staged.length === 0) return [];
  const ground = stagePropGround(
    frame.h,
    cast.map((c) => c.feetY),
  );
  return stagePropBoxes(staged, frame.w, frame.h, ground);
}

/** Lay out, then narrow the region by any baked-outline overshoot and lay out
 *  again (named interim until the outline-parity ruling). */
function layoutWithBakeFeedback(
  input: (inset: Inset) => ChatPanelInput,
  panel: PanelData,
  fontSize: number,
  bounds: { x: number; y: number; w: number; h: number },
): (ReturnType<typeof layoutComicChat> & { ok: true }) | ComicChatRefusal {
  let inset = NO_INSET;
  for (let pass = 0; pass < BAKE_FEEDBACK_PASSES; pass++) {
    const attempt = layoutComicChat(input(inset));
    if (!attempt.ok) return `layout:${attempt.reason}`;
    const over = bakeOvershoot(attempt, panel, fontSize, bounds);
    if (over.bottom > 0) break;
    if (over.top <= 0 && over.left <= 0 && over.right <= 0) return attempt;
    // One pixel past the overshoot: the bake is a float outline.
    inset = {
      top: inset.top + Math.max(0, over.top + 1),
      left: inset.left + Math.max(0, over.left + 1),
      right: inset.right + Math.max(0, over.right + 1),
    };
  }
  return "baked-outside-frame-safe";
}

/** The balloons as the render will draw them (BubbleRenderer's bake, as the
 *  fold guard reads them) all clear `boxes`: the complete baked contour,
 *  tail included. */
function bakedPlacementsClear(
  placements: readonly (BubblePlacement | null)[],
  panel: PanelData,
  fontSize: number,
  boxes: readonly Box[],
): boolean {
  if (boxes.length === 0) return true;
  return placements.every((pl, line) => {
    if (!pl?.tailDir) return true;
    const baked = bakeLegacyBubblePlacement({
      rect: pl.rect,
      tailDir: pl.tailDir,
      tailAnchorX: pl.tailAnchorX,
      tailAnchorY: pl.tailAnchorY,
      text: panel.dialogue[line].text,
      fontSize: pl.fontSize ?? fontSize,
      maxW: pl.maxW ?? pl.rect.w,
      headHard: { x: 0, y: 0, w: 0, h: 0 },
      tailReachMax: pl.tailReachMax,
    });
    return bakedBubbleClearsBoxes(baked, boxes);
  });
}

/** How the camera path protects a staged prop's key regions (org#730
 *  Amendment 27 K2.3). "key-box": the key region's own box plus a margin
 *  and every tail path, trying the region above the heads first (ruled).
 *  "full-width": the region above the key regions across the panel
 *  (Amendment 26 J1), kept for the evidence that compares the two. */
export type KeyRegionRule = "key-box" | "full-width";

export interface ComicChatPanelOptions {
  /** Fixed, source-bound evidence in the stable foreground, not a world prop. */
  foregroundReservations?: readonly Box[];
  /** The brand's type roles: the edge boxes and the caption badge above and
   *  below the region are measured in their own faces (Amendment 11 Q2). */
  typeSpec: TypeSpec;
  /** The slide draws the CTA lockup band over the bottom of the frame
   *  (chromeOccupancy.slideShowsCtaLockup). The image entry lays that band
   *  out from its own text, so the camera cannot frame above it: named
   *  interim, the panel keeps the solver as on main (org#730). */
  ctaLockupBand?: boolean;
  /** Amendment 27 K2.3: "key-box" (default, ruled) or "full-width" (J1,
   *  evidence only). */
  keyRule?: KeyRegionRule;
  /** The type size the camera sizes the dialogue region at: the R1 floor by
   *  default (K2 constraint 1). Evidence may compare today's size (N4). */
  regionFontPx?: number;
  /** Evidence hook: when no camera frames the panel, the camera's
   *  constraints at every scale it tried (Amendment 11 Q4). */
  onCameraRefused?: (diagnosis: CameraScaleDiagnosis[]) => void;
}

/** The Comic Chat construction for `panel`, or why it does not apply or does
 *  not fit (the caller then uses the C1 solver). */
export function trySolveComicChatPanel(
  panel: PanelData,
  panelW: number,
  panelH: number,
  fontSize: number,
  anchorsByKey: AnchorsByKey,
  options: ComicChatPanelOptions,
): ComicChatOutcome {
  const refuse = (reason: ComicChatRefusal) => ({ ok: false, reason }) as const;
  const speaking: Line[] = panel.dialogue
    .map((d, order) => ({ d, order }))
    .filter(({ d }) => !isEdge(d.type));
  if (speaking.length === 0) return refuse("no-speaking-lines");
  if (!speaking.every(({ d }) => TAILED_BY_PLAN.has(d.type)))
    return refuse("shout-or-thought");
  // Effect text is placed against a solved speaker today; keep that path.
  if (panel.sfxText) return refuse("effect-text");

  const frame = { w: panelW, h: panelH };
  const m = FRAME_SAFE_MARGIN_FRACTION * Math.min(panelW, panelH);
  const safe = { x: m, y: m, w: panelW - 2 * m, h: panelH - 2 * m };
  const speakerIds = new Set(speaking.map(({ d }) => d.character));
  const world = worldCharacters(panel, frame, speakerIds, anchorsByKey);
  if (!world) return refuse("missing-anchors"); // the solver path reports it
  // org#730 Amendment 10 P2 (ii): the camera, the face floor and the face
  // checks read the head box, and a derived head box is the top slice of the
  // art, often not the face. Until a speaker's box is hand-authored
  // (anchors `source: "hand"`) or measured from a rig's own head part
  // (`source: "rig"`, a baked rig pose), the camera does not frame the
  // panel; it keeps the pre-camera solver path.
  if (
    panel.characters.some(
      (c) =>
        speakerIds.has(c.id) &&
        !headBoxVerified(
          anchorsByKey[anchorsKeyFor(c)] ?? { source: "derived" },
        ),
    )
  )
    return refuse("head-box-unverified");

  const engineInput = (
    speakers: ChatPanelInput["speakers"],
    font: number,
    inset: Inset = NO_INSET,
    obstacles: readonly Box[] = [],
  ): ChatPanelInput => {
    const { top, floor } = regionLimits(
      panel,
      frame,
      safe.y,
      font,
      options.typeSpec,
    );
    return {
      frame,
      safe: {
        x: safe.x + inset.left,
        y: safe.y,
        w: safe.w - inset.left - inset.right,
        h: safe.h,
      },
      speakers,
      lines: speaking.map(({ d, order }) => ({
        order,
        speaker: d.character,
        text: d.text,
        fontSize: font,
      })),
      regionTop: top + inset.top,
      regionFloor: floor,
      // The true outline reach per balloon (org#730 Amendment 10 P1). Tails
      // are planned after the bodies, so the reach is the bound over any
      // down-tail position; the exact tailed bake then checks the layout.
      outline: (l, box) => outlineReachAnyDownTail(l.text, box.w, box.h),
      tailGap: MIN_TAIL_LENGTH_FRACTION * panelW,
      minChannel: MIN_TAIL_LENGTH_FRACTION * panelW,
      seed: splitSeed(0, speaking.map(({ d }) => d.text).join("\n")),
      // Named divergence (paper: up to the panel width): the solver's widest,
      // where the organic outline is proven to stay inside its budget.
      maxContentWidth: TEXT_WIDTH_FRACTIONS.wide * panelW,
      ...(obstacles.length ? { obstacles } : {}),
    };
  };

  // The balloons at the panel's own type size, inside the region a camera
  // makes. Named interim until the outline-parity ruling: a baked outline
  // that crosses the region's top (frame_safe or the caption above) or
  // frame_safe's sides narrows the engine's region by the measured overshoot
  // and lays out again; the camera reserved the region at the R1 floor,
  // above this size.
  const { top: regionTop } = regionLimits(
    panel,
    frame,
    safe.y,
    fontSize,
    options.typeSpec,
  );
  const bounds = { ...safe, y: regionTop, h: safe.y + safe.h - regionTop };
  // K2.3: every staged key region as `cam` frames it, grown by the margin.
  // A figure's own signs are part of its face area: the region sits above
  // them on either floor.
  const margin = keyRegionMarginPx(frame);
  const keyBoxes = (cam: Camera): Box[] =>
    world.flatMap((c) =>
      c.boxKeys
        ? (c.keys ?? []).map((k) => {
            const b = toPanel(k, cam, panelW);
            return {
              x: b.x - margin,
              y: b.y - margin,
              w: b.w + 2 * margin,
              h: b.h + 2 * margin,
            };
          })
        : [],
    );
  type Laid = { placements: (BubblePlacement | null)[] };
  const laidAt = new Map<string, Laid | ComicChatRefusal>();
  const layoutAt = (cam: Camera): Laid | ComicChatRefusal => {
    const key = `${cam.s}|${cam.dy}|${cam.floor}`;
    const hit = laidAt.get(key);
    if (hit) return hit;
    const speakers = world.map((c) => framed(c, cam, panelW));
    const evidence = (options.foregroundReservations ?? []).map((box) => ({
      x: box.x - margin,
      y: box.y - margin,
      w: box.w + 2 * margin,
      h: box.h + 2 * margin,
    }));
    const keys = [...keyBoxes(cam), ...evidence];
    // K2.3: over the heads-only floor the layout keeps off the key regions
    // itself; over the keys floor the region ends above them.
    const obstacles = cam.floor === "heads" ? keys : evidence;
    const layout = layoutWithBakeFeedback(
      (inset) => engineInput(speakers, fontSize, inset, obstacles),
      panel,
      fontSize,
      bounds,
    );
    let out: Laid | ComicChatRefusal;
    if (typeof layout === "string") out = layout;
    else {
      const placements: (BubblePlacement | null)[] = panel.dialogue.map(
        () => null,
      );
      for (const b of layout.balloons) {
        const { base, tip } = b.tail;
        placements[b.order] = {
          rect: b.rect,
          tailDir: tailDirFromVector(tip.x - base.x, tip.y - base.y),
          maxW: b.rect.w,
          fontSize,
          tailAnchorX: tip.x,
          tailAnchorY: tip.y,
          // The plan's own reach: the tip sits above the face, never at
          // head_hard.
          tailReachMax: Math.max(0, tip.y - (b.rect.y + b.rect.h)),
        };
      }
      // What the render draws, checked exactly: no balloon or tail reaches
      // a staged key region plus its margin, on either floor.
      out = bakedPlacementsClear(placements, panel, fontSize, keys)
        ? { placements }
        : "layout:key-region";
    }
    laidAt.set(key, out);
    return out;
  };

  // K2: the tightest camera whose region holds the dialogue at the R1 floor.
  const keyBox = (options.keyRule ?? "key-box") === "key-box";
  const labels = allocatePanelLabels(panel, frame, fontSize, options.typeSpec);
  const cameraInput = {
    frame,
    ...(labels.bottom < frame.h ? { visibleBottom: labels.bottom } : {}),
    characters: world,
    faceFloorPx: FACE_FLOOR_HEAD_PX,
    lowestHeadTopFor: (_s: number, faceX: (id: string) => number) =>
      requiredRegion(
        engineInput(
          world.map((c) => ({ id: c.id, faceX: faceX(c.id), headTop: 0 })),
          options.regionFontPx ?? R1_FLOOR_FONT_PX,
        ),
      )?.lowestHeadTop ?? null,
    // K2.3: a camera over the heads-only floor stands only if its layout
    // lays out and keeps every balloon and tail off the key regions.
    ...(keyBox
      ? { keysFit: (cam: Camera) => typeof layoutAt(cam) !== "string" }
      : {}),
  };
  const chosen = chooseCamera(cameraInput);
  if (!chosen.ok) {
    options.onCameraRefused?.(diagnoseCamera(cameraInput));
    return refuse(`camera:${chosen.reason}`);
  }
  // After the camera, so a panel C3 must split is named as such first.
  if (options.ctaLockupBand) return refuse("cta-lockup-band");
  const camera = chosen.camera;
  const laid = layoutAt(camera);
  if (typeof laid === "string") return refuse(laid);
  return {
    ok: true,
    placements: laid.placements,
    resolvedPlacements: panel.characters.map((c) => ({
      characterId: c.id,
      lane: c.lane,
      x: c.x,
      scale: c.size,
    })),
    camera,
  };
}
