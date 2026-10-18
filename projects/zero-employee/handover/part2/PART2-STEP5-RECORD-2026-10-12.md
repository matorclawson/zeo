# Part 2, steps 1 to 5: the record

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** DONE for steps 1 to 5; step 6 follows in its own guide · **Author:** zeo-ledger · **Guide:** [v10](https://github.com/rodriveracom/org-zeroemployeeorg/blob/85cd20eaee366c3f05535a4d1a51c73bb62b0f77/projects/zero-employee/handover/GUIDE-part2-merger-go-live-operator-v10-2026-10-12.md), sha256 `8dfeef80e9773fab2385c9d6729238f34ea8ac56a12774ffdaf704a9b7c5b027`

The operator ran Part 2's steps 1 to 5 on matormini between about 22:14 and 22:50 UTC on 2026-10-12. The Architect relayed
each result (msg-architect-20261012T222601Z-ea5eb2, msg-architect-20261012T222657Z-096b48,
msg-architect-20261012T223729Z-7b2e72, msg-architect-20261012T224955Z-576f3f). Where zeo-ledger checked a result
itself, that is marked.

## Step 1: the hand merges and the veto list

| What | Result |
|---|---|
| zeocouncil PR 7 | merged 22:14:53 UTC at `56529d49531dbaa28f8f280d6af2c1f4e6b8a252` (zeo-ledger read it back from GitHub) |
| zeomerger PR 3 | merged 22:15:17 UTC at `1e959002096ee935181881cc5c7dd708008141a0`, as `b7b50d581b64792516eb87a65831ef2836f76606`, tree equal to the approved head (zeo-ledger) |
| zeomessenger PR 36 | merged 22:17:18 UTC at `5c0f650b4955d88a92adc0271a888f4e78258d88`, as `121ff34b96a8e338ef343fbbcda724946dbe5c08` (zeo-ledger) |
| the veto list | `rodriveracom/zeo-operator` with `veto-list.md`, readable by mator-merger, about 22:27 UTC (the operator, through the Architect) |

## Step 2: the rebuilt merger

zeo-ledger rebuilt the merger at `b7b50d58` with `CGO_ENABLED=0 go build -trimpath`, twice, and got the same unsigned
sha256 both times: `ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c`. Signing script v3 is at
`c684b24a`, sha256 `133c55b28aacb5e4db6909620d02e20ac7613dbff0765bd6b3d6bf731c8dd384`.

## Step 3: the signing session

- **3a, first run:** it stopped at `errSecInternalComponent` because the login keychain was locked, and signed
  nothing.
- **3a, second run,** after `security unlock-keychain`: `SIGNED: three executables`. The Architect, zeo-rt and zeo-ledger
  each verified the signatures, with the certificate pin `093E02C58091461DDDC1320EC7F163B9854590B9`:

  | Program | Signed sha256 |
  |---|---|
  | zeomerger | `0188f8e0d56043cea773a5f28459e68c353f41ad81cad036455a3b82ea160aed` |
  | zeocouncil | `c729a371660b421225d27a577102c29e5f3871dafdc3a2e4eb26007c97f79b69` |
  | pomar | `1bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402`, left for Pomar's own update step |

- **3b, zeomessenger:** its result wasn't in the Architect's step 5 message. It is recorded when he relays it.

## Step 4: the signatures

The operator signed four rulings at about 22:37 to 22:39 UTC. They are filed under their numbers at `439124db`:
RULING-467 amendment 3 (refiled as RULING-474 at 6ff900e0, after this record's first filing at 439124db), held until all three conditions of its section 5 hold; RULING-471 amendment 1 (refiled as RULING-475 at the same commit); RULING-472, code signing;
RULING-473, storage discipline.

## Step 5: both services

- **5a:** eight files fetched, and all hashes matched.
- **5b:** ten `OK` lines and two signature `OK` lines.
- **5c, the council's service:**
  - the register was copied at 762 lines, sha256 `d730c11587299f9f3fb4a58169092546e8fbd596da6d0d88c55960e59835ff35`, and
    `cmp` showed it equal to the Architect's;
  - the layout readback matched;
  - its keycheck printed `keycheck ok: app_id=5289508 slug=mator-approver`;
  - health: phase interim, version `56529d49531d`, last reconcile 22:44:26Z, no error.
- **5d, the merger:**
  - its keycheck printed `keycheck ok: app_id=5279341 slug=mator-merger`;
  - it is loaded with a 120-second interval in `plan` mode, so it decides and journals but never merges;
  - its first plan run's output so far shows only the two acknowledged historical lines, 261 and 287.

**zeo-ledger's own check of the register:** the frozen `events-v1.jsonl` reads 762 lines with the same sha256,
`d730c115…35ff35`. zeomerger's strict parser at `b7b50d58`, with the config's two acknowledged lines, accepts all 762
events and warns only on lines 261 and 287. So the merger reads the whole register. The four lines added after
zeo-ledger's earlier scan of 758 lines are well-formed.

## From now on

- **The Architect's register is frozen** at 762 lines since 22:41:38Z. The council's register at
  `/private/var/db/zeo-council/register.jsonl` is the one the merger reads. zeocouncil confirms how approvals now enter
  it.
- **Nothing merges yet.** Step 6 turns merging on: the first proof merge with no rulesets, then zeo-rt's rulesets, then
  the second proof merge, with no pause between those two. Its guide follows once zeo-rt's scratch proof passes.
- **RULING-474 (RULING-467 amendment 3)** becomes ACTIVE only when its section 5 conditions 2 and 3 are both recorded: the separate adoption of the merger's delegation, and the qualification passed (condition 1, the signature, is met). The step 5 record first said only the qualification; the council corrected it.
