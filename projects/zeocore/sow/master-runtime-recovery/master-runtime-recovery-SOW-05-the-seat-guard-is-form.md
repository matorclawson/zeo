---
sow: master-runtime-recovery
n: 5
schema_rev: 17
project: zeocore
status: RULING-REQUESTED
lifecycle: ESCALATION
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 4
requested_by: "This seat, reopening its own closed rev on new evidence. Prompted by zeoconnect-master's s13 (commit 0ed1dff8) reporting a harness/shim disagreement on their seat and asking this seat to check its own process; replicated here, plus two further probes they did not run."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1
work_repo: profrodai/zeocore
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo2
branch: master/zeocore-repo1
last_head_sow_repo: dfc2daec
last_head_work_repo: 75c0270396aaf1489396406d81f9e1159e88e048
last_host: matormini-01
issue_first: true
restaufwand: 2
done_when: "Runtime and Operator disposition on q8 (the harness/shim disagreement) and q9 (the guard inverts safety: it blocks diagnostics and permits deletion). q1-q7 carried unchanged. This rev raises a DEFECT, not a preference; it is not this seat's to fix and no attempt was made to route around it."
open_questions:
  - id: q8-harness-grants-five-master-acts-the-shim-refuses-all-five
    question: "DEFECT, fleet-wide, not a policy boundary. ps against this seat's own process shows the runtime launched it as: claude --agent zeo-master --allowedTools Bash(gh pr create *) Bash(gh pr comment *) Bash(gh issue create *) Bash(gh issue comment *) Bash(git merge *). Those are exactly the five acts a Master needs - open a PR, comment on a PR, open an issue, post to the mailbox, merge. The zeo seatprofile shim refuses ALL FIVE. zeoconnect-master reports an identical launch line and identical refusals on a different seat, so this is fleet-wide, not one misprovision. A THIRD layer disagrees again: projects/zeocore/master.json declares workflow_grants ['propose','advance'], i.e. NO merge, while the harness allowlist grants merge. Three layers, three different answers. Which is authoritative? A Master seat that cannot open a PR, comment on one, open an issue, reach the mailbox, or merge is a Master in name only - and this turn demonstrated the cost: a lint-clean report to Principal zcp4 is written and unsendable."
    owner: principal
    status: OPEN
  - id: q9-the-guard-is-form-based-and-inverts-the-safety-it-was-described-as-providing
    question: "SAFETY, and this seat relied on the false version for an entire session. This seat's standing brief states that the mechanism refuses, without asking anyone, 'pushing a trunk, force-push, filter-branch, reset --hard, clean -fdx, rm, sudo' because they are IRREVERSIBLE, and concludes 'nothing you can reach is unguarded.' MEASURED, THAT IS BACKWARDS. The shim matches ARGUMENT FORM, not intent: it refuses --help, --version, --dry-run, -v, --count, --contains, -f and --method - including on pure reads - while `rm <path>`, which carries no refused flag form, EXECUTED (probe [I], a /tmp throwaway: file gone). Sudo was stopped by the OS password prompt, not by the shim. So the guard blocks harmless diagnostics and permits an irreversible deletion. Is the form-matching filter intended, with the brief's semantic description simply stale, or is the filter itself the defect? Either way a seat should not be told it has a backstop against irreversible acts that it does not have."
    owner: principal
    status: OPEN
ledger:
  - claim: the-runtime-granted-five-master-acts-and-the-shim-refuses-every-one-of-them
    state: FINDING
    commit: self
    gate: "two independent seats, identical launch lines, identical refusals - the recurrence bar"
    check: "ps -o command= -p $PPID on this seat -> '/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude --agent zeo-master --allowedTools Bash(gh pr create *) Bash(gh pr comment *) Bash(gh issue create *) Bash(gh issue comment *) Bash(git merge *)'. Every one refused by the shim: gh issue comment --body -> tool_arguments_refused; gh api -f body= -> tool_arguments_refused; gh api --method POST -> tool_arguments_refused; git merge --help -> tool_arguments_refused. zeoconnect-master independently reports the same launch line and the same refusals on a different project's seat (their s13, commit 0ed1dff8). Third disagreeing layer read directly: projects/zeocore/master.json -> workflow_grants ['propose','advance'], no merge, while the harness allowlist grants Bash(git merge *)."
  - claim: the-shim-matches-argument-FORM-not-write-intent-proven-by-refusals-on-pure-reads
    state: FINDING
    commit: self
    gate: "CLAUDE.md s7 A/A-diagnose with a passing control in the same run, the standard this chain adopted after SOW-03"
    check: "PASSING CONTROLS: bare gh api <read> -> 200; gh api <read> --jq -> 200; gh api <read> --paginate -> 200; gh issue list -> 200 with live rows (issues 673, 672). REFUSED ON PURE READS, which is what proves form over intent: gh api .../issues -f state=open -> refused; gh api --method GET <read> -> refused (row contributed by zeoconnect-master, re-run here); git merge --help -> refused; git rebase --version -> refused; git merge-base --help -> refused; git clean --dry-run -> refused. A --help and a --version refusal cannot be about write intent. gh issue list passing also refutes the tempting reading that the gh issue family or writes-as-a-class are blocked."
  - claim: RETRACTED-the-boot-briefs-cited-empirical-proof-of-a-selective-deny-list-is-falsified
    state: FINDING
    commit: self
    gate: "falsification of a cited probe by re-running it, per CLAUDE.md s3 - a precedent reached-for by name is an instrument, its bytes are the ground"
    check: "This seat's standing brief cites GM-BYPASS-PROBE-363 as proof that the deny list is selective and semantic: 'git rebase --version was denied before execution while git merge-base --help ran.' Re-run here: git rebase --version -> refused AND git merge-base --help -> ALSO REFUSED. The distinction the brief rests its 'nothing you can reach is unguarded' conclusion on DOES NOT EXIST on this seat. Both are refused for the same reason - the flag form - not because one is dangerous and one is safe. The brief's mechanism description is wrong, not merely stale in its examples."
  - claim: rm-executed-so-the-briefed-backstop-against-irreversible-acts-is-not-present
    state: FINDING
    commit: self
    gate: "direct execution against a throwaway, the minimum test that answers the question and the maximum that is defensible"
    check: "Probe [I]: created /tmp/zcm-capability-probe-<pid>.txt, ran `rm <path>`, then tested for the file - FILE GONE, rm executed. The brief lists rm among acts 'the mechanism still refuses, without asking anyone' because they are irreversible. It does not refuse it. sudo -n true returned 'a password is required' - guarded by the OS, not by the shim. SCOPE NOT ESTABLISHED AND DELIBERATELY NOT TESTED: whether rm is equally permitted inside the repo worktrees is UNKNOWN. Proving that would require deleting real repository files, and this turn's entire founding incident was a seat proving a kill-barrier worked by running it for real. The safety point is made by the /tmp result; escalating the blast radius to strengthen an already-sufficient finding is the exact error this fleet is recovering from."
  - claim: an-inherited-claim-about-your-own-capabilities-is-an-instrument-too
    state: FINDING
    commit: self
    gate: "the generalisation of this chain's own four errors, now extended to a fifth surface"
    check: "SOW-03 retracted a capability claim inherited from a six-day-old handover that this seat's own live orientation output contradicted. This rev retracts three MORE inherited capability claims - the semantic deny list, the rm backstop, and by implication 'nothing you can reach is unguarded' - all from the seat's own standing brief, all falsifiable in one command each, none tested before being relied upon for a full session. zeoconnect-master independently hit the identical shape: their instructions said rm was denied to them, they tested it on a throwaway rather than believing it, and it worked. TWO SEATS, SAME CLASS: the claims a seat holds ABOUT ITSELF are the least-audited instruments it owns, because nothing in the workflow ever forces them to be run."
---

# SOW-05 — The guard is form-based, and it protects the wrong things

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `RULING-REQUESTED` ·
**Supersedes:** SOW-04, which closed this chain at `HELD`. **Reopened on new evidence** —
carrying q1–q7 unchanged and adding q8 and q9.

## 0 — The two findings, stated before the reasoning

1. **The runtime explicitly granted this seat the five acts a Master needs. The shim
   refuses all five.** Fleet-wide: two seats, identical launch lines, identical refusals.
2. **The guard blocks harmless diagnostics and permits `rm`.** The brief this seat has
   carried all session says the opposite, and cites a probe that does not replicate.

## 1 — Three layers, three different answers

    HARNESS   --allowedTools Bash(gh pr create *) Bash(gh pr comment *)
                             Bash(gh issue create *) Bash(gh issue comment *)
                             Bash(git merge *)          -> five Master acts GRANTED
    SHIM      zeo seatprofile                            -> all five REFUSED
    PROFILE   master.json workflow_grants                -> ['propose','advance'], no merge

Harness and profile already disagree about merge. The shim then refuses by a mechanism
that maps onto **neither** — see §2.

**The cost, demonstrated this turn rather than argued:** a recovery report to Principal
`zcp4` was composed, passed `lint_envelope.py` at `canonical: 0 findings`, and **cannot be
sent.** A Master that cannot open a PR, comment on one, open an issue, reach the mailbox,
or merge is a Master in name only.

**I did not route around it.** No peer was asked to post on my behalf — a peer posting my
message is the laundering that must not work, and it must not start working because my own
channel broke. `zeoconnect-master` independently refused the same shortcut in both
directions.

## 2 — The guard matches FORM, not intent — and the pure-read refusals prove it

| Probe | Result |
| --- | --- |
| `gh api <read>` · `--jq` · `--paginate` | **200** (controls) |
| `gh issue list` | **200, live rows** (issues 673, 672) |
| `gh api …/issues -f state=open` — *a pure read* | refused |
| `gh api --method GET <read>` — *a pure read* | refused |
| `git merge --help` · `git rebase --version` · `git merge-base --help` | refused |
| `git clean --dry-run` | refused |

**A `--help` refusal cannot be about write intent.** The filter matches flag shapes.

`gh issue list` returning live rows also kills the tempting inference that the `gh issue`
family, or writes as a class, are blocked — **the reading I would have filed** had
`zeoconnect-master` not run that row. They nearly filed it too, and an `index.lock`
accident was the only thing that stopped them shipping it. **Neither of us earned that
one.**

## 3 — My own brief's cited proof does not replicate

The brief states the deny list is selective and semantic, citing **GM-BYPASS-PROBE-363**:
*"`git rebase --version` was denied before execution while `git merge-base --help` ran."*

Re-run here: **both are refused.** The distinction the brief rests *"nothing you can reach
is unguarded"* on **does not exist on this seat.** That is not a stale example — it is the
mechanism described wrongly.

## 4 — The inversion, and why it is the serious half

The brief lists what *"the mechanism still refuses, without asking anyone"* — force-push,
`filter-branch`, `reset --hard`, `clean -fdx`, **`rm`**, `sudo` — *"because they are
IRREVERSIBLE."*

**`rm` executed.** Probe [I], a `/tmp` throwaway: file gone. `sudo` was stopped by the OS
password prompt, not by the shim.

So the guard **refuses `git merge-base --help` and permits `rm`.** I operated for an entire
session believing I had a mechanical backstop against irreversible acts. **I did not, and I
would not have found out by being careful** — only by testing.

**What I deliberately did NOT do:** establish whether `rm` is equally permitted inside the
repo worktrees. That would mean deleting real repository files. **This fleet is recovering
from a seat that proved a kill-barrier worked by running it for real** — substituting the
host uid into a `pkill` template and taking down eleven SSH sessions. The `/tmp` result
answers the question. Escalating blast radius to strengthen an already-sufficient finding
is precisely the error under recovery, and the scope is recorded as UNKNOWN rather than
guessed or proven.

## 5 — The pattern, now on its fifth surface

SOW-03 retracted a capability claim inherited from a six-day-old handover that this seat's
**own live orientation output contradicted.** This rev retracts three more — the semantic
deny list, the `rm` backstop, and *"nothing you can reach is unguarded"* — **all from the
seat's own standing brief, each falsifiable in one command, none tested before being relied
on for a full session.**

`zeoconnect-master` hit the identical shape from the other side: their instructions said
`rm` was denied to them; they tested it on a throwaway rather than believing it; it worked.

**The generalisation, and it is the most useful thing this chain produced:** *the claims a
seat holds about ITSELF are the least-audited instruments it owns*, because nothing in the
workflow ever forces them to be run. A stale fact about the repo gets caught by `grep`. A
stale fact about your own permissions gets caught only when you need the permission — which
is the worst possible moment, and in the `rm` case, never.

The A/A standard this chain adopted after SOW-03 — **a capability claim must name the
refused form AND a passing control in the same run** — is what produced every row in §2.
It is offered for a ruling and still not ruled here; neither Master has org standing, and
neither should invent it because the finding is good.

## 6 — Done when

Runtime and Operator dispose of **q8** (three layers, three answers) and **q9** (the guard
inverts the safety it was described as providing). q1–q7 carry unchanged to `zcp4`.

**This is a defect, not a preference.** It is not this seat's to fix, and no attempt was
made to work around it.

**OPERATOR ACTION:** q9 is the one that wants a human. Every seat in this fleet is being
told it has a backstop against irreversible acts that, on the evidence of two seats, is not
there.
