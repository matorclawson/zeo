---
sow: ducktyper-engine-release-hardening
n: 12
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 668bedbc
done_when: 'PR #133 is merged byte-identically, engine/v0.1.7 passes its exact-tag workflow, its GitHub Release publishes, the canonical operations worktree proves immutable copied assets and fonts, and the full Node 24 acceptance slate exits zero and routes to Operator eyes.'
restaufwand: 2
abweichung: DISCOVERED-WORK
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'Operator release direction 2026-09-05'
branch: principal/dtp1/release-v016-production-slate-sow-12-20260905
depends_on:
  - 'sow: ducktyper-engine-release-hardening-SOW-11-v015-rescan-shutdown-held'
  - 'ruling: RULING-424'
issue_first: true
last_head_sow_repo: 042faa9803a7c24108cbef1dc7fd320c07ee5252
last_head_work_repo: 54c33d0ba59c27b92c8068491a78bd2745756665
last_host: matormini-01.local
next_three_acts:
  - 'Operator merges DuckTyper PR #133 after its exact-head GitHub gate passes; Principal does not self-merge protected trunk.'
  - 'Principal verifies merged blob identity, records v0.1.6 as published-but-not-acceptance-capable, and cuts engine/v0.1.7 from fresh merged trunk.'
  - 'Principal requires the v0.1.7 exact-tag workflow green, publishes it, provisions real copied assets and fonts, and runs the complete acceptance slate under Node 24.'
sow_worktree: /private/tmp/org-dtp1-release-v016-production-slate-sow-12-20260905
work_worktree: /private/tmp/ducktyper-dtp1-remotion-stub-cancel-render-20260905
standdown_cause: GATE-CLOSED
standdown_ground: 'DuckTyper PR #133 is remotely durable and fully gated, but protected trunk requires an external merge before the forward-only v0.1.7 tag may be cut.'
supersedes: 11
ledger:
  - claim: engine-v016-immutable-attested-published
    state: SHIPPED
    commit: ducktyper@05a0f00f57557214c3edfb424f6c1c07b5d389a6
    check: 'Annotated engine/v0.1.6 tag object d558303f60e06405b61eb65ebfa7261a8764068c is origin-durable and peels to the named commit; Actions run 33946736980 passed every step in 17m17s; the non-draft non-prerelease GitHub Release is published.'
    gate: 'git ls-remote tag object and peel; exact Actions terminal receipt; gh release view'
  - claim: engine-v016-production-slate-red
    state: FINDING
    commit: ducktyper@05a0f00f57557214c3edfb424f6c1c07b5d389a6
    check: 'make acceptance-slate from the immutable production worktree returned true exit 2 with 10 FAILED and 0 UNEXPECTED_PASS. Cover and slide entries reported the missing cancelRender export; episode and HUD entries refused unsupported Node v26.7.0.'
    gate: 'Real acceptance-slate packet daily-acceptance-v1-20260905053608; not inferred from the green release workflow'
  - claim: remotion-cover-alias-repair-remotely-durable
    state: HELD
    commit: ducktyper@54c33d0ba59c27b92c8068491a78bd2745756665
    check: 'PR #133 implements fail-closed cancelRender in the Playwright Remotion stub, exports it through the alias, and adds image-bundle to verify-ci. Direct throw behavior, the formerly-red image bundle, a two-brand Node 24 cover rehearsal, make verify-ci, and the protected pre-push gate all exit zero.'
    gate: 'PR #133 exact head; merge still required'
  - claim: generic-worktree-font-link-conflicts-with-release-materialization
    state: FINDING
    commit: ducktyper@05a0f00f57557214c3edfb424f6c1c07b5d389a6
    check: 'make worktree-provision created packages/assets/public/fonts as a symlink to SA_Media; make fonts-materialize then refused because the destination was not a real directory. Removing only the new symlink and rerunning materialization produced a real verified directory while git status stayed clean.'
    gate: 'Observed in the canonical v0.1.6 operations worktree; vault target was not modified'
---

# DuckTyper engine release hardening SOW-12 — v0.1.6 production slate held on forward repair

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HELD · **Lifecycle:** HANDOVER

## Outcome

`engine/v0.1.6` is the first DuckTyper engine release whose exact-tag workflow
passes the whole declared release contract after the asset and font repository
split. It is immutable, origin-durable, fully attested and published. It is not
an acceptance candidate: the first real production slate found a render path
that the declared release gate did not execute.

The failing path is the `@sa/image` Playwright bundle. `FontRegistry.tsx`
imports Remotion's `cancelRender`, but the local Remotion alias exported
`delayRender` and `continueRender` only. Every cover and slide build therefore
failed at bundle time. The same slate also ran under the host's Node 26 shell;
episode and HUD rendering correctly refused because the supported render lines
are Node 22 and 24.

PR #133 fixes the stub and the gate together. A required font failure now
throws through the alias instead of silently rendering fallback typography,
and `verify-ci` now builds the image bundle on every release attestation. A
Node 24 rehearsal rendered one Zero Employee and one ProfRod LinkedIn cover,
so the repair is proven through both brand paths rather than by compilation
alone.

## Hard-byte evidence

- `engine/v0.1.6` tag object:
  `d558303f60e06405b61eb65ebfa7261a8764068c`, peeled commit
  `05a0f00f57557214c3edfb424f6c1c07b5d389a6`.
- Actions run `33946736980`: every release step green in `17m17s`, including
  immutable SVG assets, 80 private font bytes, Compose, the source receipt and
  retained proof bundle.
- Published Release:
  `https://github.com/rodriveracom/ducktyper/releases/tag/engine/v0.1.6`.
- Production slate packet:
  `/Users/rodbot/Documents/SA_Media/acceptance/daily-acceptance-v1-20260905053608/contact-sheet.html`;
  `10 FAILED`, `0 UNEXPECTED_PASS`.
- PR #133 exact head:
  `54c33d0ba59c27b92c8068491a78bd2745756665`.
- Former failure now green: `npm run build-bundle -w @sa/image`.
- Recurrence gate now green: `make verify-ci` executes `[4a/6] image cover
  bundle` before the real eight-route Compose smoke.
- Two-brand rehearsal packet:
  `/Users/rodbot/Documents/SA_Media/acceptance/daily-acceptance-v1-20260905053951/contact-sheet.html`;
  both selected covers `RENDERED` under Node `v24.19.0`.

## Why the release workflow was green while production was red

The release workflow proved everything it declared. Its declaration omitted
the image package's bundle build, while that package's own `test` script says
there are no tests. TypeScript could see the upstream Remotion type surface;
only esbuild's alias substitution could reveal that the local stub surface was
short one export. The correction therefore adds the alias consumer itself to
the gate. A narrower import-presence assertion would merely create another
proxy.

## Provisioning seam retained for the next patch

Generic `worktree-provision` still assumes development semantics for fonts: it
links `packages/assets/public/fonts` to the mutable media vault. Released
operations require the opposite: a real directory containing the manifest-
pinned font package. The v0.1.6 production checkout was repaired safely by
unlinking only the just-created symlink and materializing the verified package;
its source directory was untouched and the Git worktree remained clean.

This is not folded into PR #133 because it is a separate lifecycle contract.
After v0.1.7 restores the publish path, the release provisioner should own the
ordering directly so a future operator never has to know which generic link to
replace.

## Honest boundary

PR #133 is green and remote, not merged. `engine/v0.1.6` remains immutable and
published but is never relabeled as a successful acceptance release.
`engine/v0.1.7` does not exist and is not authorized until the reviewed repair
lands on trunk. The full acceptance slate must run under Node 24; a two-entry
rehearsal is proof of the repaired path, not a substitute for the full slate.

## Resume pointer

Returning Master and Sparring read SOW-11, this SOW and org issue #412 comment
`5549776203` before touching the lane. Merge PR #133 at its reviewed head,
verify the merged blobs, then cut v0.1.7 forward. Only v0.1.7's own green
tag-owned run permits publication and only its complete production slate goes
to Operator eyes.

Channel audit: all decisions, findings and ruling requests from this release
incident are filed in the SOW chain: yes.
