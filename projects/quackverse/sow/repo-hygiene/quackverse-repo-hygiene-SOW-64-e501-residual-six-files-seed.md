---
sow: quackverse-repo-hygiene
project: quackverse
rev: 63
n: 64
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 63
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "RULING-231 s4 (names these 6 files as a residual, explicitly left for a future
  repo-hygiene increment to disposition) -- Master seeding that follow-on at end-of-pass handover"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 46418bc9
standdown_cause: RELIEVED
standdown_ground: "RULING-231's own disposition (--mode strip repo-wide) shipped clean via
  SOW-63, merged, independently re-verified by Master before merging. This seed is the small,
  explicitly-named residual RULING-231 s4 declined to pre-decide, not a stalled thread."
next_three_acts:
  - "zeo --locate quackverse-repo-hygiene . && zeo --inbox repo-hygiene -- confirm no ruling
    landed since RULING-231, re-confirm the 6 files and their exact overflow amounts below are
    still accurate (they should be stable -- these are relpath-length-driven, not content-
    driven, and nothing in this pass touched these 6 files' actual header content beyond the
    repo-wide strip that already ran) before picking a disposition"
  - "read RULING-231 s4 in full (the exact three options it names: shorten relpaths, accept as
    a named permanent exception, or narrowly widen the # path: line's own E501 budget) --
    Master does not pre-rule which of the three is correct, that judgment is this stream's own"
  - "this is a SMALL charter -- 6 files, each 1-9 characters over the 88-char limit (see
    restaufwand for exact per-file counts). Do not over-invest; a clean one-paragraph
    disposition with a one-line fix (or a documented, permanent decline) is the right size of
    response, not a multi-day investigation"
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  .venv/bin/ruff check --select E501 --statistics quack-core/src quack-core/tests examples/ 2>&1 | \
  grep -qE "^(0|[0-9]+)\s+E501" ; \
  echo "DONE_WHEN placeholder -- the executing stream sets its own real predicate once it picks
    a disposition (fixed count, or a documented decline with the count staying at 272)."
restaufwand: |
  WHY THIS SEED EXISTS: RULING-231 (2026-08-16) ruled on the QV-LLM header banner's E501 debt
  and ordered `--mode strip` repo-wide, executed cleanly via
  `quackverse-repo-hygiene-SOW-63-qvllm-strip-mode-executed.md` (merged to main by Master,
  independently re-verified). That execution resolved 255 of 261 banner-generated E501 hits
  (527 -> 272 gate-scope E501 count). The remaining 6 are structurally different: even the
  MINIMAL strip-mode `# path: <relpath>` line alone exceeds 88 chars, because these 6 files
  sit at deeply nested paths. RULING-231 s4 named them explicitly and declined to pre-decide
  their disposition, leaving three named options for "a future repo-hygiene increment":

  1. Shorten the relpaths (RULING-231's own text: "unlikely to be worth the churn for 6
     files" -- a directory rename/flatten purely to satisfy a lint line-length rule is a real
     cost or a real judgment call, not a free action).
  2. Accept 6 residual E501 hits as a known, permanently-named exception (e.g. a narrow,
     explicitly-commented per-file `# noqa: E501` on just the `# path:` line of each of the 6
     -- NOT a blanket per-file-ignore, which SOW-62's own investigation already disqualified
     as hiding OTHER real E501 debt in the same file; a line-level noqa on the QV-LLM path
     line specifically does not have that blind-spot problem since it's the only line that
     could ever overflow in a strip-mode block).
  3. Narrowly widen JUST the `# path:` line's own E501 budget (check whether ruff supports a
     line-content-pattern exemption distinct from a whole-file per-file-ignore -- SOW-62's own
     investigation found `[tool.ruff.lint.per-file-ignores]` is file-glob-only with no
     comment-pattern mechanism, but did not exhaustively check every ruff config surface for a
     narrower option; worth a quick, bounded check before assuming option 3 is unavailable).

  THE 6 FILES, WITH EXACT OVERFLOW (measured 2026-08-16, immediately after SOW-63's strip-mode
  execution landed on main -- re-confirm fresh, these should be stable since they're purely
  relpath-length-driven):
    94 chars (6 over) -- quack-core/tests/test_integrations/google/drive/operations/test_operations_download.py
    92 chars (4 over) -- quack-core/tests/test_integrations/google/drive/operations/test_operations_folder.py
    96 chars (8 over) -- quack-core/tests/test_integrations/google/drive/operations/test_operations_list_files.py
    97 chars (9 over) -- quack-core/tests/test_integrations/google/drive/operations/test_operations_permissions.py
    92 chars (4 over) -- quack-core/tests/test_integrations/google/drive/operations/test_operations_upload.py
    89 chars (1 over) -- quack-core/tests/test_integrations/google/drive/test_drive_service_permissions.py

  All six sit under the same `quack-core/tests/test_integrations/google/drive/` subtree --
  worth checking whether that whole subtree's directory depth/naming is itself a known,
  already-discussed structural issue (grep RULING-111 and any repo-restructure discussion for
  this specific path) before proposing option 1, since a fix here might already be scoped
  elsewhere.

  THIS IS A SMALL CHARTER. 6 files, 1-9 characters of overflow each. The right-sized response
  is a short, clean disposition -- do not let this balloon into a large investigation. If no
  option is clearly better than "leave it, name it as a permanently accepted residual," that
  itself is a legitimate, low-effort closing disposition (document it in this chain, cite
  RULING-231, done) -- Master does not need this to resolve to zero E501 hits at any cost.
ledger:
  - claim: six-residual-e501-files-measured-fresh-post-strip-execution
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "sed -n '2p' <each file> | wc -c, against ruff's own E501 finding list for the
      quack-core/src quack-core/tests examples/ gate scope, post RULING-231's strip-mode
      execution (SOW-63, merged to main at 46418bc9)"
    check: "Exactly 6 files, all under quack-core/tests/test_integrations/google/drive/,
      overflow ranges 1-9 characters past the 88-char E501 threshold on their # path: line
      alone (the minimal strip-mode form). Matches SOW-63's own reported residual list
      exactly, independently re-measured by Master with per-file exact overflow counts before
      writing this seed."
genre: sow
---

# SOW — Repo Hygiene — Rev 63 (n:64) — seed: disposition for the 6 residual E501 path-line overflows RULING-231 left named, not fixed

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 63 (n:63, `quackverse-repo-hygiene-SOW-63-qvllm-strip-mode-executed.md`)

## Resume note for a fresh Claude with zero memory of this session

`RULING-231` (2026-08-16) ordered `--mode strip` repo-wide on the QV-LLM header convention,
executed cleanly in the immediately-prior rev (`SOW-63`, merged to `main` by Master). That
resolved 255 of 261 banner-generated E501 hits. Six files couldn't be resolved by strip mode
alone — their relpaths are long enough that even the minimal `# path: <relpath>` line exceeds
88 characters on its own. RULING-231 s4 named these explicitly and declined to pre-decide their
fix, leaving three options for a future increment (see `restaufwand` above for the full account
and the exact per-file overflow amounts).

This is intentionally a **small** charter — read `restaufwand` in full, pick a disposition (or a
documented decline), execute it cleanly, and close the loop RULING-231 opened. Do not let a
6-file, single-digit-character-overflow problem become a large investigation.

— MASTER (quackverse), 2026-08-16
