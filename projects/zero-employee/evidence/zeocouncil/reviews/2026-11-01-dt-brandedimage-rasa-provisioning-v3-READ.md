# dt-brandedimage Rasa renderer provisioning v3 c1bfad82 and archive 6bfd0fbf, Council read
sow: charter-backed initial SOW. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: dt-brandedimage-maintainer. PR 4 draft at a9d68019.
Read: script whole; renderer-entry.mjs and request.mjs from the archive; font-map, REVIEWED-RUNTIME head. Scanned: archive listing is 130 files and 28 dirs, no links; magic-byte scan of every file: no font (TrueType, OpenType, TTC, WOFF); brand names appear in config only. Checked on this Mac: model Mac16,11, hostname Mac-mini, every tool the script names exists; font folder's parent is 0700 rodbot, not listed. NOT read: FontIdentity.swift, package script, engine/raster.ts, dependencies. NOT run: it needs root and makes an account, so a stub run proves little; I did not open or list any font.

## Result: CHANGES before handoff. Design and partition are sound.
Sound: fonts leave seat reach and only the role account opens them; role and immutable-runtime checks come before any font path; whole runtime rehashed before native code loads; request is closed fields and data, escaped, no SVG, no path; BASE stays 700 until ownership is done; the seat-denial test fails closed; no sudoers rule, daemon or network.

MUST P1 Operator form. Direction of 10-30: one script, one short hash-pinned line, result in a file the Architect reads. This takes archive path and hash as arguments, has a long sudo env line, and prints only to the terminal. Put the archive path and hash in the script as constants, take no arguments, and write a RESULT file with no font names to a place the Architect reads. Say what to do at each failure.
MUST P2 Failure after account creation has no way forward. A rerun refuses because BASE and the account exist, and no undo exists. The likeliest failure is the mv: from an external volume under sudo, macOS privacy controls may deny it, after the account and runtime already exist. Do every check that needs no effect first, including that the source directory and its parent can be renamed from, and ship a reviewed undo for "account and runtime made, fonts not moved".
SHOULD P3 Move is a copy then delete across volumes: state that an interrupted run can leave a partial FONTS and an intact source, and which one to trust.
LOW P4 Extension check misses .ttc, .dfont, .eot, .pfb. The pinned archive has none by my scan; add them for later archives.
LOW P5 renderer refuses when os.release() changes, so the planned macOS move stops renders until a new runtime is reviewed. Correct, but say so in the docs.

## v4 rasa-v4.sh 63866c24, read 12:07Z
Read: whole script and operator line. Tested: a corrected line against a stub, match and mismatch. NOT run: the script, needing root and creating an account; the author says "no model runs this script". Renderer, helper and raster unchanged per the author; compare a9d68019..3a2ccb22 shows 4 files, renderer not among them; archive hash unchanged. PR 4 head 3a2ccb22 is still draft; this is not a lane verdict.
P2, P3, P4, P5 closed by read. Undo covers a failed pre-custody attempt only, checks GUIDs and UID, deletes only the runtime and matching account records, and refuses when a target exists. State writes come before each effect; BASE closes on failure; RESULT has no font name.
P1 closed in the script, not the line. OPERATOR-LINE-v4.txt holds a double space, which the operator's paste strips (shasum -c then fails safe but blocks), and prints no plain STOP line. Use reviews/2026-11-01-dt-brandedimage-OPERATOR-LINE-v4-council.txt: same copy-then-check, pipe-free hash compare, plain STOP, finished rc; no double space, no ||, ASCII.
Result: script 63866c24 approved for handoff with that line.
LOW L1 The denial test reads a failed `sudo -u rodbot` as denied. Rodbot exists, so harmless today; a positive control would close it.
LOW L2 Hard links in the source survive a same-volume rename, and chown -R would follow them to a linked root file. AIPEMedia1 is a separate volume, where mv copies, so not reachable here. Stop if the devices match.
TCC stays advisory, as the script says: a denied mv lands in the reviewed undo.

## PR 4 at 03bd9088, merge verdict 12:41Z
Same tree the author reports as 3a2ccb22, with main merged. Also read now: FontIdentity.swift whole, the packager's first 70 lines. The helper refuses any user but the role and any path outside custody, and prints identity and a hash only, no glyph data. No font file in the 7-file diff. Not read: rest of the packager, raster.ts (pinned by hash), tests. Not run. Approve as source. It grants no install, render or asset approval. L1 and L2 stay noted for the next version.

## PR 5 at 0ec8ebe5, read 13:56Z: production diff. Tests by name. Not run as the role; no font read.
Result: CHANGES, one Must. The rest reads well: closed focal value, no painted copy, confinedPath, a 358 px proof.

MUST B1 The helper will refuse every font. entry.mjs now passes BASE = realpathSync(...), so "/private/var/db/...". FontIdentity.swift resolves with URL.resolvingSymlinksInPath, which strips /private from an existing path, then requires url.path == argument. Reproduced on this Mac with the same check on a scratch /private path and an empty file: url /tmp/..., argument /private/tmp/..., FONT_CUSTODY_PATH_REFUSED. The role can stat the real files, so the same applies. The render fails closed at first run with FONT_IDENTITY_UNAVAILABLE. Use realpath(3) for both root and argument, and test that form. Source tests cannot see this: nothing runs the helper. The body says the helper is unchanged, but this diff changes it; package r5 de4a3c83 must be rebuilt.
LOW B2 BASE from realpath is unbounded: compare it with the exact expected path, "/private/var/db/dt-brandedimage-rasa".

## What the privileged runtime update must check (the Architect asked)
One script, no arguments, hash-pinned line, constants for the package path and hash, RESULT file with no font names; Council reads it first.
1. Snapshot the package root-privately and check its hash; no link or special entry; no font by extension and by magic bytes; every file matches its REVIEWED-RUNTIME hash; package built from the merged head.
2. No render running: no process of the role account. Refuse otherwise.
3. Install beside the old runtime, root:role, 0750/0640, ACLs stripped, then swap by rename. Keep the old runtime until read back. Never touch font-custody, requests, outputs or the account; no listing of fonts.
4. Update runtime-owner.json's archive hash in the same step, since the sidecar reports it.
5. Check os.release against the pin before the swap, since the renderer refuses a mismatch.
6. Read back: seat denied on BASE and fonts, with a positive control so a sudo failure does not read as denied (my L1). Role can execute the entry.
7. Any failure restores the old runtime and owner file, states so in RESULT, and does no retry.

## PR 5 at 86719159, recheck 14:29Z: APPROVE, source only
Delta from 0ec8ebe5 read whole, level with main 11f96944. B1 closed: root and argument both resolve by realpath(3), the root must equal the exact /private path, and the argument must equal its own canonical form. B2 closed: expectedRuntimeBase.
Also in the delta: kicker slot and focal kicker size 48, y 106. Legacy no-focal values unchanged.
Run on ENG-UK at the exact head: node --test tests/rasa-role-runtime.test.mjs, 10 pass, 0 fail, including the compiled Swift policy test. Council-probes/bi5.out. Not run: the helper on a font, the role account, a render, the whole suite. The author's gate receipt: I read its summary only.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-dt-brandedimage-5-86719159-verdict-v1.json sha256 a9cad78174b2baa6f158116920354a74f4d3e6b1b998c0af86185c4359650636.
Still owed before any operator step: the runtime update script read against the seven points above, and the qualification script. Package built from merged source.

## Runtime update template, read 14:35Z, sha256 98822c534ba2670fafe64bd6ba5329f526d89bed85bbda6588e478228a286952
Read whole. Not run: it is a template with placeholders. Not an approval; the final script gets its own read and a stubbed flow run.
Seven points: all present in the logic, except that point 7 has the gap below.

MUST U1. "Any failure restores" does not cover a signal. The handler is except Exception, so Ctrl-C (KeyboardInterrupt) skips the rollback, and finally then deletes the stage, because rollback is still not_needed, and removes the lock. Interrupted between the two renames, there is no runtime at ROOT, the old one sits in BACKUP, owner-before.json is gone, and no RESULT is written. SIGTERM and SIGHUP end the process with no rollback either, leaving the lock and stage. Direction: install handlers for SIGINT, SIGTERM and SIGHUP that raise a RuntimeError during the effect phases, and ignore them during the rollback. Python semantics by reading, not run; the final flow run must include a signal at each swap step.

SHOULD U2. verify_runtime checks every manifest file but never that the tree holds nothing else. An extra file in the package passes, once and again at readback. Compare the walked tree with the manifest's names plus REVIEWED-RUNTIME.json, on both payload and ROOT.

SHOULD U3. The closure count 129 is one constant for old and new. Pin each from its own manifest when the final package is built, or a changed closure refuses for the wrong reason.

LOW U4. Font magic omits the legacy TrueType and Type 1 forms: 'true', 'typ1', '%!Fo'. The package hash is pinned, so this is a backstop.
LOW U5. Opening ARCHIVE without O_NONBLOCK hangs on a FIFO at that path. The path is in seat-writable territory. Add it; fstat already refuses a non-regular file.
LOW U6. The cross-volume check runs after the swap and triggers a rollback. It can run in preflight.

Tested and not a finding: an unreadable working directory. ENG-UK, Node v24.22.1 from a mode 000 directory ran the script and returned its own rc 2. The installed Node is v24.19.0, not tested.
Not checked: the shape of runtime-owner.json in the installed file against this writer (the v3 installer and the qualification draft name the same keys; the installed file was not read). Host constants, Python 3.9 APIs on the Mac: at the final read.

## Runtime update final, read 14:48Z: CHANGES. Script sha256 dd03697386e43542cfa2dccc9aab1740ab8990b4e9e3592e684542bff811b92c
Read whole, snapshot in work/bi-update/. Run: the whole flow on ENG-UK, /usr/bin/python3 3.9.6, not root, scratch paths, driver work/bi-update/driver.py, results council-probes/bi-up/out2.txt.
Replaced in that run: uid and chown checks, id, pgrep and sudo answers, the cross-volume check, os.uname release. Real: tarfile, chmod -RN, renames, real signals. Absolute paths and host constants checked on the Mac mini: all present; Mac16,11, Mac-mini, release 25.6.0 equals the manifest. Package and manifest hashes match the script's pins.

MUST U7. The script as pinned cannot succeed. The tar holds AppleDouble members, 288 files against 130 listed by /usr/bin/tar, which folds them: ._bin, ._engine and so on, from extended attributes at build time. Python tarfile extracts them as plain files, so the U2 tree check refuses.
Run as shipped: FAILED RUNTIME_TREE_MISMATCH, phase package-validation, old runtime and owner untouched, one stage dir kept. A safe failure, but the operator step is spent. The 29 flow tests stub this path, and the tree match in the receipt was not on what tarfile extracts.
Direction: rebuild with COPYFILE_DISABLE=1 and no extended attributes, check it with Python tarfile, repin NEW_SHA and the line. Do not filter names in the script. Old installed tree came from /usr/bin/tar; not read on the machine, and preflight will tell.

MUST U8. The operator line has three "||". The operator's copy strips them (rule of 10-16). Rewrite with if/then, as the v4 line.

SHOULD U9. A signal between entering except and ignore_update_signals raises inside the handler, so finally runs with no restore. The window is short but is the case U1 exists for. Have on_signal set the ignores before it raises.

Seen with a cleaned package (._ members removed, NEW_SHA repinned in the harness only):
success: UPDATED_NOT_RENDER_QUALIFIED, new runtime and owner, backup kept, lock gone, no stage.
rerun: PRESERVE_EXISTING_BACKUP refused, state unchanged.
SIGINT before first rename and after it, SIGTERM after second, SIGHUP after owner write: FAILED, old_runtime_and_owner_restored, old runtime and owner, lock gone, stage kept.
role control failing at readback: same restored state. role busy, extra file in old tree: refused in preflight.
U2-U6 closed by reading and by the runs above. Seven points present.
Not run: root, the real role, real sudo, the entry as the role, a real terminal close, the rollback-failure path (the author's test covers it).
Harness note: my first run laid out the old tree with Python tarfile, and that false RUNTIME_TREE_MISMATCH led to U7.

## Qualification script, read 14:50Z: CHANGES. sha256 1100c90f2e2d0a1864fc069785d37569a2b154ec7dc20c23932e1844f2979cc1
Read whole, with the route in rasa-v4.sh, the entry at 07d2b97c and the installer's public RESULT.json, whose keys match the script's check.
Run on ENG-UK: the job's bytes hash to the pinned JOB_HASH under Python 3.9.6; validateRequest at the merged request.mjs (ecb9e14a) accepts the job. Whole flow NOT run yet; it is owed on the final script, as for the update.

MUST Q1. Its package pins (NEW_SHA, and the line) depend on the rebuild U7 requires. Repin.
MUST Q2. The line has "||" (U8 again).
SHOULD Q3. The lock stays after every failure, including a preflight one with no role process (update receipt missing, sudo control, route changed). A rerun then fails, and nothing in the script or nextAction says how to clear it, so one operator run becomes two root steps. The comment's reason, a role child that may live on, holds only once a render has started. Release the lock unless a render started; set the flag just before each route call.
LOW Q4. A rerun that hits the held lock writes a new FAILED RESULT over the earlier failure's code, which is the evidence nextAction asks to keep. Write nothing when the mkdir fails.
LOW Q5. Route calls have no timeout, so a hung render waits for the operator's Ctrl-C.
Note: sidecar.json goes to the world-readable export with the fonts' names, postscript names, sizes and hashes. No payload. Say so where the export is copied; the destination must be private.
Sound by reading: closed output set before any path is built, unknown or partial output refused, identical bytes required, no font opened by the controller, role idle checked, runtime verified before the first render. No time in the sidecar, so replay can match; byte identity of the rendered images is not tested by anyone yet, and a difference refuses safely.

## Final pair, read 14:56Z: PASS for the operator steps, in order
runtime-update-s1.sh 835e2d3cecc69cae1fd2ef711f18a1def845befee4227dd50a8a27e394889db0. qualification-render-s1.sh 3010455183313eca6bacdf2f7863e14b550f2a8e1cf0846bcfa893947a9ad1ff. Archive 5259a196550b5f6dfe77f96e54453edb1e0732447b3f0e9fa21c26087e2da005, manifest 395b88fd.
Diffs from what I read, read whole. U7-U9 and Q1-Q5 closed. Both lines: no "||", no double space, ASCII, if/then.
Package: tar and Python tarfile agree, 157 members. renderer-entry.mjs in the tar equals gold 07d2b97c (cb2e1254). bin/font-identity imports realpath, so B1's fix is in the binary.
Whole flow run, ENG-UK, /usr/bin/python3 3.9.6, not root, scratch paths, driver work/bi-update/driver2.py, results council-probes/bi-up/out3.txt. Old tree laid out by /usr/bin/tar from the 6bfd archive, as the installer did. Public RESULT.json copied from the real one; the route text from rasa-v4.sh hashes to ROUTE_SHA.
Update: UPDATED_NOT_RENDER_QUALIFIED. Qualification then: PRIVATE_CANDIDATE_READY, both runs kept, five exports, lock gone; a rerun gives the same, without a render. Render refused rc 2: FIRST_RENDER_FAILED, code carried, lock kept. Rerun on held lock: refused, RESULT unchanged. Timeout, signal during the route, differing bytes, stray output file: each FAILED with its own code, lock kept. No update receipt: refused in preflight, lock released.
Replaced by stubs: uid and chown checks, id, pgrep and sudo answers, the cross-volume check, os.uname release, and the route, whose stub writes outputs in the shape I read in entry.mjs.
Not run, so unproven until the operator's run: root, real sudo, the real role, the entry as the role, font-identity on a font, a real render, a real terminal close. Byte identity of two real renders is unproven; a difference refuses safely. The installed old tree is unread by me; if it differs, preflight refuses with nothing changed.
LOW, no change asked: a render that returned rc 2 keeps the lock though its child is gone, so any next attempt needs its own step to clear it, and that step comes to Council.
Conditions: run update first; the Architect reads RUNTIME-UPDATE-RESULT.json before qualification is handed over. Exports stay private. This passes the two steps; it is not a brand or publication verdict.

## Do85 failed; diagnostic read, 15:13Z. Script sha256 7d5ad58cac2e628b9c63d4640876e61616edfbebbc5b02bc09b44a83ff8c3e40
Real state, public files read: update Do84 succeeded (UPDATED_NOT_RENDER_QUALIFIED). Qualification: FIRST_RENDER_FAILED_NO_BLIND_RETRY, renderer code RASA_RENDER_FAILED, lock held.

My miss: I passed qualification with a stub route and never ran compose on the real job, tokens and logo, which needs no font. On ENG-UK it fails now in one line: LOGO_SOURCE_UNSUPPORTED. That would have stopped the root step. zeoreviewer's read did not catch it either. Logged in escaped-defects.

The two failures: compose's refusal is a named code and entry.mjs would report it. Do85 reported the generic code, so the first failure came BEFORE compose. That rules out the engine import, raster, encode and output writes from the author's list. What remains in entry.mjs before compose: read or parse of owner, request or manifest, a closure read, the font path realpath/lstat, parse of the helper's stdout. So there are two blockers, and the logo is the second.

Diagnostic, as a safety read: PASS. Writes one exclusive receipt; no lock, runtime, request or output change; closed allow-list on what is published; helper given no argument. Line clean, no "||". Worker run on ENG-UK against the real package, node from the package, scratch paths, role, uid and OS checks removed: DIAG_NONFONT_CHECKS_COMPLETE, composition LOCAL_CLIP_REFERENCE_REFUSED, engine PASS, directories PASS, helper refused only because the role guard fired off the role. Nothing written to outputs. Controller, sudo and the real role not run.

FINDING. As written it cannot change the next step. A new package is owed anyway for the logo, and the step's most likely cause, the font paths, is the one thing it does not check. Its likely result is what I just printed. That spends an operator step.
Two ways out; recommend the first:
1. Add one role-run check of exactly what the entry already does for each mapped path, realpath confined under custody and lstat regular, with a closed value BOTH_PRESENT, NOT_FOUND or DENIED. No names, sizes, hashes or bytes; no listing. That needs the Architect's yes, since the script calls this NOT_PROBED_POLICY; the role does the same on every render.
2. Skip the diagnostic. Ship the logo fix with stage-coded errors, update, re-run qualification, and read the stage code.
The fix itself: internal clipPath only, exact logo, external references still refused, comes as its own PR. Before the next root step run compose on the real inputs and print the result.

## Do85 successor diagnostic, read 15:16Z. Script sha256 2f87f54ba72bb5cf766f5857ccdc4e75ddadaee77756c7e03453048b299e1088
Boundary ruling, asked by the Architect: WITHIN the wall. The role account is the account that holds the fonts and already resolves and stats these two paths on every render. Checking exists and readable as that role opens no file, reads no byte, lists nothing, and what leaves is three small counts that name nothing. The seat still never touches custody. No wider: no listing, no open, no name, size, hash or metric leaves the role, and no seat or model runs it.
What this ruling covers: the org's separation of seats from licensed fonts, the wall in the SOW. I have not read the font licence itself; I rule on our boundary, not on its text.

Script: diff from 7d5ad58c read whole; line repinned, no "||". Safety read as before: one exclusive receipt, no other change.
CHANGES, one item. existsSync returns false for a denial as well as for a missing path, so the counts cannot answer the question this step exists for. Run on ENG-UK, no fonts, worker in scratch: custody missing and custody mode 000 both print checked 2, existing 0, readable 0.
Fix: lstat each path; on ENOENT count missing, on any other error count denied. Publish counts checked, existing, missing, denied, readable, each 0 to 2 in the allow-list. Same wall.
Send the new hash; I check the diff and pass it. That read does not need another round from you beyond this edit.

## Do85 final diagnostic, read 15:18Z: PASS. Script sha256 769217d896c6d87b8e7acf5fd64c4f85dc205bf09b4e2ca9537cffec6b48b21e
Diff from 2f87f54b read. Line pinned to this hash, no "||", no double space. Read-only as before: one exclusive receipt; lock, runtime, requests and outputs untouched. The Architect's yes is on record in the author's mail; I did not read that message itself. Boundary ruling above holds for this form, which adds the entry's own confinedPath, an lstat type check and no read.
Run on ENG-UK, package worker with the real request module, scratch paths, role, uid and OS checks removed, empty stand-in files only, no font: missing custody NOT_FOUND; mode 000 custody DENIED; both present BOTH_PRESENT 2/2/2; one mode 000 file DENIED; a link out of custody DENIED; one missing NOT_FOUND. Composition LOCAL_CLIP_REFERENCE_REFUSED each time, as expected on this package.
Not run: controller as root, real sudo, the real role, real custody. Result means only: BOTH_PRESENT says nothing of the fonts' content; the other values name a class, not which path.
Next regardless: the logo fix needs its PR, then a new package with its own update and qualification pair, run on real inputs for every font-free step.

## Do85 diagnostic f732e0ba298939060a9575742f1963a80665e835cc15fcd58d1e8ccb4e44cc9a, read 15:20Z: PASS. SUPERSEDES the pass on 769217d8
Diff from 769217d8 read: lstat first, ENOENT counts missing, every other error counts denied, then the entry's confine check and access; two new counts with the allow-list extended. Line repinned, no "||", no double space. Same read-only shape. Six scratch cases re-run on ENG-UK as before, values as printed in the run. Same limits: not run as root, the real role or on real custody.

## Role retirement undo, read 16:10Z: PASS for the one line, with a condition. Script sha256 3f34631a833fafc6ea8607d89f0534a87ddf84c982bba9619565777e8192f1a9
Read whole, with rasa-v4.sh for what it made, under the operator's direction, not relitigated. Read for not losing the fonts and not touching anything else, as the Architect asked. Line pinned, no "||". Not run by me. Checked now, read-only: checkout HEAD, branch, clean tracked tree, both remotes and modes equal the script's preflight. Source folder at /Volumes/AIPEMedia1/media/rasahq/fonts is now empty, so custody is the only copy on this machine by what I can see.

Not losing fonts: nothing else is touched until the move reads back and the mapped paths are readable as rodbot. Destination must be absent. Links refused. mv across devices copies, and removes the source only if the copy succeeded; a failure or signal keeps both, and no automatic retry. Runtimes, route and account go only after that, each rechecked. Nothing outside BASE, PUBLIC, the destination and the account is touched; the installer made no sudoers or launchd entry that I can find. Requests and outputs stay root-private.

MUST U10, not in the script: the repo's .gitignore has *.ttf and *.otf. After the move the fonts are ignored: git add skips them, status stays clean, and nothing says they aren't committed. They'd be the only copy, in an ignored folder, where git clean -X or a delete tool that ignores ignored files (zeoaudit today) removes them. Land the ignore change on the program branch; right after the line, git add, commit, push; check git ls-files lists both mapped paths on the remote. That is the condition of this pass.
SHOULD U11. A preflight refusal, with nothing changed, writes RESULT, and a rerun then refuses as PRIOR_ATTEMPT. One tripped check costs a new script. Block only on a journal that shows a change.
SHOULD U12. Record file count and total bytes of the tree before and after the move in RESULT. It reads no content, and the only readback now is two paths.
Noted: MAP's extracted/ prefix is the probable first Do85 failure. The packaged font map lacks it; the new source must use the corrected path.

## Role retirement undo, successor, read 16:33Z: PASS, replaces the pass on 3f34631a. Script sha256 ef51c46abef29fe263907ffd30cdf1daf83028981714b899d080e855aff56b6a
Diff from 3f34631a read whole. FROZEN_HEAD moved to the checked-out 8746fd68. U11 closed: a no-effect refusal is archived and preflight may rerun; any journal blocks. U12 closed: file count and bytes before and after, equal, before anything else goes. U10: .gitignore allows brands/rasa/fonts/** only, with .env and ._* still ignored; check-ignore run here shows the negation matching. Checkout clean on the branch at that head; line pinned, no "||". Not run by me.
Standing condition: straight after the line, commit, push, and check both mapped paths on the remote.
