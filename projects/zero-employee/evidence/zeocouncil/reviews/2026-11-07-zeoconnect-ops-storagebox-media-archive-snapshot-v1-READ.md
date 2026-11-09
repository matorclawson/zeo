# Storage Box media-archive snapshot script v1 (written 17:41Z, 7 Nov 2026)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-snap-council-20261107. Named by msg-architect-arch-council-read-storagebox-snapshot-20261107.
storagebox_media_archive_snapshot_v1.sh sha256 360d54f0c93a01f144c3d72781bacae33fc40d48f662c6807a199f05a3799626. SHA256SUMS passes, and the ~/zeo-sitting copies of the script and both lines are byte-equal. Read: the whole script, the README and both lines. bash -n ok, ASCII only, no double pipe. The lines are hash-pinned, with no double space.
I checked against hcloud's own sources (public GitHub): hetznercloud/cli docs for v1.70.2 give "hcloud storage-box snapshot create [--description <description>] <storage-box>". hcloud-go's StorageBoxSnapshot schema has id, description, is_automatic and created, so the description the script matches on is a real listed field.

## Result: CHANGES, one
C1 The snapshot limit is not checked before it acts. The script prints the count (NB) but creates even at the limit. Before the create, refuse unless NB is a number below 10, and fail closed if it is empty. --check should FAIL with "limit reached" at 10 or more, so the operator learns it before the apply line. This is the Architect's requirement. Today a full box would just make the create fail, with nothing deleted. So this is fail-safe, but not checked before it acts as asked.

## Holds
- Runs only after both OKs: it refuses unless ~/zeo-sitting/results holds an OK line for 4836 of 4836 (v1, v2 or v3 set1 wording) AND an OK line starting "set2" for 21018 of 21018. Only the upload script's final success line has that text. FAIL and CHECK-OK lines do not match. Today the folder holds one FAIL and one CHECK-OK, so the gate stops it.
- Exactly one manual snapshot of box 676329, nothing else: the calls are describe, two snapshot lists and one snapshot create --description on $BOX=676329, after the box identity check (id, name, user, owner label, active, delete protection). There is no delete, no update, no plan, sub-account or file call.
- A second is refused: before the create, any manual snapshot whose description is ours stops the run. A failed count (empty) also stops it, because only 0 passes. After the create, exactly one new id that is manual with our description is required.

## LOW, no change needed
- After a create whose readback FAILs, a snapshot may exist. The message says to run --check and read the list; it could also say plainly not to run the apply line again before that.

## Not shown
Real hcloud JSON for snapshot list and create, and whether the API applies the 10 to manual snapshots only or to all of them. C1 should count all snapshots, which is the safe reading.

# v2, sha256 587df2dfffd11416ad0cdf8ea85b534681ef71ba8288478d56ae53c2b0bdd564 (written 17:43Z)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-snap-v2-council-20261107, the C1 delta of this named read. SHA256SUMS passes, and the ~/zeo-sitting copies of the script and both lines are equal. My own diff from v1 shows the header, the usage text, two new lines after the count, and the LOW wording. Nothing else changed.
C1 CLOSED: the count guard sits before the --check exit and before the duplicate check and the create. A count that is empty or not a number refuses ("could not be read"), and 10 or more refuses ("limit reached"), so --check reports it too. Tested on sample counts: empty and x refuse as unread, 10 and 12 refuse as the limit, 0 and 9 pass. The LOW wording is in. The lines have the same shape as v1, pinned to 587df2df, with no double space and no double pipe.
CLEARED for the sitting.
