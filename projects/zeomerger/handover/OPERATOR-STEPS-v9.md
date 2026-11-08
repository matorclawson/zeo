# zeomerger release and install: the operator's sequence, steps revision 9 (packet v8)

Written by zeo-ledger on 2026-10-24 UTC, from the clock at write. Status: READY for the operator's sitting (the council passed packet v8 as ADEQUATE; zeocore confirmed that no zeocore code reads the merger's status). What is still FILL-IN: the merge of zeomerger PR 19 and the signed release hashes, both only after the sitting begins.

This replaces OPERATOR-STEPS-v8.md in the v7 directory, which stays there unchanged; the scripts of packet v7 are replaced by the v8 scripts in THIS directory. The config and the plist are the same bytes as in v7. The council reviewed packet v7 and found it ADEQUATE WITH CONDITIONS (five P2s, closed here); it has not yet reviewed v8.

## Why one packet, and what it changes

The merger running now is built from `b7b50d58` (14 October). It cannot merge a PR that changes `.github/workflows/`, it publishes no readable status, and zeocore PR 181 sat blocked behind the update rule. The fix is ONE zeomerger PR, number 19, which holds three approved changes merged in order and which the council approved at head `75b9349bfcab469b0afdbb2d9dc6d8fee528924b` after its own full `make verify` (exit 0). It supersedes PRs 16, 17 and 18. Its three changes: the merger accepts `blocked` only when the update restriction is the one reason left; refusals are readable fixed codes, with a workflows allowlist that is off by default; `keycheck --workflows` reads each installation's accepted permissions and fails unless every one is confirmed.

Three files change on the Mac mini, **in this order, and the order matters**:

1. **The launchd plist**: `-config` becomes `--config`. The new binary refuses a single-dash flag, so the plist goes first (the old binary accepts both). One real merger pass under the OLD binary proves it.
2. **The binary**: replaced by the signed release, plus the public status directory `/private/var/db/zeo-merger/observation` (owned by the merger's user). One real pass proves it.
3. **The config**: adds the observation path and `"workflows": true` for the 44 repositories the merger already merges, the two ducktyper-ai names and rodriveracom/dt-x-capture (47 in all), which is the operator's decision of 2026-10-23. The OLD binary refuses a config with these keys, so the config goes last. One real pass must publish a status file written during that step.

Each step undoes itself if its pass does not exit 0. Earlier steps stay (each works with what came before). If anything fails, the result line says which step and what stayed installed, and an UNDO LINE is printed.

**Every pass is a REAL production merger pass with the live key. It can merge approved PRs, and no undo can un-merge anything.** A reload of the job waits until no pass is running, and the job is disabled while it is out so that no new pass starts; the time between the idle check and the unload is a few instants, not zero.

## The steps (every paste is ONE line that zeo-ledger generates with `zeomerger-line-v8.sh`)

0. **Preflight** (root, changes nothing): the `preflight` line. Result: `RESULT ZEOMERGER-INSTALL-V8 PREFLIGHT-OK ...` or `REFUSED reason=...`. Do it first, so a blocked release is found before the release step.
1. **GitHub App permission, a plain check for each of the four installations** (browser, your eyes verify the wording). First, once: github.com, avatar, Settings, Developer settings, GitHub Apps, mator-merger, Edit; "Permissions & events", "Repository permissions", "Workflows": "Read and write"; "Save changes". Then, for EACH of the four, as owner, open the installation's page, open mator-merger, and read the permissions list:
   - rodriveracom: https://github.com/settings/installations (if that account is an organization, https://github.com/organizations/rodriveracom/settings/installations)
   - zeroemployeeorg: https://github.com/organizations/zeroemployeeorg/settings/installations
   - profrodai: https://github.com/organizations/profrodai/settings/installations
   - ducktyper-ai: https://github.com/organizations/ducktyper-ai/settings/installations

   Each page must read **"Read and write access to code and workflows"**. If a "Review request" is waiting, accept the new permissions first. **Report to me one line per installation: the account, and yes or no.** If the wording differs from the quoted line, send me the exact text you see. Until an installation is accepted, that account's workflow PRs stay held by design, and step 6 will say so.
2. **Merge zeomerger PR 19** with a MERGE COMMIT, not squash and not rebase, at the START of the sitting (the merger refuses its own repository, so this is by hand): https://github.com/rodriveracom/zeomerger/pull/19 . Merge nothing else into zeomerger main before the release: the release step refuses unless main's HEAD is exactly that merge commit.
3. **Release** (the `run` line with `19:75b9349bfcab469b0afdbb2d9dc6d8fee528924b`; as yourself, NOT root, on the Mac mini, login keychain unlocked): the script proves by git that main's HEAD is a merge commit of two parents whose SECOND parent is that exact head, before the keychain is touched, and refuses otherwise. Then it builds twice (byte identical), signs, and prints `RESULT ZEOMERGER-RELEASE-RUN OK dir=... commit=... binary-sha256=... release-json-sha256=...`. **Send me that line.** I compare `commit=` with the PR 19 merge commit, which I read from GitHub, before I generate the check and install lines; if it differs I generate nothing.
4. **Check, then install** (root): the `check` line first (verifies the bundle and says what would change, changes nothing), then the `install` line, both made from step 3's values. The final line of a good run: `RESULT ZEOMERGER-INSTALL-V8 OK installed=plist binary config ...` and a pinned UNDO LINE to keep. Other final lines:
   - `FAILED step=... restored=yes installed=...` followed by an `UNDO LINE`: that step is back as it was, and the UNDO LINE is your NEXT paste (a re-run is refused in a mixed state). After it, run `check`, then `install`, again. Send me both lines first.
   - `FAILED step=none ...`: nothing was in flight; send me the line.
   - `FAILED-RESTORE`: run the pinned undo line it prints.
   - `UNDO-FAILED`: the undo had begun; run the preflight line and send me both outputs.
   - `REFUSED reason=...`: nothing was touched.
5. **Readback of the status** (the `explain` line, pinned to the installed binary): the merger's last decision per PR, each refusal as a fixed code. The proof that matters: zeocore #182 (workflow files) is merged, or its code says exactly why not.
6. **Readback of the workflows grant, the check the council calls G4** (the `workflows` line): one line per installation, `granted=true`, or `granted=false reason=not-granted` (the read succeeded and the installation has not accepted the grant: go back to step 1 for that account), or `reason=read-refused http_status=...` or `reason=read-failed` (the read itself failed: the grant state is UNKNOWN, not refused). It reads the installation permissions with the App key and mints NO token. **It ends with `RESULT ZEOMERGER-KEYCHECK OK` only if every installation is confirmed granted, and with `RESULT ZEOMERGER-KEYCHECK FAILED exit=N` otherwise.** G4 passes only on OK; send me the whole output either way.

## Undo

The pinned UNDO LINE (printed by step 4, on a success and on every failure) restores the config, then the binary, then the plist (that order, on purpose), from a root-owned 0700 directory under `/Library/Application Support/zeomerger/undo-v8-<stamp>`, and runs one pass. If you lose it, send me the stamp (the directory name after `undo-v8-`) and the old binary's sha256, and I generate it again with the `undo` mode of the line script.

## What was tested, and what was not

Tested in a sandbox (`sandbox-test-v8.sh`, 16 install scenarios (S0 to S15), 7 release-pin cases against local git repositories (R1 to R7) and the line generator checks (L1 to L7), 56 ok lines and 0 failures; and eleven guard mutants, listed in MUTATION-RECORD.md: ten killed at once or on a re-anchored re-run, and one, the release's second-parent check, killed only after I had added a test, because it survived twice first): the order of the three steps; the failure and automatic undo of each step, each with an UNDO LINE; undo mode; undo failing part way saying UNDO-FAILED; a mixed state refused; a tampered binary refused; an unexpected live config refused; check mode changing nothing; installing twice; the signing check failing; a pass running when the plist must reload (no unload while it runs, disable before unload, enable before load, never left disabled); a pass that never goes idle (the reload refuses, nothing unloaded); a stale status file refused; a failure with no step in flight printing a result; and, against local git repositories, the release refusing a commit on top of the merge, a merge of something else, a squash, a fast-forward and two arguments, and accepting the merge commit of the reviewed head. The generated lines were checked for forbidden characters (`||`, `#`, `!`, double spaces, non-ASCII).

NOT proven by the sandbox, and first exercised at the sitting: `launchctl` itself (the disable, the idle wait and timers, the real bootout and bootstrap), `codesign` and the signing requirement, `sudo`, real ownership and modes, the quoting of the generated lines on the real shell, the real `make release`, and the undo after a partial failure on the real machine.

Also open, and not in this packet: that every reader of the merger's status, including the zeocore port, accepts the new codes (zeocore's call, to be confirmed before the install); and the successor PR for PR 16's two P2s, which I write after the install.
