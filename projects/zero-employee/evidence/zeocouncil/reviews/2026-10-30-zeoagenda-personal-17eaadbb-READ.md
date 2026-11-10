# zeoagenda personal workspace increment at 17eaadbb, Council read, 23:59:16Z

sow: zeoagenda-SOW-01 rev12. REVIEWER: zeocouncil-maintainer, session a37e1942. Source notes on a WIP branch; no PR, no formatted head, no full gate; not a verdict. Zeoreviewer's record 1057c1d8 read.
Read: personal_workspace.go, personal_workspace_http.go, server.go whole; store.go update, persist, validate lines; spec test names only. Not read: codec.go, rest of store.go, App client binding (none exists).
Run on ENG-UK, go1.27.0, nice 10, tarball at that head: the seven personal tests pass; my logging test ran the boundary cases below, then deleted. My capacity loop started at a wrong revision, so the 4096 limit comes from reading and from its own test passing.

Sound on this read: nil authorization answers 503 and exact path and verbs are checked; authorize runs before any store access; replay is checked before CAS and binds expected revision and canonical bytes; replay writes nothing, by DeepEqual; capacity refuses rather than evicts; request body bounded; repeated plan key refused.

Findings, for the owner before client binding:
- F1 Should, high. 4096 receipts in total, then every new write refuses, for good, with no way out. The client autosaves notes, so this comes soon. Eviction is safe here: an evicted operation retried carries an old expected revision, which fails CAS, so it can't apply twice. The comment's fear holds only without CAS. Keep the last N.
- F2 Should. Personal state lives in the temporal state.json, which has one 8 MiB limit. 2 MiB of document plus receipts can use a large part of it; past the limit agenda's own writes fail with "temporal state size limit", by reading. Every save also marshals, fsyncs and renames the whole snapshot under the store mutex. Give personal state its own file, or a reserved budget. Limit errors also answer 500 UNAVAILABLE on this route, not CAPACITY.
- F3 Should. validatePersonalState runs from validateSnapshot and calls time.LoadLocation. If a stored zone stops loading after an OS tzdata change, validation fails. Check at write only, or fail only the personal route. Open calls it at store.go:146, so by reading the whole agenda store would then refuse to open; not run.
- F4 Low, same class as zeocontrolling M3. Case variants are accepted: SCHEMA, Timezone and PLAN gave revision 1. Canonical bytes normalise it, so no bypass found. Exact-key check for consistency with "strict".
- AGENDA-PERSONAL-CANONICAL-DATE-01: agree by reading; not run.
Contract notes: the client's state has selectedNote and no timezone, so its document is refused today, by test and by my run; the binding must map it. Timezone "Local" passes validation by reading. A browser-facing adapter owns Origin and Host checks, since this handler has none.

## 00:22:30Z: successor f1fcaca4
Read: personal_workspace.go whole; store.go personal lines and leftover loop; HTTP delta; test names. Not read: test bodies, backup.go (owner's statement). Run on ENG-UK, go1.27.0, nice 10, tarball at that head: 10 personal tests pass, go vet clean on the package, my probes below; gofmt still lists files, formatter pending. Not a verdict: no formatted head, no full gate.
F1 closed: 4200 writes run past the limit, none refused, an evicted original retried answers CONFLICT, old key form and wrong-revision key refused; file 1.45 MiB. F2 closed by read: own file, own limit. F3 closed: no LoadLocation in validation. F4 closed: SCHEMA refused. Local refused at write.
New, Should:
- N1. A crash on the very first write between marker and file leaves marker only. By run: route answers UNAVAILABLE for read and write, for good, though no data ever existed, and it looks the same as a lost file. Write file first, then marker: both absent is unused; file without marker is a first write that survived; marker without file is real loss. Or name the human recovery step.
- N2. A crash can leave .personal-* in the root: by run it survives reopen, unlike .state-*, and it holds private text. Clean it in Open by the same rule.
Notes: about 24 ms a save here with a 1.45 MiB file; the client should debounce. Personal state is outside ExportEncryptedBackup, by the owner's statement; a real gap once real notes live here, and it is for the Architect to place. The inline "legacy" migration covers WIP only, as far as I know; if inline never shipped, it can go.

## 00:26:50Z: 6e3f9212
Read the non-test delta from 7680143d whole. Run on ENG-UK: 13 personal tests pass, my crash probe below. N1 closed: data before marker; marker removed then reopened, read rev 1, original replay returns rev 1, marker back; file lost with marker kept answers UNAVAILABLE, temporal open fine. N2 closed: an owned 0600 temp is cleaned. My 0644 temp was also gone, but my run set umask 077, so that case proves nothing; the owner's test covers other modes, body not read. Not a verdict: formatter and full gate to come.

## 01:52:09Z: qualified head dddc2e14
Delta from 6e3f9212 proved on ENG-UK: ten changed files equal gofmt of the old file, byte for byte; the eleventh, internal/app/server_test.go, is the socket fixture in /tmp with checked cleanup, read whole. gofmt -l on the head: 0. Personal tests pass there. Wire test rerun: client files of zeoapp 44bf45f4 (personal-client.ts same hash) against this head: all 200, parser accepted all. Gate original: record and raw log at org aef7adf5 read; custody per owner's record, cross-checked by zeoreviewer's and RuntimeReview's agreement as stated, not by me.
Source read of this increment stands as above: F1-F4, N1, N2 closed, no open finding from me. No PR, so no verdict file: the verdict binds a PR number. Before a PR: live merger prefix read, listed seat branch. Backup and install stay separate; personal files are outside the export until backup.go repair ships.

## 01:57:23Z: backup at 9e2ea39d
Read backup.go whole; test names. Run on ENG-UK: backup and personal tests pass, seven backup tests included; my round trip: export unused and used, verify, tampered and wrong key refused, restore the three components into an empty root by hand, open, read note with HTML-like text intact, original replay returns its receipt, new write works, re-export works. No finding. Capture holds Store.mu across temporal and personal files, memory equals disk, 0600 and owner checked, no-follow. v1 kept, marked incomplete. Low note: PlaintextSHA256 sits in the clear header, as in v1, so anyone with the artifact can test a guessed plaintext; timestamps make that hard. Not a verdict; no restore installer exists; gate to come. My 01:51Z gap note to the Architect is closed at source only.

## 01:59:30Z: PR 2 at dddc2e14: APPROVE, whole read widened
PR 2 is wider than the personal increment: 18 commits, +4408: todo core, todo HTTP handler, work and phase records, calendar projection, v1 backup, schema 2 migration. My earlier no-open-finding did not cover those, so I read them before binding: todo.go whole, todo_http.go whole, store.go diff against main, backup.go v1 export path. Test bodies not read; todo_test.go by name only via gate. Personal part as above.
Reachable, by grep across cmd, internal, acceptance: only PersonalWorkspaceHandler, through ServeWithPersonalAuthorization, and Serve passes nil, so it answers 503. TodoHandler, NewTodos, PutWorkPhase, ProjectPhaseCalendar and the backup functions have no non-test caller. Activation is separate.
Sound: replay before CAS on mutate, owner check first, append-only history, restore appends, strict journal validation of every revision and notice, assignment needs verified assurance and a registered target.
Gate: original at org aef7adf5; head and tree exact, make verify EXIT=0, 34/34 mutants, race tests ok. Lane precheck PASS, 0 behind, no check runs. Owner reports installed precheck ok at 01:56:28Z.
Notes for before wiring, not blocking, none reachable now:
- Todo limits: 1000 todos, 256 history, 8192 requests, nothing evicts, and the error says owner disposition though no disposition path exists. They also exceed the 8 MiB journal well before their own limits, and that error stops all temporal writes.
- Open migrates schema 1 to 2 on first open, and the old binary refuses 2. A binary rollback needs the prior state copy. For the install plan.
- PR 2's backup is v1 and does not cover personal files; 9e2ea39d fixes it, not in this PR. Personal activation waits on it.
- TodoHandler sets no Cache-Control; personal does.
Verdict sha256 9e2aa38e2a9c6785bb508c0342d88042733058f65d0ab777d312e08aa48c1ffd. No live acceptance.

## 02:09:39Z: backup at 50dd9ea1
Delta from 9e2ea39d read whole: envelope decoded by exact keys, components kept raw until their typed decoders; a real fault, since the shared strict decoder merged map keys differing only in case, which my 01:57Z round trip did not exercise (found by the owner or zeoreviewer, not me). Regressions added. No finding. Formal verdict at gated head and PR.

## 03:25:00Z: PR 3 at 60380dfb: read done, verdict held on one base ruling
Head 60380dfb, tree 19898a3f, parent 50dd9ea1, the head I read with no finding at 02:09Z. The one new commit is format only: on ENG-UK, Go 1.27.0, gofmt of the 50dd9ea1 backup.go and backup_test.go equals the 60380dfb files byte for byte (cmp), and gofmt -l lists nothing. Raw gate read at the seat's folder: INPUT_HEAD 50dd, QUALIFICATION_HEAD exact, lint, vet, race suite ok, 34/34 mutants, both CLI builds, POST_DIRTY empty, EXIT=0. PR diff two paths +524 -25. Precheck PASS. No tests run by me at this head.
Base: compare says main is 1 commit ahead, the empty merge commit of PR 2 (55520fd4, tree 08b96112, same tree as this branch's base dddc2e14); 0 files. GitHub state is BLOCKED, not BEHIND, and the PR's base sha equals live main. My verdict script refuses behind without ALLOW_BEHIND, which needs the Architect's word.
Note: the 34 mutants are the standing set; none named for backup guards in what I read. Not blocking.
Before activation, standing: real capture, key custody, destination and restore receiver undone; BackfillNow starvation, todo limits above 8 MiB and the one-way schema 2 rollback copy stay open.

## 03:27:16Z: PR 3 verdict
Architect 03:26Z (ans_a7722672b09a1b57): write it at 60380dfb, 1 behind with zero file difference is fine. Written with ALLOW_BEHIND=1 on that word. APPROVE, verdict sha 3b16ee72ee36e85143909ee6360ab214f73db67e2ec00d52df7604676e7718c7.
