---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 8
n: 10
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 9
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding a salvage charter while pruning stale branches
  per an operator request to consolidate the work repo down to main -- found real,
  still-unlanded work on origin/chore/repo-hygiene (merge-base 2026-07-13) that would have
  been silently lost by a blind branch delete, so this seed captures it before the branch
  itself is deleted"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 126a2a66
standdown_cause: RELIEVED
standdown_ground: "This is a salvage seed, not a resumption of chore/repo-hygiene itself --
  that branch is being deleted (its author/session is long gone, merge-base a month stale,
  no live stream owns it). This seed exists so its still-valid content is not lost, filed as
  fresh, independently-verifiable charter material for this stream's own ongoing work."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox quackverse-lint-mypy-backlog .
    -- confirm no ruling landed since this seed was filed, and confirm SOW-09's own
    github-cluster charter has landed or is still live before picking this up (this seed is
    independent of SOW-09's work -- disjoint files -- but check the chain state regardless)"
  - "re-verify EVERY claim below fresh against current main before trusting it -- this seed
    is itself built from a fully deleted, unreachable-except-by-SHA source branch
    (origin/chore/repo-hygiene, deleted this session after this seed was filed) and every one
    of its own claims was checked against main at ONE point in time (2026-08-16, main
    @126a2a66); main will have moved by the time this is picked up"
  - "read the ORIGINAL commits directly via their SHAs (still valid git objects even though
    the branch ref pointing at them is gone -- git show <sha> works until the objects are
    GC'd) rather than trusting this seed's paraphrase of their content, for anything you
    intend to actually port forward"
done_when: |
  # This is a HANDOVER rev, not a build rev. done_when for the picked-up salvage work is
  # whatever that rev's own SOW states once it lands.
restaufwand: |
  WHY THIS SEED EXISTS: an operator asked Master to consolidate the quackverse work repo down
  to just `main` plus genuinely-live branches, to stop confusing fresh Claude sessions with
  dozens of stale refs. Auditing `origin/chore/repo-hygiene` (23 commits, merge-base
  2026-07-13, over a month stale against a `git merge-base --is-ancestor` check) found it was
  NOT simply a stale duplicate like the ~25 other branches pruned this session -- it carries a
  MIX of content, verified individually against current main @126a2a66:

  ALREADY SUPERSEDED, SAFE TO DISCARD (confirmed, do not resurrect):
  - `354320f5`/`f6fd5683` (retire QV-LLM header class + generator per RULING-034/RULING-041):
    Master's own RULING-231 (2026-08-16, filed this same session) explicitly ruled these two
    NOT to be executed on main -- "AMENDED, NOT SUPERSEDED AND NOT FINALLY EXECUTED", choosing
    `--mode strip` instead (SOW-39/SOW-63/SOW-66, all shipped and merged this session).
    RESURRECTING these two commits would directly CONTRADICT a standing, deliberate ruling.
    Do not port this part forward under any circumstances without a NEW ruling superseding
    RULING-231 first.
  - The large E501 line-splitting effort (`8abc6732`, `e8becc90`, `ceaab1a4`, `fa818ed5`,
    `b001ee20`, `bb090595`, `db9e61bb`, `fbdce125`, `0fe99365`, `494f93ed`, ~14 files/dozens of
    rows): main took a DIFFERENT path to a similar goal (RULING-231's strip-mode execution,
    which resolved the QV-LLM-banner-driven E501 hits via a different mechanism). Current main
    E501 count: 266 (confirmed fresh 2026-08-16). This branch's line-splitting approach
    predates that decision and was never the ruled path. Not a candidate to port as-is; if
    E501 debt beyond the header-banner class is still worth chasing later, that is a FRESH
    charter question, not a resurrection of this specific commit set.
  - `f1c0f9ea` (mypy config: MYPYPATH + explicit_package_bases): SUPERSEDED by a differently-
    shaped fix -- RULING-230/SOW-07 (round 3, `0641ea53`) shipped the equivalent config fix
    (`MYPYPATH="$(REPO_ROOT)/quack-core:$(REPO_ROOT)/quack-core/src"`) already on main. Do not
    port, would conflict/duplicate.
  - `906cff5a`/`717ea120`/`7e8ed79b` (ruff format/autofix passes): main has been through
    multiple independent format/lint passes since (this session alone: 3 merges). Re-running
    ruff --fix/format fresh, if ever wanted, is a trivial fresh charter, not a port of this
    stale patch.
  - `29b34eea`, `b7c8c589`: small point-fixes (f-string backslash, arch-check gate plumbing) --
    NOT individually re-verified against current main this session (out of this seed's time
    budget), but both are narrow and low-risk to just re-check-and-reapply fresh rather than
    port verbatim if genuinely still needed -- check current state first, don't assume.

  GENUINELY STILL MISSING FROM MAIN, VERIFIED FRESH 2026-08-16 (real, still-valid candidate
  work for THIS stream's own charter -- these are annotation-shaped, matching this stream's
  existing method, and were independently verified against RUNNING CODE, not just diffed):
  - **batch 5** (`5c102f1b`): add `types-requests` to quack-core's dev extra in
    `quack-core/pyproject.toml`. VERIFIED: `types-requests` does NOT currently appear in main's
    `quack-core/pyproject.toml` (grepped fresh). Per the original commit's own claim (not
    independently re-run this session): clears 10 of the current mypy `import-untyped`
    findings against `requests`, dev-only typeshed stub addition, and surfaces one real latent
    defect (a missing return statement in a github utils `make_request` function) as a NAMED
    finding, not fixed in that commit. RE-RUN mypy fresh before trusting the exact count --
    this repo's mypy baseline has changed twice this session alone (RULING-230's py.typed fix,
    and the pydantic.mypy plugin).
  - **batch 4** (`2ccf5407`): `llms/registry.py`'s `get_llm_client` -- CHECKED FRESH: main
    ALREADY has `**kwargs: Any` on this function (confirmed by direct read). This specific
    claim is STALE / already independently resolved -- do not port, would be a no-op or
    conflict. Named here only so a future session doesn't waste time re-checking it.
  - **batch 3** (`11725365`): `prompt/` subpackage kwargs annotations (plugin.render,
    service.render, enhancer.enhance_with_llm_safe) -- CHECKED FRESH on `service.py`: main
    ALREADY has `**kwargs: Any` there too. Same as batch 4 -- likely already independently
    resolved (probably by this session's own SOW-08 ANN-family Slice B work, which touched
    `quack-core/src/quack_core/prompt/service.py` per its own diff stat). NOT independently
    re-checked on `plugin.py`/`enhancer.py` specifically this session -- verify those two
    files fresh before assuming the whole batch is subsumed.
  - **batch 2** (`f1a44a42`): return-type annotations on `run_flow` (`->
    None`), `health_live`/`health_ready` (`-> dict[str, bool]`), `PromptPlugin.__init__` (`->
    None`). CHECKED FRESH, ALL THREE STILL MISSING ON MAIN: `quack_core/_dev/run_local.py`'s
    `run_flow()` has no return annotation; `quack_core/adapters/http/routes/health.py`'s
    `health_live()`/`health_ready()` have no return annotations (both currently return `{"ok":
    True}`, matching the claimed `dict[str, bool]` shape by inspection, not independently
    type-checked this session). `PromptPlugin.__init__` NOT independently re-checked this
    session -- verify fresh. This is real ANN201/ANN204-shaped work this stream's own charter
    already covers (see SOW-06/SOW-08's own method) -- small, 4 sites, high confidence, good
    next-next-slice candidate.
  - **batch 1** (`a717fac9`): `var-annotated` collection-initializer annotations --
    `query_parts: list[str] = []` in `google/mail/operations/email.py` plus three
    `provider_args: dict[str, Any] = {}`-shaped sites (not individually re-located this
    session -- the original commit names them, re-find via `git show a717fac9` before
    porting). CHECKED FRESH: main's `email.py:73` still has bare `query_parts = []`,
    unannotated. Real, still-valid, small (4 sites per the original commit message).

  METHOD FOR WHOEVER PICKS THIS UP: this seed is a SALVAGE map, not a verified-ready patch --
  the original branch (`origin/chore/repo-hygiene`) is being DELETED this session (its
  content is preserved in this seed's prose plus the commit SHAs below, which remain valid
  git objects reachable by SHA even with the branch ref gone, until eventually garbage-
  collected). Do NOT `git cherry-pick` these commits blindly -- main has moved substantially
  since 2026-07-13 (three merges this session alone touched adjacent annotation surfaces).
  Re-derive each annotation fresh by reading the current file and applying the SAME reasoning
  the original commit used (each commit message states its own verification method -- "proven
  X to Y via row-shift-immune set-diff" -- worth reading for the METHOD, not for a byte-exact
  patch to reapply). This is genuinely small (batches 1/2/5 combined: roughly 4+4+1=9 sites,
  well within this stream's own established "small charter" sizing).

  ORIGINAL COMMIT SHAS (valid git objects, `git show <sha>` works, branch ref deleted):
    a717fac9  batch 1 -- var-annotated collection initializers (4 sites)
    f1a44a42  batch 2 -- clean return-type annotations (4 sites)  <- HIGHEST CONFIDENCE, verify and ship
    11725365  batch 3 -- prompt subpackage kwargs (3 sites, LIKELY ALREADY SUBSUMED, verify first)
    2ccf5407  batch 4 -- llms registry kwargs (1 site, CONFIRMED ALREADY ON MAIN, do not port)
    5c102f1b  batch 5 -- types-requests dev dependency (1 pyproject.toml line + 1 named finding)
ledger:
  - claim: chore-repo-hygiene-branch-audited-mixed-disposition-found-real-unlanded-work
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git log origin/main..origin/chore/repo-hygiene (23 commits); git show <sha> per
      commit read in full; direct grep/read of current main @126a2a66 for each claimed
      annotation site; ruff check --select E501 --statistics for the line-splitting claim;
      grep for types-requests in quack-core/pyproject.toml"
    check: "23 commits reviewed. Two headline commits (QV-LLM header/generator retirement)
      confirmed superseded by RULING-231 (a standing, deliberate Master ruling from this same
      session) -- must NOT be resurrected without a new ruling. The E501 line-splitting effort
      (10 commits) superseded by a differently-shaped fix (RULING-231's strip-mode). One mypy
      config commit superseded by RULING-230's differently-shaped fix (already on main). Three
      format/autofix commits superseded by multiple independent later passes. Five
      annotation-batch commits (batches 1-5, citing RULING-050) individually checked against
      running main: batch 4 confirmed already resolved (do not port), batch 3 likely already
      resolved via this session's own SOW-08 work (verify two files before assuming), batches
      1/2/5 confirmed STILL MISSING on main (real, small, valid future charter material)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 8 (n:10) — salvage seed: real annotation work recovered from `origin/chore/repo-hygiene` before its deletion

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 7 (n:9, `quackverse-lint-mypy-backlog-SOW-09-ann001-201-github-cluster-seed.md` — a sibling seed, independent charter, not superseded in substance, just chain-next by `n:`)

## Resume note for a fresh Claude with zero memory of this session

An operator asked Master to consolidate the quackverse work repo's branches down to just
`main` plus genuinely-live work, to stop confusing fresh sessions with stale refs. Auditing
`origin/chore/repo-hygiene` (23 commits, a month stale) before deleting it found it was not a
simple duplicate — it mixes content already superseded by later, differently-shaped, RULED
decisions (do not resurrect — see `restaufwand`'s explicit warning about RULING-231) with real,
still-valid, small annotation work this stream's own charter already covers.

**The branch itself is deleted.** This seed is the salvage record — read `restaufwand` in full
before doing anything. The highest-confidence, smallest, safest piece to pick up first is batch
2 (`f1a44a42`, 4 return-type annotation sites, confirmed still missing on main this session) —
everything else needs a fresh re-check first, explicitly flagged per-item above.

— MASTER (quackverse), 2026-08-16
