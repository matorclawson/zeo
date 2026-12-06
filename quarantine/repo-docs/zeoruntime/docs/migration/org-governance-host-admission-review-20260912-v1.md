**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent org governance host admission review v1

Review scope: product `8b9363f6231857e5f34a93dc0a038364e2ec2692`,
`cmd/zeo-org-governance` and `internal/orggovernance`; private org companion
`77267d76a5adcd283adfb26bb6057b5022a4ab40`, especially inactive
`tools/hooks/pre-push-batch-v5.sh`. The active fixed hook still selects v3.
This review records source findings, not host authority, elders acceptance,
an installed migration, or a successful Darwin qualification receipt.

**Verdict:** hold activation of this exact v5 companion. The Go helper is suitable
for a narrowly controlled caller after the caller closes the Git environment and
working-input gaps below and the Principal records the exact qualified Darwin
artifact. No naked helper host authority is recommended. The parent explicitly
accepted the wrapper-controlled boundary during this review; runtime production
changes are not required if the caller actually enforces the same conditions.
The companion owner is preparing new immutable versions. They are not graded by
this review.

## What the frozen implementation actually does

| Stage | Source at the frozen product or companion revision | Effects and boundary |
| --- | --- | --- |
| Entry | `cmd/zeo-org-governance/main.go`; `gate.go:159` | Accepts only root/base/head flags, rejects extra positional arguments; context has no deadline. |
| Commit admission | `gate.go:95` | Requires lowercase full SHA1 values; runs ancestor check and compares current HEAD to the requested head. Does not itself require a clean checkout or pin an immutable working snapshot. |
| Selection | `gate.go:42`, `:114` | Parses NUL-delimited Git name/status output, preserving spaces; refuses governed deletion/rename and selects additions/copies/modifications/type changes under sow/ruling path components. |
| Debt | `gate.go:122` | Reads exact base-revision debt path; candidate debt cannot exempt itself. A missing/unreadable debt object adds no exemptions. Replacement objects can currently subvert which bytes that object name denotes. |
| Briefs | `briefs.go:17`, `:70`, `:100` | Reads directory names and candidate registry; checks exact collision paths, stale entries, disposition existence. Reads/stat only. Registry is intentionally candidate-owned. |
| Grading | `gate.go:146` | Calls shared `corpus.Run` once, in process, with `--commit-check --root` and the complete selected path batch. Nonzero grading refuses. |
| Pin/caller | v5 lines 43–74, 94–105 | Checks fixed private path, owner/modes, regular nonsymlink executable, SHA256, five-field record, per-row digest and HEAD/status rechecks. No install/fetch/fallback command is explicitly requested. |

There are four helper Git subprocess calls: merge-base, rev-parse, diff, show.
The helper resolves `git` through PATH and inherits the entire environment
(`gate.go:81`). Its own Go path does not open a network connection, invoke a
shell, install anything, write corpus files, execute claim checks, spawn the
runtime service, or enter MCP. The reachable corpus lint branch returns before
board/index generation and analytics/remote-token-count modes.

The shared corpus production tree is byte-unchanged between the previously
reviewed `fb92ed06` and `8b9363f` (static Git diff observed empty).
`corpus/command.go:232` enters lint; `relations.go:88` calls form and
cross-document grading. `lint.go:175` treats ledger check text as a string:
presence, a hint classifier, and missing-gate checks. It never executes that text.
YAML/JSON are parsed as data. The reachable branch does not call the Git helper
used by unrelated corpus view modes.

## Findings requiring caller closure

**F1 — Git object identity, no-network and read-only claims are incomplete.**
The v5 sanitized children disable global/system config, prompts, hooks and
fsmonitor, but do not set `GIT_NO_REPLACE_OBJECTS=1`,
`GIT_NO_LAZY_FETCH=1`, or `GIT_OPTIONAL_LOCKS=0`.
A local replacement ref can substitute the base commit/tree/debt while arguments
still print the original SHA. Missing promisor objects can cause an on-demand
fetch, including the nominal local-availability probe. Status can refresh the
index. These are documented Git behaviors, not hypothesized hostile process
races. Set all three for every Git and helper child; retain the existing
sanitization. Qualify a real replacement-base counterexample, unavailable
promisor-object refusal without transport, and unchanged index bytes.
[Git command environment](https://git-scm.com/docs/git),
[replacement objects](https://git-scm.com/docs/git-replace),
[status index refresh](https://git-scm.com/docs/git-status).

**F2 — Clean status does not establish the bytes graded.**
v5 lines 40–41 and 104–105 use porcelain status. The helper then reads working
files. Assume-unchanged and skip-worktree bits can hide different content; sparse
state can omit needed files. This needs no concurrent writer. A committed invalid
SOW replaced by valid working bytes can be graded instead of its committed blob.
Refuse these index/sparse states before trusting clean status, or compare admitted
input bytes directly against their committed objects. Do not modify the index to
make the probe pass. Add independent hidden-change cases for both flags.
[Git index flag contract](https://git-scm.com/docs/git-update-index).

**F3 — A committed target symlink can redirect governance grading.**
`corpus/command.go:249` resolves selected target symlinks; commit mode discovers
the target's canonical corpus and can replace the supplied root. The helper does
not reject selected symlink modes. A clean committed sow/ruling symlink pointing
to a valid document in another canonical corpus can cause that target to receive
the grade. Refuse symlinks and nonregular selected governed inputs, including
ancestor components. A conservative caller may refuse all tracked symlinks for
this owned-corpus admission. Qualify a real outside-corpus target and verify
refusal before grading it.

**F4 — Whole-corpus and brief inputs exceed clean tracked Markdown.**
`corpus/frontmatter.go:315` walks all directories except those named .git,
skips symlink entries, and reads lowercase .md files regardless of Git ignore
rules. Ignored documents can therefore change cross-document resolution while
status stays clean. Brief collection separately follows project/brief directory
symlinks; registry and disposition use `os.Stat`, and disposition may be absolute
or traverse out of root (`briefs.go:133`). This is retained existence-check
behavior, not evidence of arbitrary command execution. Caller admission must
describe and enforce its full input set: no ignored Markdown influencing the
corpus, no hidden brief entries, and reviewed regular contained registry and
disposition paths. A broader legacy compatibility policy for external
dispositions would need to name those extra read inputs; it cannot claim
root-contained committed evidence. Qualify ignored-document and external
symlink cases rather than assuming F3 covers the separate brief walker.

**F5 — Sanitized environment does not remove local Git filter commands.**
v5 invokes status before inspecting repository-local configuration. A configured
clean/process filter can still run during Git content comparison. The Git
v2.50.1 source traces `ce_compare_data → index_fd(path, flags=0)` into content
conversion; absence of a write-object flag does not disable filters. Refuse
effective executable filter configuration before the first status call, including
configuration reached through includes, or explicitly admit an audited absence
for the one owned invocation. Do not run the filter to discover whether it is
safe. Add an inert filter canary and a tracked-file stat change that would cause
comparison; the wrapper must refuse without creating the canary.
[Git comparison source](https://raw.githubusercontent.com/git/git/v2.50.1/read-cache.c),
[Git conversion source](https://raw.githubusercontent.com/git/git/v2.50.1/object-file.c),
[filter configuration](https://git-scm.com/docs/gitattributes).

These findings concern ordinary configurable repository state. They do not
expand the threat model to an unrestricted hostile process running as the
Principal's UID or root. Sole-writer custody remains necessary even after
pre/post checks: transient change and restoration cannot be excluded by repeated
path reads.

## Pin, interpreter and authority limits

The five-line pin grammar rejects missing/extra/unterminated content and malformed
SHA fields. The helper digest binds received executable bytes; the revision
field is only syntax-checked and printed. It is not independent build provenance.
The companion's review correctly assigns source/platform/build verification to
the Principal before pin creation. Preserve that obligation with exact artifact
SHA, source revision, target platform, qualified receipt and installation path.

Private owner/mode checks and canonical directories support a trusted installer
UID boundary. They do not provide atomic executable custody against concurrent
same-UID replacement. Stable installer ownership is a named admission condition.

For the reviewed host invocation, start the reviewed wrapper with an absolute
trusted shell and an explicit sanitized environment. v5 itself begins with an
env-based Bash shebang and uses inherited `uname`/`id` before child sanitization;
its fixed active entrypoint similarly uses unqualified Git/Bash. Future hook
activation must include the entrypoint's interpreter/environment boundary in the
review, including shell startup variables. A safe helper child environment alone
does not qualify a different unreviewed launcher.

The helper has no internal timeout because main supplies context.Background.
An interrupted/hung invocation is not evidence of PASS. The invocation owner must
wait for the actual exit and preserve full output; unattended deadlines are a
separate caller property, not supplied by this binary.

## Qualification and concrete next admission

Source tests cover NUL selection, governed rename/delete refusal, base-owned debt,
one complete lint batch, wrong head/nonancestor, unconditional brief validation,
real shared corpus grades and registry reconciliation. The companion instrument
contains fifteen real wrapper cases including remote-range selection, debt,
brief collision, dirty checkout, pin errors, new/multiple branches and malformed
input. They do not by their presence prove F1–F5, receiving-host behavior or pin
custody. At review time the parent reported the frozen full gate running; this
review has no final receipt or Darwin artifact digest to substitute for it.

The next reviewable admission is one immutable corrected wrapper version plus
the exact received Darwin helper from the qualified frozen source, under
sanitized startup, an owned quiescent canonical org worktree, explicit complete
base/head IDs and the enforced input/configuration refusals above. No actual
private-org transfer, network push, PATH selection, fixed-hook replacement or
service change is covered by this source verdict.

Before activation, the Principal must attach the new wrapper/instrument source
hashes and observed isolated results, record the exact Darwin build and receipt,
then separately review the fixed hook selection delta and perform the authorized
receiving check. Existing v3 selection remains unchanged by this review.

