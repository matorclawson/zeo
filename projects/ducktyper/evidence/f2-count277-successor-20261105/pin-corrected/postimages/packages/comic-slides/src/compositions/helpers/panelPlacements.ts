import { FACE_FLOOR_HEAD_PX } from "@sa/comic-primitives/legibility";
import { LayoutError } from "@sa/comic-primitives/layout/solver";
// The panel's balloon placements, computed exactly as the render draws them:
// the Comic Chat construction where the camera frames the panel, the C1
// solver otherwise. Moved out of PanelCore.tsx unchanged so the render path's
// Node-side checks (c3Ladder.ts's fold guard, org#730 Amendment 14 E4) compute
// the same placements the page draws, from one definition.

import {
  allocateExplanation,
  nativeEvidenceFontSize,
  nativeSpeechFontSize,
  evidenceReservationCandidates,
  type EvidenceBounds,
} from "./explanationAllocation";
import { charRectInPanel } from "@sa/core";
import { resolve, DEFAULT_GROUND_PLANE } from "@sa/core/staging";
import type { BubblePlacement, Rect } from "@sa/core";
import type { SfxNodePlacement } from "@sa/comic-primitives";
import type {
  Camera,
  Lane,
  XSlot,
  ScaleKey,
} from "@sa/comic-primitives/layout/solver";
import type { TypeSpec } from "@sa/comic-primitives/brand/typeSpec";
import type { PanelData } from "../../schemas";
import {
  trySolveComicChatPanel,
  type ComicChatRefusal,
} from "./comicChatBridge";
import {
  trySolveSingleSpeakerPanel,
  trySolveMultiSpeakerPanel,
  trySolveEffectTextPlacement,
  type AnchorsByKey,
  type ArchetypeContext,
  anchorsKeyFor,
} from "./solverBridge";
import { assertEverySpeakingLineHasASpeaker } from "./speakerValidation";

export interface ComputedPlacements {
  explanationBounds?: EvidenceBounds;
  placements: (BubblePlacement | null)[];
  allCharRects: Rect[];
  /** RULING-337 §1 — every distinct speaking character this panel's own
   *  solve resolved, so the caller can feed EACH back into
   *  CharacterAdapter's render at the SAME placement its bubble(s) were
   *  solved against. Empty when the panel has no speaking dialogue
   *  (caption/narrator-only — every character renders at its own authored
   *  lane/x, unchanged). Replaces the prior single-entry
   *  solvedSpeakerPlacement (RULING-310 §4 step 2) now that multi-speaker
   *  panels resolve real placements too. `scale` added per RULING-338
   *  defect-1: resolveCharRefForRender below must override ref_.size the
   *  same way it already overrides ref_.lane/ref_.x, or the render diverges
   *  from the head_hard the solver actually validated the tail against —
   *  see solverBridge.ts's SolveResult.resolvedScale doc comment for the
   *  full root-cause story (the S4 tail-on-eye regression). */
  resolvedSpeakerPlacements: readonly {
    characterId: string;
    lane: Lane;
    x: XSlot;
    scale: ScaleKey;
  }[];
  /** RULING-317 §4/item-2 — the solver-resolved sfxText rect (absolute
   *  panel px), when the panel has BOTH sfxText AND a resolved solve to
   *  place it against. `null` when no sfxText is authored, or (multi-
   *  speaker panels) there is no single headHard to solve effect text
   *  against yet — SfxNode falls back to its own hardcoded corner in that
   *  case (see its own doc comment). */
  sfxTextPlacement: SfxNodePlacement | null;
  /** org#730 Amendment 8 K2: how the scene layer frames the world (scale
   *  about the panel's top-centre, then a vertical offset). Absent on the
   *  solver path: the world is shown as authored. */
  camera?: Camera;
  /** Why the Comic Chat construction did not frame this panel, when it did
   *  not (the solver path ran). */
  chatRefusal?: ComicChatRefusal;
}

class SpeakerFrameError extends Error {}

/** The camera and a fallback must meet the same projected speaking-face floor.
 * Reaction-only figures keep their separate existing framing protection. */
function speakingFiguresFit(
  panel: PanelData,
  frame: { w: number; h: number },
  anchors: AnchorsByKey,
  result: ComputedPlacements,
): boolean {
  const speakers = new Set(
    panel.dialogue
      .filter((line) => line.type !== "caption" && line.type !== "narrator")
      .map((line) => line.character),
  );
  const camera = result.camera ?? { s: 1, dy: 0 };
  return panel.characters
    .filter((ref) => speakers.has(ref.id))
    .every((ref) => {
      const anchor = anchors[anchorsKeyFor(ref)];
      if (!anchor) return false;
      const placed = result.resolvedSpeakerPlacements.find(
        (entry) => entry.characterId === ref.id,
      );
      const r = resolve(
        { lane: placed?.lane ?? ref.lane, x: placed?.x ?? ref.x },
        anchor,
        DEFAULT_GROUND_PLANE,
        frame,
        placed?.scale ?? ref.size,
      );
      const left = frame.w / 2 + (r.head.x - frame.w / 2) * camera.s;
      const top = r.head.y * camera.s + camera.dy;
      const shoulder = anchor.shoulder
        ? r.tight.y +
          ((anchor.shoulder.y - anchor.tight.y) * r.tight.h) / anchor.tight.h
        : r.head.y + r.head.h;
      const bottom =
        Math.max(shoulder, r.head.y + r.head.h) * camera.s + camera.dy;
      return (
        [left, top, bottom, r.head.h * camera.s].every(Number.isFinite) &&
        r.head.h * camera.s >= FACE_FLOOR_HEAD_PX - 1e-6 &&
        left >= -1e-6 &&
        left + r.head.w * camera.s <= frame.w + 1e-6 &&
        top >= -1e-6 &&
        bottom <= frame.h + 1e-6
      );
    });
}

function computeForegroundPlacements(
  panel: PanelData,
  effectivePanelW: number,
  effectivePanelH: number,
  aspectRatio: string,
  fontSize: number,
  anchorsByKey: AnchorsByKey,
  typeSpec: TypeSpec,
  archetypeContext?: ArchetypeContext,
  ctaLockupBand = false,
  foregroundReservations?: readonly Rect[],
): ComputedPlacements {
  const allCharRects: Rect[] = panel.characters.map((ref_) =>
    charRectInPanel(ref_, effectivePanelW, effectivePanelH, aspectRatio),
  );

  assertEverySpeakingLineHasASpeaker(panel);

  // org#730 R4 step 3a: the Comic Chat layout where it already fits at the
  // authored placement (see comicChatBridge.ts for its named scope); every
  // other panel keeps the C1 solver below.
  const reservation = foregroundReservations?.[0];
  const cameraPanel =
    reservation && panel.characters.length === 1
      ? {
          ...panel,
          characters: panel.characters.map((ref) => ({
            ...ref,
            x:
              reservation.x + reservation.w / 2 < effectivePanelW / 2
                ? ("right" as const)
                : ("left" as const),
          })),
        }
      : panel;
  const chat = trySolveComicChatPanel(
    cameraPanel,
    effectivePanelW,
    effectivePanelH,
    fontSize,
    anchorsByKey,
    { ctaLockupBand, typeSpec, foregroundReservations },
  );
  if (chat.ok)
    return {
      placements: chat.placements,
      allCharRects,
      resolvedSpeakerPlacements: chat.resolvedPlacements,
      sfxTextPlacement: null,
      camera: chat.camera,
    };
  const chatRefusal = chat.reason;
  const frameFallback = (fallback: ComputedPlacements): ComputedPlacements => {
    const frame = { w: effectivePanelW, h: effectivePanelH };
    if (speakingFiguresFit(panel, frame, anchorsByKey, fallback))
      return fallback;
    // Feed the C1 solver's real placements back into the existing speech camera;
    // never magnify already-placed balloons or invent a second projection path.
    const resolvedPanel = {
      ...panel,
      characters: panel.characters.map((ref) => {
        const placed = fallback.resolvedSpeakerPlacements.find(
          (entry) => entry.characterId === ref.id,
        );
        return placed
          ? { ...ref, lane: placed.lane, x: placed.x, size: placed.scale }
          : ref;
      }),
    };
    const framed = trySolveComicChatPanel(
      resolvedPanel,
      effectivePanelW,
      effectivePanelH,
      fontSize,
      anchorsByKey,
      { ctaLockupBand, typeSpec, foregroundReservations },
    );
    if (framed.ok) {
      const result = {
        ...fallback,
        placements: framed.placements,
        resolvedSpeakerPlacements: framed.resolvedPlacements,
        camera: framed.camera,
        sfxTextPlacement: null,
      };
      if (speakingFiguresFit(panel, frame, anchorsByKey, result)) return result;
    }
    throw new SpeakerFrameError(
      "Speaking figures cannot meet the existing face/head-and-shoulders floor; reallocate this panel without shrinking text",
    );
  };

  const solved = trySolveSingleSpeakerPanel(
    panel,
    effectivePanelW,
    effectivePanelH,
    aspectRatio,
    fontSize,
    anchorsByKey,
    typeSpec,
    archetypeContext,
    foregroundReservations,
  );
  if (solved) {
    const placements = panel.dialogue.map((d) =>
      d.type === "caption" || d.type === "narrator" ? null : solved.placement,
    );
    const sfxTextPlacement = panel.sfxText
      ? (trySolveEffectTextPlacement(panel.sfxText, fontSize, solved, typeSpec)
          ?.rect ?? null)
      : null;
    return frameFallback({
      placements,
      allCharRects,
      resolvedSpeakerPlacements: [
        {
          characterId: panel.characters[0].id,
          lane: solved.resolvedLane,
          x: solved.resolvedXSlot,
          scale: solved.resolvedScale,
        },
      ],
      sfxTextPlacement,
      chatRefusal,
    });
  }

  // RULING-337 §1 — the multi-speaker dispatch (2+ characters, 1+ speaking
  // lines). Wires the ALREADY-BUILT two-speaker H3/H4/H5/H12 mechanism
  // (RULING-317 §5/item-5, proven by solver.test.ts's own S2 regression
  // fixture) to this real render call site for the first time.
  const multi = trySolveMultiSpeakerPanel(
    panel,
    effectivePanelW,
    effectivePanelH,
    fontSize,
    anchorsByKey,
    typeSpec,
    archetypeContext,
    foregroundReservations,
  );
  if (multi) {
    return frameFallback({
      placements: multi.placements,
      allCharRects,
      resolvedSpeakerPlacements: multi.resolvedPlacements,
      // Multi-speaker panels have no SINGLE headHard to solve sfxText
      // against yet (sfxText is authored per-panel, not per-speaker) —
      // SfxNode falls back to its own hardcoded corner, same as a
      // caption-only panel. Real per-speaker sfxText solving is not this
      // dispatch's own scope (sfxText has no speaker binding in the
      // schema — PanelDataSchema's sfxText is panel-level).
      sfxTextPlacement: null,
      chatRefusal,
    });
  }

  // Neither solver matched. Two real shapes reach here:
  //   (a) zero speaking lines (caption/narrator only) — legal, no
  //       placement needed at all; BubbleAdapter already renders these as
  //       edge bubbles with placement:null.
  //   (b) 1+ speaking lines but >2 distinct speaking characters — declined
  //       by trySolveMultiSpeakerPanel per its own header (no real
  //       archetype covers a 3rd distinct speaker; unreachable by any real
  //       content surveyed for this dispatch). A REAL build error, not a
  //       silent drop: assertEverySpeakingLineHasASpeaker above already
  //       guarantees a real character exists for each such line, so
  //       silently returning null placements would DROP authored dialogue
  //       from the render — worse than the legacy pusher it replaces, and
  //       exactly the kind of silent failure this whole ruling exists to
  //       make structurally impossible.
  const speakingLines = panel.dialogue.filter(
    (d) => d.type !== "caption" && d.type !== "narrator",
  );
  if (speakingLines.length > 0) {
    const distinctSpeakers = new Set(speakingLines.map((d) => d.character));
    throw new Error(
      `PanelCore.computePlacements: panel has ${distinctSpeakers.size} ` +
        `distinct speaking characters (${[...distinctSpeakers].join(", ")}) ` +
        `— no solver path covers more than 2 distinct speakers per panel ` +
        `(no archetype exists for a 3rd+ speaker). Split this panel's ` +
        `dialogue across more panels, or reduce to <=2 speaking characters.`,
    );
  }
  return {
    placements: panel.dialogue.map(() => null),
    allCharRects,
    resolvedSpeakerPlacements: [],
    sfxTextPlacement: null,
    chatRefusal,
  };
}

/** Mobile speech uses the existing head-and-shoulders camera contract.
 * Non-speaking figures retain their complete anchor/sticker envelope. */
function completeNativeFiguresFit(
  panel: PanelData,
  frame: { w: number; h: number },
  anchors: AnchorsByKey,
  result: ComputedPlacements,
): boolean {
  if (!panel.explanation?.evidence || panel.evidencePresentation !== "mobile")
    return true;
  if (!speakingFiguresFit(panel, frame, anchors, result)) return false;
  const speakers = new Set(
    panel.dialogue
      .filter((line) => line.type !== "caption" && line.type !== "narrator")
      .map((line) => line.character),
  );
  const camera = result.camera ?? { s: 1, dy: 0 };
  return panel.characters.every((ref) => {
    // A speaking shot intentionally frames head and shoulders. Keeping the
    // complete body here would force the fallback to shrink the face instead.
    if (speakers.has(ref.id)) return true;
    const anchor = anchors[anchorsKeyFor(ref)];
    if (!anchor) return false;
    const placed = result.resolvedSpeakerPlacements.find(
      (p) => p.characterId === ref.id,
    );
    const r = resolve(
      { lane: placed?.lane ?? ref.lane, x: placed?.x ?? ref.x },
      anchor,
      DEFAULT_GROUND_PLANE,
      frame,
      placed?.scale ?? ref.size,
    );
    const half =
      Math.max(r.screenX - r.tight.x, r.tight.x + r.tight.w - r.screenX) + 24;
    const left = frame.w / 2 + (r.screenX - half - frame.w / 2) * camera.s;
    const top = (r.tight.y - 24) * camera.s + camera.dy;
    const bottom = (r.tight.y + r.tight.h + 24) * camera.s + camera.dy;
    return (
      left >= -1e-6 &&
      left + 2 * half * camera.s <= frame.w + 1e-6 &&
      top >= -1e-6 &&
      bottom <= frame.h + 1e-6
    );
  });
}

export function computePlacements(
  panel: PanelData,
  w: number,
  h: number,
  aspectRatio: string,
  fontSize: number,
  anchors: AnchorsByKey,
  typeSpec: TypeSpec,
  context?: ArchetypeContext,
  ctaLockupBand = false,
): ComputedPlacements {
  const evidenceFontSize = nativeEvidenceFontSize(panel, fontSize);
  fontSize = nativeSpeechFontSize(panel, fontSize);
  if (!panel.explanation || !panel.characters.length) {
    allocateExplanation(panel, { w, h }, evidenceFontSize, typeSpec);
    return computeForegroundPlacements(
      panel,
      w,
      h,
      aspectRatio,
      fontSize,
      anchors,
      typeSpec,
      context,
      ctaLockupBand,
    );
  }
  assertEverySpeakingLineHasASpeaker(panel);
  const candidates = evidenceReservationCandidates(
    panel,
    { w, h },
    evidenceFontSize,
    typeSpec,
    fontSize,
  );
  for (const bounds of candidates) {
    try {
      const result = computeForegroundPlacements(
        panel,
        w,
        h,
        aspectRatio,
        fontSize,
        anchors,
        typeSpec,
        context,
        ctaLockupBand,
        [bounds],
      );
      if (!completeNativeFiguresFit(panel, { w, h }, anchors, result)) continue;
      const coversEvidence = panel.characters.some((ref) => {
        const solved = result.resolvedSpeakerPlacements.find(
          (entry) => entry.characterId === ref.id,
        );
        const worldRect = charRectInPanel(
          solved
            ? { ...ref, lane: solved.lane, x: solved.x, size: solved.scale }
            : ref,
          w,
          h,
          aspectRatio,
        );
        const camera = result.camera;
        const rect = camera
          ? {
              x: w / 2 + (worldRect.x - w / 2) * camera.s,
              y: worldRect.y * camera.s + camera.dy,
              w: worldRect.w * camera.s,
              h: worldRect.h * camera.s,
            }
          : worldRect;
        return (
          rect.x < bounds.x + bounds.w &&
          rect.x + rect.w > bounds.x &&
          rect.y < bounds.y + bounds.h &&
          rect.y + rect.h > bounds.y
        );
      });
      if (!coversEvidence) return { ...result, explanationBounds: bounds };
    } catch (error) {
      if (
        !(error instanceof LayoutError) &&
        !(error instanceof SpeakerFrameError)
      )
        throw error;
    }
  }
  throw new Error(
    "Evidence and reaction/speech cannot share this panel at existing lettering and face floors; reallocate the panel without losing source evidence",
  );
}
