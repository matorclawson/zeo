**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — exact input packet prepared, independent plan review and execution pending

This private controller envelope qualifies the inactive Go org Makefile candidate.
The Principal approved the full current org tree plus a bounded runtime source
snapshot. This is local private qualification data; it must not be published or
copied into the public product repository. Its Git origin metadata exists only
to satisfy the existing controller repository contract. The synthetic envelope
HEAD is not a product commit or a claim of public publication.

`PROVENANCE-v1.json` binds both original source commits/trees, the exact original
Makefile and candidate digest, source counts, and dependency scope. The seven
data files are pinned by `data/SHA256SUMS`. Runtime source is an actual depth-one
Git fetch of the exact original commit, retaining its clean build identity. Its
1,834 objects equal the complete reachable closure and contain one commit, not
private history. The org archive contains all 8,255 tracked entries at the named
source: no selective subset was used to manufacture a clean corpus. The worker
reconstructs the original org tree and commit with an explicit shallow boundary;
Git tree identity and the complete original tree listing must agree before use.

All 14 module versions come from the locked runtime go.mod; 59 existing local
module proxy files include the necessary go.sum graph metadata. This packet
does not install dependencies on the host. Worker Go uses the file proxy, an
empty private module cache, readonly module mode, local toolchain and disabled
sumdb network lookup. Go's checksum validation against the frozen go.sum remains
active. The script adds no provider call and supplies no credential. Existing
package test fixtures may use local loopback; no kernel egress-denial guarantee
is inferred from environment sanitization alone.

The worker must be the previously admitted Python-free Linux arm64 image with
Go1.27.0, UID nobody, no host paths/socket or passed credential environment.
Candidate shell/build/test execution occurs there only. Exact source ownership,
image and controller transport remain the Principal's admission boundary.

The script builds one normal source-identified zeo and one deliberately unversioned
negative fixture. The normal binary's actual digest and version JSON are recorded
before Make execution. Environment controls exercise the *actual* candidate Makefile:
positive admission; each of three missing inputs against environment and an
executable target; wrong digest; relative path; symlink leaf; a correctly hashed
nonbinary marker script; different clean source identity; tracked and untracked
dirty source; and unavailable build identity. Expected diagnostic evidence and
nonzero status are required; the marker must remain absent. Negative source
mutations occur only in the disposable runtime copy and are restored before the
full gate. Original host source repositories are never mutated by this script.

The full actual `make verify` invokes its own twelve-package test target exactly
once. There is no redundant separate package run. Full output is retained, and an
actual failure is a failed qualification. The three corpus targets are also
observed separately so a prior gate failure cannot silently hide doctrine or
changed-file results; this repeats no runtime test suite. Both original source
HEADs, clean worktrees and unchanged index bytes are checked afterward. Optional
Git index writes are disabled in the clean plan environment. The candidate remains
inactive: original Makefile bytes are preserved before and after execution.

Complete logs, result JSON, version JSON and the built binary are copied to
`build/org-go-makefile-qualification-v1` in the private envelope workspace for
receiving. The result distinguishes the full-gate and supplemental corpus exits.
A failed full gate cannot be converted to green by those supplemental observations.
Even a successful receipt grants no installed execution or active-file adoption.
The full log is printed to the controller capture; no summary-only marker is used
to hide findings. Root must independently receive and inspect the actual output.

Preparation performed Git reads, shallow local fetch, exact file copying,
archiving, checksums, closure comparison and shell syntax inspection only. No
Make recipe, Go candidate, test fixture, provider command or signing key was used.
The final plan, synthetic source HEAD and preparation manifest live beside this
private worktree. Root must review those exact bytes before submitting any run.
