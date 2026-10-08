// The per-panel camera (org#730 Amendment 8 K2), after Microsoft Comic Chat's
// camera rules (Kurlander, Skelly & Salesin, SIGGRAPH 1996): a scale plus a
// vertical offset over the unchanged world (ground-plane.yaml stays the world
// model; the camera only frames it). Among the cameras that satisfy the
// constraints it takes "the tightest shot possible".
//
// World point (x, y) → panel point (cx + s·(x − cx), s·y + dy), cx = W/2.
//
// Constraints, as ruled:
//   1. the region above the tallest head ≥ the dialogue's required region;
//   2. every speaker's head box ≥ the face floor, fully visible;
//   3. no crop at the neck: the shoulders stay in frame;
//   4. no important character cut by the side edges;
//   5. no crop at the ankles: the feet are in frame, or the crop sits clearly
//      above the ankle (shin, knee, waist).
// And one physical limit the ruling leaves implicit, named here: the camera
// frames only the world that exists, so it never zooms out past it (s ≥ 1)
// and never uncovers the world's edges (H − s·H ≤ dy ≤ 0).
//
// Anchors give a head box and a character box but no shoulder or ankle point,
// so those are proportions of the character, named as such: shoulders at
// SHOULDER_DROP head heights below the head box, and the ankle band as
// ANKLE_BAND of the character's height above the feet.

import type { Box } from "../bubble";

/** Shoulder line below the head box, in head heights (no shoulder anchor). */
export const SHOULDER_DROP = 0.5;
/** Ankle band above the feet, as a share of head-top-to-feet height. */
export const ANKLE_BAND = 0.1;

export interface CameraCharacter {
  id: string;
  /** World (uncropped panel) geometry at the authored placement. */
  head: Box;
  tight: Box;
  feetY: number;
  speaker: boolean;
}

export interface CameraInput {
  frame: { w: number; h: number };
  characters: readonly CameraCharacter[];
  /** The lowest head top the dialogue allows, in panel coordinates, for a
   *  given scale (requiredRegion depends on where faces land horizontally). */
  lowestHeadTopFor: (s: number, faceX: (id: string) => number) => number | null;
  /** Face floor on the head box height, delivery px. */
  faceFloorPx: number;
  maxScale?: number;
  scaleStep?: number;
}

export type ShotScale = "full" | "medium-long" | "medium" | "medium-close";

export interface Camera {
  s: number;
  dy: number;
  shot: ShotScale;
  /** The constraint that stopped a tighter shot. */
  bound: "max-scale" | "sides" | "shoulders" | "ankles" | "world" | "region";
}

export type CameraResult =
  | { ok: true; camera: Camera }
  | { ok: false; reason: "face-floor" | "region" | "sides" | "shoulders" };

const cx = (w: number) => w / 2;

/** Allowed dy interval for scale s from every constraint but the ankles. */
function dyInterval(
  s: number,
  input: CameraInput,
): { lo: number; hi: number; why: Camera["bound"] } | { fail: CameraResult & { ok: false } } {
  const { h } = input.frame;
  const speakers = input.characters.filter((c) => c.speaker);
  const faceX = (id: string) => {
    const c = input.characters.find((q) => q.id === id);
    return c ? cx(input.frame.w) + s * (c.head.x + c.head.w / 2 - cx(input.frame.w)) : cx(input.frame.w);
  };
  const need = input.lowestHeadTopFor(s, faceX);
  if (need === null) return { fail: { ok: false, reason: "region" } };
  const tallest = Math.min(...input.characters.map((c) => c.head.y));
  // Region: the tallest head sits at or below `need`; world: no uncovered edge.
  let lo = Math.max(need - s * tallest, h - s * h);
  let why: Camera["bound"] = need - s * tallest >= h - s * h ? "region" : "world";
  let hi = 0;
  // Shoulders (and so the whole head box) of every speaker stay in frame.
  const shoulders = Math.max(
    ...speakers.map((c) => c.head.y + c.head.h * (1 + SHOULDER_DROP)),
  );
  if (h - s * shoulders < hi) {
    hi = h - s * shoulders;
    why = "shoulders";
  }
  if (lo > hi) return { fail: { ok: false, reason: why === "shoulders" ? "shoulders" : "region" } };
  return { lo, hi, why };
}

/** The smallest dy in [lo, hi] that also keeps every character's feet in
 *  frame or crops it clearly above the ankle, or null. */
function ankleSafeDy(s: number, lo: number, hi: number, input: CameraInput): number | null {
  const { h } = input.frame;
  // Each character forbids the dy band where the bottom edge cuts its ankle.
  const bans = input.characters.map((c) => {
    const band = ANKLE_BAND * (c.feetY - c.head.y);
    // Bottom edge in world y: (h − dy)/s. Forbidden: feetY − band < (h − dy)/s < feetY.
    return { from: h - s * c.feetY, to: h - s * (c.feetY - band) };
  });
  const candidates = [lo, ...bans.map((b) => b.to), ...bans.map((b) => b.from)]
    .filter((d) => d >= lo - 1e-9 && d <= hi + 1e-9)
    .sort((a, b) => a - b);
  for (const d of candidates)
    if (bans.every((b) => d <= b.from + 1e-9 || d >= b.to - 1e-9)) return d;
  return null;
}

function shotFor(s: number, dy: number, input: CameraInput): ShotScale {
  const { h } = input.frame;
  // Where the bottom edge cuts the speakers, as a share of head-to-feet height.
  const cut = Math.min(
    ...input.characters
      .filter((c) => c.speaker)
      .map((c) => ((h - dy) / s - c.head.y) / (c.feetY - c.head.y)),
  );
  if (cut >= 1) return "full";
  if (cut >= 0.75) return "medium-long";
  if (cut >= 0.5) return "medium";
  return "medium-close";
}

/** The tightest camera that satisfies K2's constraints, or why none does. */
export function chooseCamera(input: CameraInput): CameraResult {
  const { w } = input.frame;
  const maxScale = input.maxScale ?? 3;
  const step = input.scaleStep ?? 0.01;
  const speakers = input.characters.filter((c) => c.speaker);
  let lastFail: CameraResult | null = null;
  for (let s = maxScale; s >= 1 - 1e-9; s -= step) {
    // Sides: no declared character cut by the side edges.
    const inside = input.characters.every((c) => {
      const l = cx(w) + s * (c.tight.x - cx(w));
      const r = cx(w) + s * (c.tight.x + c.tight.w - cx(w));
      return l >= 0 && r <= w;
    });
    if (!inside) {
      lastFail = { ok: false, reason: "sides" };
      continue;
    }
    // Face floor: every speaker's head box at least the floor.
    if (!speakers.every((c) => s * c.head.h >= input.faceFloorPx)) {
      // Smaller scales only shrink faces further.
      return { ok: false, reason: "face-floor" };
    }
    const iv = dyInterval(s, input);
    if ("fail" in iv) {
      lastFail = iv.fail;
      continue;
    }
    const dy = ankleSafeDy(s, iv.lo, iv.hi, input);
    if (dy === null) continue;
    const bound: Camera["bound"] =
      s >= maxScale - 1e-9
        ? "max-scale"
        : lastFail && !lastFail.ok && lastFail.reason === "sides"
          ? "sides"
          : iv.why;
    return { ok: true, camera: { s, dy, shot: shotFor(s, dy, input), bound } };
  }
  return lastFail ?? { ok: false, reason: "region" };
}
