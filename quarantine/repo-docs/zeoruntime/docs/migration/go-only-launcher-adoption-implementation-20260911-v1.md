**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Existing user launcher adoption implementation

This implements the missing two-link adoption identified in
[the installed consumer packet](go-only-installed-consumer-cutover-20260911-v1.md).
It extends the existing distributed `zeo-bootstrap` executable; no new runtime
executable, service, dependency or signing authority is introduced. It does not
change MCP/config/hooks or either launchd service. No installed host link has
been changed and no candidate command/test has been executed by this author.

`zeo-bootstrap launchers plan` is a read-only preview. It requires the existing
owned canonical bin directory, exact reviewed absolute old `zeo`/`sow-lint`
targets from one installation, an existing immutable Go pin, exact binary digest,
source revision/version, fresh journal path, and the reviewed external consumer
quiescence reference. It reads actual device/inode/owner/type/mode identities and
the installed manifest digest into canonical JSON. The Go pin must have the
existing source-free installer layout, clean command build metadata, a private
pin tree, mode0700 binary and owned relative `sow-lint -> zeo` alias.

After reviewing those exact bytes, the Principal's admitted executable can use:

```sh
zeo-bootstrap launchers plan \
  --bin-dir /Users/rodbot/.local/bin \
  --directory JOURNAL_ABSOLUTE \
  --pin-root PIN_ROOT_ABSOLUTE --pin-sha256 GO_BINARY_SHA256 \
  --revision CLEAN_SOURCE_REVISION --version RELEASE_VERSION \
  --expected-zeo-target /Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo \
  --expected-sow-lint-target /Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint \
  --quiescence-reference REVIEWED_BARRIER_REFERENCE
zeo-bootstrap launchers apply --plan REVIEWED_PLAN_ABSOLUTE \
  --plan-sha256 REVIEWED_PLAN_SHA256 --consumers-quiesced
zeo-bootstrap launchers recover --plan REVIEWED_PLAN_ABSOLUTE \
  --plan-sha256 REVIEWED_PLAN_SHA256 --consumers-quiesced
```

These are command shapes, not admitted executable/artifact paths. Supply the
independently qualified absolute bootstrap binary; never build/run a candidate
on the operator host. Save plan stdout exclusively into a private reviewed file.
Place the journal outside both the bin and pin roots, under an already existing
owned canonical parent, outside a source checkout. The journal is created0700;
existing unsafe paths, symlinks or conflicting evidence are refused.

The acknowledgement records that the independently reviewed consumer barrier is
in force. It neither stops clients nor proves quiescence or grants authority.
The Principal owns that finite barrier and executable admission. Two unrelated
directory entries cannot be atomically replaced together: each replacement is
atomic, but callers must remain quiescent through completion or forward recovery.
The order is `zeo` to the immutable pin's absolute executable, then `sow-lint` to
the relative target `zeo`. There is no fallback to the old executable. A changed
shell link cannot replace a running MCP process; client migration remains separate.

The kernel flock uses the shared bin-directory `.zeo-launchers.lock`, including
owner, mode, regular-file and identity checks. Both directories are held through
open descriptors. The operation stores `plan.json` with original targets and
inode identities, stages owned links, fsyncs, publishes `intent.json` containing
the exact replacement identities, then performs descriptor-relative renames and
directory fsyncs. Complete evidence files are published exclusively only after
their private temporary bytes have been synced. Interrupted temporary artifacts
remain private evidence. `receipt.json` is published only after both current
identities, pin metadata/digest and alias have been checked.

Recovery requires an existing durable plan and the same reviewed plan hash. It
recognizes only the original exact link or the exact inode/target recorded for
the staged replacement. Same-target replacement with another inode is drift,
not permission to overwrite. Foreign links/files/owners, changed directory or
lock identities, unexpected staging, manifest/binary/alias drift and conflicting
journal bytes all refuse. Recovery never restores old links or rewinds runtime
state. A repeated completed call verifies the same final state and returns the
same receipt. After an initialization crash before a durable plan exists, an
explicit same-plan `apply` can finish preparation; `recover` refuses an absent
plan rather than initiating a new transaction. Keep the barrier active on error.

The enforceable trust boundary is the existing trusted operator UID and private
pin/journal roots, plus the shared cooperating-installer lock. Rechecks and held
descriptors reject ordinary drift and injected path exchanges; they do not claim
atomic protection against a hostile same-UID/root process rewriting arbitrary
memory, trust data or paths between syscalls. No such stronger promise is made.

Added isolated tests use real filesystem rename/symlink/fsync/flock operations
with inert artifact bytes behind a package-private metadata seam. The production
CLI cannot select that seam. Cases cover nine interruption boundaries, forward
recovery and receipt replay; unrelated tool and original-target evidence
preservation; exact-target wrong-inode and foreign-file refusal; replaced bin
directory, staging, pin, alias and journal drift; actual lock contention;
canonical plan/digest validation; and owner rejection. A separate test child
exits immediately after the first durable rename, bypasses deferred cleanup,
and requires the parent to recover using the actual released kernel lock.
Foreign-link ownership is tested when the isolated test UID can change fixture
ownership; otherwise the actual root-owned directory supplies the foreign-owner
refusal case. No unit test asserts actual live client quiescence or installed
consumer behavior.

Validation performed here: gofmt and whitespace checks only. Principal must run
the complete bootstrap package and command tests in its approved isolated venue,
including the real child-exit test, review the full log and qualify the final
packaged command/receiving-host dry run before admitting actual link changes.
