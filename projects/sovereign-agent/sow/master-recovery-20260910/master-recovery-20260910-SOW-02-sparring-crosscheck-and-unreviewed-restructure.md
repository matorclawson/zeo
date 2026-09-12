---
sow: master-recovery-20260910
n: 2
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
supersedes: master-recovery-20260910-SOW-01-master-seat-recovery-and-queue-reconciliation.md
done_when: The Sparring peer's independent reconciliation is cross-checked against this seat's
  own, every discrepancy is named, and the in-flight work their report surfaced is verified
  from local bytes rather than adopted on trust.
restaufwand: Principal rules on the exact-head disposition of b4a0c56, which archives the
  canonical book and restructures it into four assets without a recorded authorization.
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: Principal boot directive msg_57298f53-b593-4070-a107-14dc8b3c3830; cross-check
  prompted by Sparring relay msg_9bb7da961eb3480d
branch: master/sovereignagent-repo1
last_head_sow_repo: d11ab707
last_head_work_repo: c72a580c1645042f94a56fa7e143938438a71d20
issue_first: true
ledger:
  - claim: sparring-crosscheck-agrees-on-both-workspace-shas
    state: FINDING
    commit: self
    check: "relay msg_9bb7da961eb3480d reports repo1=bcb99dee with 6594bc6b as parent and repo2=c72a580c exact; identical to SOW-01 section 2, reached independently on a separate branch and a separate GitHub account"
    gate: "two-seat independent agreement, the recurrence bar"
  - claim: unreviewed-in-flight-restructure-verified-present
    state: FINDING
    commit: self
    check: "git -C <repo2> log -1 --format='%H %ci %an %s' b4a0c56 -> b4a0c56df9c... 2026-09-09 23:11:26 Mator Clawson 'Restructure the book into four aligned teaching assets'; git log --oneline c72a580c..b4a0c56 -> exactly one commit; git diff --stat -> 1096 files, 1076084 insertions, 135 deletions"
    gate: "none - local object read; the PR/review state this needs is refused to this seat"
  - claim: restructure-carries-no-recorded-authorization
    state: FINDING
    commit: self
    check: "RUN: grep -rl 'book-four-assets' projects/sovereign-agent/ -> exactly one hit, this SOW itself; same for 'four aligned teaching' and for the sha 'b4a0c56' across all projects/ -> one hit each, self. No SOW, ruling or handover names the restructure"
    gate: "none - this claim records an absence, which is its point"
---

# Sparring cross-check, and an unreviewed restructure that outranks the rest of the queue

Appends to SOW-01. SOW-01's findings stand unchanged; this adds what the Sparring peer's
independent reconciliation surfaced and what verifying it turned up.

## 1. The cross-check agrees, and it was reached independently

Sparring (`sovereignagent-sparring`, GitHub `profrod-sparring`) filed its own recovery note at
`projects/sovereign-agent/ruling/SPARRING-RECOVERY-NOTE-sovereignagent-2026-09-10.md`, commit
`a28d7629` on branch `sparring/sovereignagent-repo1`, and relayed `msg_9bb7da961eb3480d` (acked).

On every fact SOW-01 also established, we agree — and we agree having worked from different
branches under different GitHub accounts:

| Fact | This seat | Sparring |
|---|---|---|
| repo1 HEAD vs assigned `6594bc6b` | `bcb99dee`, assigned SHA is its parent | same, "delta is Runtime recovery record" |
| repo2 HEAD vs assigned `c72a580c` | exact | "exact" |
| PRs 93–98 | merged after the handover cutoff | "MERGED post-handover" |
| sap3 registry claim | none in corpus | "no sap3 registry claim in corpus" |
| registry issue 182 | unreachable from this seat | "unreachable from my seat profile" |

That both seats' profiles refuse the registry re-fetch is worth stating plainly: **the
re-fetch the handover makes a precondition is refused to both recovered seats.** It is the
Operator's or the Principal's act, not an oversight either of us can close.

## 2. One point where I do not adopt Sparring's wording

Sparring reports PRs 93–98 were "MERGED post-handover **by Operator**". SOW-01 established the
merges textually and deliberately stopped short of attributing their authorization. The merge
commits prove integration; they do not carry the Operator's name as authorizer. I record
Sparring's attribution **as Sparring's**, and leave the authorization question where SOW-01 left
it: open, and the Principal's.

This is not a disagreement about bytes. It is a refusal to upgrade an attribution into a fact
because a peer stated it — the same discipline that makes the agreement in section 1 worth
anything.

## 3. The finding: a 1.07-million-line restructure, unreviewed, unnamed in the corpus

Sparring named one in-flight branch. Verified from local objects:

- **`b4a0c56df9c74ace40f2b9e89b0fd659849087bc`** — "Restructure the book into four aligned
  teaching assets", authored **2026-09-09 23:11:26 +0100** by **Mator Clawson**.
- Exactly **one commit ahead** of `c72a580c`, the assigned repo2 head.
- **1096 files changed, 1,076,084 insertions, 135 deletions.**
- It moves the canonical book under `archive/book-20260909/` — chapter labs, `lab.schema.json`,
  and `parts/part-1..3` all appear as renames into that archive path — and adds
  `scripts/package_book_assets_v1.py`, `scripts/verify_book_assets_v1.py`,
  `scripts/book_archive_support_v1.py`, `docs/book-migration-20260909.md`, and evidence JSON
  under `docs/evidence/book-four-assets/`.

Three things make this the queue's top item rather than one more branch:

**It was authored by this seat's own GitHub identity.** `Mator Clawson` is `matorclawson` — the
account this Master verified as its own in SOW-01. A prior occupant of this seat did this work
roughly twelve minutes before the host incident, and left it unmerged. I am therefore reviewing
my own seat's predecessor, which is exactly the case where self-grading is worthless and the
Principal's judgment is required.

**No authorization for it exists anywhere in the project corpus.** A grep for
`book-four-assets` across `projects/sovereign-agent/` returns no SOW, no ruling, and no handover
mention. The restructure is not in the recovered queue because nothing in the record ever put it
there.

**It runs at the boundary the handover explicitly fenced.** The current Principal handover's
`must_not_restart` names "the sixteen-chapter edition or Prof Rod publication path as a separate
rendering location", and orientation §5.5 requires the book stay "canonical in Sovereign Agent
and rendered only through profrod-site". A change that archives the canonical book and
re-emits it as four assets is not obviously a violation — it may be precisely the Wave 2
pedagogy the handover asks for — but it is **unmistakably inside the fence the Principal
reserved to itself.** Whether it is the intended restructure or an unauthorized one is not a
question a green test file answers, and not one this Master may answer alone.

### What is NOT claimed

That the work is wrong, redundant, or should be discarded. The directive is explicit that
existing in-flight work is **evidence to reconcile, not superseded** by fresh allocation. It is
not merged, not reviewed, not deleted, and not touched. Its tests were not run: `tests/`
additions are present as text, which proves authorship and nothing about behaviour.

## 4. What this changes in the queue

SOW-01's ten-stream queue stands. This item sits above all of it, because it is the only
reconciliation item that is simultaneously unreviewed, unrecorded, enormous, and inside a
Principal-reserved boundary. Sparring has independently named `b4a0c56` as its own starting
review ground, which converges with this without either seat coordinating on it.

Ordering proposed to the Principal, deciding nothing:

1. **`b4a0c56` exact-head disposition** — authorized restructure, or unauthorized act to be
   reverted or re-chartered. Principal's call; Sparring is positioned to review the head.
2. **The authorization status of PRs 93–98**, merged after the cutoff that reserved them.
3. **`unit-11-store-expansion-pilot-start`'s chain-naming ruling** — the oldest unanswered
   question in the project, and Master-scope, so mine to rule once the Principal is seated.
4. Then the B-group reproductions from SOW-01 section 5.

## 5. Resting state

`CROSSCHECKED / RESTRUCTURE_SURFACED_UNREVIEWED / QUEUE_REORDERED_AS_PROPOSAL / NOTHING_COMMISSIONED_OR_MERGED`
