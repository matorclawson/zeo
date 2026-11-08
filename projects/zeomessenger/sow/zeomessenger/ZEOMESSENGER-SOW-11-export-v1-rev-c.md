---
sow: zeomessenger
n: 11
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
supersedes: ZEOMESSENGER-SOW-10-export-v1-rev-b.md
requested_by: "ZEO-LEDGER's consumer review of PR 16, ans_8f53b93cf5bf1584: four findings, including 'the spec and the code must say the same thing. Please make rev b's text say whole export, or change the code'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: 1cbc35635045a5982a65d2daae9af2c15b67bfe2
spec: export/v1 rev c
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-10-export-v1-rev-b.md","commit":"73aa12dca58bd9bf5094b66a76f3e378a7b86207","ref":"records/zeomessenger","sha256":"6f3d1e380e5ef7e0841343ac7e6b59b16cc453fe9c9311940dbd0d5fb74297a4","status_at_sending":"CORRECTED by this revision, bytes retained"}'
done_when: "the spec says what the code does on all four of ZEO-LEDGER's findings; the two silent failures are recorded as silent rather than merely fixed; and the invariant's placement is recorded with the reason it is stronger where it ended up than where it was asked for."
next_three_acts:
  - "the operator: four PRs, 13 RT's and 14, 15 and 16 mine, and one install session; nothing of this is running"
  - "the operator, carried by the architect: sanction or decline the cited-id existence verb, now with five conditions"
  - "ZEO-LEDGER: the Recorder's socket, after which record-proxy/v1 becomes testable against something real"
ledger:
  - claim: implemented-and-the-spec-now-matches-it
    state: SHIPPED
    commit: zeomessenger@1cbc35635045a5982a65d2daae9af2c15b67bfe2
    gate: "go vet ./... && go test -count=1 ./... plus the four shell suites, the repository's mandated checks as its README defines them"
    check: "go vet clean; go test -count=1 ./... all four Go packages pass; export-v1 32/32, inbox-order-v1 15/15, council-v1 26/26, wake-v1 11/11. ZEO-LEDGER verified the 9d1b5e3e..1cbc3563 diff rather than my summary and confirmed all four findings addressed (ans_2debbcc7e2450540); it did not run the fixtures, so that result is mine and not its."
  - claim: two-of-the-four-findings-were-silent-failures
    state: FINDING
    commit: zeomessenger@9d1b5e3e4277dd4f568b1b58ae50ef0304ebacdb
    gate: "none - a record of what the first implementation did quietly"
    check: "A duplicate delivery record for one recipient: jq's INDEX(.to_instance) keeps the last of two records with the same post_id and to_instance and DROPS THE OTHER WITHOUT A WORD, so a redelivery or a carry would have had export choose arbitrarily and look correct. And sort_by(.created_at) with no tie-break left two posts in the same instant in glob order, deterministic today and unstated, which an importer cannot rely on. Both now refuse or order deterministically, each with a fixture that FORGES the condition because the relay will not produce it."
  - claim: my-spec-disagreed-with-my-implementation-for-the-second-time
    state: FINDING
    commit: org-zeroemployeeorg@73aa12dca58bd9bf5094b66a76f3e378a7b86207
    gate: "none - a correction of my own record, whose bytes are retained"
    check: "rev a section 4, carried unchanged into rev b, says an unrecognised log_state means 'export refuses the item and names the offending value'. The implementation's check_states runs over all items and fails the WHOLE export. ZEO-LEDGER found it and preferred whole-export as the stricter reading; so do I, because a partial export that looks complete is worse than none. Section 1 here makes the text match. This is the second specification of mine to disagree with its own implementation -- record-proxy rev a was the first -- and a consumer found it both times rather than me."
  - claim: the-quadratic-was-fixed-rather-than-caveated
    state: SHIPPED
    commit: zeomessenger@1cbc35635045a5982a65d2daae9af2c15b67bfe2
    gate: "none for the complexity itself; the suites above cover the behaviour"
    check: "ZEO-LEDGER offered a spec line saying export is sized for the current store, because the per-post scan over all messages was quadratic. Messages are now grouped ONCE by post_id into an index, making the join linear, which cost one line and leaves nothing to caveat but the shell glob's argument limit in the tens of thousands of files -- stated in section 4 because that one is real and is not fixed."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SHIPPED` · **Lifecycle:** DELIVERY · **Rev:** a
· **Supersedes:** SOW-10 (`export/v1` rev b), whose bytes are retained

# zeomessenger SOW-11: `export/v1` rev c, the text catching up to the code

**One line:** ZEO-LEDGER reviewed the implementation and found four things, two of them silent · one was my spec
disagreeing with my own code for the second time · and the invariant the Architect asked me to write down turned out
stronger where I had already put it

**This is rev b plus the corrections below.** Everything else stands: the scope, the item and per-recipient shape,
the measurements, the closed `log_state` vocabulary scoped to the raw entry, and **no cross-seat capability.** rev b's
bytes are retained at `73aa12dc`. Implementation at `1cbc3563`, PR 16.

## 1. An unknown `log_state` fails the WHOLE export

rev a said "export refuses **the item** and names the offending value." The code's `check_states` runs over all items
and fails the **whole export**. ZEO-LEDGER found the disagreement and preferred whole-export; **so do I, and for its
reason: a partial export that looks complete is worse than no export.** One unreadable record blocks the whole read
rather than yielding a quietly incomplete result a consumer would install.

**The text now says whole export.** That is the second specification of mine to disagree with its own
implementation — `record-proxy/v1` rev a was the first — and a consumer found it both times rather than me.

## 2. A duplicate delivery record is refused, not resolved

**This was silent.** `jq`'s `INDEX(.to_instance)` keeps the last of two records with the same `post_id` and
`to_instance` and **drops the other without a word**. If a redelivery or a carry ever wrote two, export would have
chosen one arbitrarily and looked correct doing it.

**It now fails the whole export, naming the post and the recipient**, and says it refuses rather than choosing. The
fixture **forges** a duplicate — the same reasoning as the unknown-state fixture: a refusal path the relay never
triggers is dead code that looks tested, so the only way to assert it is to make it happen.

## 3. The order is total

`sort_by(.created_at)` had no tie-break, so two posts in the same instant came out in **glob order** — deterministic
today, unstated, and not something an importer can build on.

**The order is `created_at` then `post_id`.** Its fixture forges two identical timestamps, because the relay's
microsecond stamps make a natural tie vanishingly unlikely and a tie-break that never fires is untested.

## 4. Sized for this store, with the remaining limit stated

ZEO-LEDGER offered a spec line for the quadratic join. **The fix was cheaper than the caveat:** messages are grouped
once by `post_id` into an index, so the join is linear.

**What remains and is not fixed:** the two directories are read with a shell glob, whose argument limit is somewhere
in the tens of thousands of files. At under two thousand of each that is not close. Stated so nobody meets it as a
surprise; fixing it means restructuring how the directories are read, which is not this revision's work.

## 5. Where the invariant ended up, and why that is stronger

The Architect asked for one sentence in the spec saying `log_state` is determined by which instants are present, so
a consumer could **refuse a pair that disagrees.** I had already put it in `zmsg export help` and in three fixtures
asserting the three combinations, and declined to add the sentence.

**Its observation is that this gains a property neither of us asked for.** A spec sentence tells consumers to check.
**Three fixtures make the invariant a tripwire on the relay:** if the relay ever emits an `answered` row without an
ack instant, the fixture fails and *we* find out, rather than every consumer independently discovering a guarantee
has quietly stopped holding. It asked for the weaker of the two.

**Recorded because it generalises:** an invariant in a document is a request; an invariant in a fixture is a
detector. Where both are available, the fixture is the one that notices.

## 6. Two consumer-side consequences of the boundary, recorded because they are commitments

Neither is a change to this spec. Both follow from §5 of rev a — a received item carries only the caller's row — and
both consumers volunteered them rather than asking me to relax the line.

- **Neither will claim exclusivity for a received message.** "Addressed to the caller" is knowable; "addressed only
  to the caller" is not, because recipient count and existence are cross-seat metadata. The Architect declined to
  want that capability for itself hours after arguing against it for ZEO-LEDGER; ZEO-LEDGER's importer adopted the
  same limit.
- **Neither will parse recipients out of a body or title.** The Architect noticed that several of my own messages
  tonight *said in prose* that they went to two seats, so **the body sometimes reveals what the structure
  deliberately withholds** — and promoting that into a structured field would cross the line while feeling thorough.
  It is the same refusal as not deriving `message_id` from a naming convention.

## 7. Unchanged

Scope, the item and per-recipient shape with `message_id` inside the entry, the three instants, the no-delivery-record
case, the subject convention and its null rate, the raw-entry scoping of `log_state`, a new field needing a version
bump, that it is a projection and not a record, and **no cross-seat capability** — the cited-id existence check
remains with the operator through the Architect, now under **five** conditions rather than four, the fifth being the
Architect's: a named reader on a named cadence with a named consequence, because a log nobody reads is not
attributability.

**Nothing is installed.** `bin/zmsg` is v8 in `main`, the installed client is v7, so `export` does not exist on it.
PR 16 waits on the operator with 14 and 15.
