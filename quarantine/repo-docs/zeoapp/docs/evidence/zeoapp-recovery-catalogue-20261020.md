# Bounded read-only private recovery catalogue

sow: zeoapp-SOW-33

Schema remains Council AGREED at0b411270. This is the next source slice of that
scope, not implementation acceptance or a new retry/authority capability.

OperatorNewsletterRecoveryCatalogue.inspect reads only. It opens the existing
private Bodies parent, exact named sibling root and exact issue directory with
no-follow descriptors; checks 0700 directory owner/mode; returns complete coverage only below256
entries and holds on the256th instead of reading a257th; counts hidden names;
refuses following links; checks regular files for0600/single-link/owner, bounded
reads and descriptor/path identity before and after reading. Exact names compare
UTF-8 bytes, not Unicode-equivalent String equality. The codec's basename checks
were corrected similarly, with a Kelvin-sign equivalent-name refusal fixture.

Known files are restored by the pure codec and accounted by actual byte size.
Corrupt envelopes hold. Hidden temporary and unknown files retain their actual
names/sizes and hold; unexpected directories/special/unsafe entries hold with
incomplete byte coverage, never recurse or imply their contents are zero.
Snapshot.accountingComplete is false for ANY hold, including invalidEnvelope,
changedPath and read failure. Authoritative total/class byte properties are nil
then; observed byte counters are enumeration-time estimates which may be stale,
not necessarily lower bounds or permission to reserve. Each entry carries its
own hold reasons; changed/unreadable/unsafe byte sizes are nil. Prepared/observation and combined byte/count holds are reported.
Even an empty hold set is only a read-only observation, NOT a reservation,
fresh owner readback, guarantee against later changes or permission to export.

A continuationRecovery LocalFolder case uses existing childDirectory creation,
with F_FULLFSYNC on the parent and root (fallback to fsync only for ENOTSUP,
EINVAL, ENOTTY; EINTR retried). Existing v1 paths retain their prior behavior.
Inspection itself never invokes root creation. Root creation is available only
through the explicit existing LocalFolder API; no UI caller is wired.
Ancestry above Bodies' parent remains the same limit as v1: these descriptor
checks do not prove that higher ancestors are symlink-free or authenticate a
user-selected root. Same-user mutation after a returned snapshot remains a
residual; a future publisher must hold an actual reservation/lock and revalidate.

Test SOURCE includes missing-root/no-create, dedicated root creation, canonical
pending observation, v1 namespace separation, hidden leftover byte accounting,
symlink refusal without reading target, corrupt envelope hold, unexpected directory
incomplete coverage and256-entry hold. The additive venue-pinned catalogue target
retains ENG-UK-0006/zeobuild. No tests, compilation or mutation controls executed;
local ci-static/diffcheck source hygiene only. No F4 captured-diagnostic pass claim.

NOT IMPLEMENTED: reservation before ID, atomic envelope publication, explicit
copy deletion, user-selected recovery export, current owner retry exchange,
UI/history continuation, native end-to-end receiving. No new publisher or send
path may consume a catalogue snapshot as authorization. Next source slice must
supply those durable writer controls separately and receive independent review.

Dependency investigation20Oct: worker source f3fffcc625b6bf0ac6eecc8c4c5a1c23732df53d
was read, including cmd/pomar-worker/main.go and docs/host-worker.md. CLI remains
capacity/serve only; claim/read/run adapters and native receiving remain unbound
according to the maintained source. No run interface/profile was invented, no
foreign implementation duplicated, no native refusal bypassed. App workload-input
contribution f4ab remains available; concrete adapter work needs the actual owner
interface and corresponding coverage. This is source evidence, not live capacity.

Council catalogue AMEND follow-up (msg-zeocouncil-zc-zeoapp114-19c29989-catalogue-amend):
absence now differs from unsafe path (including symlink/non-directory) and
nameCollision. Differently cased siblings hold even if an exact name also exists;
the new LocalFolder creation guard also refuses the alias. Parent/root scans have
a separate4096-entry containerBound; issue scans retain256. Container holds route
owner review of growth/indexing, never automatic issue deletion. Root identity is
captured before root enumeration and checked afterward. This remains bounded
source inspection, not atomic exclusion against same-user mutation.

Fixture SOURCE now includes a valid observation basename symlinked to a same-user
0600 target,0644/hard links, sparse oversize/class/total byte caps, class count
caps,0755 root/parent, case-only names and case-sensitive dual aliases, unsafe
root/issue kinds,260-issue success and4096-container bound, successful prepared
restore, per-entry corrupt hold reasons/incomplete totals, and deterministic
identity replacement via the same read-only checkUnchanged primitive used by
inspection. These are authored native fixtures only. Layered no-follow, type,
identity and codec checks can overlap; no sole-refuser or mutation-kill claims.
Tests/compilation/native filesystem behavior remain NOT_RUN, including APFS case
branches, sparse behavior and fullsync fallback. No publisher/deletion/retry added.

Council catalogue source AGREE at98be2c08, carried tobc82cdf3 because subsequent
commits do not change catalogue/MarkdownBatchFiles (ans_1c0a90c8a68441bb and
msg-zeocouncil-zc-zeoapp114-catalogue-agree-headnote). This does NOT cover the
4bd66c3 codec fixture follow-up or bc82cdf budget preflight; it is not PR/native
approval. Nonblocking P3 labels preserved explicitly:

- Symlink and oversize refusals have overlapping guards; the current fixtures
  discriminate only combined removals, not each single guard. No mutation kills
  were executed or claimed.
- changedPath is exercised at the shared read-only identity primitive only.
  Its caller sites and nil byte clearing are not yet fixture-qualified.
- The simultaneous exact/case-variant sibling fixture runs only on a
  case-sensitive volume. Foundation folding of Kelvin sign/long s versus APFS
  normalization is unestablished; only exact ASCII-name checks are intended.
- There are no255-entry,4095-container,32/64-count positive controls and no
  parent-container-bound fixture. The issue/container caps remain conservatively
  fail-closed; source arithmetic does not establish native behavior.
- LocalFolder's4096 creation scan returns generic file conflict, not the
  catalogue's named containerBound. A same-user alias inserted after that scan
  but before mkdirat is a residual race, detected only by later inspection.
- The98be2c08 proposal adds normative container bounds/growth routing after the
  original0b411270 schema agreement; those refinements are covered by this
  catalogue source AGREE, not silently attributed to the earlier schema record.
- entryBound is the fixed code; eventual UI wording "catalogue bound" is not
  wired. A .DS_Store inside the issue counts as an unknown/unsafe entry and
  holds; it is not silently ignored or evicted. Cross-entry semantic reconciliation
  is outside this read-only catalogue slice. Fixed-code assertions are structural,
  not real captured F4 diagnostic tests.

Compilation, fixtures, APFS behavior, sparse accounting, full-sync fallback and
actual prepared restore remain NOT_RUN. A publisher must not infer atomic
custody, alias exclusion or receiving acceptance from this agreement/snapshot.
