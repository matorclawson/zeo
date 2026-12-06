**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — implementation prepared; isolated behavioral qualification and command integration pending

# Go doctrine identity checker port — revision 1

Principal delegated the active org doctrine checker to the runtime's authoritative Go implementation. The new package is `internal/doctrinecheck`; it does not copy runtime source into the org. This scope changes no command dispatcher, org corpus, bridge, original checker or other actor's files.

The original source was read as data, without interpreter execution, from org `b9c19fb738a0cafb9237b424dd151e52a084805d`. Exact file blob identities read were:

| Original input | Git blob |
| --- | --- |
| tools/corpus-verify/check_doctrine.py | e68d78b7c091ac18c7960a140505bae5463489c5 |
| tools/corpus-verify/test_check_doctrine.py | 99df660f1eb97b96fa17bdafa10b1ef9cdf28d18 |
| Makefile | c179a8010b8a8228bf349bb4c48dc73b0b8a306a |

The existing distribution worktree was clean at `41d0b9a5a72c7da4bdeeeaa03acec67365f32cb7`. An authorized merge of the current base encountered old packaging conflicts and was aborted without resolving or changing those files. Principal then authorized `stream/go-only-doctrine-check-20260912` from `7b818f7e6353fd132d3e9b9eec8f2fe005213916` in the same worktree. The old branch remains preserved. Only the new package and this report belong to this implementation.

## Routing API and retained behavior

Root can route `zeo org-tools doctrine-check` to:

`doctrinecheck.Run(ctx context.Context, args []string, out, errOut io.Writer) error`

The package also exports `Findings(ctx context.Context, root string) ([]string, error)` for direct use and tests. `Run` writes the original success line or ordered `DOCTRINE ERROR:` diagnostics. A `*doctrinecheck.ExitError` exposes `ExitCode() int` returning 1; its diagnostics are already written. I/O failures fail closed and retain their underlying error via `Unwrap`; write failures are returned. No standard streams are replaced.

The positional argument convention is retained: no argument uses cwd; otherwise the first argument is the corpus root and later arguments are ignored, as in the original main. The package does not invent flag meanings. Cancellation is an additive Go integration facility.

| Contract | Implementation |
| --- | --- |
| Missing/non-file canonical doctrine | Single canonical-missing finding before other checks |
| Canonical without a parseable header | Single header finding before other checks |
| Revision selection | First case-sensitive parenthesized Rev declaration; numerical comparison, not spelling |
| Bridge checks | CLAUDE.md, GEMINI.md, AGENTS.md in that order, following symlinks to the canonical resolved path; identical copies and separate hardlinks do not satisfy path identity |
| Declaration scope | Direct authoring files matching *SKILL.md, then direct roles files matching BOOT-*.md, sorted within each directory; dot names are included |
| Declaration requirement | At least one matching declaration across both scopes; documents without a declaration do not count |
| Declaration parsing | First Teaches/Rev match per selected file, preserving the original line boundary and whitespace behavior |
| Stale diagnostic | Preserve the declared numeric spelling; normalize the canonical number for comparison and display |
| Text decoding | Replacement for invalid UTF-8; universal newline normalization for textual headers |
| Numeric and whitespace classes | Unicode decimal digits, including supplementary-plane digits, and the original Unicode whitespace class |
| Cold-start mirrors | Both selected paths must be regular files after symlink following; exact bytes must match, including newline bytes; two empty files are equal |
| Missing declaration directories | No matches; the at-least-one requirement still applies |
| Unexpected read failure | Nonzero diagnostic, never success from unreadable input |

An existing root is resolved before lexical dot-dot cleanup, preserving the physical parent of a symlinked root. No corpus parser was borrowed because these matching and identity semantics are narrower than general corpus parsing.

The original checker could expose a language traceback for unexpected I/O failures. The Go command deliberately renders a concise diagnostic and returns status 1 instead. Permission and symlink-loop details remain operating-system errors; they do not become a successful empty finding set. Unicode categories follow the installed Go standard library's Unicode tables. Normal and large numeric revision values are represented without machine-integer overflow; no source execution was used to infer environment-specific interpreter integer-conversion limits.

## Tests and qualification boundary

The new tests independently encode the four original test contracts and add missing/empty canonical and declaration inputs, missing/non-file skill mirrors, exact newline-byte mismatch, broken and chained links, copied bridges, sorted and direct-only glob scope, first-match selection, leading zeroes, Unicode whitespace/digits, supplementary-plane digits, large revisions, missing/non-directory scope directories, resolved-root parent traversal, failure output, read errors, cwd default, ignored trailing arguments, canceled context and failed output writers. Expected diagnostics are literal contract values, not regenerated by the implementation under test.

Host work was limited to source/data reads, source edits, installed `gofmt`, Git whitespace inspection and commit-hook static checks. No candidate package build, test, interpreter execution, binary execution or publication occurred. Behavioral tests are **not yet claimed passing**.

Principal's finite isolated qualification plan is:

1. Run `go test -race ./internal/doctrinecheck` on the integrated source, retaining the complete output.
2. Run the complete integrated `make verify` in the approved venue.
3. After root adds command routing, invoke the built `zeo org-tools doctrine-check` on the actual copied org corpus and compare its output with the explicit canonical, bridge, declaration and cold-start bytes supplied in that venue.
4. Exercise the routed command against a disposable corpus with a stale declaration and a missing bridge; require the ordered diagnostic lines and nonzero exit. Confirm success uses stdout and findings use stderr.

This handover supplies the Go implementation and meaningful tests. Root owns command integration, qualified execution, the org caller transition and eventual historical-source disposition.
