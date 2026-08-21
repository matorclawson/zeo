---
design: github-workflow-adoption
sow: github-workflow-adoption
project: org
genre: design
n: 2
rev: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
requested_by: projects/org/sow/github-workflow-adoption/CHARTER-github-workflow-adoption.md
status: DECIDED
decided_into: "ruling: 347"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: branch-protection-404-on-all-four-repos-reconfirmed
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/{org,zero-employee,ducktyper,quackverse}/branches/main/protection -> 404 Not Found on all four, run fresh this session"
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: charter-zero-issues-org-wide-claim-is-FALSE-for-two-of-four-repos
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/{repo}/issues?state=all&per_page=100 --jq 'length' filtered to select(.pull_request==null): org=0, zero-employee=0, ducktyper=42 real issues (19 closed/23 open), quackverse=2 real issues (1 closed/1 open). The charter's 'zero issues found anywhere' does not hold once PRs are excluded from the /issues endpoint's combined count."
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: real-issues-are-dormant-pre-corpus-era-not-active-discussion
    state: FINDING
    commit: self
    check: "ducktyper's 42 real issues: most recent updated_at across all of them is 2026-06-01 (~11 weeks stale as of 2026-08-21); only 14/42 have any comments at all, rest have 0; sample bodies/titles ('SOW: ...', 'Statement of Work — ...') show these are a pre-existing legacy work-tracking habit that predates or runs parallel to this org's SOW/ruling corpus, not live little-Claude discussion. quackverse's 2 real issues are similarly dormant (0-200 char bodies, no comment threads)."
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: has-wiki-charter-claim-is-STALE-for-zero-employee
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/{repo} --jq '{has_issues,has_wiki}': org=false, ducktyper=false, quackverse=false, but zero-employee=TRUE. The charter's 'has_wiki: false on all four repos' does not hold today — it has moved (or was wrong) for zero-employee specifically, verify again before any future filing relies on this."
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: ci-workflow-inventory-reconfirmed-plus-job-names
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/{repo}/contents/.github/workflows: org=none, quackverse=none, zero-employee=[ci.yml,publish.yml], ducktyper=[content-lint.yml]. Read ci.yml raw content: single job named 'test'. Read content-lint.yml raw content: single job named 'content-lint'. These are the literal required-status-check names a branch protection rule would need to reference for zero-employee and ducktyper respectively."
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: pypi-environment-required-reviewer-rule-reconfirmed-plus-admin-bypass-detail
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/zero-employee/environments/pypi -> protection_rules has one required_reviewers rule, prevent_self_review:false (matches charter), reviewer=rodriveracom, PLUS a detail the charter did not name: can_admins_bypass:true at the environment level — even this existing GitHub-side gate is not un-bypassable by an org admin."
    gate: "recon — gh api against live GitHub, no code gate applies"
  - claim: org-repo-settings-json-has-no-deny-list-at-all-contra-boot-doc-framing
    state: FINDING
    commit: self
    check: "Read org/.claude/settings.json in full: {model, alwaysThinkingEnabled} only, no permissions block. Read org/.claude/settings.local.json: explicitly ALLOWS git merge/rebase/push unrestricted. ducktyper and quackverse DO carry a permissions.deny block but it lists only git reset --hard, rm -rf, .env reads, npm/uv publish, vercel — NOT push --force, merge, or rebase (contra roles/agents/zeo-stream.md's own 'WHAT THE MECHANISM STILL REFUSES' line, which names force-push/filter-branch/reset --hard/clean -fdx/rm/sudo/publish/deploy/.env). zero-employee's settings.json has neither an allow nor a deny block, only a git-stash PreToolUse hook. GM-BYPASS-PROBE-363 (grep-located in learnings/quackverse-lint-mypy-backlog/) was measured specifically in quackverse's own configuration, not org's, not zero-employee's, and not a claim that generalizes to all four repos' current committed settings without repo-by-repo verification."
    gate: "recon — Read against live repo files, no code gate applies"
  - claim: three-not-two-un-synced-copies-of-zeo-stream-md-found-live-this-session
    state: FINDING
    commit: self
    check: "roles/agents/zeo-stream.md (canonical, currently shown as 'M' modified in git status this session — live drift-repair in progress), .claude/agents/zeo-stream.md (stale: still teaches 'sow-lint --locate' not 'zeo --locate', last touched commit 0f268bd, missing RULING-308/314/286 content per diff), .agents/profiles/zeo-stream.md (a THIRD copy, itself differing from .claude/agents/zeo-stream.md by an extra Antigravity dual-compat section per direct diff). The charter cited this drift as a closed, dated 2026-08-21 finding; live re-check shows it is not fully closed and is in fact a three-way split, not two, with roles/agents/zeo-stream.md showing uncommitted changes in this exact session's working tree."
    gate: "recon — git status/git log/diff against live worktree, no code gate applies"
  - claim: docs-dirs-exist-in-three-of-four-work-repos-actively-maintained-product-facing-not-corpus-duplicate
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/{repo}/contents/ for dirs named docs: org=none, zero-employee=docs/ (getting-started.md, releasing.md, tutorial.md), ducktyper=docs/ (17 files + 5 subdirs: agents, authoring, decisions, phase-wp, runbooks), quackverse=docs/ (4 files + legacy/ subdir). Local mtimes on zero-employee/docs and ducktyper/docs show edits within the last 1-5 days (Aug 16-20), i.e. currently maintained, not abandoned. Content read (getting-started.md, CLI.md) is install/CLI/product-reference material for an outside user or agent consuming the shipped tool — not a duplicate of SOW/ruling/charter corpus content. One exception found: ducktyper/docs/authoring/ contains its own vendored copy of sow-authoring-SKILL.md, a second potential drift-parallel structurally similar to the zeo-stream.md finding above, not fixed here, flagged only."
    gate: "recon — gh api + local ls/head against live repos, no code gate applies"
next_three_acts:
  - "Master reads this design filing and either rules directly or requests Sparring co-sign per RULING-286 s4 before converting any DECIDED approach into a charter"
  - "if Master rules toward GitHub branch protection for org/quackverse, note the real CI-must-exist-first dependency this filing surfaces before chartering a bare protection rule with no status check to name"
  - "if Master rules the zeo-stream.md three-way drift needs its own fix, that is a separate stream's job (agent-copy-resync already exists per git status output above showing that stream's SOW as modified in this same tree) — not this design's to resolve"
---

# github-workflow-adoption — SOW-2 — design/ filing (RULING-286 fifth genre)

This is a **design filing**, not a decision. Per the charter and
`authoring/design-authoring-SKILL.md`: recon and comparison only. Nothing below
enables branch protection, Issues, or Wiki for real. See `NOT DECIDING HERE:` at
the end.

Every fact below was re-verified live this session (2026-08-21) via `gh api`,
`gh repo view`, `git log`/`git status`/`diff`, and `Read` against the actual four
repos — not carried over from the charter's own recon unchecked. Two of the
charter's own cited facts turned out to be **stale or wrong** on re-check (see
gap 2 and gap 3 below); both corrections are load-bearing for the approaches
that follow.

---

## GAP 1 — Branch protection a local bypass can't route around

QUESTION: should this org turn on GitHub-side branch protection on `main` for
some or all of the four repos, and if so, using which mechanism (required
status checks vs. required reviewers vs. both), given that two of the four
repos have no CI workflow to name as a check?

**Re-verified ground:**
- `gh api repos/zeroemployeeorg/{org,zero-employee,ducktyper,quackverse}/branches/main/protection`
  → `404 Not Found` on all four, run fresh this session. Matches the charter.
- CI workflows: `org` and `quackverse` have **no** `.github/workflows` directory
  at all (confirmed via `gh api .../contents/.github/workflows`, both parse as
  "not found"). `zero-employee` has `ci.yml` (single job named `test`) and
  `publish.yml`. `ducktyper` has `content-lint.yml` (single job named
  `content-lint`). These are the literal job names a required-status-check rule
  would need to cite for the two repos that have any CI at all.
- `zero-employee`'s `pypi` GitHub Environment already has a real
  `required_reviewers` protection rule (`prevent_self_review: false`, reviewer
  `rodriveracom`) — confirmed via `gh api .../environments/pypi`. New detail not
  in the charter: `can_admins_bypass: true` at the environment level, i.e. even
  this existing GitHub-side gate is admin-bypassable, not absolute.
- Local/prompt-layer gates, re-checked file-by-file rather than assumed
  fleet-wide: `org/.claude/settings.json` carries **no** `permissions` block at
  all (just `model`/`alwaysThinkingEnabled`); `org/.claude/settings.local.json`
  **explicitly allows** `git merge`, `git rebase`, `git push` unrestricted.
  `ducktyper` and `quackverse` do carry a `permissions.deny` list, but it names
  only `git reset --hard`, `rm -rf`, `.env` reads, `npm publish`, `uv publish`,
  `vercel` — not `push --force`, `merge`, or `rebase`. `zero-employee`'s
  settings carry neither an allow nor deny block, only a `git stash`
  PreToolUse hook. The `GM-BYPASS-PROBE-363` measurement cited in
  `roles/agents/zeo-stream.md` ("the deny list... STILL HOLDS under bypass")
  traces (via `learnings/quackverse-lint-mypy-backlog/`) to a probe run
  specifically against **quackverse's** configuration — it is real evidence for
  quackverse, not a verified claim about `org`'s or `zero-employee`'s current
  committed settings, which this session confirms differ from it.

APPROACHES:
- name: GitHub-side required status checks + required reviewers on `main`, per repo
  evidence: "confirmed 404 (no protection exists) on all four repos this session; ci.yml job `test` and content-lint.yml job `content-lint` are real, nameable checks today for zero-employee/ducktyper; org/quackverse have zero CI to name, so a required-status-check rule for those two is not actually enforceable until a CI workflow exists first — a real, named dependency, not a footnote"
  tradeoff: "enforced server-side, survives any local misconfiguration or bypass (the exact gap local-only gates just measured as inconsistent above) — but for org and quackverse this is a two-step dependency (ship CI first, then gate on it), and even where it's turned on, GitHub branch protection is itself admin-bypassable by design (matching the pypi environment's own can_admins_bypass:true) unless 'include administrators' is explicitly set, which has its own operational cost (an admin working solo can lock themselves out of their own hotfix path)"
- name: extend the existing pypi-Environment required-reviewer pattern to `main` itself via a deploy-branch-policy or a second Environment gating pushes
  evidence: "the pypi Environment's required_reviewers rule is real and already in production use for zero-employee releases (gh api confirms it); Environments are designed to gate *deployments*, not arbitrary branch pushes — GitHub's own branch protection API is the mechanism actually designed for protecting `main` against direct pushes/force-pushes, Environments protect a *release/deploy step*, a narrower and different surface"
  tradeoff: "reuses a pattern the org already trusts operationally, but it's the wrong mechanism for the actual named threat (a lint-bypassing or forced push straight to `main`) — Environments don't intercept `git push` to a branch at all, only workflow runs that declare that environment as their target, so this approach would not actually catch what gap 1 is asking about and would need branch protection anyway for the branch-push threat specifically"
- name: do nothing GitHub-side; harden local-only gates instead (deny-list parity across all four repos' settings.json, closing the gaps this recon just found)
  evidence: "this session found org has no deny list, zero-employee has no deny list, and ducktyper/quackverse's existing deny lists don't cover push --force/merge/rebase despite boot-doc prose claiming they do — there is real, fixable inconsistency here even under the current all-local model"
  tradeoff: "closes the measured inconsistency but does not close the structural gap the charter names by name: a differently-configured harness, a human with git and no hook installed, or any git client that isn't this session's own Claude Code instance routes around every local gate regardless of how consistent they're made across these four repos — hardening local-only gates raises the bar but cannot reach the 'GitHub itself enforces it' bar the charter is asking about"

---

## GAP 2 — Issues for little-Claude discussion

QUESTION: should this org start using GitHub Issues for some class of
discussion it currently has no channel for (or a worse channel for), given that
Issues are enabled everywhere and real issues already exist (just not
recently used) in two of the four repos?

**Re-verified ground — this is where the charter's own recon needs a real
correction, not a restatement:**
- `has_issues: true` on all four repos — confirmed, matches charter.
- **The charter's "zero open or closed issues found anywhere" is false.** The
  `/issues` API endpoint returns both true issues and PRs combined; filtering
  to `pull_request == null` (true issues only): `org` = 0, `zero-employee` = 0,
  **`ducktyper` = 42** (23 open / 19 closed), **`quackverse` = 2** (1 open / 1
  closed). This is a material correction, not a nuance — two of the four repos
  have real, non-trivial Issue history.
- But the *spirit* of the charter's framing survives the correction: ducktyper's
  42 issues are dormant (`updated_at` on the most recently touched one is
  2026-06-01, ~11 weeks stale as of today; only 14/42 have any comment at all,
  the rest have zero). Titles read as a pre-existing "SOW"/"Statement of Work"
  habit that predates or runs alongside this org's own SOW/ruling corpus
  (`SOW — voice-dup-reconcile`, `SOW: Cross-Package Sharing`, etc.) — i.e. these
  look like an earlier, informal precursor to the very corpus this org now
  uses, not active parallel usage today. quackverse's 2 issues are similarly
  thin (short/empty bodies, no comment threads).
- `roles/agents/zeo-stream.md` vs `.claude/agents/zeo-stream.md` vs
  `.agents/profiles/zeo-stream.md`: re-checked live this session, this is a
  **three-way** split, not the two the charter names. `.claude/agents/`'s copy
  still teaches the retired `sow-lint --locate` verb and is missing
  RULING-308/314/286 content; `.agents/profiles/`'s copy differs again from
  `.claude/agents/`'s by an extra Antigravity dual-compatibility section.
  `roles/agents/zeo-stream.md` itself shows as **currently modified** in this
  session's `git status` — i.e. the drift-repair this charter cites as already
  "found and fixed 2026-08-21" is, live, still an open working-tree edit, not a
  closed fact. This is strong, current, first-hand evidence for the charter's
  own "two un-synced channels is a known failure shape" argument, independent
  of Issues specifically — it shows the failure mode is real and still active
  in this corpus today, which weighs against adding a *third* uncoordinated
  channel (Issues) for a purpose (little-Claude discussion) the SOW/ruling
  corpus already has genres for.
- `intake/` was minted 2026-08-07 (confirmed: earliest files in `intake/`
  dir are dated 2026-08-07, `intake/README.md` states the same date) precisely
  to give the *operator's* raw intent — arriving in chat — a home. This is the
  exact seam the charter suggests Issues might also fit.

APPROACHES:
- name: adopt Issues specifically for operator-facing questions/asks that arrive in chat, as a GitHub-native front door parallel to (not replacing) `intake/`
  evidence: "intake/ was built 2026-08-07 to solve exactly this class of gap (operator intent has no home) — its own README names the problem it fixes; a human who only checks GitHub notifications and never opens this corpus's own file tree genuinely cannot participate in intake/'s genre system today, which is a real, distinct audience Issues could reach that intake/ cannot"
  tradeoff: "this is the exact 'two parallel un-synced channels' failure this session just independently re-confirmed is live and unresolved in this corpus (the zeo-stream.md three-way split, found while doing THIS recon, not carried over) — an Issue and an intake/ file covering the same operator ask would need a real sync mechanism (which channel is authoritative? does an Issue's resolution get back-filled into intake/, or vice versa?) that does not exist today and was not chartered here; standing this up without that sync mechanism first risks recreating the same drift class at a second layer"
- name: adopt Issues for nothing; the corpus already has genres (RULING-REQUESTED SOW, design filing) that do everything a GitHub Issue would do for a stream
  evidence: "a stream escalating today files status: RULING-REQUESTED on a SOW rev, which is async, cited, machine-checked by zeo --inbox/--triage, and already the sanctioned channel every stream boots knowing; nothing in this session's recon found a stream-to-stream or stream-to-Master need that a RULING-REQUESTED SOW or a design filing cannot already serve — the 42 dormant ducktyper issues and 2 dormant quackverse issues are not evidence of an active unmet need, they read as leftover history from before this org's own corpus existed"
  tradeoff: "correctly avoids adding a second channel for what a stream already has covered, but does not address the one real gap the first approach names honestly: a human operator who is not fluent in this corpus's genre system (SOW/ruling/charter/design frontmatter, zeo verbs) has no GitHub-native way to leave a question a stream will see, other than continuing to rely on chat sessions and the existing intake/ file-authoring flow, which some non-technical stakeholders may not do"
- name: use Issues for the 42/2 dormant items specifically — either close them out as historical or explicitly migrate/re-file any still-relevant ones into the corpus, without adopting Issues going forward
  evidence: "the dormant issues are real, dated, on-disk facts (this session's own gh api pull) that currently sit outside both intake/ and the SOW corpus — e.g. ducktyper #60 'Cross-Package Sharing — Cleanup and Catch-Up' and #61 'voice-dup-reconcile' are still open and could describe real unclosed work no current SOW chain tracks"
  tradeoff: "this is itself close to the NOT THIS boundary — the charter and this design's own NOT DECIDING HERE line forbid migrating content into or out of Issues; naming this as an approach for a later charter to evaluate is fine, but doing it here would be exactly the overreach the charter fences off"

---

## GAP 3 — Wiki / institutional memory structure

QUESTION: should this org enable GitHub Wiki on any repo for human-facing
reference documentation, given that a maintained, non-corpus `docs/` structure
already exists in three of the four repos and appears to already be filling
that role?

**Re-verified ground — second correction to the charter's own recon:**
- `has_wiki: false` — confirmed for `org`, `ducktyper`, `quackverse`. **`zero-employee`
  now shows `has_wiki: true`.** The charter's blanket "false on all four repos"
  does not hold today; it has moved (or was already wrong) for zero-employee
  specifically. No wiki *pages* were checked (the Wiki API needs the wiki repo
  itself cloned to inspect content, out of this filing's write-set/read-scope
  to attempt), so this finding is limited to the repo-setting flag, not
  evidence of actual wiki content existing.
- `docs/` directories: **absent** in `org`; **present and actively maintained**
  in the other three. `zero-employee/docs/` has `getting-started.md`,
  `releasing.md`, `tutorial.md` (local mtimes Aug 10/17/18 — days-old, current).
  `ducktyper/docs/` has 17 files plus 5 subdirectories (`agents/`, `authoring/`,
  `decisions/`, `phase-wp/`, `runbooks/`) covering architecture/spec/CLI
  reference (`IR_SPEC.md`, `COMPILER_ERRORS.md`, `MOMENT_FORMAT_SPEC.md`,
  `CLI.md`), local mtimes mostly Aug 16-20 — actively maintained, not stale.
  `quackverse/docs/` has 4 files plus a `legacy/` subdir, dated 2026-08-06
  (older but still the only docs surface for that repo).
- Content check, not just existence: read `zero-employee/docs/getting-started.md`
  and `ducktyper/docs/CLI.md` in full. Both are genuinely outside-reader/agent
  product-reference material (install steps, CLI contract, exit codes) — not a
  restatement of any SOW/ruling/charter content. `grep` for corpus genre
  markers (`ruling:`, `charter:`, `sow:`) across all three `docs/` trees found
  only incidental mentions in two files, plus one structurally notable
  exception: `ducktyper/docs/authoring/` contains its own **vendored copy of
  `sow-authoring-SKILL.md`** — a second potential drift-parallel to the
  zeo-stream.md three-way split found in gap 2, not investigated further here
  (out of scope), flagged for whoever picks this up next.
- The corpus's own machine-checkable apparatus (`zeo`/`sow-lint`, `--triage`,
  `resolved_by:`, schema grading) has no Wiki equivalent — a Wiki page cannot
  be graded, cited by a ruling's `resolved_by:`, or picked up by `zeo --inbox`.
  This is a structural, not just a stylistic, difference, confirmed by reading
  `authoring/design-authoring-SKILL.md`'s own description of how this genre's
  linter (`schemas/design.py`) works — no analogous mechanism exists or could
  easily exist for a Wiki page.

APPROACHES:
- name: no Wiki adoption anywhere; the existing `docs/` directories already are the human-facing-reference answer, and the SOW/ruling/charter/learnings/design corpus stays the sole operational memory
  evidence: "three of four repos already have current, actively-edited docs/ trees serving exactly the audience (outside reader, product user, agent consuming the shipped tool) a Wiki would serve, with no sign of neglect (mtimes days-old) or gap (install/CLI/architecture all covered); zero-employee's has_wiki:true is a repo SETTING, not evidence any wiki content exists there, and no wiki content was found to exist anywhere"
  tradeoff: "docs/ content lives inside the main repo's own PR/review flow (a docs change goes through the same git history, branch, and any future branch-protection gap-1 might add) rather than a separately-permissioned wiki surface some orgs use to let non-committers edit reference docs directly in a browser — if that specific editing-friction reduction is ever wanted, docs/ doesn't provide it and Wiki would"
- name: enable Wiki specifically where has_wiki is already true (zero-employee) for genuinely external, non-technical audience content docs/ isn't reaching (e.g. a PyPI-package landing narrative), leave the other three repos as-is
  evidence: "zero-employee already has has_wiki:true set and already publishes to PyPI (confirmed via the pypi Environment finding in gap 1) — it is the one repo in this org with a real outside-installer audience distinct from an internal contributor, which is the audience Wiki's browser-editable, repo-history-decoupled surface actually suits"
  tradeoff: "starts a second, real content surface with zero machine-checkable tie back to the corpus (no resolved_by:, no zeo --triage visibility) for exactly one repo, which is a smaller blast radius than org-wide adoption but still opens the same class of drift risk (a Wiki page and a docs/ file both claiming to be the 'real' getting-started guide) gap 2 just found a live, current example of at the doctrine-file layer"
- name: fold any future Wiki-shaped need into docs/ instead, treating 'docs/ vs Wiki' as a settled non-question and closing this specific sub-thread without further recon
  evidence: "no repo in this org currently has any Wiki *content* (only zero-employee has the flag set, with nothing found published under it); the existing docs/ trees are demonstrably current and already doing the human-facing-reference job across three of four repos, so there is no measured unmet need driving Wiki adoption today, only the flag's mere existence on one repo"
  tradeoff: "this forecloses the one real differentiator the second approach names (browser-editable-without-a-PR) without weighing it on its own merits — appropriate only if that editing-friction reduction is judged not worth having; that judgment is exactly what a Master's ruling, not this filing, should make"

---

NOT DECIDING HERE:

This filing does not enable GitHub branch protection, Issues workflow, or Wiki
on any repo. It does not migrate any SOW/ruling/charter/learnings content into
Issues or Wiki, and does not propose specific rule configurations (which status
checks, which reviewers, which repos) as a final answer — the approaches above
name real options and real, freshly-gathered evidence, not a preferred
direction. It does not resolve the two corrections this filing found in the
charter's own recon (the real ducktyper/quackverse issue counts, and
zero-employee's has_wiki:true) into any action — they are reported as
corrected ground for whoever rules next. It does not fix the three-way
zeo-stream.md drift or the ducktyper-vendored sow-authoring-SKILL.md copy found
incidentally while gathering evidence for gaps 2 and 3 — both are flagged for a
separate stream's attention, not addressed here. Only a subsequent Master
ruling or charter, converting one or more approaches above into assigned work,
decides any of this.
