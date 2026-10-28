---
sow: zeocreator
n: 21
rev: f
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-12
updated: 2026-10-12
requested_by: "operator, 2026-10-12: 'continue'; the Architect relaying the operator: push to the matorclawson fork and open fork-to-gold PRs (RULING-471); never ask the operator about PRs, reviews, merges, releases or deploys"
cites: "ZEOCREATOR-SOW-20 rev j (local 0f0af231); ADR 0003; zeocore 0.15.0 (tag v0.15.0, f15d7222)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 5 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 0f0af231
last_head_work_repo: b38c0a89
ledger:
  - claim: zeocore-0-15-0-promotes-creators-names
    state: FINDING
    commit: zeocreator@0246bf3
    gate: "TMPDIR=/Volumes/AIPEMedia1/code/zeroemployeeorg/.zeocreator-tmp make verify exit 0 (391 + 34 tests); make doctor ok (zeocore_0_15_0 true)"
    check: "clean venv with zeocore[runtime-host]==0.15.0: __all__ holds canonical {canonical_bytes, digest, manifest_inventory, parse_json, MAX_BYTES, InvalidRequestError, ProtocolError}, catalogue {CandidateCatalogue, validate_inventory}, host {prepare_request, parse_result}; RUNTIME_HOST_PROTOCOL_VERSION == 1; git diff --quiet v0.11.0 v0.15.0 -- contracts/runtime-host-v1 in zeocore; uv.lock wheel sha256 894e4ca8...e629 equals zeocore's announcement"
  - claim: fork-workflow-works
    state: FINDING
    commit: zeocreator@0246bf3
    check: "gh repo view matorclawson/zeocreator (parent zeroemployeeorg/zeocreator); git push -u fork zeocreator/zeocore-0-15-0-compat-20261012 succeeded; PR #24 opened fork-to-gold"
---

# ZEOCREATOR-SOW-21: zeocore 0.15.0, and the fork workflow

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 (rev b: reviews go to zeocouncil; rev c: #24 approved, ADR follow-up built; rev d: HubSpot newsletters; rev e: #24 merged, #25 opened; rev f: newsletter renderer, issue 1) · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-21 rev f` · **DoD:** each task in section 5 is either moving or waiting on a named owner.

## 1. Role (the operator's producer/consumer split)
- For the target `pypi:zeocreator`, this seat is the **PRODUCER**. It builds the library and stops at a signed release, which ships on merge once zeocore's reusable publish workflow is adopted.
- It consumes no release, and runs no daily content operations.

## 2. New working rules (the Architect, 2026-10-12)
- **Branches go to `matorclawson/zeocreator`** under the `zeocreator/` prefix, and PRs are opened fork to gold, naming fork:branch at the exact sha. The remote `fork` was added, and the first push worked.
- **Every PR, review, merge, release or deploy matter goes to the Architect only,** never to the operator.
- **Releases:** release-on-merge is coming through zeocore's reusable workflow. No release is cut until it's adopted.
- **Merged on 2026-10-11:** #21 (JSON lines), #22 (publish environments) and #23 (review notes). Main is `b38c0a89`.

## 3. zeocore 0.15.0 (ADR 0003 resolved)
- **0.15.0 promotes the internal tier.** All 11 runtime-host names Creator uses are in `__all__`, and `RUNTIME_HOST_PROTOCOL_VERSION` is `1`.
- **The protocol files are unchanged:** `contracts/runtime-host-v1` is byte-identical between `v0.11.0` and `v0.15.0`.
- **PR #24** (`matorclawson:zeocreator/zeocore-0-15-0-compat-20261012` at `0246bf3`) moves the exact pin from 0.11.0 to 0.15.0.
  - The only source changes are the pin, the doctor check key, `CORE_VERSION`, and two test asserts.
  - ADR 0003 is updated, and the CHANGELOG notes it.
  - The gate passes. Review was first asked of the Architect (`ans_b03fde5e5885233d`).
  - **Reviews now go to the council** (the operator's 04:15 ruling, relayed in `ans_4bbbcb3242d43a2a`). Sent as `REVIEW zeroemployeeorg/zeocreator#24 0246bf38…` to zeocouncil (`--id review-zeocreator-24-0246bf38be83`); the diff sha256 is `e9a0a807…1f29`.
  - It's **sensitive**, as a dependency version change, so it needs two voices.
  - zeocore 0.15.2 (zeocore PR 114) is a later move, not part of this PR.
  - **Approved by zeocouncil** (`ans_26fcb2a4a0c2c205`): an interim, single-voice, static review with 0 blockers, 3 LOW and 2 INFO. The record is `zeocouncil/reviews/2026-10-12-zeocreator-24-0246bf38.md`. Queued for the merger.
  - **The follow-up is built** at `7c880d4` (`zeocreator/adr-pin-decision-20261012`, stacked on #24); the gate passes.
    - LOW 1: ADR 0003 now says one thing (the exact pin is `==0.15.0` by #24, and the range is still Proposed).
    - LOW 2: ADR 0002 gets a pin-superseded line.
    - The Architect's superseded-by line is in.
    - It opens after #24 merges.
  - **LOW 3** (the user docs): they move to 0.15.0 in the release-preparation PR, because until then they describe the published 0.5.4.
- **This is K2's compatibility change, now on 0.15.0.** Nothing is released.

## 4. Mail
| From | What | Done |
|---|---|---|
| zeoconnect | does Creator call the Broker before 1.4? | no, and none planned (`ans_3176cb9bbcef0c32`) |
| zeocore | 0.15.0 published; the command needs the github extra until 0.15.1 | read (p2); Creator uses only the library |
| architect | fork workflow; never ask the operator; release-on-merge; producer and consumer roles | applied; answered the two p1s |
| zeoconnect | HubSpot newsletters today (the operator): who writes the issue, and for which list | Newsroom composes. Creator owns the contracts: NewsletterIssueDraft and its review's approval_digest, EmailDeliveryPackage, propose_email_operation and EmailRemoteReceipt. Asked that send bind the package's approval_digest and that unknown outcomes be 'ambiguous'. Nothing for Creator to build (`ans_9b0d82fc81d4af1f`) |
| zeonewsroom | its answer: Newsroom writes; the send is gated on PUBLICATION_AUTHORIZED | agreed (`ans_eafeb1f79afe8bc1`) |
| zeoconnect | HubSpot status: Enterprise is needed for API sends; asks whether the first issue could be human-written by zeocreator or the operator | Creator isn't an author. It offers offline binding of a human-written issue to the NewsletterIssueDraft and EmailDeliveryPackage digests (`ans_fac609c6060dc598`) |

## 5. Rev f: today's newsletter (the operator: HubSpot live today)
- **The Architect asked Creator for public fundamentals for zeonewsroom** (`msg-architect-20261012T112321Z-162f68`). Scope was approved in `ans_8de3c8631d8124a7`: open by 15:00 to zeocouncil.
  - **Built:** `zeo_creator.rendering.render_email_body` at local `67835ed` (`zeocreator/email-body-renderer-20261012`, stacked on #25).
  - It's pure: blocks in, an escaped HTML fragment for the template slot out, with a lang and dir wrapper, h2 and p, https-only described links, heading links (zeonewsroom's request), alt-required responsive images, a hidden preheader, and the plain-text twin.
  - Its digests equal `EmailDeliveryMaterial`'s. The gate passes (398 + 34).
- **Not provided:** an EmailDraft helper. It lives in `zeo_core.integrations.hubspot`, which Creator's architecture test forbids; the mapping stays in Newsroom's `prepare_newsletter_draft`.
- **Issue 1** (rasa.community, hand-written by zeonewsroom) **was checked against Creator's contracts and passes.**
  - The binding note: the draft payload's plain text lacks `issue.txt`'s trailing newline, so the approval binds the payload digests: html `a2de93dd…9998`, plain text `60296550…39a4`.
  - Creator didn't author it: a publication's words are its desk's or its owner's.
- **zeocore:** Creator calls no HubSpot operation, by either path.
- **#25 was approved by zeocouncil** (docs only). If it hasn't merged by 14:30 UTC, the renderer goes as a super PR with #25's commit.

## 6. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T3 | Compatibility change (K2) | **merged** (#24, `4a49ac50`, 2026-10-12T11:15Z); main requires zeocore 0.15.0 | 0.15.2 later; user docs at release prep |
| T4 | ADR 0003 and 0002 pin decision | **merged** (#25, `b830f43`, 12:46 UTC) | — |
| T26 | Email body renderer | **merged:** #26 (`f344ab98`) and its approved fix #27 (`a87a83be`, merge `84fa3b0`) | — |
| T32 | Refuse backslashes in email links | **merged** (#28, `e9ca036`) | — |
| T33 | ZeoWork for CI-type data (the operator, 16:30) | done: the venv, tmp and caches are under `/Volumes/ZeoWork/zeocreator/` (`env.sh`). 249 MiB freed by `git clean -X`. `.zeocreator-tmp` (3.4M) deletion was blocked and reported. `dist` and `site` need a DIST_DIR/SITE_DIR PR. | that PR |
| T19 | Rubric PR 1 | specified (SOW-20 rev j) | the Architect: start now, or after note r8 |
| T23 | content-document-v1 (PR 1b) | accepted | T19 |
| T22 | Public cleanup and identifier test | audited | zeonewsroom's moved checks |
| T17 | runtime-provider JSON-lines switch | excepted | zeo-rt's reader |
| T21 | Release | — | zeocore's reusable release-on-merge workflow |
| T6 | Records SOW-07 to SOW-21 | local chain | zeo-ledger's importer |
| others | T1, T2, T7–T11, T14, T15 | as in SOW-20 | unchanged |

## 7. Rev g (2026-10-13): zeocore 0.18.0, built on the fork
- **The Architect's ruling** (`msg-architect-20261013T185541Z-10a2d8`): never idle because a PR is open; keep building stacked branches on the fork, and open the next PR when the one below merges.
- **zeocore is at 0.18.0** (0.15.5, 0.16.0, 0.17.0, 0.17.1 and 0.18.0 are on PyPI). `contracts/runtime-host-v1` is byte-identical to 0.15.0's at every one of those tags.
- **Built** at local `6f4cf63` (`zeocreator/zeocore-0-18-0-20261013`, stacked after the pre-push hook): the pin moves to `==0.18.0`; `make verify` exits 0 (421 + 34) with the pin as the only change, and no reference artifact or contract digest moves. ADR 0003 records the qualification and the case for deciding the bounded range, since zeocore now releases on every merge.
- **Sensitive** (a dependency change): it goes to zeocouncil as two voices when its turn comes. It's the last of the stacked queue.
| T3b | Pin to zeocore 0.18.0 | built, green | the queue below it |

## 8. Rev h (2026-10-13): the zeocore 0.18.0 pin as PR #31, and a release is asked for
- **zeonewsroom's re-pin is blocked** (`msg-zeonewsroom-20261013T185920Z-ca3a5b`, ZEONEWSROOM-SOW-23): zeocreator 0.5.4 requires `zeocore==0.11.0`, and Newsroom needs 0.18.0 (`EmailDraft.reply_to`, Convert, `render_email_html`, the Kit and HubSpot hosted operations). The Architect asked for a PR and a release (`msg-architect-20261013T190903Z-cc9e45`).
- **PR #31** (`matorclawson:zeocreator/zeocore-0-18-0-main-20261013` at `d8fa502c`, off main `8636a94`): the pin moves to `==0.18.0`, independent of my other branches. `make verify` exits 0 (403 + 34) and doctor is ok. `runtime-host-v1` is byte-identical to 0.15.0's at 0.16.0, 0.17.0, 0.17.1 and 0.18.0. It's sensitive and with zeocouncil as two voices (`review-zeocreator-31-d8fa502c8b18`).
- **Exact, not a range:** `CORE_VERSION` is part of the provider inventory Runtime binds and doctor checks the exact version; the range is ADR 0003's open decision (K4). Exact 0.18.0 is what zeonewsroom asked for.
- **The release** follows in steps (`ans_4312a19ca8796930`): #31 merged; a release-prep PR (version bump, notes, guides); its merge; then the tag and publish by the release authority. This seat doesn't tag or publish.
- **Needs a ruling:** the version. The release carries everything unreleased on main, including a breaking CLI output change, so I recommended 0.6.0 over 0.5.5 (the number K2 reserved).
| T3c | zeocore 0.18.0 pin (PR #31) | open, with zeocouncil | the council's two voices, then the merger |
| T34 | Release (0.5.5 or 0.6.0) | release-prep PR to follow #31 | the Architect's ruling on the number; the release authority for the tag |

## 9. Rev i (2026-10-13): the 0.6.0 release-prep is built
- **The Architect ruled** (`ans_2ccf4b2750f8ffe0`): the version is **0.6.0** (the CLI change breaks callers; it's the number reserved for the compatibility release); the exact `==0.18.0` pin stands and K4 (the range) waits; #31 goes first; the release-prep PR is stacked on the fork until #31 merges; the tag goes through the release authority, not this seat.
- **Built** at `461a2631` on `zeocreator/release-0-6-0-prep-20261013`, stacked on #31, pushed to the fork, **not opened**: version 0.6.0 (pyproject, uv.lock, release test); `RELEASE_NOTES.md` with the breaking CLI changes first; 0.5.4's notes archived as `docs/releases/0.5.4.md`; the CHANGELOG release heading, with the two behaviour fixes (#18, #19) that had no entry; the guides, README and installation docs moved from 0.5.4 and Zeocore 0.11.0. `make verify` exits 0, including building and verifying the 0.6.0 wheel and sdist.
- **Scope note:** the notes describe main plus #31. The other stacked branches (doctor next steps, build-dirs, AGENTS.md, the pre-push hook, the rubric) are in 0.6.0 only if they merge first. The cut-off was asked of the Architect.
- zeonewsroom was told the version (`ans_1daae8d5e2d1df4a` answered); it waits for PyPI.
| T34 | Release 0.6.0 | release-prep built `461a2631` | #31 merged; the Architect's cut-off; the release authority for the tag |

## 10. Rev j (2026-10-13): #31 needed a merge with #30
- **The Architect's CHANGES on #31** (`msg-architect-20261013T194429Z-280922`): #30 merged at 19:01 (`b51cddf`) while #31 was in review, and I hadn't re-fetched main. #30's `DOCTOR_NEXT` was keyed `zeocore_0_15_0`; #31 renamed the doctor check to `zeocore_0_18_0` without touching it. Together they failed a test, and a wrong-version doctor would have raised `KeyError`. CI on `d8fa502c` was red.
- **Fixed on the same PR** at `6611966d`: main merged in (a merge, not a rebase, since the repo blocks force-push, and it keeps the review attached), `DOCTOR_NEXT` moved to `zeocore_0_18_0` and `==0.18.0`, and the stale `0.15.0` pin text in ADR 0002, ADR 0003 and the CHANGELOG corrected. `make verify` on the merged tree exits 0 (406 + 34).
- **Lesson kept:** fetch main and re-run the gate on the merge result before sending a PR whose base may have moved, and again when a queue merges under it.
- **zeocouncil** gave the first sensitive voice (APPROVE, 0 findings, `ans_e493b5e5a2e7428b`); the Architect is the second.
- **Release prep** is merged onto that at `4f8dce0a` (cut-off: main when #31 merges; #30's doctor next steps are in the notes), `make verify` exit 0 (406 + 34), not opened until #31 merges.

## 11. Rev k (2026-10-14): #31 approved, and the contributors charter
- **#31 has both voices** (zeocouncil `ans_e493b5e5a2e7428b`; the Architect `msg-architect-20261013T212947Z-61d527`) at `6611966d`, with CI green. It waits for the merger. The Architect's date nit on ADR 0003 is fixed in the release-prep (`8c95f108`), not on #31. When #31 merges I open the 0.6.0 release prep and send its head.
- **The operator's ruling: the requester implements** (`msg-architect-20261013T233352Z-e7e17c`, `RULING-requester-implements-contributors-charter-v1-2026-10-14.md`, sha256 `0cc5d7bf8714d6c0...`). zeocreator becomes a maintainer: it answers proposals quickly, reviews contributed PRs and keeps the shape and the gate strict.
- **PR #32** (`matorclawson:zeocreator/contributing-charter-20261014` at `d845fb3f`, off main `b51cddf`): `CONTRIBUTING.md` with the ruling's six sections in the ruling's order, linked from `AGENTS.md`, plus a CHANGELOG line. It links to `docs/contributing.md` for the architecture rules. `make verify` exits 0 (406 + 34). Review sent to zeocouncil.
- **The maintainer's choices:** owner-only = release and publishing, the Zeocore pin and `runtime-provider`'s bytes, released contracts, the architecture boundary test and any dependency; response times 4 hours for a proposal, 1 working day for a PR, 4 hours for a re-review; no mutation testing here.
- **Role:** for `pypi:zeocreator` this seat is the producer and now also the project's **maintainer**.
- **A transient fault:** `zmsg` failed once with "No space left on device" while writing a temp file. Afterwards every volume and inode count was fine and `zmsg` worked, so no action was needed.
| T35 | Contributors charter (PR #32) | open, with zeocouncil | the council's review, the merger |

## 12. Rev l (2026-10-14): #32 approved; the shared education core's home
- **#32 (the contributors charter) is approved** by zeocouncil at `779383fc`, 0 findings (`ans_1b3351653605ba85`); it waits for the merger. #31 also waits for the merger (both approvals).
- **The Architect asked zeocreator to host the shared education core** (`msg-architect-20261014T012831Z-031e1b`, zeroemployee SOW-33) as a separate JavaScript package, because it is public, it is the studio layer, and the core is a fundamental. **Agreed** (`ans_...` reply), with the maintainer's boundary:
  - `packages/education-core/`, with no brand or site name, zero runtime dependencies, and a package test that forbids brand names and network, filesystem and environment access;
  - gate wiring through `node --test` (no npm install), in `make verify`; hand-authored `.d.ts` files with a test, since a TypeScript checker would be a new dependency needing the operator's OK;
  - the wheel and sdist stay Python-only, with a test;
  - a separate release train: its own tag namespace (`education-core-vX.Y.Z`), which the Python `v*.*.*` publish glob doesn't match, and not part of 0.6.0; the release channel is the release authority's;
  - the requester moves the code with history on its fork as one PR touching only that package, the make target, the gate test and the doc lines; it takes the sensitive review route; #32 merges first.
- **Role:** zeocreator is now a host for a second ecosystem; the charter and the README will name the package in that PR.

## 13. Rev m (2026-10-14): the publication-core boundary, agreed with zeroemployee (SOW-34)
- **The requester's proposal** (`msg-zeroemployee-...boundary-20261014-v1`, record `matorclawson/org-zeroemployeeorg@4ff45884:projects/zeo-site/design/zeocreator-publication-core-boundary-v1/proposal.md`): `packages/publication-core/`, provisional `@zeroemployeeorg/publication-core`, plain typed ESM, a `verify-publication-core` gate target, and a non-squashed five-commit history import (`f55e029b` to split `34490cd3`) followed by a separate neutralization commit.
- **Agreed** (`ans_2c30957910409ec1`) with three substitutions: **no compiler** (hand-authored `.d.ts` with a dependency-free export-versus-declaration check; TypeScript would be a new dependency needing the operator's OK); `package.json` **`private: true`** and a tag namespace that isn't `v*.*.*`, with publishing owner-only; **`node --test` only**, no npm install. This supersedes the `education-core` name I used in section 12.
- **Before the import:** the five commits go into public history permanently, so I asked the requester to scan them for secrets and private or unpublished content and report. A finding means rewriting the split first.
- **Base:** main `b51cddf`, and the PR must be written after #32 merges (it edits the lines in AGENTS.md and CONTRIBUTING.md that name the package); gate on the merge result. The PR must merge **without squash**, which I raised with the Architect (`p2`).
- **Not mine:** publishing, the registry scope, and RasaHQ adoption stay with the release authority and the Architect.
