sow: zeo-rt-SOW-734

# Newsroom link 5: attended account/group allocation, R and U

DRAFT FOR COUNCIL REVIEW FIRST. NOT EXECUTED. No allocated GID yet.
Authority: Architect ans_6e2ad19c1386a61c, 2026-10-18.
This page belongs at the HEAD of the newsletter operator section after the 09:00 checklist.
It creates the service identity only; it starts no service, pairs no device and calls no provider.

Fixed proposal: user/group _zs-newsroom, UID455/GID455, shell /usr/bin/false,
home /private/var/db/zeo-service-users/_zs-newsroom mode0700 owner455:455.
Fresh local and Search-node UID/GID queries found455 unused. This is a proposal, not a reservation.
R repeats name and numeric-ID checks before mutation, and checks uniqueness after creation.
Existing service parent must remain root:wheel0755, no symlink/ACL. No parent is created or changed.
Root journal: /private/var/db/zeo-newsroom-allocation-455-v1, root:wheel0700, no ACL.

The script is 12323B, SHA256 5585e0539dceef1c5be28fe5253d458e29a28ce49b03e32ef31c4ae752a91111.
No root Python, password prompt automation, sudoers entry, authentication key, daemon or agent is created.
Password is disabled with literal star and DisabledUser authority; IsHidden=1. No login shell.
Only the dedicated group is given the account membership. No existing user/group is edited.
The operation must be serialized with other administrator directory changes. Changed/occupied state refuses.

## R: root-owned pinned script, run, readback

ONLY AFTER exact Council review and inclusion on the Architect operator page.
Run as rodadmin on Mac-mini, with no concurrent administrator Directory Services changes. Runtime has no privilege to run it.
The source below is the published reviewed file in Runtime records. No secret is passed.
The source and root-installed copy are BOTH checked without a hash pipeline.
A pre-existing installed-script path refuses; do not replace another operation.

```bash
(
set -eu
SRC=/Volumes/ZeoWork/zeo-rt/records-single-sow-20261017/projects/zero-employee/evidence/zeo-rt/sow734-20261017/newsletter-account-RU-v2/newsroom-account-RU.sh
DST=/private/var/root/zeo-newsroom-account-RU-v2.sh
WANT=5585e0539dceef1c5be28fe5253d458e29a28ce49b03e32ef31c4ae752a91111
SUM=$(/usr/bin/shasum -a 256 "$SRC")
if [ "${SUM%% *}" != "$WANT" ]; then echo 'HOLD source hash'; exit 1; fi
/usr/bin/sudo /usr/bin/true
if /usr/bin/sudo /bin/test -e "$DST"; then echo 'HOLD root copy exists'; exit 1; fi
/usr/bin/sudo /usr/bin/install -o root -g wheel -m 0500 "$SRC" "$DST"
/usr/bin/sudo /bin/chmod -N "$DST"
SUM=$(/usr/bin/sudo /usr/bin/shasum -a 256 "$DST")
if [ "${SUM%% *}" != "$WANT" ]; then echo 'HOLD root copy hash'; exit 1; fi
/usr/bin/sudo /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME=/var/root LANG=C LC_ALL=C /bin/bash --noprofile --norc -p "$DST" R
)
```

R writes generated user/group GUIDs before Directory Services creation, stateCREATING, and root-only before-census.
It checks exact user UID/GID/GUID/home/shell/hidden/disabled attributes and sole dedicated group membership.
The home device/inode is recorded. After all readbacks, the allocation receipt is atomically renamed;
stateALLOCATED is written, /bin/sync returns, and the receipt plus same-process SHA is printed.
The sync command is a host flush request, not a claimed per-file crash-consistency/fsync proof.
Return the full printed metadata receipt and hash to Runtime/Newsroom. No protected auth values are read.
At that point and ONLY then, Runtime can state actual registration GID455 and pin the receipt.
A partial failure is HOLD, never automatic retry, allocation success or recursive cleanup.

## U: exact undo of a COMPLETED R, before any later bootstrap

The same reviewed root script is used. Do not remove the root script before undo.

```bash
(
set -eu
DST=/private/var/root/zeo-newsroom-account-RU-v2.sh
WANT=5585e0539dceef1c5be28fe5253d458e29a28ce49b03e32ef31c4ae752a91111
SUM=$(/usr/bin/sudo /usr/bin/shasum -a 256 "$DST")
if [ "${SUM%% *}" != "$WANT" ]; then echo 'HOLD undo script hash'; exit 1; fi
/usr/bin/sudo /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME=/var/root LANG=C LC_ALL=C /bin/bash --noprofile --norc -p "$DST" U
)
```

U is valid ONLY before any later bootstrap, with no account use or configuration after R. It refuses launch plists naming the account, later UID/GID-owned content in the listed Zeo roots, and either real/effective UID processes. This is not a global filesystem or loaded-launchd attestation. The operator must retain the pre-bootstrap boundary; otherwise HOLD and seek a separately reviewed retirement.

U requires the original root-owned journal, ALLOCATED state, exact saved user/group GUIDs,
all readback fields, unique UID/GID, unchanged home inode/owner/mode, EMPTY home and no UID455 process.
Foreign supplementary membership, a replaced record/home, later files or failed query is HOLD.
It removes ONLY the empty recorded home with rmdir, then the exact user/group records with dscl,
and rechecks UID/GID/home absence. It never signals processes or recursively deletes content.
A partial R/partial U is not automatically undone: retain state and ask for exact root reconciliation.
Deliberate residuals after U: root-only allocation/undo audit and the root-installed reviewed script.
They preserve provenance, are not a service account, and must not be silently erased as part of account undo.

## Registration release derivation AFTER the actual allocation receipt

See registration-release-derivation.json. The account receipt is NOT the caller registration
and NOT the deployed Broker release.json. Do not rename it to imply a registered application.
The caller b0da expects /usr/local/etc/zeo/newsroom/occurrence.json with schema
zeonewsroom.draft_registration/v1 and20 exact fields, no extra allocation metadata.
Allocation pins actual GID and identity; the final registration and observer Policy.binding must be
made from ONE adopted root-validated deployed Broker release tuple, with equality/digest readback.
The actual rasahq org/connection/device/operation, release reader output, private owner request/audience,
closure hashes and real C1/C2 receipt remain prerequisites. No draft nulls or old zeroemployeeorg values
may be substituted into a file that claims to be executable registration. The current packet produces
only allocation-receipt.json. Actual registration release remains pending real inputs, then exact review.
No registration/service launch/provider call/reboot/second or third act is authorized by this account page.

## v2 Council corrections and remaining review boundary

Header-only dscl group parsing ignores array value/closing lines; before creation, stale memberships refuse; final R and U require only the dedicated group. Bare creation is immediately preceded by a fresh name absence check, then default-only record readback before attributes. This reduces but cannot eliminate a race with an independent administrator; serialize the attended act. Password/disabled authority/false shell precede numeric UID assignment. An EXIT trap emits HOLD and original journal for every incomplete step.

Mode K is the same pinned script's read-only partial-state reconciliation: it reads saved GUIDs and non-secret live GUIDs; mismatch or absent records refuses. It NEVER deletes partial records, auto-retries R, or declares partial cleanup safe. Any partial R/U requires an exact successor reviewed against K output before further root mutations. This is a deliberate remaining Council question, not a completed undo claim for partial allocation.

SSH forwarding denial is not proven by false shell or DisabledUser alone. Before the operator page is released, Council must settle a reviewed existing host access-denial binding or the account remains HOLD. This packet does not edit global sshd settings. Receipt service_started/broker_registration_written flags describe the script's actions, not a host observation. A later registration step must re-read the root receipt and live user/group GUIDs. No allocation has occurred.
