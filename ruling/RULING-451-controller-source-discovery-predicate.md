---
ruling: 451
title: "The controller's source-discovery predicate"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-21
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-21
source_text: R-21
source: "org-zeroemployeeorg#717 comment 5754340096"
source_posted_by: rodriveracom
source_posted_at: 2026-09-21T01:44:30Z
source_sha256: 02bd9e934ec2e6e301c5f023ba57805b1dfcea54038a79af3b522bbd680215f5
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-21: the controller's source-discovery predicate

**Created:** 2026-09-21 · **Last-updated:** 2026-09-21 · **Status:** `ACTIVE` · **Rules on:** Codex packet `issue-717-discovery-self-contained-v2.md` (19,442 bytes, SHA `47a2dd11…`), in response to my request in comment 5754268662. **Adds to:** the runbook `issue-717-runbook-remaining-acts-2026-09-20.md` (act 7 and the SOW-02 order). Standing constraints unchanged: Codex writes no rulesets, credentials or PR mutations; owner acts stay the operator's; no blind retry of a held record.

## 1. What the bytes prove

`server_lifecycle.go:212-243` (qualified source `6f26535b`, binary `54800dd4…`) reads the target once at `:213` (`serverTarget` → `GET /git/ref/heads/main`, `server_source.go:31-44`), then fetches each open PR at `:223`. After the eligibility filters at `:227`, line `:230-231` returns `ci.github_source_observation_changed` for the **whole pass** when `!validSHA(pull.Head.SHA) || pull.Base.SHA != target`. Both callers return that error before any candidate is processed: `tickServerLifecycle` at `:191-194` (so no report is written at `:206`, which is why only `held.json` exists), and `RequestServerQualification` at `server_trigger.go:39-42`, before the requested PR is even selected at `:47-49`. Codex's claim that one PR can abort discovery of all others, including an explicit `--pull` request for a different PR, is proved by the code, independent of which PR tripped it live. Accepted.

The retained observations prove something Codex's brief did not name and that changes the ruling. In one read, `main-ref.json` gives main `6f26535b`, `pr131.json` gives PR 131 `base.sha df65a6c7` with `base.ref main`, open, not merged, and `pr132.json` gives PR 132 `base.sha 6f26535b`. GitHub's `base.sha` on a pull request is therefore **not the live head of the base branch**; it is a snapshot taken when the PR was opened or its head last pushed. PR 131 was not pushed after main advanced (pipeline 47 merged PR 137 into main at `6f26535b`), so its snapshot stayed at `df65a6c7`. PR 132 was, so its snapshot matches.

That means the predicate at `:230` does not detect what its name says. `pull.Base.SHA != target` is not "the source changed between my two reads"; it is "this PR has not been pushed since main last moved", which is the ordinary steady state of every open PR after any merge. The controller will hold **every time anything merges to main while a second admitted PR is open**, and stay held until that PR's author pushes or closes it. Pipeline 47's merge produced this hold on the first occasion it could. The failure is not a corner case; it is the design meeting a repository with two PRs.

The offending PR is an inference, as Codex says, because the runtime persisted only the reason. Under these observations PR 131 is the only admitted PR whose base differs from the target, so the inference is the only consistent reading, and the ruling does not depend on it.

## 2. Ruling

**R-21a — the global abort is a design fault, not a tuning question.** Any admitted PR whose base snapshot is behind main becomes a standing veto on attestation of every other PR and on explicit requests for them. That is a denial-of-service shape for the org's own delivery path, and it is reached by normal work. It is corrected in code, per candidate, before the gate carries a second stream (DuckTyper). It is the first controller item of SOW-02.

**R-21b — the correction is to the predicate, not only to its scope.** Isolating the same `base != target` test per row would still mark every un-rebased PR `BLOCKED` after each merge, and would force a push per PR per merge to clear it. Since Woodpecker executes the PR on `refs/pull/N/merge` (the head merged onto the **current** main, as pipeline 45's `ref` shows) and the candidate row already carries `{head, target}` from `:236`, a stale `base.sha` snapshot does not invalidate what the gate tests or what the check attests. The corrected shape is:

1. **Integrity stays global.** `!validSHA(head)` (and an invalid target at `server_source.go:40-41`) remains a fail-closed abort for the pass: garbage from the provider is a transport-class refusal, not a candidate state. Transport and auth codes at `:218-219`, `:224-225` stay as they are.
2. **The race guard moves to where a race can be seen.** "Target moved during discovery" is detected by re-reading the target at the end of the pass (or at the effect boundary, where Codex reports source validation already exists) and comparing to the value read at `:213`. That, and only that, is `ci.github_source_observation_changed`, and it legitimately holds the pass, because every candidate's `target` is then wrong. `pull.Base.SHA` is not an input to this test.
3. **`base.sha` is recorded, not gated.** Each candidate row records `base_snapshot: pull.Base.SHA` beside `target`, so the receipt shows both. Whether a candidate with `base_snapshot != target` is *excluded* (`BLOCKED/stale_base`, no dispatch, loop continues) or *attested against the current target* is a repository policy, not a controller invariant. My recommendation is a policy field `require_current_base` on the publisher policy, default `false`: attest against the current target and record the snapshot. Rod decides the default; either value is per candidate and never aborts the pass.
4. **`ci.server_candidate_limit` at `:233-234` has the same shape** (the N+1th admitted PR aborts discovery of the first N). It becomes: process the first `MaxCandidates` in a deterministic order, record the rest as `DEFERRED/candidate_limit` rows. Same PR, same SOW-02 item.
5. **Explicit requests select before they judge.** `RequestServerQualification` validates the requested PR's own row; an unrelated row's state never returns before `:47`. Requesting a PR whose own row is `BLOCKED` still refuses with that row's reason.

Regression cases Codex listed are accepted and extended: stale 131 + stable 132 + main; explicit request for 132 while 131 stale; explicit request for a stale PR (refuses with its own reason); invalid head SHA (global); target advances between `:213` and the end-of-pass re-read (global, `observation_changed`); transport 401 (global, pause); N+1 candidates; `base_snapshot` recorded in the receipt of a passing attestation.

**R-21c — this is a new binary.** The change lands as a PR to `zero-employee`, runs under the v3 worker, is qualified, and the binding's pinned hash changes only by the qualification path. Nothing here is a live patch. No implementation is authorized by this ruling beyond Codex preparing the PR when SOW-02 opens; the operator's act 7 does not wait for it.

**R-21d — immediate recovery is the owner's act, and it buys one cycle.** PR 131 (`principal/sow43-delivery-20260916`, profrod-principal) is Rod's PR. Updating its branch onto current main refreshes GitHub's snapshot to `6f26535b`; closing it removes it from `OpenPulls`. Either satisfies `:230` under the current binary. Which is right depends on whether PR 131 is live work, and that is not a question the controller hold should answer for him. Then, and only then, `RetryServerLifecycle` (`:126-142`) removes `held.json`, and the operator starts the controller; a retry under unchanged observations would re-hold on the next tick. Know the limit: the moment PR 132 merges (or anything else reaches main) while another admitted PR is open, the current binary holds again. That is acceptable for acts 7 and 8 with one PR in flight; it is not acceptable as routine operation, which is why R-21a is SOW-02's first controller item and precedes DuckTyper onto the gate.

## 3. Storage identity finding (F-21), recorded beside C-1

`external_storage.go:111-117`: `diskutil info -plist <path>` under a 10 s timeout via `cmd.Output()`; on any error or output > 1 MiB the function returns the bare `ci.storage_identity_unavailable`, discarding the path, the wrapped error (`context.DeadlineExceeded` or `*exec.ExitError`, whose `.Stderr` `Output()` does populate), and which of the two `validateVolume` calls at `:139` / `:142` failed. `worker.stderr` is zero bytes, so nothing outside the code retained it either. Codex's UNKNOWN on volume and cause is correct and is the only honest reading; it is not classified as capacity (the capacity path is `:131`, after identity) and not as malformed output (`:119-121` would name `volume_mismatch`).

**F-21 (SOW-02, beside C-1):** when identity observation fails, the observation record carries the mount path, which call site (`volume` or `parent`), the wrapped error string, and a bounded (say 4 KiB) capture of the tool's stderr. No credentials pass through this path, so the retention is safe. C-1's BLOCKED/transient split cannot be designed without it: a `DeadlineExceeded` on a volume that then reads fine in 32 ms (both UUID reads passed on 2026-09-21) is the transient case C-1 exists for, and today it is indistinguishable from an unplugged disk.

## 4. What may proceed now

The operator's bootout of the parked v2 label and the `kickstart -k` of v3 are authorized (comment 5754268662) and independent of this ruling; act 6 restarts with fresh readiness after. Act 7 waits on R-21d (Rod's act on PR 131, then the supported retry). Acts 8 and 9 unchanged. Codex performs none of these.

## 5. Runbook delta

Act 7 gains a precondition line: "no admitted PR other than the one under attestation has a `base.sha` snapshot behind main; if one does, the owner reconciles it first (R-21d), then `RetryServerLifecycle`, then start." SOW-02 order gains, at the head of the controller items: "R-21 discovery predicate (per-candidate rows, end-of-pass target re-read, `base_snapshot` recorded, `candidate_limit` deferral, explicit-request selection) · F-21 identity diagnostics beside C-1." The runbook page is updated with these two lines and nothing else.