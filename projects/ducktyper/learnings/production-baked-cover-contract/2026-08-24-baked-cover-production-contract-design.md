# Baked cover production contract — 2026-08-24

**Status:** ACTIVE · **Scope:** production contracts only

## Design

`bakedCover` belongs beside artifact requirements because it names an observable output
obligation, not a content-schema field. For MP4 it requires a positive opening duration and a
companion PNG proof; for a deck it requires slide zero plus a thumbnail PNG. A manifest records
the exact dedicated cover system that made the artifact.

The rendering layer owns behavioural proof: only it can confirm that the file was produced in
the same output run. The shared contract owns structural refusal: it prevents an invocation or
future CLI integration from declaring production valid without the cover obligation.

HUD has the only semantic correction: its cover component was present but never mounted into the
video timeline and the lead was zero. Mounting it at frames 0–29 and shifting the template/audio
by 30 preserves the authored sequence rather than overlaying/replacing a hook frame.

## Surface matrix

| Surface | Baked opening | Separate source | Proof in run directory |
| --- | --- | --- | --- |
| HUD | `HudCover`, 30 frames | `@sa/covers/videoCover` | `<post>_<ratio>_cover.png` |
| Episode | `EpisodeCover`, 30 frames | `still-cover.mjs` | `<slug>_cover.png` |
| Comic slides | `ComicCover`, slide 0 | carousel cover/thumbnail renderer | `<slug>_thumbnail.png` |

No physical duplication of a cover PNG into an MP4 is proposed. The requirement is the
Remotion cover segment at frame zero, with the PNG acting as durable provenance and review
artifact.
