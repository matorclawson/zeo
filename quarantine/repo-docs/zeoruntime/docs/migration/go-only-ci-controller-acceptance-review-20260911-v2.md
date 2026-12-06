**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Private CI helper confinement delta review

This supplements [review v1](go-only-ci-controller-acceptance-review-20260911-v1.md)
against exact integration source `19735784266123682c2da7b4023bd7e6cdfaabe4`.
Reviewed helper change: `e398b6064fcc4aa58f0b3606fc953023f333a00b`.
Reviewed native dispatch change: `7e2744f47d25d75281ec515d680553f8094a8243`.
The scope is private `ci local` controller/helper qualification under the
RULING-435/437 boundaries recorded in v1. This is a source review, with no host
candidate execution, tests, guest changes or actual retirement by this reviewer.

## Disposition

The concrete `/Users` false refusal is corrected in source. No new blocking
defect was identified in this bounded confinement delta. Proceed with the
authorized isolated qualification and actual scoped guest proof against the
new frozen source and read-back artifacts. This does not claim that those
observations have already succeeded or grant product daemon acceptance.

The earlier working-directory `ci` shadowing defect is also corrected in source:
`migratedCommand` returns unhandled for reserved native verbs before reaching
the corpus path fallback. An explicit `./ci` remains a corpus path. Parent
reports dedicated CLI shadowing tests added and isolated execution pending;
this review does not substitute for that receipt.

## Production boundary and placement

`cmd/zeo-ci-guest/main.go` accepts only Linux and the exact retirement argument
shape, obtains home, and calls `guestcleanup.RetireConfined`. It no longer
equates the existence of `/Users` with a host mount. There is no public CLI
argument for supplying substitute mount evidence or disabling confinement.

`RetireConfined` binds the ordinary command runner and
`VerifyGuestConfinement(home)`. The latter requires an absolute canonical home
whose resolved path is unchanged, whose leaf is a directory owned by the actual
effective UID, and whose mode is not group/world writable. On Linux it opens
`/proc/self/mountinfo`, verifies the open descriptor's filesystem is procfs,
and reads a bounded kernel table. Other platforms refuse. Environment evidence
comes from the current process rather than an injected public argument; nonempty
agent, Docker endpoint and recognized credential variables refuse without
printing their values.

The guard runs after argument validation but before job observations or command
probes, again before publishing a retirement marker, immediately before the
privileged guest work removal, and again before removing the enclosing job.
Thus a later confinement refusal can leave a durable marker or partially
retired job for recovery; it cannot report successful completion at that point.
The inert `Retire` runner-injection API remains available to tests, but the
production executable does not select it.

## Mount evidence interpretation

The parser bounds bytes and line count, requires complete lines, numeric mount
and device identifiers, known path escapes, canonical absolute mount paths,
consistent read/write options, unique IDs and unambiguous targets. The one
allowed duplicate target is the measured systemd autofs/binfmt layering with
its explicit parent relation. Docker namespace roots have a narrowly parsed
kernel `net:[inode]` form.

The policy requires a block-backed ext4 root and an actual proc root. It refuses
shared/network and unknown filesystem types anywhere in the table. It permits
the measured guest's local pseudo-filesystems, boot/cidata mounts, and bounded
Docker overlay/netns locations. Home and the jobs parent must resolve to the
root mount, and no mount at or beneath the jobs parent is allowed. An ordinary
guest-local `/Users` creates no mount entry and therefore causes no refusal.

These checks are local confinement guards, **not VM attestation**. A Linux
machine with the same permitted mount shape can satisfy them. Guest identity
comes from the controller's already reviewed pinned Colima executable, selected
profile and finite SSH invocation. Qualification must retain that transport
custody and the actual guest UID/home. The helper must never be invoked on an
arbitrary Linux host merely because its kernel table looks compatible.

The checks observe filesystem and mount state at defined boundaries; they are
not an atomic fence against a concurrent privileged guest actor changing mounts
or replacing path ancestors between the check and removal. This is not a claim
of hostile-root containment. Keep the qualification within the disposable guest
and its existing controlled cleanup ownership.

## Existing cleanup semantics preserved

The diff leaves the existing request/source digest and outcome validation,
owned job checks, no-follow bounded evidence reads, durable marker fields,
Docker inventory and ancestor/equal/descendant bind overlap refusal intact.
It preserves marker fsync before removal, work-directory symlink refusal,
the guest `sudo -n /bin/rm` operation and final job removal. Host signed
receipts/logs/source bundles remain outside this helper's cleanup path.

Existing replay behavior is unchanged: an already absent job returns after
confinement and parent ownership checks; controller replay returns its durable
receipt-bound retirement record. Source and outcome checks still precede the
first marker. A matching marker permits retry after partial cleanup. Neither
sibling preservation nor actual Docker/sudo behavior has been established by
this static comparison; those remain explicit guest observations from v1.

## Tests and remaining proof

The new literal mount fixture independently hashes to
`b85bc1e681e59aacb53d76591513d74f89bd99c3a20296fea3b8cdaf6e8f3de7`.
Its tests cover guest-local `/Users`, shared and unknown mounts at multiple
locations, malformed/ambiguous tables, home/job binds, descendant mounts,
credential refusals, Docker layers and namespace spelling. The recorded
fixture is a useful regression baseline; this review has not independently
recaptured its live guest provenance.

The injected retirement guard test checks failures at calls one, two and three,
including no command before initial acceptance and no premature marker. It does
not exercise failure at the fourth call after privileged removal and before
`os.RemoveAll`. That branch is present and returns its error in source, but its
behavior remains unproved by that test. The tests also do not run the production
entry point against actual procfs, ownership, Docker and sudo.

Before helper promotion, retain a successful exact-source isolated receipt and
independent received-binary metadata/hash verification for the corrected helper.
Then perform the v1 actual guest proof through the accepted private controller:
real confinement acceptance, credential and pin refusals, real Docker overlap
refusal, exact owned-job retirement, sibling and host evidence preservation,
durable result readback and replay. Freeze the image correction and artifact
sources before those runs; earlier `108e8c10` receipts cannot qualify these
changed bytes. The Principal reports accepted-controller signature verification
for the earlier receipts now succeeded; that closes the earlier verification
observation only, not this new helper's acceptance.
