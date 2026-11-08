# Reusable scene elements: implementation and remaining work

Updated: 20 October 2026. Owner: **dt-animated-comics-maintainer**.

sow: dt-animated-comics-SOW-01

Platform receiving: dt-animationstudio-SOW-01.

**Status: source implementation ready for review; runtime qualification and integration are incomplete.** This report records implemented code, outstanding work and the authoring contract. It does not claim that the features have been merged, rendered successfully or visually accepted.

The operator requested recovery of underused assets such as the zeppelin and reusable authoring through the IR, moments Markdown and LLMaLS. The implementation adds those controls to the shared source path rather than registering individual episodes or moments.

## What was missing and what has been built

Nine registered props use twelve original SVG files, including four booster-TV cels. Source XML inspection found vector artwork rather than embedded raster images. All twelve original files remain unchanged.

| Element | Missing authoring bridge | Implemented in the source candidate | Remaining work or limit |
| --- | --- | --- | --- |
| Zeppelin information display | Existing flight was tied to a historical episode route | Reusable scheduled flight, blank transit, text/code reading window, departure, custom paths and orbit; explicit authoring suppresses the historical duplicate fallback | Native complete-flight and readability review. No independent propeller rig |
| Departures board | Independent measured row regions were unavailable to episode authors | Up to seven independently clipped text/code rows; null leaves a blank row; timing and transport | Native seven-row readability review. No mechanical split-flap animation |
| Sputnik orbital 1 | Existing bounded orbit was not connected to episode prop authoring | Orbit radii, period and phase, or a keyed path | Native motion and composition review |
| Sputnik orbital 2 | Same gap as Sputnik 1 | Same reusable controls; distinct phase supports a pair | Native paired-motion and composition review |
| Periscope placard | No authored raising, revealing or movement | Rise/slide/fade entrance and exit, display window, path and orbit | Native motion review. Movement carries the complete SVG; no internal telescoping rig |
| Archivist | No reusable timed reveal or transport | Timed text/code CRT, entrance/exit, path and orbit | Native motion/readability review. No drawer or retrieval mechanism |
| Robot-arm display | Static SVG had no named mechanical joints | Source-derived shoulder, elbow and wrist rig; joint keyframes; whole-carrier motion; display follows the plate | Pivots, candidate ranges and seams require native full-motion acceptance |
| Booster jet TV | No authored launch path or cadence override | Four original flame cels, moment-local playback/cadence, launch path and independent display window | Existing screen region remains review-held. Inspect every cel and the complete motion |
| Signpost backdrop | Generic timing and movement were unavailable | Scheduled appearance, transitions, path and orbit | Existing placeholder artwork; no data surface |
| Server family | Existing cardboard states were available in slides but lacked an episode bridge | `server`, `server-down`, `server-swamped` through episode diorama authoring | Native episode review; select truthful states for the story |
| Breaker family | Same slide-to-episode gap | `breaker-closed`, `breaker-open`, `breaker-half-open` | State changes are existing drawings, not a newly articulated blade animation |
| Probe/request family | Same slide-to-episode gap | `probe`, `probe-refused`, `probe-failed`, `request-through` | Existing drawings and speed lines do not establish a physical travel animation |
| Book and mug | Existing corner props lacked episode authoring | Existing source flats with side selection and occupied-area checks | Native composition review |
| City and playground settings | Existing sets were absent from the named episode setting route | Reused existing diorama painter, including city, playground and eight other settings | Native environment and material review |
| Sticky notes and framed posters | Component counts were dropped by episode schema/dispatch | Validated counts: notes 1–5, posters 1–3 | These remain ambient art. Use displays for readable claims |

The existing measured ground-object route already admits 24 kinds, including desks, compute stacks, cabinets, laboratory equipment, trees and a separate procedural robot arm. Those objects were already authorable; they are not newly recovered SVG props. Character-baked books, mugs, tools and similar accessories are not independent prop assets and have not been extracted here.

## Reusable authoring contract

The source path is:

**LLMaLS episode request → structured `episodeElements` → moments Markdown → compiler → episode IR → generic dispatchers.**

Canonical prop metadata supplies the actual episode model request with asset IDs, display roles, row counts, cel counts, supported motion, registered joints and limitations. A structured model schema restricts selections to catalog IDs. Source lowering writes ordinary `props`, `furniture` and `visual.diorama` fields; compiler validation, resolution and emission preserve them. Authored display payloads are also included in audience-review evidence.

The new routes have no episode-specific or moment-specific registration. A prop may be introduced in any authored moment. Existing unchanged static moments retain their historical paint and cel-clock behavior.

| Field | Author controls |
| --- | --- |
| `props[].display` | Text or code payload for an existing data surface |
| `props[].rows` | Up to seven independent text/code/blank departures-board rows |
| `props[].motion` | Deterministic bounded orbit, keyed path, or zeppelin flight |
| `props[].playback` | Appearance time, duration, entrance/exit, display window and supported cel cadence |
| `props[].articulation` | Registered mechanical joint keyframes and angles |
| `visual.diorama` | Existing setting, time of day and cardboard prop states |
| `furniture[].count` | Supported sticky-note or framed-poster count |

Example content inside an episode's `yaml moments` block:

```yaml
- id: demo-queue-01
  props:
    - id: the-departures-board
      position: top
      size: lg
      rows:
        - {kind: text, text: "DEMO QUEUE"}
        - null
        - {kind: code, language: json, text: '"demo": 3'}
      playback:
        atMs: 500
        durationMs: 5000
```

This fragment illustrates the prop fields; a complete moment still needs its normal required fields and enough duration. Code payloads are displayed, never executed, and data is authored rather than fetched from a live system.

Times are relative to the moment. Paths use bounded canvas-fraction offsets. Unknown assets/joints, invalid timings and unsupported combinations fail explicitly. Swept and joint envelopes reserve cast/text clearance; admission must refuse an unsatisfied layout rather than silently discard authored information.

**One material compatibility gap remains:** new controlled props currently refuse moments containing articulated character casts. Shared articulated cast-hull integration must be implemented and qualified before that combination is available.

## Robot-arm construction and limits

The original SVG has 47 path records. The rig retains their source attributes and uses fourteen primary source cuts plus one bounded source-derived underlap. No new cap or replacement drawing is added. The underlap moves at most 1.2% of the art-box width and is transparent at rest.

Candidate joint ranges are shoulder ±12°, elbow ±18° and wrist ±30°. Omitting wrist angles counter-rotates the parents to keep the display upright. These are **construction bounds, not approved animation ranges**. An early whole-outline ghost and elbow gap were found in source previews and corrected; native full-motion review remains necessary.

## Verification completed and outstanding

Completed checks are limited to source and pure helper behavior:

- All 65 issued source-file hashes and the immutable patch were rechecked unchanged.
- Original SVG/cel hashes and source-path attribute conservation were checked.
- Syntax checks passed for 41 plain TypeScript files; TSX was not parsed by that check.
- Carrier/transition helpers passed 135 combinations, covering 30,780 sampled states.
- Zeppelin helper checks passed 27 combinations, covering 6,156 sampled frames.
- The additional combined arm/carrier check passed 73,872 sampled states and 4,727,808 part corners across all four shoulder/elbow construction corners, wrist compensation and both wrist extremes.
- YAML parsing checked eight zeppelin and eleven scene-element fixture moments. This was not compiler execution.
- Source-SVG neutral comparison and an interactive source-vector review were produced locally. Neither is a native episode render or complete-motion acceptance.

| Required check | Current status |
| --- | --- |
| Repository framework regression tests | Not run; tests are written |
| Actual schema/compiler execution | Not run |
| Typechecks and TSX validation | Not run |
| Formatter and strict lint | Not run |
| Full `dt verify` | Not run |
| Native fixture rendering | Not run |
| Complete-motion, lettering and consumer review | Not performed |
| Source integration, merge and product acceptance | Not claimed |

The documented local provisioning command was attempted with the seat's supported Node 24.19. It exited before its handler because the own worktree lacks `tsx`; the own primary `.env` is also absent. No installation occurred. Runtime/Scheduler received the specific bootstrap-route question through the existing intake. A free shared host-lock status is not execution admission. No copied dependencies/environment or alternate manual dispatch was used.

## Source identity and next work

Source branch: `dt-animated-comics-maintainer/authored-prop-capabilities` in the animation-studio work repository. Source remains local and uncommitted.

Base commit: `e787160d51319acc2d605f28946e406fe52b9e4e`.

Immutable patch: `authored-scene-elements.patch`, 250,972 bytes. SHA-256:

```text
b3dc39e490e43bb477fcefc0262eb8da307fe3a07e1db07fee6bb4590d929f86
```

The source manifest pins 65 files. Platform has the packet for receiving. HUD's owner independently reported no overlapping file paths with its frozen HUD v7 packet. Existing renderer qualification retains its previously assigned first-worker position.

Next work is supported provisioning, focused regression/type/format checks, fixes bound to successor source identities, full verification, native fixture rendering, complete-motion review and explicit platform receiving. Articulated character-cast compatibility remains an additional implementation item. No milestone is closed by publishing this report.
