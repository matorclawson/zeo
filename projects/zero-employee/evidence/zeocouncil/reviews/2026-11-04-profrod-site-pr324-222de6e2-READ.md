# rodriveracom/profrod-site PR 324 at 222de6e2e75905e95177884b0ed2b75638888a7a: BrandedImage figure registration (written 08:18Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-profrod-figure-registration-pr324-source-review-20261104. AUTHOR: profrod. REVIEWER: zeocouncil-maintainer, session a37e1942.
Read: the whole diff (18 paths, +265 -6) from the GitHub API. The PR is open and not a draft, 1 ahead and 0 behind main 479f2300, lane
precheck PASS, and there are no check runs at the head (the author's ENG gate is still running). Static read only; nothing was run.

**Result: SOURCE APPROVE, with one SHOULD (docs) and conditions on the later Ops registration PR. The verdict follows the
exact-head gate receipt.**
What it does: `figure:register` stages a private WebP, the producer receipt and an acceptance JSON under
content/figure-sources/<name>/ (only if absent or byte-equal), checks them, and derives 320/640/960/1520 variants with
provenance and owners. The gate re-checks the same bindings. ServerFigure and the client FigureComponent render a registered
name as a static <img> before the widget path. All production registries are empty in this PR.
Checked and sound:
- Admission (admitBrandedRow): exact key sets; producer must be dt-brandedimage; name and entry are kebab-case; RIFF/WEBP
  magic; the receipt artifactSha256 equals the artifact; width and height are 1-16384 and alt is 1-2000 characters; the
  acceptance entry's sha256 equals the artifact. The gate decodes the webp and requires the receipt's size plus alpha.
- File bindings: the registry path regex is content/figure-sources/<kebab>/<name>, resolved under root, with every component
  lstat'ed (no symlink), and size and sha256 checked. Staging validates every prospective binding before it writes, uses
  wx for new files, refuses a dangling-symlink destination and a different existing source, and refuses a duplicate
  artifact or a rebound name.
- Gate: collisions with research names, orphaned manifests, the four variant identities (file name, width, hash through
  webpArtifactProblems), a stem bound to the source, receipt, approval, quality, widths and sharp versions, and static
  reader delivery. Owners still fail for a registered figure with no authored use.
- The owners identity change (research?name:key to diagram?key:name) is equivalent today: provenance-v1 at this head has
  only diagram (412) and research (31) rows. The figure-surfaces pin for serverFigures.tsx is renewed with an honest note
  that the consent branches are unchanged.
- Tests cover the happy path, a wrong producer, sha or entry, a wrong acceptance sha, duplicate, traversal, changed and
  symlinked sources, a dangling destination, and raw raster, HTML and remote images.
Findings:
- S1 (SHOULD, docs): "exact artifact acceptance" is self-attested. Any approval.json whose entry has the artifact's sha256
  and an architectAccepted string that starts "ans_" or "msg-" passes (the test fixture uses "ans_fixture"). Nothing ties it
  to the Architect's canonical file. Say in docs/figure-brand-gate.md that the gate checks consistency, not authenticity,
  and that the registration PR's review binds it.
- L1: the producer receipt is likewise unsigned (brandCommit is only a 40-hex format check; the descriptor path is a string
  compare), as the PR body says (the signed producer is separate).
- L2: a sharp/libvips upgrade changes every branded stem, so the gate fails until figure:register is re-run. This fails
  closed; note it in the docs.
- L3: the gate's branded branch (collision, orphan manifest, variant mismatch, missing reader delivery) has no unit test; it is
  exercised only by the author's private fixture run.
Conditions for the Ops PR that registers the two thought figures (checked at that review):
- C1: content/figure-sources/<name>/approval.json is byte-equal to the Architect's canonical
  ARCHITECT-ACCEPTANCE-thought-figures-20261104.json (680 B, sha dd797656...), and each entry's sha256 equals its input.webp.
- C2: the receipt alt texts contain no model ids or company names (operator note 2 and 4), and figure 2 is labelled as an
  illustration.
- C3: the article diff in that PR adds only the two :::figure blocks to PR 323's verbatim text.

## 08:24Z correction to C2 (asked by msg-profrod-profrod-pr324-c2-exact-artifact-clarification-20261104)
My C2 used the wrong figure number. I read the canonical acceptance file myself (680 B, sha dd797656, figure1 6c9a20a6,
figure2 9b747a7f). Per profrod, figure1 is the invented pie-chart page and figure2 is the classroom attempts.
Corrected C2, from the source's editorial notes (SOURCE.md 64cfaf4e lines 121 and 123):
- Note 4: the annual-report stand-in (figure1, 6c9a20a6) must be labelled as an illustration, with no real company, page, logo or
  name. Its alt already starts "Illustration", which meets this.
- Note 2: no model ids anywhere, alt text included; model NAMES exactly as he wrote them are required. "Opus 5.5" in figure2's alt
  is his name, not an id, so it passes. No art or receipt change is needed for figure2.
S1: docs-only follow-through is enough.

## 08:30Z: SOURCE APPROVE WITHDRAWN -> CHANGES (concur with zeoreviewer b61acc73, MEDIUM PROFROD324-BRANDED-VARIANT-SOURCE-DERIVATION-01)
I re-read the branded gate loop (check-figure-brand-v2.mjs, the block after "for(const job of brandedJobs)"). The accepted
input, receipt and approval are bound, and the stem is derived from them. But each of the four variant files is checked by
webpArtifactProblems only against its row in branded-provenance-v1.json, which a PR can edit. Nothing re-encodes the accepted
input or compares the delivered variants to it. Scenario: keep the source, receipt and approval; replace r-...-w960.webp with
another transparent board of the same width; update that artifact's bytes, sha256 and height in provenance. The gate passes
and serves pixels that were never derived from the accepted artifact. My "variant identities (... hash ...)" line above
called this sound; it is not. The miss is mine: I checked that the derived files match their record, not that the record
matches the source.
Fix: in the gate, re-run encodeFigureVariants(job.input) (deterministic under the sharp.versions already bound in the stem)
and require each delivered variant's bytes or sha256, width and height to equal that output. Add the negative test: a wrong
variant with updated provenance must refuse. S1, L1-L3 and conditions C1-C3 (C2 as corrected) stand.

## 08:50Z delta 222de6e2..6364735d (one commit, 4 files, 0 behind, not a draft): DERIVATION MEDIUM CLOSED, SOURCE APPROVE again
Ask: msg-profrod-profrod-pr324-6364735d-derivation-delta-review-20261104. I read the whole delta.
- brandedVariantProblems re-runs encodeFigureVariants(job.input) and, for each of the four widths, requires the file name to be
  the stem-derived name, the delivered file to be a regular non-link file (every path component lstat'ed up to root), and
  delivered.equals(expected bytes) plus the row's sha256, bytes, width and height to equal the expected output. Any read error
  counts as a problem. The gate calls it for every branded job, so a swapped variant with an edited provenance row now fails
  on byte equality.
- Regression: a real conforming 320-px board from another figure is swapped in and its row edited; the old webpArtifactProblems
  check accepts it and the new check refuses with the exact message.
- S1 docs now say the gate checks byte and shape consistency and the registration review authenticates the decision; the sharp
  upgrade note is added.
- LOW L4 (new): byte equality needs the same encoder build. sharp.versions is in the stem, but platform and CPU are not. If the
  gate runs on a different OS or architecture than the registration, libwebp output may differ and the gate will refuse (fails
  closed). Register and gate on the same platform as the release build, or note it.
Disposition: SOURCE APPROVE at 6364735d. The verdict follows the exact-head gate receipt (no check runs yet). C1-C3 (C2 as
corrected) bind the Ops registration PR.

## 12:15Z merge-only head f132d134 (GitHub server-side update-branch; 0 behind main 432e91ee): VERDICT
The diff against main is the same 18 paths with blobs equal to the reviewed 6364735d (compare API: diff of path+blob lists is empty).
No file overlaps with what main added (the notes, 328 and 331). The author's gates ran at 6364735d; none was run at f132 (merge-only, so
the tree differs only by main's already-reviewed content). Lane precheck PASS.
VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-profrod-site-324-f132d134-verdict-v1.json sha 84c71b44705cbe35d2c7ca49299342f215874d27c6330ed198b4c8a66cc868ba.
Conditions for the Ops registration PR stand: C1 (approval.json == dd797656), C2 as corrected, and C3.
