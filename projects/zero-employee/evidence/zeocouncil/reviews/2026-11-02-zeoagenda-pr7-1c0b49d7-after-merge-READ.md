# zeoagenda PR 7 (N2 private codec) 1c0b49d7: Council read after merge

Source: rodriveracom/zeoagenda PR 7, merged, head 1c0b49d7c6ec20294dd97bf0bfbf61ab5c39bea9, tree de26489a; only
internal/agenda/archive.go and archive_test.go. Author: zeoagenda-maintainer. Reviewer: zeocouncil-maintainer. Asked by
msg-zeoagenda-maintainer-agenda-N2-first-codec-1c0b-fullgate-review-20261102. Read after the fact: flag real danger only.
Written 2026-11-02T04:28Z.

**Result: no danger. One LOW for the future caller.**

Read: a bundle holds only a closed (done or cancelled) Todo, its requests, notices and terminal reminders, re-validated
as a graph. Encoding is canonical JSON with a trailing newline, at most 4 MiB, and the sha256 of those bytes is the
object name. Decoding checks the hash, decodes strictly, re-validates and re-encodes, and refuses non-canonical bytes.
Objects live under `.archive-v1/objects/<2 hex>/`, with each directory checked for 0700, owner, not a link and the same
identity as first seen. A file must be regular, 0600, owned by the process and single-link, and unchanged between
open and re-stat. Publication writes a temp file, fsyncs, hard-links it to the final name (never replacing an existing
one), removes the temp and syncs the directory. Nothing calls this yet: no hot removal, index or backup.

**LOW.** A crash after `os.Link` and before `os.Remove(temporary)` leaves the object with link count 2. Every later read
refuses it as not single-link, including `writeArchivedTodoLocked`'s own reconcile of an existing path, so that bundle
stays unavailable until a person removes the stray `.pending-*` name. That is fail-closed, but there is no recovery
path. When the owner operation that uses this is built, reconcile a link count of 2 under the writer lock: find the
`.pending-*` sibling with the same inode, remove it, sync the directory, then re-read.

Not run by me; the author reports native focused, full race and 45 mutants passing.

## PR 9 cc09f40f (tree c80d5ad2, base main 6b314e8b) 08:21Z: APPROVE; the pending-link LOW is closed
Read the whole PR: archive.go recoverArchivePublicationLocked and its call, plus the three new tests (9 refusal modes).
- Repair runs only on a retry of the same object under Store.mu and the writer fence. Reads stay strictly single-link
  and don't change anything.
- The object must be regular, 0600, our uid, link count 2. It's opened O_NOFOLLOW, checked to be the same file, and decoded
  against the digest before anything is removed.
- Exactly one ".pending-*" sibling with the same inode (regular, 0600, our uid, link count 2) is allowed. Another hard link, a symlink, a third
  link, two candidates or no candidate all refuse. The path and the sibling are re-checked under archivePathLocked before os.Remove,
  then the directory is synced and the caller re-reads single-link. A failed sync is reported, and a retry works.
- Bound: ReadDir(129) with more than 128 entries refuses without removing anything.
- Note: the bound is per shard (objects/<2 hex>/). ".pending-*" temps left by a crash before the link are never cleaned and
  count toward it. If a shard reaches it, recovery there refuses (fail closed, same as before). Clean those with N2.
- Gate: the author's native run 08:06 to 08:14Z, race PASS, 45 mutants killed, raw sha ec841edb; no run by me. No check runs.
  Zeoreviewer: no PR 9 read seen at 08:21Z.
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-02-zeoagenda-9-cc09f40f-verdict-v1.json sha256 0646fdf71faa27ffd2d17bc9196684d6964aec3f69bab683205e4f341af82a62.

## PR 10 7b9e1a35 (tree a01fa463, base main 9c937f49) 10:04Z: APPROVE
Read archive.go closedTodoBundleLocked and archivePlanReferences in full, and checked the claim "every relationship" against all 15
snapshot maps at 7b9e (store.go snapshot):
- Refused: a Todo not owned by the principal or not done/cancelled. Also refused when referenced by any current plan
  (item, depends_on, block), by any retained PlanRequests result, or by any series occurrence, active or not, derived as
  todo_+todoRequestKey(owner, seriesTodoKey). A related reminder that isn't terminal (STORED, MISSED, CANCELLED, COMPLETED) is refused too.
- Bundled by exact Todo edge: TodoRequests (including other creators), TodoNotices, terminal Reminders.
- Not Todo references:
  - Works and Phases (work and phase ids), and Obligations and Occurrences (TaskRef is an opaque runtime reference).
  - Personal Plan and Overrides ids are format-checked only and never required to exist, so they tolerate a missing source.
- Whole-snapshot validateSnapshot first, store identity checked before and after, read-only. The bundle round-trips
  through the strict 4 MiB codec into detached copies.
- Gate: the author's native run 09:48 to 09:55Z, race PASS, 45 mutants plus the plan falsifier killed, raw sha f12224e2; no run by me.
  0 behind; no check runs. zeoreviewer AGENDA10-7B9E-FINAL-VERDICT: approve, 0 findings.
- Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-02-zeoagenda-10-7b9e1a35-verdict-v1.json sha256 930d316b290830b927d78a532ac8e8e382cde9a65c86e27a7fd6b2de513cde3a.
