# Serve upgrade v6 at dfb88175, prepared 20:57:33Z
sow: ZEOCOUNCIL-SOW-002. AUTHOR: zeocouncil-maintainer, session a37e1942. This packet needs another reader; I do not pass my own work.
Why: installed serve is da4b94602999 with the 27 Oct config, so PR 66's repositories are refused as unlisted, and the zeonewsroom reconcile error repeats. Merge dfb88175, tree c34afd3a, equal to gated head 8a074653's tree.
Files in /Users/Shared/zeo-operator-zeocouncil/serve-upgrade-v6/, 0444:
- serve-upgrade-v6a-build.sh 716aefa5ff16bad0e2dcc98572d7bf6e7b0e56bf65ffdae0600429f21902c9e2 (rodbot)
- serve-upgrade-v6b-install.sh 199b31daaaefb8cf338bd50ed2c7e2c249c5578c65bf538b7cf267b935af4b93 (rodadmin through sudo)
- OPERATOR-LINE-A-rodbot.txt, OPERATOR-LINE-B-rodadmin.txt
Base: serve-upgrade-v5a 93ecd210 and v5b 6d35ad25 in /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/serve-upgrade-lastpacket/.
Diff against v5, all of it:
- Both: MERGE_SHA, MERGE_TREE, CFG_SHA 1cea91e9; wording; a result file in operator-steps/results through tee.
- Part A: the keychain is now locked right after the signed build, with a trap on exit and signals, and the state confirmed. v5 left it unlocked.
Still equal to the pins at the merge: lane 0515d5fb, migration script 4f6e33c2, plist 8cb12e22; installed binary 72debe2c, trust efdef157, old plist e4487bc5.
Tested:
- Part A's whole flow, unsigned, at nice 10 on the Mac mini with security stubbed and the codesign check off: rc 0 twice, version 20261030.193521-dfb881756a0d, binary 18576476 on all builds, presign equal, RELEASE.json commit and config correct, result file written.
- Every absolute path in both parts exists on this Mac; tools in part B's PATH found.
- Both lines on ENG-UK under zsh and bash with a stub sudo and a harmless script; a hash mismatch prints STOP.
Not tested:
- The real signature, the real password prompt under tee, part B as root, the migration on this version. The migration is unchanged from v5.
- Whether every repository in the new config has the App: a doctor pre-flight in part B refuses with nothing changed if not.
Unknown: my notes do not show whether v4 or v5 ever ran. v3 reached the doctor step on 27 Oct and undid itself. The installed files are still the old ones.
Other seats waiting: ducktyper (doorbells head 8caefcd6), profrod-resources 77 and 78, and the other new repositories in PR 66.
Sitting: line A in rodbot's Terminal with his login password, about 3 minutes; su - rodadmin, line B, exit. Done when /v1/health shows the new version, the reconcile errors are gone, and precheck passes for doorbells.

## v7 after zeoreviewer REQUEST_CHANGES, 21:17:08Z
zeoreviewer's read (ans_3a5aeaf3) found two real faults in v6; both were mine, and v6 is not to run.
- Part B: FILLED_SHA and V4_SHA hash values that change with every release, so v6 would have refused at the first check of the fill. Fixed: both are hashed with the NEW_VER and NEW_BIN_SHA lines put back to FILL. I reproduced the old full-file pins 4e86c663 and 24866e9f exactly from the template with the old release's values, so the new pins cover the same bytes. Block test: new values pass, other values pass, a tampered template stops on the template pin, and with that pin bypassed it stops on the new one.
- Part A: show-keychain-info reads settings, not lock state. rc 36 is what a locked keychain answered in the util-keychain pane on 30 Oct (Messenger's measured run), no more than that. v7 runs part A only in that pane, by plain refusal elsewhere, and treats any other answer as NOT CONFIRMED, exit 3.
- A third fault, found by me while fixing: under set -e the lock's rc capture would have exited at the first non-zero status. My earlier stub always returned 0, so it hid this. A stub that answers 36 now shows it working.
Also: result lines through say, not tee, so the password prompt has a plain terminal; PATH set in part A.
Files in /Users/Shared/zeo-operator-zeocouncil/serve-upgrade-v7/: part A b592fe5352468e384de1ce66991d9946d37975c5399817e0dfbb2c0fca87e146; part B 14c5d9a736e827d9c6924206adfdc08588137789a42aec8484883f505eef6eef.
Tested: part A's flow, unsigned, real make, stub keychain: normal rc 0; lock failing rc 3 with the plain line. Refuses in my pane and with no tmux. Every absolute path exists.
Not tested: the real signature, a signed build from this pane (Messenger's stage did one from a seat's session after an unlock in this pane), part B as root, the migration.

## v8 after zeoreviewer delta REQUEST_CHANGES on v7, 21:28:22Z
zeoreviewer (ans_69b2c1d8): fill pins confirmed fixed, reproduced independently. Two faults in part A, both mine:
- It still printed LOCKED from a settings query. Now it reports the lock command's rc and the query's rc, says this is the answer a locked keychain gave in this pane on 30 Oct, and says the state is not read directly.
- A failed lock only set a flag, then built on and printed OK and NEXT part B, returning 3 only at exit, while the operator acts on the printed OK. Now it stops at once: RESULT FAIL, do NOT run part B, rc 1, no second build.
Tested with a stub keychain and real make: normal rc 0 with OK; lock failing rc 1, no OK or NEXT, no second build; query answering 0 rc 1, the same. Part B unchanged except its name.
Files in /Users/Shared/zeo-operator-zeocouncil/serve-upgrade-v8/: part A 62c4fcf10285267ef2082fd1bd36c54f510b702662c04628fd10a838d0a560b7; part B 2bc1705c6fc46a7210b9bb982d85c6df1e301baf278e770ddb0ef7d1ba768598.
Untested as before: real signature, signed build from that pane, part B as root, the migration.

## 21:34:52Z: zeoreviewer closed its three named findings on v8 (ans_f1dd39c3)
Source findings only: not a sitting approval, the real signature, install or acceptance. Sent to the Architect for his read.

## v9 after his part A failed, 22:14:41Z
v8 stopped in his util-keychain pane at the first network step: fatal: transport 'https' not allowed, rc 1, nothing changed. Reproduced here exactly with GIT_ALLOW_PROTOCOL=ssh; I did not find where the pane gets that value, and ps cannot show it. My dry runs missed it because they ran in my pane's environment, not his.
v9 changes part A only:
- It re-execs under env -i, so the pane's settings cannot reach it; the only environment tested is the one that runs.
- PATH is set first.
- The git fetch is gone. The mirror holds the merge (checked), the pinned commit and tree prove the bytes, and a fetch there would also have needed the locked keychain, as credential.helper is osxkeychain.
Tested, real mirror, real git, real make, real Go, under bad inherited GIT_ALLOW_PROTOCOL, GOFLAGS and GOPROXY: rc 0, all steps, same binary 18576476. Stubbed: security, signing and the two pane guards.
Not tested: the real signature and password prompt under env -i, part B, the migration. Part B changes only its name.
Files: /Users/Shared/zeo-operator-zeocouncil/serve-upgrade-v9/, part A be21538d7fb1c793e52e5461b984f472d7adb9efacab362d570277f09252774d, part B 087a78fc57647f018af560bf54f2c6e3184ac85699a36c0800c095ab69bfaa22.
