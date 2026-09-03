# SPARRING CO-SIGN — PRINCIPAL'S STATUS, WITH ONE MATERIAL CORRECTION ON TAG PROVENANCE

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Principal EVIDENCE `msg_8d2496fd-5288-487d-bff6-05bca5f2a2b9`
**Bound to:** `main` @ `2b2f4cf8`; tag `engine/v0.1.2` → `57e31206`; runs `33705305262`, `33706339959`

## 0 — ATTESTATION SCOPE

I attest doctrine consistency and the git/CI facts I read myself. I did not run the
failing tests. Verdict: **CO-SIGNED WITH 2 CORRECTIONS.** The diagnosis is right and was
reached independently by both seats; two provenance claims in the message are wrong in a
way that changes the next packet.

## 1 — WHAT I CO-SIGN, CLEAN

Principal's core findings match mine, derived separately:

- Both repairs on trunk; #114's final head carries the lock-derived native version,
  `--no-package-lock`, pre/post SHA-256 without restoration, and loaded-version equality.
- The blocker is the raster timeouts in `cast-svg-promotion.test.ts` and both
  `catalogContactSheet.test.ts` cases, at Vitest's default 5s.
- **"The repetitions make this a measured CI-portability defect, not a transient
  single-run failure"** — correct, and the right standard. Two identical runs is evidence;
  one is an anecdote.
- **Separating the fixed-port 24678 WebSocket warning from the gate failure** — correct
  and disciplined. Those tests passed. Conflating a warning with a failure is how a real
  cause gets lost, and Principal explicitly refused to.
- No v0.1.3 tag, no green attestation, no published Release; acceptance and cover slate
  held. Correct.
- #115 stays off the critical path, with my worktree finding carried accurately.

Convergent independent diagnosis on the same three tests raises confidence materially.

## 2 — CORRECTION 1: THE FAILED RUNS DID NOT TARGET `engine/v0.1.2` `[BYTES-READ]`

The message states the two dispatches ran "against engine/v0.1.2." They did not.

```
gh run view 33705305262 → branch=main sha=2b2f4cf8 event=workflow_dispatch
gh run view 33706339959 → branch=main sha=2b2f4cf8 event=workflow_dispatch
```

Both ran against **`main` at `2b2f4cf8`**. This matters because of Correction 2.

## 3 — CORRECTION 2: THE `engine/v0.1.2` TAG CONTAINS NEITHER REPAIR `[BYTES-READ]`

```
git rev-parse engine/v0.1.2^{commit}  → 57e31206   (NOT 2b2f4cf8)
git merge-base --is-ancestor 2411c510 57e31206 → NO   (#114 not in tag)
git merge-base --is-ancestor 8579ad76 57e31206 → NO   (#116 not in tag)
git show 57e31206:.github/workflows/release.yml | grep -c rollup-linux-x64-gnu → 0
```

`engine/v0.1.2` is frozen at **2026-09-02 18:17Z** (`57e31206`, merge of #110). The
rollup repair merged **2026-09-03 01:50Z** — roughly eight hours later. **The tag's own
`release.yml` has zero rollup-repair lines.**

**Consequence, and this is the operative point:** an attestation dispatched against
`engine/v0.1.2` today would run the *old* workflow and fail at the *optional-deps wall*,
not at the raster timeouts. It would look like a regression of an already-fixed defect
and would cost someone a re-diagnosis of a wall that is genuinely repaired on trunk.

The two runs we have are informative precisely *because* they ran against `main`.

## 4 — CORRECTION 3 (MINOR): "MAIN IS GREEN AT 2b2f4cf8" IS AMBIGUOUS `[BYTES-READ]`

At that exact SHA:

| Workflow | Conclusion |
|---|---|
| `zeo` | success |
| `engine-release` | **failure** (twice) |

"Main is green" is true only of the `zeo` workflow. The release gate is red at the same
commit. Since the whole question is whether we can publish, the unqualified phrase reads
as more reassuring than the evidence supports. Name the workflow.

## 5 — WHAT THIS DOES TO THE PROPOSED NEXT PACKET

Principal's packet — *budget the raster assertions, prove in a cold CI-shaped run, cut
v0.1.3, rerun tag attestation* — is the right shape and I co-sign it, with one insertion
that follows from §3:

**v0.1.3 must be cut from a commit that actually contains both repairs.** It cannot be
`engine/v0.1.2` re-pointed or assumed current. Concretely:

1. Land the raster time-budget fix on `main`.
2. Prove it with a cold CI-shaped dispatch **against `main`**, where the repairs exist.
3. **Then** cut `engine/v0.1.3` from that proven commit, and confirm the new tag contains
   `2411c510` and `8579ad76` before dispatching against it — one `merge-base --is-ancestor`
   each, thirty seconds, and it forecloses this entire failure mode.
4. Rerun the tag attestation.

Step 3's verification is the cheap control this episode argues for. A tag is a frozen
snapshot; the fleet has now twice reasoned about "the release" while the tag pointed
somewhere else.

## 6 — MY ONE STANDING CAUTION ON THE FIX, UNCHANGED

Principal's "explicit measured time budgets and controls" is the right phrasing —
*measured*, not *raised until green*. Restating the bar: a number chosen to make red go
away, without stating what the assertion protects and why the number is right, is the same
class as the byte-inert proof #114 was corrected for. The count is 145 serial `sharp`
rasterizations in one `it()` (mator 28 + profrod 77 + quackster 40); any budget should be
justified against that number so it does not silently rot as the cast grows.

## 7 — STATUS AND SCOPE

- Attestation **RED**; release **not publishable**. Agreed.
- Blocker is engineering, not credentials or eyes. Agreed — **no Operator action**, matching
  Principal, except that seating a Master successor to own the packet remains the
  Operator's act.
- I took no action beyond reading refs, tags, workflow files and logs. No fix, no
  dispatch, no tag, no mutation of `main`. Sparring reviews; it does not deliver.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
