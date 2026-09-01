---
sow: docs-uv-sweep
rev: b
n: 2
schema_rev: 17
project: zeocore
seat:
incarnation: 7318d1ba
created: '2026-09-01'
updated: '2026-09-01'
supersedes: a
requested_by: "Master zcm3 CHANGES-REQUESTED relay on zeocore PR #32, citing Sparring's review (2026-09-01) -- pin docs/tutorials/google-docs-integration.md:14 and docs/tutorials/bluesky-integration.md:15 to >=0.6.0"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
resume_cost: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /tmp/zc-uv
branch: docs/uv-migration
last_host: matormini-01.local
last_head_sow_repo: b78b1960
last_head_work_repo: b2e632b88b2cbbfdd7e35fc7a8b1b24b130f7ba7
done_when: "gh pr view 32 --repo zeroemployeeorg/zeocore --json state -> OPEN, merges to main; Sparring re-approves the pushed head; no further act owed unless further review comments land"
next_three_acts: ["none owed -- scope closed pending Sparring re-approval and Master merge of PR #32", "if further review comments land, push a follow-up commit to docs/uv-migration in the same worktree (/tmp/zc-uv)", "no reopening of this chain for a future release's extras/version changes -- that is a new stream"]
restaufwand: 0
abweichung: DISCOVERED-WORK
ledger:
  - claim: google-docs-and-bluesky-tutorial-installs-pinned-to-0-6-0-per-sparring-review
    state: SHIPPED
    commit: zeocore@b2e632b8
    check: "Rev a's sweep converted these two lines pip->uv but did not carry the >=0.6.0 pin Master had already directed for RELEASE_NOTES.md's identical [calendar,bluesky] install line -- Sparring caught the gap on PR review. Fixed: docs/tutorials/google-docs-integration.md:14 now reads uv pip install \"zeocore[calendar]>=0.6.0\"; docs/tutorials/bluesky-integration.md:15 now reads uv pip install \"zeocore[bluesky]>=0.6.0\". Executed, not read: in two fresh throwaway venvs (uv venv --python 3.14), ran each pinned line verbatim -> both resolved zeocore 0.6.0; then imported the exact symbol each tutorial's own code actually uses a paragraph later -- GoogleDocsService (google-docs-integration.md's own import) and BlueskyIntegration (bluesky-integration.md's own import, read off the file at line 21 rather than guessed) -- both imported cleanly. git diff confirms exactly these two one-line changes, no other line in either file touched; wc -l before/after unchanged on both files (136 and 142 respectively)."
    gate: "manual command execution (see check) plus make verify below"
  - claim: no-other-install-line-needed-the-pin-rule-applied-correctly-not-blind-sed
    state: FINDING
    commit: zeocore@b2e632b8
    check: "Master's rule, stated explicitly and independently confirmed against the files: pin only where an install line leads into an import of google.docs or social.bluesky within the same document -- not every extras line, not QUICKSTART's bare install. Verified QUICKSTART.md:192's uv pip install zeocore is unrelated to either module (its only Google/Bluesky-adjacent mention is prose at :212 pointing at the notion extra, not an install command, and not one of the two named modules). Verified docs/tutorials/calendar-integration.md, notion-integration.md, and mcp-server-with-claude-code.md install calendar/notion/mcp respectively for THEIR OWN integration's demo, not for docs or bluesky, so Master's stated rule does not reach them even though calendar-integration.md's extra name string overlaps textually with google-docs-integration.md's. No third line was pinned; the two named were the only two that needed it."
    gate: "none -- direct read of each file's own extra name and own import statement is the verdict, no gate applicable to a scope-boundary finding"
  - claim: make-verify-full-8-stage-gate-still-green-after-the-pin-commit
    state: SHIPPED
    commit: zeocore@b2e632b8
    check: "make verify re-run in the /tmp/zc-uv worktree after the pin commit, same fresh .venv from rev a's setup (no re-provisioning needed, doc-only diff): 2971 passed, 4 skipped, 90.14% coverage (floor 90%), exit 0, 'verify complete: doctrine gate passes' -- byte-identical verdict to rev a's run, as expected for a docs-only change. Independently re-confirmed a third time by the repo's own pre-push hook during git push."
    gate: "make verify"
  - claim: pin-commit-pushed-to-the-same-branch-not-a-new-pr-landing-verified-content-addressed
    state: SHIPPED
    commit: zeocore@b2e632b8
    check: "git push origin docs/uv-migration (no -u, no new branch, per Master's explicit do-not-open-a-new-PR instruction) succeeded: 2d83b213..b2e632b8 docs/uv-migration -> docs/uv-migration. Landing verified content-addressed, not merely 'push exited 0': git fetch origin docs/uv-migration then git rev-parse origin/docs/uv-migration -> b2e632b88b2cbbfdd7e35fc7a8b1b24b130f7ba7, byte-identical to local HEAD and to gh pr view 32's headRefOid. gh pr view 32 confirms state OPEN, mergeable MERGEABLE, same PR number -- no second PR was opened."
    gate: "none -- direct git/gh command exit codes plus the content-addressed re-read above are the verdict"
---

# SOW — docs-uv-sweep · Rev 2 (review-response: two tutorial installs pinned, pushed to the same PR)

## Why this revision exists

Rev a shipped the full pip-to-uv sweep and opened PR #32. Before that SOW's
report finished reaching Master, Sparring's review landed on the PR:
CHANGES-REQUESTED on exactly two lines. Master relayed the same instruction
twice (the two messages arrived close together — the second explicitly
noted my report had crossed the first in flight), both stating the
identical fix, so this rev treats them as one instruction, not two.

**The gap, named precisely by Master/Sparring:** rev a converted
`docs/tutorials/google-docs-integration.md:14` and
`docs/tutorials/bluesky-integration.md:15` from `pip install` to `uv pip
install`, correctly, but did not carry forward the `>=0.6.0` version pin
that rev a *had already applied* to `RELEASE_NOTES.md`'s textually
identical `[calendar,bluesky]` install line. Same underlying hazard Master
named in the original mid-session amendment — 0.5.0 has neither
`google.docs` nor `social.bluesky`, both tutorials import the module
within a paragraph of the install line, a warm index-cache resolve to
0.5.0 would produce a `ModuleNotFoundError` a paragraph later — just
un-applied to these two tutorial-specific install lines because they use
single-extra names (`[calendar]`, `[bluesky]`) rather than the compound
`[calendar,bluesky]` form the pin was first written against. This is
**`abweichung: DISCOVERED-WORK`** against rev a's own `next_three_acts`
(which stated "none owed... unless review comments land," and one did).

## What I did

Verified the worktree was still exactly where rev a left it
(`/tmp/zc-uv`, branch `docs/uv-migration`, clean, HEAD `2d83b213`) before
touching anything. Read both files' exact current lines with `sed -n`
before editing — confirmed both were still un-pinned as Master described,
not already fixed by a race with an earlier message.

Applied two one-line, anchored edits:
- `docs/tutorials/google-docs-integration.md:14`:
  `uv pip install "zeocore[calendar]"` → `uv pip install
  "zeocore[calendar]>=0.6.0"`
- `docs/tutorials/bluesky-integration.md:15`:
  `uv pip install "zeocore[bluesky]"` → `uv pip install
  "zeocore[bluesky]>=0.6.0"`

`wc -l` before/after confirmed unchanged on both files (136, 142); `git
diff` confirmed exactly these two lines changed, nothing else in either
file touched.

**Held the line Master drew, deliberately did not over-apply.** Master's
rule is explicit: pin only an install line that leads into a demo import
of `google.docs` or `social.bluesky` within the same document — not every
extras line in the sweep, and specifically not QUICKSTART's bare `uv pip
install zeocore`. I checked this against the file contents myself rather
than taking the rule on faith: `docs/tutorials/calendar-integration.md`,
`notion-integration.md`, and `mcp-server-with-claude-code.md` each install
their own named extra (`calendar`, `notion`, `mcp`) for their own
integration's demo — none of them import `google.docs` or
`social.bluesky`, so none needed the pin even though
`calendar-integration.md`'s extra-name string is a substring match against
`google-docs-integration.md`'s (`[calendar]` appears in both, for
different reasons — the docs tutorial borrows the calendar extra because
there is no separate `docs` extra, the calendar tutorial installs it
because it *is* the calendar demo). Applying the pin by string-match
instead of by actual-import would have been the same blind-sed instinct
the original brief warned against, wearing a different justification.

**Behavioral proof, not presence — both pinned lines executed, not just
read.** In two fresh throwaway venvs under this session's scratchpad:
- `uv pip install "zeocore[calendar]>=0.6.0"` → resolved `0.6.0` →
  `from zeo_core.integrations.google.docs import GoogleDocsService` (the
  tutorial's own class) imported cleanly.
- `uv pip install "zeocore[bluesky]>=0.6.0"` → resolved `0.6.0` → my first
  guess at the import symbol (`BlueskyService`) was wrong and threw
  `ImportError`; I did not paper over that, I re-read the tutorial's own
  `from zeo_core.integrations.social.bluesky.service import
  BlueskyIntegration` at line 21 and re-ran with the correct symbol, which
  imported cleanly. Recorded here rather than silently discarding the
  first failed attempt — it's a small honest miss, not a finding about the
  package.

**Gate.** `make verify` re-run in `/tmp/zc-uv` on the same environment rev
a had already set up (a docs-only diff needs no re-provisioning): 2971
passed, 4 skipped, 90.14% coverage, exit 0 — byte-identical verdict to rev
a's run, as expected. Independently re-confirmed a third time by the
repo's own pre-push hook during `git push`.

**Push — same branch, no new PR, per Master's explicit instruction.**
`git push origin docs/uv-migration` (deliberately no `-u`, no new branch
name) → `2d83b213..b2e632b8 docs/uv-migration -> docs/uv-migration`.
Landing verified content-addressed, the same discipline rev a used and
the same lesson `docs-py314-pins`' Master addendum paid for: `git fetch
origin docs/uv-migration` then `git rev-parse origin/docs/uv-migration` →
`b2e632b88b2cbbfdd7e35fc7a8b1b24b130f7ba7`, byte-identical to local HEAD
and to `gh pr view 32`'s own `headRefOid`. `gh pr view 32` confirms the
same PR number, `OPEN`, `MERGEABLE` — no second PR opened, matching
Master's instruction exactly.

## Discipline ledger

- No `uv.lock` drift this time (the `.venv` from rev a's setup already
  existed; `make verify` didn't need to touch the lockfile) — checked via
  `git status --short` before staging, same discipline as rev a, just no
  side effect to revert this time.
- `git diff --cached --name-only` confirmed exactly the two intended files
  staged before commit, nothing foreign.
- No `--no-verify`, no bare `git add -A`/`git commit -am`, no test file
  touched.

## Channel audit

Both of Master's messages (the CHANGES-REQUESTED relay and the
independent-verification follow-up) are recorded here in full rather than
treated as unlogged chat instructions. No new ruling-request was needed —
this is an ordinary review-response, not a fork or ambiguity.

## What shipped

- Same branch: `docs/uv-migration`, same PR: `#32` (not reopened).
- New commit: `b2e632b88b2cbbfdd7e35fc7a8b1b24b130f7ba7` — "docs: pin the
  two demo-integration tutorial installs to 0.6.0 or newer" — 2 files
  changed, 2 insertions, 2 deletions.
- PR #32 remains OPEN, MERGEABLE, head updated to this commit — Sparring's
  prior review was dismissed automatically by the branch update, per
  Master's stated expectation, and re-approval is awaited, not chased.

## Resume pointer

None needed unless further review comments land on PR #32, in which case
the next act is another commit to `docs/uv-migration` in the same
worktree (`/tmp/zc-uv`), not a new SOW rev unless the scope itself changes
again.
