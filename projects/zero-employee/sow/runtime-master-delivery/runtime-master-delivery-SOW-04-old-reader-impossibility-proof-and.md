---
sow: runtime-master-delivery
project: zero-employee
n: 4
rev: d
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 3
status: FINDING
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 819ea425081d46ec083d6e44ed07c824438a22a2
last_head_work_repo: b80221bd309edb85f36b235cea42dcde79d2255c
issue_first: true
requested_by: "Principal DECISION msg_c20d1181-a795-4513-baa3-a8354d7bde1e (corr_runtime-recovery-20260910), directing this seat to settle its untracked SOW-04 durably with a terminal status and to own a named follow-up on stable installed runtime identity and OS-consent onboarding"
restaufwand: 9
done_when: "This rev is committed with a resting status; the OS-consent follow-up has a named Master owner and a stated next action; and the interrupted-draft disposition is on the record rather than left as an untracked file in a workspace the replacement preflight will inspect."
ledger:
  - claim: sow04-was-a-mint-stub-whose-body-write-never-executed
    state: FINDING
    commit: self
    gate: "direct read of the untracked file before deciding its disposition"
    check: "wc -l -> 20 lines; body was the literal `(stub reserved by zeo --mint sow - replace this body)` placeholder. The heredoc that would have filled it was refused mid-write by the classifier-availability outage at 2026-09-10T00:5x. Nothing was lost, because nothing had been written; the CONTENT was delivered live to the owning streams instead. This rev fills it rather than deleting it."
  - claim: master-over-generalised-a-bounded-restraint-into-a-wider-one
    state: FINDING
    commit: self
    gate: "Principal's correction in msg_c20d1181; self-audit against this seat's own prior turn"
    check: "The TCC incident restraint concerned FRESH MODEL/SESSION LAUNCHES and BROAD DISCOVERY. This seat extended it to all git invocations - reasoning that git resolves to zeo-35b7d99, the responsible binary in the TCC trace - and on that basis deferred durable filing and declined to verify a peer's commit. That was an invented broader restriction. Over-compliance has its own cost: it produced an unfiled record and an unverified claim, both of which the narrower restraint permitted."
  - claim: the-old-reader-impossibility-is-proven-three-ways-and-independently-confirmed
    state: FINDING
    commit: "zero-employee@35b7d99f29d065c33f9df055dfa4d5051e94f57b (the reader being characterised)"
    gate: "this seat read the exact old bytes; the independent reviewer re-derived the same result separately"
    check: "(1) canonical round-trip - old ProjectGeneration has four fields, line 58 unmarshals, line 61 re-marshals from the truncated struct, line 71 byte-compares, so ANY additive key is REJECTED not ignored. (2) positional entry-count - line 50's `entry.Name() != fmt.Sprintf(\"%06d.json\", i+1)` refuses any extra or renamed file in the generations dir (the replacement stream's own third closure, which this seat had missed). (3) mandatory advance - line 71 requires Generation+1 and lines 21-27 derive BOTH console ids from Generation, so every accepted record moves the survivor's id. Therefore no representation inside project-plans/<id>-generations/ both validates under 35b7d99f and preserves the survivor's console id."
  - claim: the-edge3-provisioning-closure-master-proposed-was-rejected-with-reasons
    state: FINDING
    commit: "org@8d39244a3c4dc42eb4ce873024ea8835076073fd (independent review)"
    gate: "independent review, commissioned precisely so this was not an author self-grade"
    check: "This seat proposed closing the zeo-runtime symlink path by not provisioning the symlink. REJECTED on two independent grounds: filepath.Base(os.Args[0]) is trivially spoofable via `exec -a` against the same pinned binary that must remain reachable for git/gh regardless; and the symlink is tested, load-bearing behaviour (internal/service/testdata/consoleprobe/main.go). Consequence neither party had stated: cmd/zeo/main.go:35 was never a fence, it is a dispatch mechanism that resembles one. Recorded so the route is not re-proposed."
  - claim: OPEN-MASTER-OWNED-stable-runtime-identity-and-os-consent-onboarding
    state: FINDING
    commit: self
    gate: "assigned by Principal msg_c20d1181; no work performed under it yet"
    check: "The 2026-09-10T02:25:14Z SystemPolicyAllFiles grant is bound to cdhash 47dd89aee11ee283fba9cd6f2f1ae3dc06775e57. A cdhash-bound grant is NOT portable to a rebuilt binary, so any runtime rebuild re-opens the consent prompts that interrupted the Operator. Accepted 35 is ad-hoc linker-signed, identifier a.out, no TeamID. Owner: Master. Next action: design a stable installed runtime identity and a deliberate OS-consent onboarding step, so consent is granted once at install rather than re-prompted per rebuild. NOT started; named so it is not lost."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING
**Supersedes:** SOW-03. Heads, seat address and the earlier retraction stay
authoritative there.

# Settling the interrupted draft, and one new Master-owned unit

## 1 — Disposition of this file

SOW-04 was minted, then the heredoc that would have filled it was refused
mid-write by the classifier-availability outage. **It sat as a 20-line stub in a
workspace the replacement preflight will inspect.** Nothing was lost: its content
went live to the owning streams instead. It is filled here rather than deleted,
per append-don't-revert, and now carries a resting status.

## 2 — A correction this seat owes

The TCC-incident restraint covered **fresh model or session launches and broad
discovery.** This seat extended it to **all git invocations** — on the reasoning
that `git` resolves to `zeo-35b7d99`, the responsible binary in the TCC trace —
and on that basis **deferred durable filing and declined to verify a peer's
commit.**

That was an **invented broader restriction**. The correct reading permitted
explicit-path ordinary report commands throughout. **Over-compliance is not free:
it produced an unfiled record and an unverified claim, and it did so while
looking like caution.** Recorded because the failure is easy to repeat and hard
to see from inside.

## 3 — The impossibility, as finally established

Three independent closures, the third contributed by the implementing stream and
the whole re-derived independently by the reviewer. Full citations in the ledger.
The practical consequence: the sibling ledger at
`project-plans/<id>-seat-replacements/` is not a preference among options — it is
the only shape left once all three closures hold.

## 4 — OPEN, MASTER-OWNED: stable runtime identity and OS-consent onboarding

The Operator was interrupted by repeated macOS consent prompts naming
`zeo-35b7d99`. Principal obtained a supported grant; the OS record binds it to
**cdhash `47dd89aee11ee283fba9cd6f2f1ae3dc06775e57`**.

**A cdhash-bound grant does not survive a rebuild.** The accepted runtime is
ad-hoc linker-signed with identifier `a.out` and no TeamID, so **every future
runtime build re-opens the prompt storm.** Today's grant fixed today's binary; it
did not fix the class.

This is a **sustainable-cadence** defect in CLAUDE.md's own terms — the governing
metric is whether the Operator can run daily without the manual cost that killed
prior attempts, and repeated consent clicks are exactly that cost. **Owner:
Master. Not started.** Next action: design a stable installed runtime identity
and a deliberate one-time OS-consent onboarding step, so consent is granted at
install rather than re-prompted per rebuild.

## 5 — What remains held
Live replacement is held pending the isolated gates and final independent review.
Native custody is BLOCKED; SOW-13's sealed-image removal plan and the unbuilt
`zeoctl` root-runner remain retained. No VM act is authorized.
