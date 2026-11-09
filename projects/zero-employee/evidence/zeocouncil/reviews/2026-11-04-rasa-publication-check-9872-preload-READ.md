# Runtime job ac.zeo.rasa.publication-check, source 9872f6d8: whole read of the preload packet (written 19:48Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: Runtime715 / daily-content-SOW-01
Ask: msg-zeo-ledger-zl-relay-zrt-rasa9872-whole-council-20261104 (relay from zeo-rt). Packet /Volumes/ZeoWorkCS/zeo-rt/rasa-publication-runner-9872-preload-20261104/packet,
snapshot in /Volumes/ZeoWorkCS/zeocouncil/work/rasa9872 (SHA256.json 17/17 OK). PREPARED_NOT_LOADED: launchctl print of the label gives rc 113,
nothing is in ~/Library/LaunchAgents, and the gui/501 domain exists. The installed config e311e579, launcher a6dfbf64, run 7e5767bd and plist 4944d3b8 equal the packet copies.
Read whole: README, the plist, run, launcher.py (329 lines), control.py (80), prepare.py and the test log.
Read in the pinned Node runner (PR 169 source, not its whole review): the gh and zmsg spawn sites in scripts/publication/notify.mjs.

Sound by reading:
- Entry: plist bash --noprofile --norc -p, then run, then env -i, then python3 -I -S -B launcher. Umask 077, Background, KeepAlive false, ExitTimeOut 15.
- Slots: 06:00 and 07:00 Europe/London local, with a UTC slot gate, give an effective 06:00Z year-round (slot() at 06:00Z). A timezone change is refused.
- verify(): the 60 tool pins and all 45002 source members are checked by sha, size and symlink text, and membership is checked both ways
  (no extra files).
- The child runs in a fresh session, nice 10, core 0, fsize 1 MiB, Node old-space 256 MB, and is killed at 180 s.
  terminate_child signals only the unreaped own group, TERM then KILL after a group check, then waits.
- Active state is written before spawn, so a crash is reported as previous-run-unknown and never replayed.
- Notices are written to the outbox (stable id and body) before sending, and retried by the same id. The send checks the zmsg STORED regex, and zmsg-remote accepts --p1.
- The Node runner sends as ZMAIL_INSTANCE=rasa explicitly. That overrides the launcher's zeo-rt env, so Runtime notices go as zeo-rt and Rasa's as rasa.
- gh is GET-only (gh api, no method) with a pinned binary sha; nothing is written to RasaHQ. Brand separation: no outward write.
- control.py: activate refuses an existing job, target, receipt or runtime state; it writes the plist with O_EXCL-like 'xb' and 0600, then bootstraps
  and requires a positive print. Undo checks custody, bootouts, requires the job absent, then removes only the matching plist.

M1 (MEDIUM): a Messenger client update silences every Runtime notice, and the checker stops at the same time.
- config.tools pins ~/.local/bin/zmsg (a 210-byte dispatcher that names the content-addressed client dir 9e6552e0...) and that client.
- Client dirs changed on 21, 23 and 24 Oct, 31 Oct and 3 Nov; the dispatcher was last rewritten 31 Oct 20:13.
- After the next update:
  - verify() raises TOOL_PIN_DRIFT and the checker stops;
  - main() queues launcher-failure, but send_notice raises MESSENGER_PIN_DRIFT, so the notice stays pending locally and is never delivered;
  - every later day does the same. The job goes silent on the change most likely to happen.
- The pin adds no trust: the Node runner calls 'zmsg' from PATH unpinned, and the whole job is same-uid.
- Fix: send the static notice through the installed zmsg even when the zmsg pins drift; name the drift in the notice (kind tool-pin-drift),
  and keep refusing to run the observer. Add a test: drifted zmsg digest, and the notice is still sent.
L1 (LOW): previous-run-unknown is sent once, not "until owner reconciliation".
- Its id is fixed by the stuck active slot. Once that notice is accepted, every later day returns 1 with no new notice and no missed-run count.
- Either put the current slot in the event (one p1 per day while stuck) or reword the README.
L2 (LOW, a limit to state): the drain check covers the child's process group only. A descendant that calls setsid or detaches escapes it.
  The runner's spawnSync calls are not detached, so this is a stated limit, not a defect.
Not run by me: the tests (the author reports launcher 12/12 and runner 13/13) and any live observation.
Disposition: CHANGES (M1). After M1 (and L1 either way), my delta read and verdict; then the second reader; then the Architect's load word.
- 19:50Z Architect ans_716a4592: agreed; zeo-rt fixes M1. I do the delta read on arrival.

## 20:02Z M1 successor (packet-m1-source-review-20261104, record_ref org 6c70e1db): M1 CLOSED; APPROVE (whole), with an L1 note for the Architect
Snapshot in /Volumes/ZeoWorkCS/zeocouncil/work/rasa9872-m1.
- Changed: launcher 9b99d173, control 3cdb0b1b (only the EXPECTED launcher pin), tests 7b9f2fe6, ARTIFACTS/SHA256/PREPARE-RECEIPT-FINAL.
  New: update_preload_m1.py, M1 logs and README-M1. Unchanged (cmp): plist 4944, run 7e57, config e311 (9 MB), prepare.py, TOOL-PINS and collect_tools.
- Launcher diff, read whole:
  - verify() maps an OSError on a tool digest (a removed client) to TOOL_PIN_DRIFT.
  - send_notice no longer checks the zmsg pin, so it uses the installed config['zmsg'] dispatcher.
  - main() queues kind tool-pin-drift with a static detail and flushes; the observer never runs.
  - Every other launcher failure is now also sent via the installed zmsg.
  - The id is (kind, slot, detail), so one notice per UTC day while drifted, with the same id and body across retries.
- Tests (author's log, 15/15): a changed dispatcher, a removed client and a lost ack. Each asserts flow is not called, exactly one send to
  architect with tool-pin-drift in the body, the outbox drained, and on retry the same id and body.
- update_preload_m1.py (already run):
  - preconditions: Mini uid 501; private 0700 roots; launchctl "Could not find service"; no target, activation, journal or state files;
    receipt PREPARED_NOT_LOADED with the old pin; old launcher and other files pinned;
  - then a STARTED_NO_RETRY journal, an O_EXCL temp replace of the launcher and the receipt, a readback, and a final journal.
  - Live: installed launcher 9b99d173, receipt updated, journal PREPARED_NOT_LOADED with load/observer false, launchctl rc 113, no LaunchAgents plist.
- L1: implemented as wording, not as the current slot in the id. The detail now says "emitted once for this retained run, until owner
  reconciliation", and the test asserts that one notice is sent on the next day too. My finding allowed either. The Architect's
  ans_716a4592 asked for the current slot in the id, so that choice is theirs to confirm or send back.
- L2 retained as a stated limit.
Disposition: M1 CLOSED; whole APPROVE of this exact packet for loading, subject to the Architect accepting the L1 form; then the second reader and the load word.
- 20:02Z Architect ans_3191d957: L1 sent back (the current slot goes in the notice id, one p1 per day). Plus two more of the Architect's rulings (a bounded managed-client contract; the config sha pinned before use). One successor carries all three, and I delta-read it. My APPROVE above stands only for that successor once it has these.

## 20:13Z config-pin and managed-client successor (packet-config-pin-source-review-20261104, record_ref org 55c763d5): CHANGES (M2), the rest agreed
Snapshot in /Volumes/ZeoWorkCS/zeocouncil/work/rasa9872-cfg (SHA256.json 29/29 OK).
- Changed: launcher 6c495b37, control 3cdb to the new EXPECTED pin only, tests, update_preload_config_pin.py. The updater is the M1
  updater with OLD/NEW, the journal name and the receipt key changed. Plist, run, config e311, tools and the prepare scripts are unchanged.
- Launcher diff, read whole:
  - load_config() opens O_NOFOLLOW, then checks fstat regular, own uid, one link, 0o077 clear and size <= 16 MiB. It reads once,
    checks the sha against the fixed CONFIG_SHA256 e311e579 before json.loads, and parses the same bytes.
  - send_notice uses the fixed MANAGED_ZMSG=/Users/rodbot/.local/bin/zmsg and the fixed architect recipient; config is no longer used for the route.
  - L1: the previous-run-unknown id now uses the current UTC slot, so one p1 per slot while the run is unresolved; the same slot dedupes.
- Live: installed launcher 6c495b37, config e311e579, receipt PREPARED_NOT_LOADED at 6c495b37, launchctl rc 113, no LaunchAgents plist,
  and DATA holds only runs/.
- M2 (MEDIUM, the M1 class): a changed, missing or malformed config.json leaves the job silent.
  - load_config() raises before config is set, so main() queues launcher-failure but skips flush, because config is None.
  - The test test_changed_well_formed_config_refuses_all_subprocesses_and_retains_notice asserts exactly that (run not called).
  - Every later day the same: the observer is refused, the notice is pending locally, nothing is delivered.
  - Since send_notice no longer reads any config field (environment() ignores its argument), the static notice can go through the fixed
    managed route without trusting the config.
  - Fix: on config failure, flush via MANAGED_ZMSG anyway (pass {}), kind config-pin-drift with a static detail, and keep refusing
    verify and observer. Change the test to assert exactly one send to architect and no Popen.
- L2 is still a stated limit.
- 20:14Z Architect ans_4661cab1: M2 stands (refuse to USE a drifted config, not stay silent).

## 20:26Z M2 successor (packet-config-notice-m2-source-review-20261104, record_ref org 598925a2): M2 CLOSED; whole APPROVE of this exact packet
Snapshot in /Volumes/ZeoWorkCS/zeocouncil/work/rasa9872-m2 (SHA256.json 36/36 OK).
- Launcher 44ac5111 vs 6c495b37: only main()'s failure path changed.
  - config None selects kind config-pin-drift with a static detail.
  - flush always runs, with {} when config is None. environment() ignores its argument and send_notice uses MANAGED_ZMSG, so no config field is consumed.
  - verify and flow are still never reached after a config failure.
- Control 3cdb...: only the EXPECTED launcher pin (44ac). The updater differs from the reviewed config-pin updater only in OLD/NEW, the temp
  suffix, the journal name and the receipt key.
- Tests 20/20 (author log). Changed, missing and malformed config each give exactly one send of argv
  [/Users/rodbot/.local/bin/zmsg, send, architect], with config-pin-drift in the body and no untrusted text. No Popen, verify or flow.
  A lost ack resends the same id and body.
- Live: launcher 44ac5111, config e311e579, receipt PREPARED_NOT_LOADED at 44ac, launchctl rc 113, no LaunchAgents plist, DATA only runs/.
- Carried and still correct: the config sha before fields, the fixed managed route, L1 current-slot ids, and M1 tool-pin-drift. L2 remains a stated limit.
Disposition: whole APPROVE of launcher 44ac5111 / this packet. Loading needs zeoreviewer's whole agree and the Architect's load word.
