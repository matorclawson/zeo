---
sow: corpus-tooling-p0
n: 4
schema_rev: 17
project: org
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
branch: stream/corpus-tooling-p0/runtime-01
last_head_sow_repo: f2a58245c3e21d84429ad2c862b29f0c7520d788
last_head_work_repo: 132064af4f01d29bb7423accca555ff9044490fe
sow_worktree: /private/tmp/org-corpus-tooling-p0-fresh
supersedes: 3
work_worktree: /private/tmp/runtime-corpus-tooling-p0
---

# Corpus tooling P0 — remote-helper and evidence-truth repair

## Self-correction

Second independent QA held SOW-03 because the apparently read-only default-branch fallback could still dispatch a target-configured Git transport helper, and discovered target commands were rendered in the same shell-command form as commands that actually executed. This revision corrects both claims forward without editing SOW-01 through SOW-03.

## Repairs shipped

- Default-branch discovery now accepts only the inert local symbolic ref `refs/remotes/origin/HEAD`. When that ref is absent, identity records `CANNOT-COMPLETE`; it never contacts the remote and never invokes a configured transport or remote helper.
- The survey retains inert `git remote get-url origin` only to read and immediately sanitize configured repository identity. No remote resolution, fetch, or remote-helper-capable operation exists in the cold-start implementation.
- Evidence rows now have three explicit kinds. `EXECUTED: $ ...` means the safe subprocess was attempted and carries its exit status. `DISCOVERED, NOT EXECUTED` names a target-owned command refused by containment and never uses shell-execution notation. `DISCOVERY MECHANISM` describes inert configuration inspection with no subprocess.
- The generated body contract and runtime/org skill mirrors use the same distinctions; blanket language equating rendered command text with execution was removed.
- The external containment boundary remains unchanged: target-owned gates are `CANNOT-COMPLETE` without an approved provider.

## Adversarial and behavioral proof

A disposable repository configures `origin` as the custom transport `tripwire::payload`, places an executable `git-remote-tripwire` helper on `PATH`, and points that helper at an outside marker. The survey runs with no local `origin/HEAD`, reports the default branch unknown and remote resolution forbidden, contains no `ls-remote` evidence, and leaves the outside marker absent.

A second regression discovers configured `make verify`, test, lint, format, typecheck, and dependency commands. Every row is asserted to render as `DISCOVERED, NOT EXECUTED`, never as ``$ <command>``. The no-command case is asserted to render as `DISCOVERY MECHANISM`, never as a fabricated ``$ discover ...`` execution.

Focused cold-start verification passed 43 tests. Complete runtime `UV_OFFLINE=1 make verify` passed 1,107 tests with one documented `tests/test_digest_item4.py` skip because the sibling org digest hook is absent; wheel/sdist isolation and all configured Go packages passed. Offline mode used the already-installed package cache and did not alter dependencies or weaken gates.

Complete corpus `make verify` passed 88 pytest tests, 7/7 message-envelope tests, 8/8 mirror tests, brief and corpus identity, doctrine identity, and changed-document checks. Format, lint, and typecheck remain explicitly `NOT CONFIGURED`.

## Immutable commits

- Runtime repair: `zero-employee@132064af4f01d29bb7423accca555ff9044490fe` on `refs/heads/stream/corpus-tooling-p0/runtime-01`.
- Corpus skill synchronization: `f2a58245c3e21d84429ad2c862b29f0c7520d788` on `refs/heads/stream/corpus-tooling-p0/sow-02`.
- The runtime packaged skill and both corpus skill mirrors are byte-identical.

## Remaining risk

Repositories lacking a locally materialized `origin/HEAD` cannot have their actual default branch established without crossing the forbidden transport boundary. The instrument records that fact as `CANNOT-COMPLETE`; it does not guess from the checked-out branch.

All decisions and ruling requests this session are filed in the SOW chain: yes.

## Resume pointer

Principal should request a new independent exact-head review of both PRs. This stream performed no merge or production lifecycle action.
