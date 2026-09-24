---
sow: zeo-rt
rev: p
n: 16
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: o
requested_by: "R-31 amendment 2 (issue #729, 2026-09-23T19:21:45Z; copy sha256 e085f508…), execution order 4: before re-pin 2, confirm in #147's bytes that the slot swap is a rename of verified bytes and never an in-place write, and that a deploy refuses a slot with no grant record; if either is missing, a fix PR comes first"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: b03550b3
last_head_work_repo: fd56359e
issue_first: true
next_three_acts:
  - "fix PR before re-pin 2: grant records and refusal, verified rollback bytes, plist digest re-checked after health, supervisor as the fifth switched job (with a heartbeat), signed-log binding by signature-stripped comparison"
  - "re-pin 2 in the slot shape, including the bootout of the stale 20260914 label (amendment 2, execution order 5)"
  - "later PR: R-31d expiry notifications (14 and 3 days)"
ledger:
  - claim: swap-is-atomic-rename-of-verified-bytes
    state: FINDING
    commit: zero-employee@fd56359e
    check: "internal/selfdeploy/deploy.go at fd56359e, swap(): copyFile(src, <slot>.deploy) with O_CREATE|O_EXCL, fsync, digest == sum; then os.Rename(<slot>.deploy, slot); no write to the slot path itself. Deploy() verifies the archived bytes with codesign -v -R before any switch; copyFile proves the copy's digest equals them"
  - claim: grant-record-missing
    state: FINDING
    commit: zero-employee@fd56359e
    check: "no grant record exists in internal/selfdeploy at fd56359e (grep -i grant finds comments only); a deploy would switch a slot that has no grant"
  - claim: signed-log-digest-condition-needs-a-defined-check
    state: FINDING
    commit: zero-employee@fd56359e
    check: "signing changes the bytes, so a signed binary cannot equal the signed log's digest; after codesign --remove-signature on both the unsigned build and its signed copy, exactly 3 bytes differ (offsets 2185-2187), the __LINKEDIT vmsize field (0x1f5322 vs 0x1cc000); everything else is identical (evidence strip-comparison.txt)"
---

# ZEO-RT-SOW-16: R-31 amendment 2: the #147 audit, and the fix PR that must come first

R-31 amendment 2 (posted to #729 at 19:21:45Z; saved copy sha256 `e085f508…`, in the evidence)
grants the fixed signed slot, with conditions. Its execution order item 4 asks for this audit
before re-pin 2.

## The audit of main `fd56359e` (#147)

| amendment 2 condition | in #147? |
|---|---|
| The swap is an atomic rename of verified bytes, never an in-place write | **Yes.** The bytes are copied to `<slot>.deploy` in the slot's own directory (exclusive create, fsync, digest-checked), then `rename` over the slot. The codesign check runs on the archived bytes before any switch, and the copy is digest-matched to them. |
| A deploy refuses a slot with no grant record | **No.** No grant record exists. **A fix PR comes first.** |
| The new bytes match the digest in the signed build log | **Needs a defined check.** Signing changes the bytes. The builder proves the *unsigned* bytes against the log and records both digests, but a signed binary can never equal the log's digest. |
| Rollback by "the same verified, atomic swap" | Partly. The previous bytes are digest-verified but not codesign-verified. |
| The plist digest is unchanged "before and after" | Partly. It is checked before the restart, not after the health check. |
| The supervisor is the fifth switched job | No. The deploy doesn't switch it, and the supervisor writes no heartbeat. |
| R-31d: a deploy waiting on a grant; expiries at 14 and 3 days | No. |

## The signed-log binding: a check that can hold

The test used build A, from e0892043:
- **Unsigned:** the log-proven, linker-signed original.
- **Signed:** the same build signed with "ZEO Runtime Code Signing".

After `codesign --remove-signature` on copies of both, the files are the same size. **Exactly
3 bytes differ, at offsets 2185–2187: the `__LINKEDIT` segment's `vmsize`** (`0x1f5322` against
`0x1cc000`). Everything else is identical.

So the builder can prove "only the signature changed": strip both copies and require them to be
byte-identical apart from that one field. This binds the deployed bytes to the digest in the signed
build log.

## The fix PR (before re-pin 2)

1. **Grant records.** The runtime writes `<state>/grants/<slot hash>.json` (slot, requirement,
   pid, cycle, time) at a slot's **first healthy cycle**: the job is running from its slot, the
   slot's bytes pass the requirement, and its heartbeat is fresh with a completed cycle.
   - Deploy-watch checks each pass.
   - A deploy that would touch a slot with no record **waits**, records it, and sends one
     `deploy_waiting_on_grant` notification (R-31d).
2. **Verified rollback.** A job is switched only if its current slot bytes pass the requirement.
   So a rollback only ever restores verified bytes, through the same atomic swap.
3. **The plist digest is re-checked** after the health check, and after any rollback.
4. **The supervisor as the fifth switched job.** It writes a heartbeat and a progress line each
   pass. Its health check is: running from its slot, with a fresh heartbeat.
5. **Signed-log binding.** The builder strips copies of the unsigned and signed binaries and
   requires them to be identical except `__LINKEDIT` `vmsize`. `signing.json` records the result.
6. **Later, separately: the expiry notifications** (credentials, the signing identity, and
   publisher and App authority, at 14 and 3 days). Amendment 2 doesn't gate re-pin 2 on them.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-16/`:
- the amendment 2 copy;
- `deploy.go` at `fd56359e`;
- the signature-strip comparison.
