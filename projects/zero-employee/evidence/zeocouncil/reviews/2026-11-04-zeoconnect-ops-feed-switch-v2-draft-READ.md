# zeoconnect-ops consumer_feed_switch_v2.sh 5132681f (DRAFT, four FILL constants): Council read
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-council-fs-v2-20261104 (Architect order, operator page by 18:00Z). Read at 02:49Z by zeocouncil-maintainer.
Method: I read the whole script (189 lines) from my snapshot work/fs2, and the README. Read-only on this Mac:
- the live job ac.zeo.zeoconnect.web-consumer has StartInterval 300, no RunAtLoad and no KeepAlive;
- the installed CLI's help lists --release-source {local,pomar}, --pomar-trust, --pomar-trust-sha256, --pomar-skew, --pomar-max-age (needs --pomar-skew) and --pomar-incomplete-alert-after, and has NO dry-run or verify mode.

**Result: CHANGES (F1 HIGH, F2 MEDIUM), plus two LOWs. The structure is otherwise sound.**

## F1 (HIGH): back() after a successful bootstrap does not boot the job out, so launchd keeps running the NEW definition
- back() copies the old file over the plist and calls `launchctl bootstrap`. On the failure paths after line 158 (lines 176, 181, 182) the new job is already loaded.
- A second bootstrap of a loaded label fails, and launchd keeps the definition it loaded (the new pomar flags) whatever the file now says.
- `launchctl print` then succeeds, and END claims "the previous job file was put back and the job is loaded". That is false: the next scheduled pass (300 s) runs the signed-feed config.
- Fix: in back(), take the state lock (wait for any running pass to end, bounded), then `launchctl bootout gui/$UIDN/$LABEL` if loaded, then put the file back, then bootstrap.
- Verify from launchd, not from the file: `launchctl print` ProgramArguments must show the OLD --feed and no --release-source. Otherwise print "THE JOB RUNS AN UNKNOWN DEFINITION: tell the Architect".

## F2 (MEDIUM, your risks (a) and (b)): the success proof can pass before the pass has decided
- Log growth proves only that the process started and wrote a line. The status is then read 3 s later.
- A pass that will open a hold (wrong trust, bad signature, stale entry) may not have written it yet. The line then prints OK and writes the ledger line, and the hold appears afterwards.
- Fix:
  - after the log grows, wait for the pass to END. Either the consumer's state lock can be taken again (reuse the holder, non-blocking retries) or `launchctl print` shows no running pid. Use a bound measured from a real pass (state the number).
  - Only then read the status. If the pass did not end in the bound: RESULT UNKNOWN (not OK, and no back(), since a pass is in flight).
  - Require the outcome to be from THIS pass: a timestamp newer than STAMP, or the entry name NEWEST in the status or log line.
- About the hold (a): a wrong-trust pass opening a hold that only a reviewed clear line can close is acceptable. Have that clear line reviewed and ready at the sitting, named in the operator page, so the operator is not left with an open hold.

## LOW
- F3: KEYID is checked with grep -F (a substring, which a comment could satisfy). Parse the trust JSON (python json, as plistlib already is) and compare the key_id field exactly.
- F4: --pomar-skew and --pomar-max-age are not set, so the consumer defaults apply. State the adopted values (or the Architect's ruling that the defaults are adopted) in the header. The CLI says max-age needs skew.

## What holds
- It refuses while any constant reads FILL. Then:
  - Mac and rodbot; the CLI lists both flags.
  - The trust file is regular, not a link, at most 8192 bytes, and has the pinned sha.
  - The staging-folder check: a real directory, not a link, entries all `<6 digits>-<12 hex>`, the newest a real directory with regular files only, and not the live --feed folder (the 4 Nov morning failure).
  - The live job has exactly one --feed and no pomar flags; no hold is open.
- State lock: a flock holder (own child $!, killed only by its pid), the readiness file, refusal when busy, a hold re-check under the lock, and the lock released before kickstart.
- The new plist is built with plistlib, linted, staged and renamed, and read back from disk with all four values checked. The previous file is kept 0600.
- No RunAtLoad, so bootstrap starts no pass and `kickstart -k` is the first pass (it kills nothing).
- The builder job is untouched. The ledger line is written only on OK.

## consumer_feed_switch_v3 8985a4ba (02:53Z): F4 closed; F1, F2, F3 still open; new F5
Ask: msg-zeoconnect-ops-council-fs-v3-20261104. I diffed against my v2 snapshot.
- F4 closed per the Architect:
  - KEYID is pomar-feed-a-202611 and SKEW=300 is added to the job;
  - --pomar-max-age is absent, and the read-back refuses a file that carries it;
  - the FILL check now covers the three remaining constants.
- F1 (back() without bootout), F2 (proof before the pass ends) and F3 (key_id by substring) are unchanged in v3, which crossed with my CHANGES. They are still required.
- F5 (MEDIUM, new): PR 326's own body quotes the Architect (ans_0ec3a0eeffdc91b5): the persistent seen-state is "the replay and rollback fence that must be in the release before the switch". This line switches a 0.1.137 consumer that has no such fence, and checks only that the flags exist.
  - Add a gate: the installed consumer must contain the seen-state, for example its version is at or above the release that carries PR 326, or `<state>/feed-seen` support is shown by a pinned module hash. Otherwise refuse.
  - Or obtain the Architect's explicit ruling that the switch may precede the fence.

## consumer_feed_switch_v4 83d7ee94 and consumer_clear_trust_hold_v1 c7c7d771 (03:00Z)
Ask: msg-zeoconnect-ops-council-fs-v4-20261104. I diffed v3 to v4 (215 lines) from my snapshots and read the clear line whole (78 lines).
- F1 closed. back():
  - takes the state lock (240 s bound; else ROLLBACK NOT DONE / state UNKNOWN);
  - boots the job out, stages and renames the saved file, checks it with cmp, and bootstraps;
  - VERIFIES the loaded definition from `launchctl print`: the old feed shown AND no --release-source (the second check also covers a substring overlap between the folder names).
  - The success path likewise verifies the loaded definition (new feed and --release-source).
- F2 closed:
  - The stamp is taken before kickstart, and the holder is released after the stamp. The script waits until the log grew AND the lock is free on two successive probes 2 s apart, within 240 s.
  - The log must be newer than the stamp; otherwise UNKNOWN plus a rollback attempt. The status is read only after that, and the pass seconds are ledgered.
- F3 closed: a closed parse of zeoconnect.pomar-feed-trust/v1. Duplicate keys are refused, there are 1 to 8 keys with closed objects, the key_id follows the grammar with no `test-` prefix, the base64 is canonical and 32 bytes, ids are unique, and KEYID must be present.
- LOW L5:
  - Ending is inferred from the lock being free on two probes. If the consumer ever logs before it takes its lock, two probes can see it free before the pass locks. And each lockfree() probe itself takes the lock for an instant.
  - Add the deterministic signal: `launchctl print` shows no `pid =` (the job is not KeepAlive, so the pass process has exited).
- F5 (MEDIUM) still OPEN and not mentioned: the switch still runs on 0.1.137 without PR 326's seen-state, which the Architect said must be in the release before the switch. Gate on the fence, or cite the Architect's ruling.
- consumer_clear_trust_hold_v1: ADEQUATE.
  - It requires exactly one open hold (hold minus hold-cleared). Its reason must contain "feed trust"; that matches every TrustUnreadable reason in the consumer (pomar_source.py:414; source_factory.py:160-204), which I checked at main 5beb6146.
  - The job file must have NO --release-source and exactly one numeric --generation.
  - It runs the consumer's own `clear --hold --reference --generation`, then reads back the hold-cleared record (hold name plus a reference) and a status that is not held. One ledger line.
  - Scope note: a hold from any other cause in a pomar pass is not cleared by this line, which is correct.

## consumer_feed_switch_v5 748a2b3e and consumer_reinstall_v11 2ebf8c65 delta (03:07Z)
Ask: msg-zeoconnect-ops-council-fs-v5-20261104. I diffed v4 to v5 from my snapshot and read reinstall_v10_to_v11.diff whole.
- F5 closed. A step-0 gate requires:
  - exactly one site-packages and exactly one `zeoconnect-X.Y.Z.dist-info`, whose version equals PINVER;
  - feed_seen.py, pomar_source.py and source_factory.py present, not links, with their pinned sha256;
  - and the FILL check covers all four new constants.
  - Positive control on this Mac, read-only: the live venv has one site-packages (python3.14) and `zeoconnect-0.1.137.dist-info`. feed_seen.py is absent, so the gate refuses today, as intended.
  - The pins must come from the release of the FIXED PR 326. Its 9b4241ca head is CHANGES (three MEDIUMs), so the hashes are filled only after that head merges and its release is built.
- L5 (`launchctl print` shows no pid before the pass counts as ended) is still open as a LOW.
- v11 = v10 plus one check. The staging directory must equal the builder's feed entry `$D/feed/$FEEDENTRY` byte for byte (wheel, requirements.txt, release.json, no symlinks); otherwise it refuses.
  - `$D/feed` is the live --feed (read-only: the plist's --feed is ~/.local/share/zeoconnect-consumer/feed), so this is the right builder folder.
  - The FEEDENTRY fill is checked. ADEQUATE.

## consumer_feed_switch_v6 f5d57ca9 (03:08Z): ADEQUATE as a draft (FILL: TRUSTSHA, PINVER and three module hashes)
Ask: msg-zeoconnect-ops-council-fs-v6-20261104. I diffed v5 to v6 from my snapshot.
- L5 closed: the pass counts as ended only when `launchctl print` shows no `pid = N` line AND there are two lock-free probes after the log grew.
  - On this Mac, read-only, the idle job prints `state = not running` with no pid line, so the regex has the right shape. A running job prints `pid = N`.
- Fixed paths: FEEDDIR=$D/feed-signed and TRUSTFILE=$D/trust/pomar-feed-trust-v1.json. Both directories exist here, 0700 and rodbot-owned (created 03:02).
- Note, not a finding: both live under the shared UID 501, so any seat process can write them.
  - Integrity still rests on the Ed25519 signature, the pinned trust sha256 (checked by this line and by the consumer each pass) and PR 326's seen-state. A forged or replayed entry cannot deploy.
  - A 501 process can only cause a hold (DoS). That is the known shared-UID limit; the hold clear line exists.
- All earlier closures (F1 to F5, the clear line, v11) stand. After the PR 326 release (merge of b2d27c61) is built, fill PINVER and the hashes from it.
