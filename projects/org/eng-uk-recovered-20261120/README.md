> **Created:** 2026-11-20 · **Last-updated:** 2026-11-20 · **Status:** `DONE`

# Documents recovered from ENG-UK before its wipe

ENG-UK is being wiped and reinstalled, so it can host our local apps and macOS CI again. On 20 Nov 2026 the Architect scanned its disk read-only, over Share Disk at `/Volumes/Macintosh HD-1`. The project documents below were found nowhere else: not in this repository's history, not in the pomar repository, not on ZeoWorkCS. The operator approved keeping them here (20 Nov 2026).

Every file was screened for credential shapes: GitHub, Anthropic/OpenAI, Slack, AWS, Tailscale and HubSpot tokens, and private keys. None were found. Files are byte copies with their original dates. The checksums shipped with pomar-kit and the handoff were re-verified after copying.

| Folder | From ENG-UK | What it is |
|---|---|---|
| `cursor-plans/` | `riverar/.cursor/plans` | 121 Cursor plan files, Aug 2026 |
| `pomar-kit-20260923/` | `riverar/pomar-kit` | pomar SOW-01 charter rev 2, Mac host design review r3 and its addendum, a draft ruling, setup scripts |
| `pomar-handoff-20261009/` | `Shared/pomar-cc-r51-r52-handoff-20261009` | external adviser note r52; the seat migration bundle v1, unpacked from its zip (its own SHA256SUMS verifies) |
| `zeo-theory-dossiers/` | `riverar/Downloads/old` | research dossiers for theory modules C05 to C08, Aug 2026 |
| `module-sows/` | `riverar/Downloads/old/sows` | a 7-file SOW set: modules 3, 4a, 4b, 5, a release chore, a working agreement. `sows 2` was an identical copy |
| `visual-grammar-phaseAB/` | `riverar/Downloads/old/visual-grammar-phaseAB` | visual-grammar phase A/B docs, patches, source and house style |
| `sa-902-repair/` | `riverar/sa-902-repair` | two fixture notes (902, 916) |

These are records, kept as found. Where something here is still live work, its owning seat moves it into its own repository by its own PR.

Not kept here:
- the operator's personal files and event media, which went to the operator's own storage;
- the test-run copies of repository content, whose originals are on GitHub;
- the riverar working-copy edits, which the operator ruled not relevant.

The full inventory is at ZeoWorkCS `zeo-evidence/eng-uk-recovery-20261119/`.
