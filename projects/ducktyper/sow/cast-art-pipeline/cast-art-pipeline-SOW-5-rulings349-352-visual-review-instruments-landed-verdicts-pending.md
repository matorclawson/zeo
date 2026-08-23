---
sow: cast-art-pipeline
project: ducktyper
n: 5
rev: 2
schema_rev: 17
incarnation: 22a35201
created: 2026-08-22
updated: 2026-08-22
supersedes: 4
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/ducktyper-master-session-20260822
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-work-session-20260822
branch: codex/2026-08-22-session
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 964f7247
requested_by: "RULING-349 item 0 and RULING-352, dispatched by Ducktyper Master on 2026-08-22"
resolved_by: "ruling: RULING-352"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The full registry has operator off-cast verdicts and every staged candidate has an explicit same-hand verdict before any promotion; achieved for the reviewed sheets, with all six candidates rejected and regeneration still owed"
restaufwand: 2
ledger:
  - claim: full-registry-off-cast-review-instrument-landed
    state: SHIPPED
    commit: "ducktyper@7ee4e123"
    check: "cast-art catalog-sheet rendered 107 reachable Mator, ProfRod, and Quackster variants into $SA_MEDIA_ROOT/tmp/ducktyper-master-session-20260822/ducktyper-registry-contact-sheet-20260822.png. Operator reviewed all 107 as offCast=false. Ten Quackster action/emotion variants remain explicitly placeholder=true because they reuse default art and require dedicated Recraft variants; default plus the three mouth shapes remain canonical art."
  - claim: candidate-same-hand-review-instrument-landed
    state: SHIPPED
    commit: "ducktyper@ddc2aaa9"
    check: "manifest-driven candidate sheet places every candidate adjacent to three same-character canonical references and exposes explicit reviewer verdicts without promotion or cache mutation. Operator reviewed all six candidates SAME HAND=false: every candidate drifted from the seed style. All six rejections are recorded in the review JSON; none may promote."
  - claim: operator-verdicts-recorded-not-inferred
    state: SHIPPED
    commit: "media review manifests, 2026-08-22"
    check: "Registry: 107/107 explicitly reviewed offCast=false by operator, with Quackster placeholder debt preserved. Candidate sheet: 6/6 explicitly reviewed sameHand=false by operator. These are direct operator verdicts, not stream-eye substitutions."
  - claim: character-specific-recraft-style-locks-landed
    state: SHIPPED
    commit: "ducktyper@9efb69b5"
    check: "Separate ProfRod, Mator, and Quackster identity profiles combine with a shared flat-2D sticker house style and action-only substitution; dedicated negative prompts, model-aware prompt limits, and transparent SVG reference rasterization land before network calls. Mator and Quackster asymmetry/orientation invariants are explicit rather than inferred from ProfRod. cast-art 61/61, typecheck, strict lint, and diff-check green."
  - claim: first-style-locked-paid-pair-rejected-not-promoted
    state: FINDING
    commit: "media staging keys 1058fd4e and 1ac5532f"
    check: "One ProfRod tipping-hat and one Quackster shocked candidate generated with live Recraft credentials and rendered beside canonicals at $SA_MEDIA_ROOT/tmp/ducktyper-master-session-20260822/r352-style-lock-new-candidates.png. Operator rejected both SAME HAND=false: ProfRod invented a moustache and wrong sweater lettering/font with palette/style drift; Quackster improved slightly but still failed exact style/color fidelity. Both verdicts are recorded reviewer=operator; neither promoted."
  - claim: recraft-identity-drift-root-cause-and-fail-closed-correction
    state: SHIPPED
    commit: "ducktyper@5bff9777"
    check: "No further paid calls. Trace proved ProfRod used a pose asset rather than registry default; Quackster used default; each request attached one reference and review-sheet canonicals were never provider inputs. The accepted V4.1/.35/no-style path empirically drifted and returned fully opaque output. ProfRod palette delta 15.39 failed band 8; Quackster delta 7.04 passed despite operator style rejection, proving palette alone insufficient; edge density also drifted. Adapter now fails closed on exactly one registry default.svg, canonical path/hash provenance, multipart image part (no image_url/images), recraftv3 raster, strength <=0.2, and transparent output. Focused 17/17, typecheck, strict lint, diff-check green."
  - claim: canonical-only-v3-proof-rejected-on-alpha-before-staging
    state: FINDING
    commit: "ducktyper@964f7247"
    check: "Operator authorized one corrected proof with one example only. The request attached exactly packages/assets/src/assets/quackster/default.svg, n=1, recraftv3, multipart image, strength 0.2, and no multi-image style set. One paid provider call completed, but the provider returned an opaque image; the fail-closed alpha gate refused to stage it, so there is no reviewable candidate and no promotion. No second paid call was made. The same commit compacts the V3 prompt beneath its 1000-byte hard limit and removes two erroneous ProfRod invariants before any ProfRod retry: moustache and the action-specific fedora; the protected sweater mark is now canonical `Rod`. cast-art 62/62, typecheck, strict lint, and diff-check green."
open_questions: []
next_three_acts:
  - "decide a separately reviewed alpha strategy before another paid call: provider-native background removal/post-process, or retain an opaque diagnostic solely for SAME HAND review; do not weaken the promotion gate silently"
  - "operator supplies exact action blocks for the nine remaining Quackster placeholders; do not infer them from variant names"
  - "generate and review remaining variants; promote only candidates receiving operator SAME HAND=true"
---

# SOW — RULING-349/352 visual-review instruments shipped; operator verdicts recorded

The two defect classes now have the visual instruments their rulings require. Neither
uses SVG text grep as a proxy for depicted content. The registry sheet covers every
currently reachable variant; the candidate sheet uses the real staging manifest and
places three canonical same-character references beside every candidate.

The operator reviewed the artifacts. All registry entries are free of off-cast content,
while ten Quackster variants are confirmed default-art placeholders requiring dedicated
generation. All six staged candidates fail same-hand fidelity and are recorded rejected;
the candidate path cannot promote, copy, or mutate registry/cache state.
