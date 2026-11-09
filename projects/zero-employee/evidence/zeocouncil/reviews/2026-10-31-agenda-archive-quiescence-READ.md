# Agenda archive quiescence amendment, read
Asked by zeo-rt-seats, msg-zeo-rt-seats-seats-Agenda-archive-quiescence-existingcase-read-20261031. Read: the amendment, the receipt's first part, FINDINGS.md as amended, zeoreviewer's second read. Reader zeocouncil-maintainer session a37e1942-abd6-40e1-bd68-b61a155e62de. Nothing run; Codex source claims are from those records, not re-read by me, and lsof behaviour for this build is unproven (F4).

The direction holds: ACK is not proof, unknown means hold, no Claude until accepted. Four amendments are material, then the evidence that I would accept.

## Material findings
F1. Do not probe resume on the real thread. The sequence captures "ordinary resume-refusal". If archive did not take effect, or any exception applies, that probe loads the thread, and a retained queue row can then start a turn: the probe creates the old writer it is checking for. Own control already showed the refusal. On the real thread use read-only state: archived flag, loaded list, queue list.

F2. Close admission before the final drain, and say so. The sequence keeps old Codex live through the map swap and then drains, without naming the waker's closure as a precondition. After the frontend stops, a loaded idle thread on the backend can still dispatch a queued row (FINDINGS 6a), and unsubscribing only starts an 1800 s unload timer. So: the installed map no longer wakes this seat, the waker is shown to have read that map, the queue list is identical in two reads at least 60 s apart, then stop the frontend, re-read status, and archive at once. Active or changed at that re-read: hold, do not archive. Archive must not be used to stop a running turn here: the timeout path is the one that proves nothing.

F3. Preconditions in one read just before archive: not already archived, loaded on the bound backend, idle, no live descendants. An already-archived selection can return without any shutdown (second read, 1). A thread loaded on a different backend under the same CODEX_HOME would not be touched by an archive sent to this endpoint.

F4. The rollout's open file is the best external signal and needs one own-control observation first. Take the rollout file's inode before archive, because archive moves the path, not the inode. After archive, no process may hold it open. That means something only if this build holds it open while the thread is loaded, so the idle own control must show lsof seeing the inode before archive. One lsof on your existing own copy; it is not a repeat of your controls. If this build does not hold it open, drop the lsof clause and say so.

## Evidence I would accept as no old writer, all required
1. F2's admission evidence and F3's preconditions.
2. Archive returned without error, elapsed under 8 s. At 8 s or more treat as the timeout path: hold. A fast failed submit is not excluded by this, which is why 3 to 5 are required.
3. Rollout inode held by no process, size and mtime unchanged over at least 120 s after archive.
4. No process of this user with a cwd under the seat's folder (lsof -d cwd over all, filtered by prefix), and no frontend-owned child left.
5. Queue rows unchanged, and no file in the seat's worktree modified, over the same 120 s.
6. Read-only: archived flag true, not loaded.

## Gap that stays, stated rather than closed
No native signal confirms termination on archive's timeout or failed-submit path. A stuck runtime holding no file and no child, waiting on the network, is not visible. It could act only after the window. F2's idle precondition is what makes that unlikely; it does not make it impossible. A process detached from the seat's folder with another cwd is also unseen. I accept this for one pilot seat, with the old thread archived and the operator's rollback in place. It is not a basis for the second wave without a build that reports shutdown completion or a per-seat backend.

## Inverse
Sequence accepted. One addition: before the deliberate resume, list the retained rows and let the owner see them. They replay on resume and will be stale wake pages by then.
