**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Go committed-input admission before org hook status

This supersedes the held implementation boundary in REVIEW-v4. Principal
assigned the existing product `internal/orggovernance` and its CLI integration
from verified integration base `12caaf64c6c43b9c11d1ecc65caa396ce9cef1a0`.
Implementation is product291d2c8; post-grade mutation coverage is ad916b2;
raw line-ending-normalization coverage is c79ae2a. The clean owned product
worktree is `go-only-org-preflight-20260912`, currently frozen at
`c79ae2acd46def829305b10cc791b55eefa400e2`. Source remains unexecuted by this
worker. New inactive wrapper v7 and instrument v3 are selected for qualification.

## One Go admission owner

`orggovernance.Preflight(ctx, Options)` admits the inputs used by the existing
validators. The CLI exposes `--preflight-only --root ROOT --head FULL_HEAD`,
which rejects a simultaneous base argument and does no semantic grading.
Normal public `Check` invokes preflight both before and after the existing range,
brief and corpus grading. The validator implementation and frozen status rules
are unchanged. Base debt still comes only from the original integration-base
object; original candidate-created exemptions remain ineffective.

The helper owns its Git command environment. It calls the fixed system Git with
hooks/filesystem monitor disabled, global/system configuration disabled,
original objects required, lazy fetching disabled and optional writes disabled.
It does not inherit arbitrary Git environment configuration. Effective included
filter command, sparse and promisor/partial-clone configuration is rejected by
safe key-only config observation before object/index/status operations. The
range diff additionally disables external diff and text conversion. No new
package dependency, executable, interpreter or runtime controller was added.

The admission has three separate evidence layers:

1. Original full HEAD identity and original recursive tree entries are read
   without replacement objects. Gitlinks and unsupported tree modes refuse.
2. The complete stage0 index must agree with original HEAD paths, modes and
   object IDs. Unmerged/staged/intent-to-add state and hidden/skip-worktree flags
   refuse. Sparse/partial-clone configuration is outside this admission.
3. Actual consumed files must be canonical regular files whose raw Git blob
   identity matches the original tree. Hashing uses raw opened bytes without
   Git filters or line-ending normalization. Index agreement is not substituted
   for this independent working-byte comparison.

## Consumed input census

The preflight walks all regular case-sensitive `.md` files, including ignored
files, using the corpus walk's `.git`-directory exclusion. Extra untracked or
ignored Markdown and missing committed Markdown refuse. Nonregular consumed
files refuse before opening. All symlinks refuse except the four committed root
compatibility links `.cursorrules`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`; their
actual link text must match original blob identity. These four are skipped by
corpus walking and cannot be selected as governed paths or brief entries. A
policy disposition referring to one still fails the regular-file requirement.
Other unconsumed symlinks are deliberately outside the bounded admission.

Governed paths must resolve to the committed root `claude-md/CLAUDE.md` marker;
a nearer nested corpus marker refuses. This closes the CLI's ability to change
canonical root while processing selected paths. The brief census separately
admits its project/brief directory predicates and every numeric brief entry,
including entries which corpus walking would not count as ordinary files.
Directory predicates must match the original tree, so ignored empty directories
cannot create an apparently committed input state.

The brief registry and every disposition it references must be regular committed
inputs with matching raw object IDs and clean relative paths contained in the
checkout. The grandfather manifest is admitted when present and expected absent
when not committed; its area target `sow` directory predicates must likewise
match the original tree. An ignored empty target directory can change B2
severity despite introducing no Markdown, so it is checked explicitly. A
committed malformed manifest retains the existing validator's fallback behavior;
the preflight does not invent a replacement B2 policy. External corpus policy
environment overrides are not admitted. Ignored noninput ordinary files remain
outside the consumed-byte census; normal clean status still runs at the end,
after filter and input admission.

## Wrapper ordering and tests

Inactive `pre-push-batch-v7.sh` verifies the independently received fixed helper
pin, then calls the Go preflight before any status operation. Its initial Git
observations only identify repository and HEAD ref. The wrapper no longer
implements status admission itself. It retains exact stdin-derived remote bases,
branch/HEAD refusal boundaries, source-free fixed artifact paths and no fallback.
The normal helper invocation performs admission again before and after grading.

The product test suite adds24 input scenarios, a real included-filter canary
that must never execute, a real replacement-ref identity case, CLI-only admission
semantics and a public Check witness that changes a consumed file after grading
output starts. That witness must yield an overall error despite earlier PASS
text. Raw CRLF conversion is refused even when Git could normalize it to the
committed LF blob. All prior frozen semantic tests remain unchanged.

`qualify-v3.sh` preserves the prior sixteen actual wrapper/helper cases and adds
eleven cases: allowed root links; assume-unchanged; skip-worktree; a governed
symlink to an external canonical corpus; ignored Markdown; an ignored project
symlink; ignored empty B2 target; ignored non-Markdown disposition; included
filter canary; nested corpus; sparse configuration. All27 use actual Git
commits, the actual pinned supplied Go helper and the actual inactive v7 wrapper.
Complete input/log/status fixtures are retained. The included filter canary must
remain absent. This does not replace receiving qualification or actual org-range
proof. The existing installed v3 hook and all host consumers remain untouched.

The boundary remains an owned, quiescent checkout under its trusted UID. Pre/post
observations do not claim atomicity against hostile concurrent mutation. Authoring
is independently reviewing the frozen source. Only formatting, syntax and static
diff checks ran locally; an immutable isolated plan and actual results are still
required before source, artifact or receiving admission can be accepted.
