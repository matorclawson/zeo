---
sow: quackverse-lint-ann-remainder
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-lint-ann-remainder-SOW-1-shipped.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: 4b8d71a
last_head_work_repo: 86956fed
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'whole repo, full stop' projects/quackverse/sow/lint-ann-remainder/quackverse-lint-ann-remainder-SOW-1-shipped.md → hits at lines 16 and 226 (charter + body both claim repo-wide, no carve-out); cd /Users/rodbot/code/zeroemployeeorg/quackverse && .venv/bin/python -m ruff check quack-runner scripts tests quack-integrations --select ANN001,ANN201,ANN202,ANN401 --statistics → 147 errors (73 ANN001, 48 ANN201, 14 ANN401, 12 ANN202), none of these four directories named anywhere in the chain or scoped by its own done_when"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — quackverse/lint-ann-remainder (ANN-family lint sweep-up, closeout chain)

RULING-241 chain-archaeology program, recon-only variant: this stream is already
board-visible (`quackverse-lint-ann-re`, rev 1, `SHIPPED`, per `zeo --board`) — not dark.
No stub is filed; this is the one new RECON rev per the task brief.

Dir holds **1 file**:
`quackverse-lint-ann-remainder-SOW-1-shipped.md` (371 lines), added in a single commit
`9b8650a 2026-08-16 "quackverse-lint-ann-remainder SOW 1: closeout, 130 to 0
ANN001/ANN201/ANN202/ANN401 findings repo-wide, make lint clean, make test-fast unchanged
at 1209 passed 4 skipped 0 failed"`. Birth order is trivial (one file, one commit — no
truncation, no ordering to establish). `zeo --inbox lint-ann-remainder`: 1 document, all
readable, 0 open / 0 answered-by-ruling / 0 resolved / 0 by-supersession. No
`learnings/lint-ann-remainder/` dir exists on disk (`find learnings -iname
'*lint-ann-remainder*'` → empty) — no diary to read.

## 3a — DoD as first stated, and what the (only) rev claims

First-stated DoD is `SOW-1:28-38` (`done_when:`), a runnable predicate: zero
ANN001/201/202/401 findings on `quack-core/src quack-core/tests examples/`, `make lint`
clean, `make test-fast` unchanged at `1209 passed, 4 skipped`, branch fully pushed.
`SOW-1:38` marks it `# Run this session, 2026-08-16: PASS.` — first-stated and last-claimed
are the same text, since this is a one-rev chain; the ledger (`SOW-1:141-214`, 5 claims, all
`SHIPPED`/`FINDING` with non-empty `commit:`+`check:`) and `restaufwand: 0` (`SOW-1:139-140`,
"repo-wide, full stop... Nothing deferred, nothing scoped out") both restate PASS.

**But the DoD's own stated scope does not match its charter's stated scope, and this
recon found live evidence of the gap.** The charter (`SOW-1:15-19` `requested_by`, restated
at `SOW-1:225-230` in the prose "Why this stream exists") says: "every remaining
ANN001/ANN201/ANN202/ANN401 finding in **the whole repo, full stop — no directory
carve-out**." The `done_when:` predicate that actually gates completion (`SOW-1:31-34`) and
every ruff invocation named anywhere in the ledger (`SOW-1:145-147`, `:160-162`, `:164-165`)
scope to exactly three paths: `quack-core/src`, `quack-core/tests`, `examples/` — which is
byte-identical to `make lint`'s own hardcoded scope
(`quackverse` `Makefile:34-35,214`: `SRC := quack-core/src`, `TESTS := quack-core/tests`,
`ruff check $(SRC) $(TESTS) examples/`). The chain never independently checks the literal
repo root against anything wider than what `make lint` itself already covers.

Live re-check this session (`work_repo` `quackverse`, `origin/main` — the branch this
stream's `86956fed` has since merged into): the repo root also holds `quack-runner/` (31
`.py` files), `scripts/` (7), a top-level `tests/` (5, distinct from `quack-core/tests/`),
and `quack-integrations/` (1) — all four confirmed present at this stream's own stated base
commit `7937d38e` (`git ls-tree -d --name-only 7937d38e -- quack-runner scripts tests
quack-integrations` → all four listed, not later additions). None of these four paths is
named anywhere in `SOW-1` or in the sibling chains it names (`grep -rn 'quack-runner' .../
lint-ann-remainder/*.md .../lint-ann*/*.md` → no hits). Running this chain's own
rule-family check against them: `ruff check quack-runner scripts tests quack-integrations
--select ANN001,ANN201,ANN202,ANN401 --statistics` → **147 errors** (73 ANN001, 48 ANN201,
14 ANN401, 12 ANN202) — currently present, unresolved, and never in scope for any check
this chain ran. The "repo-wide, full stop" claim is checked only against a scope narrower
than its own stated claim (the CLAUDE.md §14 banned pattern, generalized from
presence-vs-behavior to scope-vs-claim): `make lint` passing is real and verified, but
`make lint` was never "the whole repo."

## 3b — Ideas raised and dropped

None found. This is a one-rev chain (`n: 1` is the only file), so there is no later rev for
an idea to be absent FROM — the raised/dropped-between-revs pattern this section looks for
does not apply structurally. Checked for ideas raised and abandoned WITHIN the single file
instead (`grep -n -i 'consider\|could\|future\|todo\|possib\|propose\|idea' SOW-1` — hits
only at `:50,:72,:102,:255,:287`, all "X **rather than** Y" typing-decision phrasing, not
proposals left open). The one stated plan deviation (`SOW-1:131-137`,
`abweichung: DISCOVERED-WORK` — round 5's retyping of `log_teaching` surfaced a fresh F401)
was folded into the same round's single commit before it shipped, not dropped or deferred.
The one cross-reference to a sibling stream's estimate mismatch ("unlike the sibling
lint-ann-integrations stream's session, which found a 345-vs-208 estimate gap",
`SOW-1:149-150`) is offered as external corroboration this stream's own count did NOT
drift, not a proposal of this chain's own — nothing to track as dropped.

## 3c — Claims asserted without a check

Every one of the 5 ledger entries (`SOW-1:142-214`) carries a non-empty `commit:` and
`check:`, and all 5 commits resolve in the `quackverse` work_repo (`git log --oneline -1
c4bf91bb / 7a04838a / 86956fed` all return the titled commit — spot-checked this session).
No ledger entry is empty-checked.

The one substantive gap is the scope mismatch already detailed in 3a: the claim
`all-130-repo-wide-ann-sites-annotated-read-before-stamp` (`SOW-1:153-171`) is checked
against `ruff check quack-core/src quack-core/tests examples/` and `make lint` — both real,
both green — but neither check's scope matches the claim's own name ("repo-wide"). This is
the exact "runnable check that proves something real but narrower than the claim" pattern
CLAUDE.md §14 bans for SHIPPED claims, applied here to scope rather than behavior: the
check is not fabricated, it is honestly run and honestly green — it is just answering a
narrower question ("is `make lint`'s own scope clean?") than the one the claim's name and
the charter's own words ("whole repo, full stop") pose.

One other assertion rests on an external authority not independently re-verified inside the
chain itself: `SOW-1:197-198` / `:355-357` states the push to `quackverse-lint-ann-remainder/
main` needed "no Master round-trip" under "RULING-007's standing clearance for own-branch
push." This recon confirmed the ruling exists and supports the claim:
`projects/ducktyper/ruling/RULING-007-durability-push.md:3` ("Standing durability-push
clearance — a stream's own branch goes to origin at every committed pause") and `:26`
("DURABILITY PUSH — standing clearance, and a duty. Every stream pushes ITS OWN feature
[branch]") — the citation holds; recorded here as a grep-checked confirmation, not a gap.

## 3d — Open questions answered in prose

None. `grep -n '?' SOW-1` returns zero hits in the entire 371-line file — no question is
posed anywhere in this chain, so none can be answered-in-prose.

## 3e — Blocked / held / deferred to a ruling

None. `SOW-1:139-140` states explicitly: "RESTAUFWAND: 0... Nothing deferred, nothing
scoped out." `zeo --inbox lint-ann-remainder` (this session) confirms 0 open / 0
answered-by-ruling / 0 resolved / 0 by-supersession — nothing was asked of a ruling and
nothing is waiting on one. The only ruling this chain leans on (RULING-007, for the push
itself) already landed and was confirmed live in 3c above — not a deferral, a closed
citation.
