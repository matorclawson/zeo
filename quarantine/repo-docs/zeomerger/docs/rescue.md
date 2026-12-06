# Rescue reconciliation and deletion runbook

## Classification and deletion are separate decisions

| Class | Evidence | Automatic drop eligibility |
|---|---|---|
| MERGED | Tip is an ancestor of pinned main | Yes |
| MERGED_REWRITTEN | `git cherry` reports only matched patches; no merge commits in branch range | Only if changed paths also equal current main |
| CONTENT_ON_MAIN | All paths changed since the unique merge-base equal current main, including mode/type/object and deletions | Yes |
| DUPLICATE_OF | Tip ancestry or current path content contained in another remote branch | Yes, with a retained witness |
| EMPTY | Tree equals unique merge-base | Yes |
| RESIDUAL | Coverage not proved | No |

Order is significant. A merge commit with a new conflict resolution is not
silently dropped because `git cherry` ignores merge commits. Historical blob
matches are reported but never authorize content-based deletion: main may have
reverted that content. Changed-path comparison includes executable bits,
symlinks, deletions and gitlinks; it never treats a rename as a name-only match.

Comparisons include all canonical and fork heads, even branches outside rescue
prefixes. Every selected rescue branch receives a comparison entry against each
other fetched ref. Duplicates choose a deterministic witness; lexicographic tie
breaking avoids cycles for equal tips/content. Canonical refs sort first. The
plan retains every duplicate witness, even if it would otherwise be eligible.
Only `cleanup/`, `cleanup-store/` and `rescue/` namespaces can be selected for
remote deletion. Fork main is always retained. Remote main is never a target.

No common base or multiple merge bases produces a manual-review residual with
no patch, never a misleading empty patch. Uncovered content is currently
**path-granular**: mixed covered/uncovered hunks in one file are retained together
for review. A clean apply is a textual index check, not a semantic merge proof,
not a rebase of the original commit series, and not passing repository tests.

## Snapshot and credentials

Every reconcile uses a newly initialized private bare store, `ls-remote` before
and after fetching each remote, and exact advertised/fetched hash checks. There
are no caller tracking refs to trust. Archive and drop repeat the whole pass and
require the same content-derived report ID. JSON, TSV and patch artifacts are
exclusive-created, synced to disk, and followed by `completed.json`. Only a
successful completed command is a completed observation; partial directories
must be retained for diagnosis and a retry must use a new output directory.

Allowed production URLs are exactly:

- `https://github.com/rodriveracom/REPOSITORY.git`
- `https://github.com/matorclawson/REPOSITORY.git`

Both must use the config's same repository slug. Third-party URLs and embedded
credentials are refused. Absolute local repository pairs are supported for
qualification; they must resolve to distinct paths and cannot mix with URLs.
Production processes must be provisioned with the approved config and OS user.

The Git process has a minimal environment and ignores global/system Git config,
hooks, inherited helpers, askpass, SSH agents and token variables. It invokes
only the explicitly supplied helper. Git diagnostics are withheld to prevent
credential leakage. This means a network failure has deliberately limited detail:
check the approved helper and repository access separately. The process cannot
prove what identity a helper returns; provision and audit that identity in
zeoconnect. The merge credential code is not imported by the rescue package.

All commands have a twenty-minute deadline. Large repositories and all-pairs
comparisons may require separate runs. There is no background retry loop.

## Offline bundles

`bundles` is a list of absolute bundle paths. Each listed bundle is verified and
its advertised heads, including a HEAD-only bundle, are imported into isolated
`bundle/INDEX/HEAD_INDEX` refs. Incremental bundles need prerequisites from the
fetched repositories or earlier bundles. Non-commit heads are refused. Imported
heads are audited and archived, but never become remote deletion targets.
The source bundles remain untouched. Loose worktree patches require their exact
base and a reviewed commit/bundle import; this implementation does not ingest
arbitrary loose patches or the unprovided Pomar histories.

## Archive and restore

`archive` stores **all fetched refs**, including canonical comparison branches,
residuals and imported bundle heads. It creates a full `history.bundle`, verifies
it in an empty bare store, fetches it there, checks every restored ref against the
snapshot, and runs `git fsck --full`. The manifest binds all heads, report ID and
bundle SHA256. Keep this archive on durable, independently backed-up storage.

Restoration example (after checking the archive manifest and obtaining the
separate fork credential through the normal operator process):

```sh
git init --bare restore.git
git -C restore.git fetch /absolute/backup/history.bundle \
  refs/heads/fork/cleanup/rescue-EXAMPLE:refs/heads/cleanup/rescue-EXAMPLE
git -C restore.git rev-parse refs/heads/cleanup/rescue-EXAMPLE
# Compare the result with archive.json before pushing.
git -C restore.git push --force-with-lease=refs/heads/cleanup/rescue-EXAMPLE: \
  https://github.com/matorclawson/REPOSITORY.git \
  refs/heads/cleanup/rescue-EXAMPLE:refs/heads/cleanup/rescue-EXAMPLE
```

The empty expected hash refuses to overwrite a branch that has reappeared. This
is an operator restoration procedure, not a bypass for merging onto canonical.

## Approval and uncertain deletion

`drop-plan` derives the complete conservative list. Do not edit it. For a smaller
batch, narrow the rescue prefixes, reconcile and archive again. Approve the
SHA256 of the exact file, including whitespace. Drop validates the hash, parses
the plan, recomputes the expected list, re-fetches all sources, reclassifies,
checks the archive, persists an exclusive intent, and issues an atomic push with
one exact-head lease per deletion. Servers without atomic push support refuse.

The post-push check requires the entire fork ref map to equal the old map minus
exactly the planned refs. A moved witness, an unrelated concurrent branch change,
a missing response or a failed read leaves `unclear`. Inspect the journal and
remote; never replay automatically. Per-ref leases protect deletion targets;
there is no transaction spanning canonical main and the fork or fencing other
writers of retained witness refs. Coordinate the cleanup window with other fork
writers, and retain archives for recovery. The tool never automatically restores
or compensates after an uncertain outcome.

## Real acceptance still required

The supplied register records an ancestry floor of 1 in zero-employee/zeoruntime,
4 in org-zeroemployeeorg, 0 in dt-animationstudio, and 3 in dt-library. It does
not identify the eight branches by complete hash. Reconcile the actual fresh
remotes, compare those branches with the Architect's records, and investigate any
shortfall or namespace discrepancy. The synthetic eight-branch test is not that
live acceptance. Retain reports, manually sample classifications, qualify a real
restore, and send one residual through a normal reviewed PR before rollout.


## Prepare and qualify a residual in an isolated worker

`prepare --report FILE --ref EXACT_REPORT_REF --out NEW_DIR --json` re-fetches
and demands the same report, creates a local repository from pinned main, applies
the uncovered patch, and commits a `review/rescue-*` branch. It preserves the
patch SHA256, source head, base head and result head in `review.json`. A conflict
leaves an explicit conflicting packet and no result commit. This is a new review
commit, not a history-preserving rebase. It never sets a push remote or pushes.

Add `--run-gate` only inside an isolated worker: it runs `make verify` if a regular
Makefile exists, with an empty HOME, no inherited credential environment, offline
Go module settings and a 15-minute timeout. This option does not create a sandbox;
provision a Pomar worker or equivalent first. Command arguments and process
credentials do not make untrusted repository code safe on a production host.
The gate process group is terminated on timeout/completion. Network access, disk
quotas and filesystem boundaries belong to the worker, not this Go subprocess.

Gate states are NOT_RUN, NO_MAKEFILE, REFUSED_NONREGULAR_MAKEFILE, PASSED, FAILED,
TIMEOUT or DIRTY_AFTER_GATE. A head/worktree change invalidates a passing result.
Generated untracked files also produce DIRTY_AFTER_GATE; repository gates should
ignore normal build products explicitly. `prepare` exit 0 means evidence was
produced, not tests passed. Read `apply`, `gate`, `gate_exit` and `result_head`.
The regular council review still decides whether that result may be merged.

## Selected cleanup, uncertainty and restore

`drop-plan --select FILE` accepts a strict JSON array of eligible report refs.
It refuses empty, duplicate or uncovered selections. Review the resulting plan's
`keep` entries: duplicate witnesses are preserved in dedicated history refs in
the same atomic push as deletion. A pre-existing history target causes refusal;
no existing target is overwritten. Old plans must be regenerated and reapproved.

```sh
zeomerger inspect-drop --report audit/report.json --plan drop.json --json
zeomerger restore-plan --report audit/report.json --archive backup \
  --ref fork/cleanup/rescue-EXAMPLE --out restore.json --json
shasum -a 256 restore.json
zeomerger restore --report audit/report.json --archive backup --plan restore.json \
  --approve-sha256 OPERATOR_APPROVED_SHA256 --journal /private/restore-journal \
  --credential-helper /private/bin/rescue-restore --json
```

Restore verifies the bundle and approved plan and creates only the absent target
branch using a lease. An already matching branch is reported without writing;
a different existing hash is refused. It never merges restored content.
Inspection is read-only remotely; it does not grant permission to replay a drop.
