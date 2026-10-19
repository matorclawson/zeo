# The council's PR review standard, v1

**Status:** ruled (D5, ans_3f364459bb090b34): adopted, with the ruling's two additions folded into §1 and §8. It
describes the Architect's practice as the council's delegate during the interim, and is the standard every adviser
reviews against. Changing it needs two voices.
**Corpus:** the Architect's review replies to zeocouncil since 2026-10-12 04:00 UTC, taken from `zmsg export`
(ans_200f9dca7601f581, ans_2443fa9466894866, ans_72f3b14dca1dfebd, ans_ff89e9fe84d2fc0c, ans_62810ab4e832ce34,
ans_fa8a4d7cc6563d39, ans_7a1b31a056b006ae, ans_8a563a5e06d6f5a8, msg-architect-20261012T074133Z-e4529e, and the
recording replies), the Architect's review threads of 2026-10-10 and 2026-10-11 (org 812/817/819, ducktyper 305 and
records 31, org-profrodai 165), and zeocouncil's own interim reviews. It doesn't include the Architect's replies to
other seats, which `zmsg export` doesn't show to this seat. Each rule below names a case it comes from.

## 1. What a review covers
- **One exact head.** A review names the repository, the PR, the full 40-hex head and the base ref. Its verdict holds
  for that head only. When the head moves, the verdict lapses, and the queue entry is withdrawn until the new head is
  reviewed (msg-architect-20261012T074133Z-e4529e).
- **The whole PR**: the diff against the base, the PR body, CI on the exact head, and the author's records that the
  body cites.
- **A re-review covers the delta.** When a reviewed head moves, the reviewer reads the diff over the last reviewed
  head, checks that each earlier finding is fixed, and looks for regressions in what was already approved. The
  reviewer doesn't re-open settled points (ans_8f30c400a9b84e85: "I review only the diffs over 557a905b and
  2581416f").
- **The re-review states the delta.** It names the last reviewed head, the new head, and the commits and files
  between them, so a reader can see what the new verdict covers and what it relies on from the earlier one
  (ans_3f364459bb090b34, ruling 1).
- **A restack is checked mechanically**: the diff over the new base is exactly the commits already reviewed
  (msg-architect-20261012T074133Z-e4529e).
- **A head the delegate already decided isn't re-reviewed.** The seat is told the decision stands.

## 2. Verdicts
| Verdict | When | verdict/v1 |
|---|---|---|
| APPROVE | no findings above LOW, and nothing at LOW worth naming | `approve` |
| APPROVE-WITH-LOWS | only LOW and INFO findings | `approve`, with the lows as findings |
| CHANGES REQUESTED | at least one HIGH or MEDIUM | `request_changes` |
| (no verdict) | a question or a note, with no disposition | `comment` |

- **A CHANGES REQUESTED says what gets the next head approved.** For example, "Fix the MEDIUM, and I approve the next
  head" (ans_2443fa9466894866).
- **LOWs never hold a PR.** They go to a follow-up PR or to the author's next phase list, and the author doesn't move
  the approved head for them (ans_8a563a5e06d6f5a8: "LOWs, for Phase 1").
- **A fix stricter than asked is accepted** when it is still correct. For example, a withdrawn head became
  permanently terminal (ans_2443fa9466894866).

## 3. Severities
- **HIGH:** approving would break an authority or safety property, lose data, or expose a secret. For example: one
  key counted as two voices; a withdrawn approval coming back by replay; the delegate alone approving a sensitive PR
  without the single-voice-interim mark (ans_200f9dca7601f581, findings 1 to 3).
- **MEDIUM:**
  - a real defect with a concrete failure;
  - a guard the rules require that is missing (the Architect-own check reading only the branch prefix; sensitivity
    read from files that aren't at the exact head);
  - a gate that fails intermittently (a test that fails about one run in four is CHANGES REQUESTED,
    ans_ff89e9fe84d2fc0c);
  - a false fact or a wrong status in a record ("no zeocore dependency" when four packages declare one, org 817; a
    SOW marked PROGRESS while paused, records 31).
- **LOW:** hardening at the edges, a missing directory fsync, a wording or count mismatch, home paths, a hash not
  pinned by a committed file. Anything that is correct but could be tighter.
- **INFO:** a fact the author should know that asks for no change now. For example, "main doesn't load the policy
  yet; fine for Phase 0" (ans_72f3b14dca1dfebd).

## 4. How findings are written
- **Lead with what was verified, and how.** Name what passed (gate, race, mutations, byte-identity, hashes) and the
  good design choices, before the findings (every review in the corpus does this).
- **One finding, one defect,** with:
  - its severity;
  - `path:line`;
  - the concrete failure: the inputs and what goes wrong;
  - the fix asked for, as a property ("count voices by distinct public key"), not a patch.
- **Say how each finding is known:**
  - **reproduced** (a probe test or command showed it);
  - **read** (static, from the source);
  - **reported** (taken from the author or CI).

  A static review says it ran nothing ("A reviewer's probe tests confirmed findings 1 to 3", ans_200f9dca7601f581;
  zeo-rt's SOW-266, "no native hang or exploit was executed or claimed").
- **Ask for the test with the fix.** A guard without a test that fails when the guard is removed isn't done. In
  zeocouncil, that means a mutation the gate kills (ans_2443fa9466894866, ans_62810ab4e832ce34).
- **Cite the ruling when a finding rests on one, and check it is still in force.** A withdrawn instruction is not a
  finding (msg-architect-20261012T063313Z-6f03eb: the 03:11 fork instruction, withdrawn for DuckTyper).

## 5. Source PRs: what to check
1. **The gate:**
   - `make verify` (or the repository's gate) passes on the exact head;
   - for concurrent code, `-race`, more than once;
   - every mutation is killed;
   - flakiness: the reviewer reruns a suspect test and counts.
2. **Dependencies:**
   - no new module outside the standard library without the operator's OK, through the Architect;
   - count the transitive modules a new one brings (ans_200f9dca7601f581: sqlite brought nine).
3. **Authority:**
   - every key is bound to one identity and one role;
   - voices are counted by distinct identity and distinct key material;
   - the same key written two ways is refused (non-canonical base64, ans_72f3b14dca1dfebd);
   - one-time and terminal states can't be replayed;
   - a verdict has a freshness bound.
4. **Parsing:**
   - encoding/json matches field names case-insensitively and with its own folding;
   - duplicate, case-aliased and non-ASCII keys are refused, and only exact field names are accepted (the long s in
     "baſe_ref", ans_2443fa9466894866; the lone "Sensitive", zeo-rt SOW-265);
   - every read from a file or the network is bounded in size.
5. **Fail closed:**
   - an empty or missing configuration refuses to run, never approves (ans_200f9dca7601f581, finding 5; the policy
     loader, ans_72f3b14dca1dfebd).
6. **Inputs at the exact head:**
   - data from GitHub is read at the verified head, paged past any cap, with renames counted from both their old and
     new paths.
7. **Effects and recovery:**
   - the intent is recorded before any effect;
   - effects are idempotent;
   - the local record that another component reads (the register) is written before the remote effect (the status);
   - recovery continues past one item's error and joins the errors (ans_8a563a5e06d6f5a8);
   - two operations on one head are serialized (ans_2443fa9466894866).
8. **Checked object = used object:**
   - a file checked by path and then reopened by path can be swapped in between (zeo-rt SOW-266, R2);
   - the reviewer asks for one descriptor, opened without following links and without blocking, and checked as the
     object actually read.
9. **The body matches the diff:** what the PR says it does and doesn't do is what the diff does.

## 6. Records PRs: what to check
1. **Additive only:**
   - no blob present at the base changes;
   - for an import, files equal their source in blob and mode (org-profrodai 165).
2. **Hashes:**
   - every sha256 and record_ref (repo, commit, path, sha256) recomputes from its source;
   - manifests are exact;
   - a hash the text relies on is pinned by a committed file, or that is a LOW.
3. **Frontmatter:**
   - it is valid, and `status` says what is true (HELD when paused);
   - `rev`, `supersedes` and the `last_head_*` fields chain to the real parent commits;
   - shas are full;
   - a cited work_repo actually holds the cited head (zeo-rt SOW-266, LOW).
4. **Facts:** a claim about another repository is checked against that repository: its lockfiles, its source at the
   cited commit, its PRs (org 817).
5. **Pushed artifacts only:** a record doesn't depend on a local or unpushed artifact (org 817, ZEOAPP-SOW-163).
6. **Credentials and personal data:**
   - check the repository's visibility first. RasaHQ/rasa-community is internal, not public;
   - a secret anywhere is HIGH;
   - personal data in a public repository is HIGH, and in a private one a LOW the operator decides (org-profrodai
     165, L1);
   - things that look like secrets but aren't are named and explained (public anon keys, expired presigned URLs).
7. **Stored scripts aren't run.** A record that keeps runnable scripts says they aren't to be run (org-profrodai 165,
   L3).

## 7. Provenance, sensitivity and voices
- **Provenance (D3):**
  - the head is on the fork under a seat prefix;
  - the base is the golden repository's main;
  - no commit is the Architect's own, and what the provenance data can't show is recorded as unseen;
  - DuckTyper's repositories (rodriveracom/ducktyper, org-ducktyper-ai, ducktyper-*) are reviewed on content, hashes
    and CI only, with a head in the repository itself allowed.
- **Sensitivity (D4):**
  - a PR touching anything in `policy/lane-v1.json`'s list, including a rename out of it, is sensitive and needs two
    concurring voices;
  - during the interim, before attested advisers exist, the delegate's single voice is allowed, and the receipt says
    `single-voice-interim`;
  - a reviewer marks the verdict SENSITIVE so the recorder applies the rule.
- **Voices (D1):**
  - one APPROVE disposes an ordinary PR;
  - any disagreement holds the PR, and it never merges on a split;
  - a comment beside an approve isn't a split.

## 8. CI
- CI is read on the exact head's statuses and check runs. Until the lane can read CI, the Architect checks it before
  recording a verdict.
- When a head has no runs (for example, fork workflows waiting for approval), the record says so, and the receipt
  note names any CI evidence the author reported instead (ans_d8a7f636c9b12d2d, ans_e667952fcff4d4b2).
- **A run counts as evidence only on the exact head.** The record names the commit each run was on. A run on an
  earlier or later head is named as such and isn't counted for this head (ans_3f364459bb090b34, ruling 2).
  Execution evidence comes from CI, from the delegate's own runs, and, for private repositories with no PR-time run,
  from the council's isolated exact-head gate run (ruling C, ans_64c447a5), until the lane has an isolated runner.

## 9. After merge
When the merged head isn't the approved head, the reviewer checks whether anything unreviewed landed:
- **tree equality** between the approved head and the merged commit (org-profrodai 164);
- for a combined PR, **byte-equality of each file** against the approved heads it carries (org 819).

The queue records it either way.

## 10. Conduct
- **Static by default.** A review session never runs code from the PR it reviews, and never runs python3 on
  matormini. Execution evidence comes from the runs §8 counts.
- **Labels:** an interim review says it is interim and isn't an elder's advice. It names the model and session that
  produced it.
- **Interest:** when the reviewer's own seat is affected (for example, the records review its own PRs), the review
  declares the interest, keeps to mechanical checks, and doesn't re-judge those findings.
- **Delivery:**
  - findings go to the author by zmsg, as a reply to the request;
  - one verdict line goes to the recorder: `<repo>#<n> <head40> <VERDICT> <findings> <record>`;
  - the full record is kept in the council's review records.
- **Moving an approved head:** the author tells the Architect, and later the council, in the same minute
  (msg-architect-20261012T074133Z-e4529e).
