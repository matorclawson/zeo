# Native character authoring: source-v6 review checkpoint

sow: dt-animated-comics-SOW-01

The independent reviewer closed **ANIM-V5-F1 (static source review)** on the exact source-v6 correction. Platform explicitly selected this successor for source preparation in the existing receiving lane. Complete rendered-motion acceptance remains open.

The correction preserves character occupancy when a clipping shape has zero paint opacity. Clip geometry now has a separate measurement mode and cache identity; references and transforms retain that mode, while paint opacity, stroke and cardboard expansion apply to ordinary paint. Two regression tests cover direct clips and transformed references; ordinary invisible paint remains empty.

## Evidence and limits

| Checkpoint | Result |
| --- | --- |
| Exact source | 102 files over e787160d51319acc2d605f28946e406fe52b9e4e; only two files changed from v5 |
| Independent reconstruction | Reviewer, Platform and Comic reproduced exact pins and virtual tree |
| Correction review | ANIM-V5-F1 CLOSED_STATIC; no new finding in the bounded two-file delta |
| Owner focused checks | 42 tests, one rigging typecheck, formatting and strict lint passed |
| Command attribution | One formatter write followed by seven unchanged-source checks |
| Receiving inventory | Explicit v6 selection: 31 repair + 91 native + 62 HUD + 102 animated paths; 281 unique, five overlaps |
| Shared guide | All five shared source blobs unchanged; guide content retained with explicit successor inventory |
| Whole final-head gate / code commit / PR | Outstanding |
| Complete native playback / mobile audience review | Not run / not accepted |

Full patch: 527704 bytes, SHA256 `c3589025214ccdeda80fae9b14a9153b53db29e5394363fd48aaa664899ed315`. Virtual tree: `6f6c25b6c4cdad80da85a0c55140681a8b9a77ab`; this is not a source commit.

The [source manifest](../../../evidence/dt-animated-comics/2026-10-21-authored-native-source-v6-manifest.json), [focused qualification](../../../evidence/dt-animated-comics/2026-10-21-authored-native-source-v6-qualification.json) and [independent receiving checkpoint](../../../evidence/dt-animated-comics/2026-10-21-authored-native-source-v6-receiving.json) preserve the exact identities and scope. The prior [source-v5 report](2026-10-21-native-character-moment-bridge-source-v5.md) remains historical: its 215 tests and ten typechecks are not transferred to v6. Its 28 commands comprise one formatting mutation and 27 unchanged-source checks.

## Delivery still owed

The native character arm currently transports explicit hold-only tracks through moments Markdown, compiler, IR, dispatcher and shared occupancy. Native narration and LLMaLS native-track selection remain unfinished. Complete motion, seams, transitions, coordinated cast/prop staging and 360/320-width readability still require native rendering and consumer review. Static review does not establish animation quality.

The separate runtime-selection source checks stopped on an owner supervisor defect before tests. The original OS denial and failure evidence are retained. A supervisor amendment passed 18 harmless controls, including failure/timeout cleanup, early exit, stale or reused PIDs and sibling protection; its launcher proposal awaits Platform review before one corrected source-check attempt. No candidate retry or native rendering is implied by those probes.

Next acceptance checkpoints are the supported source-check retry and complete combined-source qualification, followed by native playback and consumer acceptance through the existing receiving process.
