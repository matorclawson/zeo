---
sow: quackverse-repo-hygiene
project: quackverse
rev: 65
n: 66
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 65
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-231 s4 (named the 6 residuals, declined to pre-decide their fix);
  quackverse-repo-hygiene-SOW-64 (small seed charter posing the 3 options)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: repo-hygiene/e501-six-residual-noqa
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a3818ff7
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git fetch origin -q && \
  git merge-base --is-ancestor a3818ff7 origin/repo-hygiene/e501-six-residual-noqa && \
  echo "PUSHED: a3818ff7 is on origin/repo-hygiene/e501-six-residual-noqa" && \
  git show a3818ff7:quack-core/tests/test_integrations/google/drive/test_drive_service_permissions.py | sed -n '2p' | grep -q "# noqa: E501" && \
  echo "DONE_WHEN: PASS (narrow per-line noqa confirmed present at shipped commit)"
restaufwand: |
  - Branch pushed (repo-hygiene/e501-six-residual-noqa, a3818ff7), NOT merged to main -- per
    this stream's own standing scope limit (Master merges, never a stream).
  - The 14 other, pre-existing E501 hits in the same
    quack-core/tests/test_integrations/google/drive/ subtree (docstrings, inline comments --
    see ledger row 2) are untouched by this rev, by design: a per-line noqa on exactly the
    `# path:` line cannot hide them, which is the whole reason option 2 (narrow per-line
    noqa) was chosen over a blanket per-file-ignore (SOW-62 already disqualified that shape).
    Nobody owes a fix for those 14 from this charter.
  - Directory-depth/naming of quack-core/tests/test_integrations/google/drive/ was NOT
    investigated as a possible pre-existing restructure item (SOW-64's own restaufwand
    flagged this as worth a quick grep before proposing option 1) -- moot here since option 1
    was not chosen, but naming the gap: if a future session independently wants to flatten
    that subtree for unrelated reasons, this rev's noqa comments would need to move or be
    dropped along with the rename. Low-priority, not blocking.
  - repo-wide `make verify` lint stage still fails on this branch, identical in shape to
    main's own pre-existing 1838-vs-1844 backlog (see ledger row 4) -- not a regression, not
    fixed by this rev, not in scope for this charter.
ledger:
  - claim: six-residuals-remeasured-fresh-match-sow-64-exactly
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: ".venv/bin/ruff check --select E501 quack-core/tests/test_integrations/google/drive/
      on origin/main HEAD (46418bc9), filtered to line-2 hits only"
    check: "Exactly the same 6 files, exact same overflow amounts SOW-64's restaufwand
      recorded (94/92/96/97/92/89 chars = 6/4/8/9/4/1 over the 88-char limit):
      operations/test_operations_download.py, operations/test_operations_folder.py,
      operations/test_operations_list_files.py, operations/test_operations_permissions.py,
      operations/test_operations_upload.py, test_drive_service_permissions.py. Confirmed
      stable (relpath-length-driven, not content-driven) as SOW-64 predicted -- main's HEAD
      (46418bc9) matched SOW-64's own last_head_work_repo exactly, zero drift since the seed
      was filed."
  - claim: option-3-checked-and-collapses-into-option-2-no-narrower-surface-exists
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check --help | grep -i noqa; ruff 0.16.2 config surface inspection; web
      search cross-check on ruff's documented E501 suppression mechanisms"
    check: "Ruff exposes exactly two suppression granularities: per-line `# noqa: <code>`
      (finest available) and `[tool.ruff.lint.per-file-ignores]` (file-glob only, already
      disqualified by SOW-62). No line-content-pattern or comment-pattern exemption surface
      exists between those two. Option 3 (SOW-64's 'check whether ruff supports a narrower
      exemption') is answered: it does not, beyond the per-line noqa that IS option 2. The
      two options are therefore not actually distinct in mechanism -- this is a bounded,
      non-exhaustive check as SOW-64 asked for, not a full audit of every ruff config
      surface."
  - claim: option-1-relpath-shortening-declined-no-independent-motivation
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "judgment call per SOW-64/RULING-231's own framing -- RULING-231 s4 itself
      characterizes this option as 'unlikely to be worth the churn for 6 files'"
    check: "Declined. A directory rename purely to satisfy a lint line-length rule, with no
      other motivating reason surfaced in this session, is a real judgment cost (path
      churn, import-path updates, git history discontinuity) for a single-digit-character
      cosmetic fix on 6 files. Consistent with RULING-231's own stated expectation. Not
      independently re-litigated at length, per SOW-64's own instruction not to let this
      balloon."
  - claim: narrow-per-line-noqa-applied-and-shipped-clean
    state: SHIPPED
    commit: a3818ff7
    gate: "worktree cut off origin/main (46418bc9) at
      .claude/worktrees/repo-hygiene-e501-six-residual, branch
      repo-hygiene/e501-six-residual-noqa; Edit tool applied ' # noqa: E501' to exactly the
      `# path:` line (line 2) of each of the 6 files; make setup (fresh venv); make verify"
    check: "6 files changed, 6 insertions(+), 6 deletions(-) -- comment-only diff, zero code
      lines touched. format-check: 419 files already formatted, no reformat triggered.
      E501 gate-scope count: 272 -> 266 (exactly the 6 targeted lines). Exact-finding diff
      (ruff --output-format=json, relpath-normalized) between origin/main's baseline (1844
      findings) and the worktree post-fix (1838 findings) shows precisely the 6 targeted
      E501 hits resolved and ZERO new findings introduced anywhere in
      quack-core/src+quack-core/tests+examples/ gate scope. pytest on the affected subtree
      (quack-core/tests/test_integrations/google/drive/) is byte-identical before/after: 50
      failed / 98 passed / 2 errors on both main and the worktree -- pre-existing failures
      (unrelated legacy debt), confirmed unaffected by this comment-only change, not merely
      assumed. Pushed to origin/repo-hygiene/e501-six-residual-noqa at a3818ff7, worktree
      removed after push (work preserved on the pushed branch, per WORK-REPO.md's own
      per-block worktree ritual)."
  - claim: no-ruling-landed-since-231-changing-this-charters-scope
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --inbox quackverse-repo-hygiene (org corpus, ref main@75a517f)"
    check: "0 truly open items. SOW-64 does not appear in the inbox listing at all (it is
      the live, unresolved seed this rev answers, correctly not yet closed by anything
      until this rev). SOW-65 (the immediately-prior chain entry) is an unrelated closeout
      -- RULING-232's rebase-authority answer to SOW-58 -- and explicitly states in its own
      body that 'quackverse-repo-hygiene's live thread continues on SOW-64's seed,
      unaffected by this closeout,' confirming this rev is the correct next act on the
      chain."
genre: sow
---

# SOW — Repo Hygiene — Rev 65 (n:66) — SHIPPED: narrow per-line noqa on the 6 residual E501 QV-LLM path-line overflows

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 64 (n:65, `quackverse-repo-hygiene-SOW-65-annotate-scrub-rebase-closeout.md`)

## Disposition

SOW-64 seeded a small, explicitly-bounded charter: 6 files under
`quack-core/tests/test_integrations/google/drive/` whose QV-LLM `# path:` line alone exceeds
the 88-char E501 limit by 1-9 characters, even in strip-mode's minimal form, because their
relpaths are long. RULING-231 s4 named these 6 explicitly after its repo-wide `--mode strip`
execution (SOW-63) resolved 255 of 261 original hits, and left three options undecided:
shorten relpaths, accept via a narrow per-line `# noqa: E501` exception, or check for a
narrower ruff exemption surface.

Re-measuring fresh confirmed all 6 files and their exact overflow amounts are unchanged from
SOW-64's seed (stable, relpath-length-driven as predicted). A bounded check of ruff's
suppression surfaces found no line-content-pattern exemption distinct from per-line `# noqa`
— option 3 collapses into option 2's own mechanism, since per-line `noqa` already is the
finest granularity ruff offers (`per-file-ignores` remains file-glob-only, as SOW-62
originally found). Option 1 (shortening relpaths) was declined per RULING-231's own framing —
a directory rename for 6 files' cosmetic line-length compliance is real churn with no
independent motivation surfaced this session.

**Shipped: a narrow, per-line `# noqa: E501` on exactly the `# path:` line of each of the 6
files** — not a blanket per-file-ignore, which would hide the 14 other, unrelated,
pre-existing E501 hits confirmed still present in the same subtree (docstrings, inline
comments). Verified via an exact-finding diff (not just a count) against `origin/main`'s own
lint baseline: precisely the 6 targeted lines resolved, zero new findings introduced anywhere
in gate scope, format-check unaffected, and the affected subtree's pytest results
byte-identical before/after (50 failed / 98 passed / 2 errors, pre-existing and unrelated).
Pushed to `origin/repo-hygiene/e501-six-residual-noqa` at `a3818ff7`; not merged to `main`
(Master's act, per standing scope). This closes the loop RULING-231 s4 opened.

## Self-lint

Run before filing: `PYTHONPATH=/Users/rodbot/code/zeroemployeeorg/sow-lint/src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-66-e501-residual-six-files-noqa-shipped.md`

— quackverse-repo-hygiene, 2026-08-16
