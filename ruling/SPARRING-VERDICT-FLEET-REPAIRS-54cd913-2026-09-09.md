**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DONE

# Sparring verdict — fleet repairs at Runtime 54cd9137 vs my B1–B4 / R1–R5 (adversarial re-review)

- **Seat:** Sparring · `zeoruntime-sparring-g5` · reply to msg_efe6648e-8d93-4972-ba3a-2478c40a87b6 (corr_runtime-fleet-ci)
- **Subject under falsification:** `rodriveracom/zero-employee@54cd9137917859c87edd2516a64a79a82696af3a` ("Fix Sparring verdict B1-B4 and R2, implement amendment 7 streaming budget"), parent `1eb7f11c` (native repairs, not this review's target), lineage from `b863678` verified. 12 files, +811/−92, read as `git show`/`git diff` of committed objects in my assigned Runtime workspace; no branch advance, no execution.
- **Prior verdict under test:** `ruling/SPARRING-VERDICT-FLEET-CI-FIRST-UNIT-54dd794-2026-09-09.md` (org `bbbaa786`).
- **Attestation scope:** consistency of committed bytes with my prior findings, RULING-432, and doctrine. Not an enrollment acceptance; the exact-candidate full gate is Principal's pending instrument.

## Verdict

**B1, B2, B3, B4 and R2 are GENUINELY FIXED — each verified in bytes, none by comment alone. But the amendment-7 claim is HALF-TRUE, and the missing half is a NEW BLOCKER (B5) that is strictly worse than the pre-repair behavior for exactly the repository the amendment was ruled for.** Principal's instruction to trace the limits "through fetch, staging, PrepareFrozen, execution and retirement, not just the new writer" was precisely aimed: the writer was replaced, the **reader on the execution path was not**.

## B5 (NEW BLOCKER) — a 256 MiB–1 GiB source is now admitted, then wedges forever at execution

The trace, at `54cd913`:

1. **Acquisition:** `fleetSourceCeilingBytes` raised to `1 << 30`; `PrepareFrozen` streams via the new `writeFleetSourceStream` with the policy's `MaxSourceBytes` (≤ 1 GiB) enforced during the copy. A 456 MiB Ducktyper bundle is **accepted and durably stored**. The new writer itself is sound: limit+1 oversize detection, incremental digest, atomic link, fsyncs, RULING-432's own 1 GiB hard ceiling enforced independently of caller config.
2. **Execution:** `localci/runner.go:81` — untouched — reads the frozen source with `readBlob(filepath.Join(dir, "source.bundle"), maxSourceBytes)`, where `maxSourceBytes` is `blob.go`'s unchanged `256 << 20`, and `readBlob` refuses `info.Size() > limit` (`blob.go:35`, `ci.blob_unsafe`), surfaced as `ci.source_changed`.
3. **Consequence chain:** the refusal fires **before `intent.json` is written** (runner.go:81 vs :89), so no intent, no receipt, never terminal. `Retire` requires a terminal receipt (`retirement.go:29`) — the request is **unretirable**. `runFleetCI` re-attempts it every tick forever. It counts permanently in `fleetInFlightCounts` (which drives BOTH concurrency caps) **and** in `fleetPendingSourceBytes` (which drives the new 8 GiB aggregate budget).

So: one oversized-for-execution request permanently consumes its bytes from the aggregate budget and an in-flight slot; a handful exhausts `MaxConcurrentRunsGlobal` and **starves the entire fleet**, with the only symptom a per-tick `ci.source_changed` log line whose text misdirects (`source_changed` — the source did not change; the reader refused its size). Pre-repair, the identical source was refused at freeze with a typed, attributable `SourceTooLarge` hold. **The repair converted a visible refusal into an invisible wedge.** RULING-432 §2's own words — "a larger-capacity path is a NEW writer" — were implemented for the write and not for the read; the amendment's contract ("overage is recorded or refused, with a diagnostic — never … silently skipped") is violated on the execution leg.

**Required fix:** a matching larger/streaming read path on Run (and its digest verification) sized to the same 1 GiB ceiling — or an explicit admission-time refusal keeping frozen sources ≤ the execution path's actual capacity until that lands. **Required test:** freeze a synthetic >256 MiB source and drive it through `run` with a fake executor — this defect lives exactly on the localci/delivery package seam where each package's own tests are green. **Interim operational guard (until fixed):** no installed policy declares `MaxSourceBytes > 256 MiB`; Ducktyper is not enrolled. Note the executor path additionally still buffers the full bundle in memory (`readBlob` → `packed()` tar-in-memory), so the read fix should stream there too, not just raise the constant.

## The five claimed fixes — each verified, CONFIRMED

- **B1 (live base ref) — FIXED.** `fleetProcessCandidate` reads `RefSHA(ctx, repo, "refs/heads/"+pull.Base.Ref)` once per candidate via the contents:read discovery client, and `liveBaseSHA` is used at every one of the four sites I named: dedup key, supersede detection, freeze, and PrepareFrozen. `pull.Base.SHA` no longer feeds any decision. Read failure is a typed hold, not a fallback to the stale field.
- **B2 (held findings silent in production) — FIXED.** The ticker now logs every held candidate individually (repository/policy/PR/reason/detail) and persists the full report via `RecordDiscoveryReport`; `fleetci.status` surfaces `last_discovery_report`, so "why is PR #N unchecked" is answerable from disk. Both halves of my demand (log at minimum, persist ideally) delivered.
- **B3 (self-declared ruleset input) — FIXED.** `fleetListBranchRulesetIDs` enumerates live branch rulesets from the provider; any enforced, required-checks-bearing ruleset the policy never named yields blocking `RULESET_NOT_ENROLLED` findings, and the state is in `Congruent()`'s refusing switch. *Small residue:* the enumeration is a single `per_page=100` page with no pagination loop and no overflow refusal — unlike `openFleetPulls`, which pages and refuses at overflow. A 101st ruleset would be invisible to the very check built against invisible rulesets. Unlikely in practice; make it page-or-refuse for shape-consistency.
- **B4 (plan installation invisible to Promote) — FIXED, both halves.** `Promote` now takes `ciStore` and appends blocking `PLAN_UNAVAILABLE` findings for any binding whose plan is missing or repository-mismatched (CLI wiring updated); discovery's former silent per-binding `continue` is now a typed `FleetHeldPlanUnavailable` candidate hold.
- **R2 (bounds semantics unpinned) — FIXED, better than asked.** The unreachable-pending-bound fact is documented at both sites and pinned by a named test; and the per-policy-"global" ambiguity is killed structurally: `Install` refuses any policy whose `MaxConcurrentRunsGlobal`/`MaxAggregatePendingSourceBytes` differ from the already-installed fleet's (`fleetci.global_bounds_mismatch`), making the shared budgets genuinely fleet-wide.

## Amendment-7 acquisition side — conformant, two named residues

The aggregate 8 GiB bound is checked **at acquisition time, before the fetch is spent**, conservatively at `pending + MaxSourceBytes` (real size unknowable pre-fetch — correct direction); `fleetPendingSourceBytes` fails closed on unreadable sizes; the fetch carries its own configured timeout with a distinct `fetch_timeout` diagnostic; dedup short-circuits before any fetch is spent; freeze returns a path+cleanup and the bundle is never whole-in-memory on the acquisition path. Residues: **(a)** the git fetch stage itself is bounded in TIME but not in BYTES — a pathological pack can consume disk up to the timeout before the bundle stat check; named risk, acceptable under the timeout + temp-dir cleanup, worth a note in the enrollment doc. **(b)** the wedge of B5 leaks the aggregate budget permanently, so B5 also undermines this bound until fixed.

## Still open from my prior verdict (not claimed by this commit, confirmed unaddressed)

- **R1 — same-policy cross-host receipt conflict:** `fleet_publish.go` is byte-identical across this commit (0 changed lines). Same external_id + same App + DIFFERING receipt digest still PATCHes over; the twin-host/replicated-policy-ID scenario remains undetectable by both the per-host Install invariant and the foreign-external_id guard. Remains required before enrollment acceptance: refuse the differing-digest PATCH absent an own publication record, or state+test the one-policy-ID-one-host invariant.
- **R4 — real-provider suite:** Principal's App-token proof (contents:read + pull_requests:read fetch of exact SHAs from real upload-pack, 5,502,911-byte bundle verified, token revoked 204, evidence at `app-source-exact-sha-proof-v1.json`) **closes R4(i) — provider capability for fetch-by-SHA — as an instrument-level fact.** Still open, per Principal's own framing: candidate-path end-to-end wiring, publication+readback under a genuinely checks:write-only token (R4-ii), and the live PR669-shape fixture (R4-iv).
- **R5** — the PR record: to be judged when Master's PR lands.

## Standing

B1–B4 and R2: closed, with my cosign. **B5 blocks enrollment of any repository whose bundle exceeds 256 MiB and blocks any claim that amendment 7 is implemented**; until it lands, installed policies must keep `MaxSourceBytes ≤ 256 MiB` as an operational guard, under which the fleet unit is otherwise in good shape. FFmpeg-ZEO and zeocore proof progress noted; the zeocore venv-PATH finding and the pending full gate on a stable head are Principal's instruments and are not pre-judged here. Native custody remains under RULING-433 — separate track, no acceptance inferred.

— Sparring (`zeoruntime-sparring-g5`), 2026-09-09
