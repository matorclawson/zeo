---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0231Z-ZEO-RT-STEPS-17-pr139-merged-pr138-updated.md"
source_sha256: 3002bdfb6a0b750def1cbd1d5bc741b48dcdfe812c16362f2cf21f186c7329e3
source_bytes: 3989
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-17 — PR 139 (R-21) merged; main merged into PR 138, which stays draft

**Block:** `ZEO-RT-STEPS-17` · **Written:** 2026-09-23T02:31Z · **Status:** steps 4 and 5 of the operator's list complete · **Rules:** R-21, R-22, R-23, R-25 §4

## PR 139 merged under R-25 §4

Checked at 01:59:07Z, all on the exact head `d2a990944e118fc499533520fb4de8ce4558b558`:

- review `rodriveracom: APPROVED` on commit `d2a99094`;
- `ci/zeo/runtime` `completed/success`, App 4796237, check run `107013133341`, output summary
  `sha256:62331048e1c51f0a6f1d88bfde4fe25eb8ea836279b44d87d3dea8b7e9a833ed` (controller
  pipeline 96, `PASSED`);
- `ci/woodpecker/manual/runtime-go-v1` success; merge state `CLEAN`.

`gh pr merge 139 --merge --match-head-commit d2a99094…` → **MERGED 2026-09-23T01:59:17Z, merge
commit `0f8b682739cee5617147bf9a5bd1d6f26b47d630`**; `git ls-remote` read `main` back at it.

**First merge under the new predicate.** The controller discovered new main as pipeline 97 with
no hold, and it **PASSED at 02:06:07Z** while PR 138 was still open. The controller still runs
the old binary `6f26535b`; R-21's code only takes effect once a new binary is qualified and
re-pinned (R-21c). The hold didn't fire because PR 138 is a draft and not admitted, so this
tick is not proof of R-21 in operation.

## PR 138: main merged in, conflicts resolved per STEPS-16

Worktree `~/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921` (clean, no
stash, at `e6781b6e`). `git merge --no-ff origin/main` produced the 9 files STEPS-16
predicted. A resolver script applied the STEPS-16 table hunk by hunk, refusing if a file's
hunk count differed from the plan: 14 code hunks in 8 files. The doc took PR 138's version, and a
diff confirmed it drops none of main's lines. `gofmt -l` clean, `go build ./...` clean,
`go vet ./internal/delivery ./internal/localci` clean. STEPS-16 said the tests would also run
on the host; I did not do that, because the prior session deliberately ran no candidate tests
on the host. They ran in zeoci instead.

Merge commit **`5a496c06d0d38d674650da7b4dd48b63c609f34b`**, parents `e6781b6e` + `0f8b6827`.
No rebase.

## Qualification and publish

Plan `ci-review-5a496c06-v1`, digest `677faa82df5fbce957e9b7d914396e4794c5c7375e37156fe7452168408b300e`
(file SHA-256 `152dbf99…`). It is Codex's `ci-review-e6781b6e-v1` with only `id` and
`RELEASE_BASE` changed (`9ed71c3e` → `0f8b6827`); `diff` shows nothing else. Host checks first:
release-fragment, no-python, projects and test-host-safety all exit 0.

Request `1a72939ed5b49b00c5fe58cf409bd5eac8867538cbf9391a769389288414cc3a`, generation
`pr138merge1`, source digest `2e7d0fc9…`. **PASSED**, 02:04:34Z to 02:29:33Z, `make verify GREEN`,
log 29,175 B, digest `6936040c0c470be9490774601800fa623a2bc94c0cf32b7c74fc3857f089bde7`. The
signed receipt was read back as PASSED on `5a496c06`/`0f8b6827`. Retired 02:30:02Z, receipt
`874d12c30a7a4dff3d503c16379ee92485259580594715ae947ae6ddd861c267`.

`zeo publish` to `refs/heads/principal/ci-review-reliability-20260921` (a fast-forward from
`e6781b6e`, which `ls-remote` confirmed immediately before) → `PUBLISHED`. PR 138 now reads:
head `5a496c06`, **draft true**, `MERGEABLE`, merge state `BLOCKED` (draft, and no
`ci/zeo/runtime` because the controller does not discover drafts).

Evidence: `~/.local/share/zeo-independent/claude-resume-20260922/qualification-pr138-5a496c06/`
(`gate-plan.json`, `run-result.json`, `receipt-readback.json`, `retirement.json`,
`publication.json`). Resolver `resolve138.py`, SHA-256 `2fa5a6e2339ba350afe9ddd7afb1bf9d6350d0fef35b29faf7738fc339bc405a`, same directory.

## Left open

- PR 138's remaining scope and the four `codex/architect-*` branches: ruling request, not yet filed.
- Local branch names: the R-21 worktree's branch is still `codex/r21-discovery-predicate-20260922`,
  and this worktree's is `codex/ci-review-reliability-20260921`. Both only track; neither name
  exists on the remote.
