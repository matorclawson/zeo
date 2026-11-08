# Messenger cutover to Hetzner: operator sitting revision3

Created:2026-10-28. Updated:2026-10-28T04:24Z. Status:R3 REVIEWED PREDECESSOR HELD; R4 MORNING PREPARATION ACTIVE; NO GO or execution inferred. Replaces r1 SHA7711ba9a, preserved beside this file.
sow: Runtime715rev70 retaining69 / ZEOMESSENGER-SOW-28.

**BINDING HOLD — Architect042045:** NO cutover tonight. This revision3 preserves the reviewed explicit-IP/baf87 plan as a non-executable predecessor. The active delivery is revision4 by07:00Z for the operator MORNING sitting, straight to messenger.zeo.ac:7743 after the separately gated/merged -host-names unit, merged payload rebuild, NEWpolicy/acceptance and operatorDNSpoint. Nothing in this predecessor may start freeze, stage, load, activation, repoint or testmail. Everything except the one Messengerunit sourcegate remains held. Revision4 must repin ALLactualchanged source/payload/policy/tool/helper bytes, use nameURL consistently, and carry acceptanceA1/A2. Operator GO remains required.

Authority:Architect035746/040214/041016/041145; this is the ONE requested operator pack. Carrier hashes and actual acceptance are filled live at the sitting, as Architect040214 permits. No operation below has been executed by producing it. No new ENG work or copy jobs. Operator alone runs launchctl and the final acceptance activation. Runtime coordinates the sequence and records actual outcomes.

Target: zeo-internal-production-02, SSH77.42.13.230, service address100.105.32.109:7743. Every client uses http://100.105.32.109:7743. No DNS/Cloudflare change tonight. Do not start step1 until Architect/Council consume this pack and downstream NOT READY cells have concrete resolution; an avoidable indefinite mail outage is not progress.

## Frozen source pins

Root working directory is /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028.
Receiver ROOT-TRANSFER-RECEIVER-DRAFT.py: 9073B, SHA2563ce45b354e3b61dd5053e7481a1aa500900583bfd0dfa1eb3874273ba9faff51.
Caller ROOT-TRANSFER-CALLER-DRAFT.py: 7169B, SHA2563b2d34ff3a551f5e039cd764c229320a232a0c68e83986a84488d4a815ffc2be.
Readback ROOT-TRANSFER-READBACK-DRAFT.py: 4583B, SHA256218722be75f64d330672297a83bbbc19d4a552be726dc08dd65087d541d62b5e.
Public known-hosts-02 pin: SHA25681c6388f0895390b718eb5822fe60aef7a254b1474405dff61dc4d4d8f882edc. Private key is referenced by the caller, never printed/copied.
Source service commit: baf87a46afdd610bf6ca5c29372373a8ed7119b1.
Tools directory: /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028.
Archive importer SHA2562a6b85e0afddc58f47ce5929cb3ffd4950aa0bb7d1752445ec871fdf701eb892.
Store builder SHA256fabe001c7d259c3f897e3497d3e0a0f9d93b3fe70a86c2d20d8708f80d5a2a8f.
Carrier builder SHA256fa6e1ee19782b2621650f5ebba9a43b84e97d865644701eb1b4d422ff2ae448c.
Loader SHA25671e6a1708edf079bf6731ac69e8b510c6e8beda48d8b59dac5ec554d64ff6f31.
Archive checker SHA256fac4e4d3a34c7b3934daf48871c2c764a6e20c2b047cbe1e371bc0ae8c253844.
Acceptance printer SHA256163e802ecaaa5c96871e7505a124e7b765add0268ea73629b40942cd55e130ac.
Local fixture result:32 PASS/0 FAIL against patched copies of current receiver, including explicit READY0600 creation and compatible plainUSTAR carrier. Mocks replace host/UID/service/headroom checks. This is NOT actual Root caller/SSH qualification, service-user load or production delivery.

## 1. Architect PAUSE, operator stop, Runtime freeze and refused send

Order is binding: Architect PAUSE to all seats, operator bootout daemon and waker, THEN lsof drain, Runtime exact-mode freeze, one refused installed-local-CLI send, then build. Estimate1–3minutes. No final build before these proofs. Chmod does not revoke already-open writable descriptors; paused/drained actors matter. FENCE is insufficient because installed local CLI104c26e8 has no FENCE guard.

Operator on Mac, actual UID501; keep plists intact:

`/bin/launchctl bootout gui/501/ac.zeo.messenger.zmsgd`

`/bin/launchctl bootout gui/501/ac.zeo.messenger.codex-wake`

Expected RESULT:each exit0, no invented success marker. Runtime then inspects open files:

`/usr/sbin/lsof -nP +D /Volumes/ZeoWorkCS/zeo-mailbox/org`

Expected RESULT:no process with a writable descriptor in store, and no old daemon/waker writer/child. A nonzero lsof status or empty output is interpreted with actual stderr, not treated blindly as proof. If a writer remains, STOP/drain through its supported owner; no force-kill of another actor.

CouncilADEQUATE freeze helper STORE-WRITE-FREEZE-v2.py SHA2564b4de745fabe3d083c3478c7c85a8baa185f7deb4acf9db59473da91a3b3cde2. It journals exact inode/device/modes outside the store before stripping write bits from root, data trees, lock directories and files; no symlinks, post-freeze full census, exact restore. Local3.9.6 suite6PASS includes injected late writable entry refusal before success receipt. Actual store remains untouched before GO.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/STORE-WRITE-FREEZE-v2.py freeze`

Expected RESULT:PASS store modes read-only. This is not yet refused-send proof.

`if /usr/bin/env ZMAIL_INSTANCE=zeo-rt /Users/rodbot/.local/bin/zmsg send zeo-rt --id rt_actual_CS_freeze_refusal_20261028 --subject freeze-refusal-test --body freeze-refusal-test; then printf '%s\n' 'RESULT STOP: local send unexpectedly succeeded; do not build'; else printf '%s\n' 'RESULT REFUSED: inspect permission refusal and prove no stored message'; fi`

Expected RESULT:one actual permission-related refusal through the installed LOCAL CLI, captured stderr and independently absent corresponding post/message. Another kind of error is not freeze proof. Unexpected success stops the build and preserves evidence. No external mail during frozen interval; Architect coordinates operator offline.

Restore exact modes ONLY during whole-cutover rollback before ANY -02 mailwrite, never on the success path:

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/STORE-WRITE-FREEZE-v2.py restore`

Expected RESULT:PASS exact saved modes restored, journal retained. After the point of no return read-only CS is the safest stopped-but-intact fallback.

## 2. Frozen final history, hot store and carrier

Interpreter binding:all these lines use /usr/bin/python3, observed3.9.6. Real read-only live-root rehearsal used that exact interpreter: store17.964s exit0; union85.353s exit1 because one message changed during build; carrier NOT attempted. This proves the race refusal, not a passing final union or full-duration measurement. Expected frozen union2–3minutes is maintainer estimate, unmeasured end to end. Receiver fixtures first Homebrew3.14.6, then explicit3.9.6 rerun32PASS. Frozen output names must be absent; reconcile prior files, never blind delete/retry. At successful carrier generation set CUTOVER_CARRIER_SHA256 to the ACTUAL printed64-digit hash and show it to operator; every later command uses that exact observed value.

Who: Runtime as rodbot UID501, on Mac mini, after writer-clearance. Estimate8–12 minutes for build/pack, not measured real-root throughput. Verified baseline archive315b6663404dcfde9dd19db3cba1e3e3c81c839c6218873caeff94dda519c585 remains untouched on CS. It omits the later hot-store tail and cannot qualify as final union alone. The maintained tool builds a NEW final union from the frozen old root and frozen CS root; no bulk source copy or legacy write occurs.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028/zmsg-archive-import.py union --old /Volumes/ZeoWork/zeo-mailbox/org.archive-20261028 --new /Volumes/ZeoWorkCS/zeo-mailbox/org --db /Volumes/ZeoWorkCS/zeo-mailbox/archive-final-20261028.db`

Expected RESULT: exit0, union source comparison difference_count0 and integrity_check ok; retain actual JSON/source digests. NOT READY: actual final DB and its SHA256, Root, after freeze/build; no invented PIN. If that fixed output already exists, reconcile it rather than rerun or delete it.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028/make-store-tar.py /Volumes/ZeoWorkCS/zeo-mailbox/org /Volumes/ZeoWorkCS/zeo-mailbox/store-final-20261028.tar.gz`

Expected RESULT: exit0, actual file count and tar_gz_sha256 JSON. NOT READY: frozen hot-store hash, Root, after successful freeze/build. Retain actual counts and reject links/special entries; never claim a live changing source is frozen.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028/make-transfer-carrier.py /Volumes/ZeoWorkCS/zeo-mailbox/store-final-20261028.tar.gz /Volumes/ZeoWorkCS/zeo-mailbox/archive-final-20261028.db /Volumes/ZeoWorkCS/zeo-mailbox/carrier-final-20261028.tar`

Expected RESULT: exit0, actual carrier_sha256 plus union proof and five exact file hashes. Carrier is private plainUSTAR with six fixed members. NOT READY: actual carrier bytes/PIN, Root, after both builds. Pin those actual values before step3; output presence alone is insufficient.

## 3. Runtime fixed Root transfer and independent readback

Current triplet3ce45/3b2d/2187 CouncilADEQUATE; plainUSTAR carrierfa6e meets C2. Caller is exactly3b2d34ff above, never old56fe. Who:Runtime as rodbot via pinned Root SSH, no copied private key. Time estimate3–8minutes after carrier exists.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-TRANSFER-CALLER-DRAFT.py /Volumes/ZeoWorkCS/zeo-mailbox/carrier-final-20261028.tar "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:ROOT_STAGED_READBACK_VERIFIED_NO_SERVICE_EFFECTS with independent_readback_verified true. Separate actual byte readback of READY/manifest/data matches local frozen proof; stage echo alone is insufficient. One attempt; UNKNOWN retains evidence and forbids automatic replay. Real caller/SSH positive operation is still unrun;32fixturePASS has platform mocks and does not claim production qualification.

## 4. Root stopped-unit followup: check, load and archive before reinstall

F1 repaired:ROOT-FOLLOWUP-v3.py SHA256007feb8874e822bba2d12c7a6570694a5db94560f143f42a96d99318405649c7 checks installer lock0o022 like installer/receiver, accepts normal0644; stagedfiles still require private modes. Mac guards are explicit RuntimeError checks, effective with -O. Requires private independent stage proof, pinned knownhosts/Root host/protected stage, exclusive installerlock/no unresolved marker, every staged size/hash and loaded/exactly-stopped unit. Pinned loader is code passed to runuser zeo-messenger with data on stdin; Root never writes service-owned store. Mutation intent precedes SSH; timeout/ambiguity retains UNKNOWN and no auto replay. Seven local patched-copy controlsPASS, including real lock contention and0644accept/0666refuse; no positive -02 load claimed. Submitted Council finite successor reread before GO.

Actual read-only -02 observation:servicebase /var/lib/zeo-messenger UID995/GID983/mode0700. Raw installedpolicy SHA256a1e6f1898cc910c93c609770fec8a684895c543970f9fe258e7dd9951e93238a, sourcebaf87a46, client6b88. Each operation rechecks; observation is not reservation.

Who:Runtime as rodbot invokes fixed Root followup. Estimate load/check1–3minutes, archive about1–3minutes depending transfer/disk, unmeasured.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py status "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:PASS_READONLY_STOPPED, actual servicebase identity/mode.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py check "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:PASS zmsg-store-load check only, unchanged empty/unfenced target.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py load "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:PASS loaded and re-read messages/posts/instances; service NOT started. No automatic intent removal/retry even for FAIL; Root first reconciles actual untouched/partial state and recorded result.

Architect041016 F2 now directs archive BEFORE reinstall in this sitting while stopped. This supersedes earlier C7-after-go-live plan. Publisherff149646e5da196c82616ed2cf303bc96cb3fb83bbc06b609b951c89308a0581 CouncilADEQUATE04:05,13localfixturesPASS. Followup pins exact publisher code, takes size/hash from staged archive.db proof, passes stdin to serviceuser. Archive hash carries complete union proof. Private O_EXCL intent/incoming, exact bounded length/hash, same-FD readback/fsync/integrity, no-overwrite hardlink, actual inode/hash readback; UNKNOWN retains evidence/no replay. Existing final archive refuses.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py archive "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:PASS_ARCHIVE_PUBLISHED_NO_SERVICE_EFFECTS; unit still stopped. No overwrite shell pipeline.

## 5. Operator values, THEN Root nodes readback, actual acceptance and reinstall

Functional order after load is archive, operator D8 inputs, check-nodes, acceptance print/write, reinstall. check-nodes cannot run before the three input files exist. Architect041016 ordered it before acceptance; maintainer flagged the earlier list's check-before-input contradiction. No dependency is skipped.

Who:operator as Root on -02; Root prepares actual readbacks. Estimate3–5minutes. Exact version2 nodes1684B SHA2566f1c34d2283f6854da7ed3db9dbb5b3565d28e17f854003c55513a01eea2a155, preserving mac-mini.tail29b7b0.ts.net48 seats, eng-uk-0006.tail29b7b0.ts.net2, rodimac.tail29b7b0.ts.net1; no seat bound twice. Probe zeo-rt bound exactly to mac-mini and must exist in ACTUAL loaded instances. Listen100.105.32.109:7743. Three inputfiles0644 root:root so serviceuser can read them. Embedded nodes bytes are hash-checked BEFORE installation. Revised operatorpaste e3fd3e6e1e1a44049e6d39dca040d5dfcdc32a944924d1093181dda7f18d5d7e uses nested if/else named RESULT STOP for every step; owner7/7tempfixtures, not Rootnative proof. Replaces57035084. The following is ONE physical operator line; shell syntax checked locally, not executed:

`/bin/bash -c 'umask 022; if install -d -m 0755 -o root -g root /etc/zeo-messenger; then printf '"'"'%s'"'"' '"'"'ewogICJ2ZXJzaW9uIjogMiwKICAibm9kZXMiOiBbCiAgICB7CiAgICAgICJzdGFibGVfaWQiOiAibkUxODVLMkJOWDExQ05UUkwiLAogICAgICAibmFtZSI6ICJtYWMtbWluaS50YWlsMjliN2IwLnRzLm5ldCIsCiAgICAgICJzZWF0cyI6IFsKICAgICAgICAiYXJjaGl0ZWN0IiwKICAgICAgICAiZHJlYW1odWdnZXJzLWV4cGVuc2VzLW1haW50YWluZXIiLAogICAgICAgICJkdC1hbmltYXRlZC1jb21pY3MtbWFpbnRhaW5lciIsCiAgICAgICAgImR0LWNsaXBwaW5nLW1haW50YWluZXIiLAogICAgICAgICJkdC1jb21pYy1zbGlkZXMtbWFpbnRhaW5lciIsCiAgICAgICAgImR0LWh1ZC1tYWludGFpbmVyIiwKICAgICAgICAiZHQtbGlicmFyeSIsCiAgICAgICAgImR0LW1lZGlhLXZhdWx0LW1haW50YWluZXIiLAogICAgICAgICJkdC1wcm9vZnJlYWRlciIsCiAgICAgICAgImR0LXgtY2FwdHVyZS1tYWludGFpbmVyIiwKICAgICAgICAiZHVja3R5cGVyIiwKICAgICAgICAiZHVja3R5cGVyLW9wcyIsCiAgICAgICAgInBvbWFyLWd1ZXN0IiwKICAgICAgICAicHJvZnJvZCIsCiAgICAgICAgInByb2Zyb2Qtb3BzIiwKICAgICAgICAicHJvZnJvZC1zaXRlLWRlc2lnbiIsCiAgICAgICAgInJhc2EiLAogICAgICAgICJyYXNhLWJlbmNoIiwKICAgICAgICAicmFzYS1vcHMiLAogICAgICAgICJzb3ZlcmVpZ24tYWdlbnQtbWFpbnRhaW5lciIsCiAgICAgICAgInpicyIsCiAgICAgICAgInplby1sZWRnZXIiLAogICAgICAgICJ6ZW8tcnQiLAogICAgICAgICJ6ZW8tcnQtbGVkZ2VyIiwKICAgICAgICAiemVvLXJ0LXByIiwKICAgICAgICAiemVvLXJ0LXJldmlldyIsCiAgICAgICAgInplby1ydC1zY2hlZCIsCiAgICAgICAgInplby1ydC1zZWF0cyIsCiAgICAgICAgInplb2FnZW5kYS1tYWludGFpbmVyIiwKICAgICAgICAiemVvYXBwIiwKICAgICAgICAiemVvYXJjaGl0ZWN0IiwKICAgICAgICAiemVvY29ubmVjdCIsCiAgICAgICAgInplb2Nvbm5lY3QtaW50ZWdyYXRpb25zIiwKICAgICAgICAiemVvY29ubmVjdC1vcHMiLAogICAgICAgICJ6ZW9jb25uZWN0LXRvb2xzIiwKICAgICAgICAiemVvY29ubmVjdC11aSIsCiAgICAgICAgInplb2NvbnRyb2xsaW5nIiwKICAgICAgICAiemVvY29yZSIsCiAgICAgICAgInplb2NvdW5jaWwiLAogICAgICAgICJ6ZW9jcmVhdG9yIiwKICAgICAgICAiemVvZXJwIiwKICAgICAgICAiemVvZXJwLW1haW50YWluZXIiLAogICAgICAgICJ6ZW9mZXRjaCIsCiAgICAgICAgInplb2ludGVncmF0aW9ucyIsCiAgICAgICAgInplb21lc3NlbmdlciIsCiAgICAgICAgInplb25ld3Nyb29tIiwKICAgICAgICAiemVvcmV2aWV3ZXIiLAogICAgICAgICJ6ZXJvZW1wbG95ZWUiCiAgICAgIF0KICAgIH0sCiAgICB7CiAgICAgICJzdGFibGVfaWQiOiAibnd6QnRWN1FhMzIxQ05UUkwiLAogICAgICAibmFtZSI6ICJlbmctdWstMDAwNi50YWlsMjliN2IwLnRzLm5ldCIsCiAgICAgICJzZWF0cyI6IFsKICAgICAgICAicG9tYXIiLAogICAgICAgICJwb21hci1jYyIKICAgICAgXQogICAgfSwKICAgIHsKICAgICAgInN0YWJsZV9pZCI6ICJuejdlTTNFeGFyMTFDTlRSTCIsCiAgICAgICJuYW1lIjogInJvZGltYWMudGFpbDI5YjdiMC50cy5uZXQiLAogICAgICAic2VhdHMiOiBbCiAgICAgICAgIm9wZXJhdG9yIgogICAgICBdCiAgICB9CiAgXQp9Cg=='"'"' | base64 -d > /etc/zeo-messenger/.zmsgd-nodes.json.new; if [ "$(sha256sum /etc/zeo-messenger/.zmsgd-nodes.json.new | cut -c1-64)" = 6f1c34d2283f6854da7ed3db9dbb5b3565d28e17f854003c55513a01eea2a155 ]; then if install -m 0644 -o root -g root /etc/zeo-messenger/.zmsgd-nodes.json.new /etc/zeo-messenger/zmsgd-nodes.json; then if printf '"'"'zeo-rt\n'"'"' > /etc/zeo-messenger/.probe-seat.new && install -m 0644 -o root -g root /etc/zeo-messenger/.probe-seat.new /etc/zeo-messenger/probe-seat; then if printf '"'"'100.105.32.109:7743\n'"'"' > /etc/zeo-messenger/.listen.new && install -m 0644 -o root -g root /etc/zeo-messenger/.listen.new /etc/zeo-messenger/listen; then echo "RESULT PASS: nodes file, probe-seat and listen written"; else echo "RESULT STOP: could not write /etc/zeo-messenger/listen"; fi; else echo "RESULT STOP: could not write /etc/zeo-messenger/probe-seat"; fi; else echo "RESULT STOP: could not write /etc/zeo-messenger/zmsgd-nodes.json"; fi; else echo "RESULT STOP: the nodes bytes differ from the pin; nothing was installed"; fi; rm -f /etc/zeo-messenger/.zmsgd-nodes.json.new /etc/zeo-messenger/.probe-seat.new /etc/zeo-messenger/.listen.new; else echo "RESULT STOP: could not create /etc/zeo-messenger"; fi'`

Expected RESULT:PASS nodes file, probe-seat and listen written; each failure names exact file and removes temporary .new files. Do not continue after STOP.

Root readback checkerf223a912f950df2c047c98dc7bc2dffa4ead8459adae69c2b5ebece8996d4e0f is passed as pinned read-only code with exactnodeshash and zeo-rt:

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py nodes "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:PASS check-nodes, actual hash/version/modes/owners/listen, probe bound once and present in loaded instances. Missing inputs/probe refuses.

Root prints actual16-key acceptance, pinned printer163e802ecaaa5c96871e7505a124e7b765add0268ea73629b40942cd55e130ac:

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ROOT-FOLLOWUP-v3.py acceptance "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:actual JSON and actual listen/probe/node facts, never a write. Root now has concrete acceptance-write-line generator SHA2565a8a92e56fd4a960ee542e2f4e47ce503a943e979534625589ca332ea591387a. It reads ACTUALprivate acceptance stdout for thiscarrier, validates16keys/host/source/node/fence/policy pins, PRINTS one operator-onlyRootline with base64actualJSON and exclusiveNOFOLLOW0600 write/fsync. No SSH or execution by generator. Rootread-only preflight observed ACCEPTANCE absent and no UNKNOWN/IN-PROGRESS; recheck at sitting. Synthetic syntax/mismatch controls passed; no actualacceptance produced. Submitted narrowCouncilread.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ACCEPTANCE-WRITE-LINE-v1.py "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:ONE fullysubstituted operatorcommand carrying ACTUAL JSON, filled LIVE asArchitectallows. Operator reviews and alone runs that exact printedline. ExistingACCEPTANCE refuses overwrite, no installerapproval minted from syntheticfixtures.

Expected RESULT:actual JSON and actual listen/probe/node facts, never a write. Root shows it to operator; the one operator approval write is filled LIVE with EXACT observed16-key JSON at this point, not fabricated before load. It must be regular Root-owned0600 /var/lib/zeo-messenger-deploy/ACCEPTANCE.json, no symlink/unreconciled overwrite. Root supplies the fully substituted safe exclusive-write line from that observed JSON during sitting as Architect040214 permits. Operator reviews host/policy/source/unit/storegeneration/fence/seat/node.

`/usr/local/libexec/zeo-cd/zmsg-service-entry.sh reinstall`

Expected RESULT:PASS CUTOVER done, installed/enabled/ACTIVE, acceptance verified, health exactbaf87a46 and probe/node agreement. UNKNOWN or failure means read actual installer state, no blind retry.

## 6. Runtime Mac remote whoami after actual -02 health

Actual Mac immutableclient is installed-unused at the following path, independently hashed by Root against actualpolicy client6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6. ENG identical stage is Seats receipt04:03:51, not a new Rootmeasurement. Policyhash must recheck at GO. This is REMOTE CLI, not local104c.

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://100.105.32.109:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote whoami`

Expected RESULT:zeo-rt answered by -02. No localCLI success substituted. Read-only probe before first mailwrite is allowed; activation/consumer proof still unrun.

## 7. Seats coherent successor switch, C-W and guarded iMac line

Who:Seats sole Mac/ENG routewriter, operator local iMac and wakerbootstrap. No actorrestart, duplicate watcher or earlyswitch. Actual6b88client stagedunused Mac04:03:33/ENG04:03:51; RootMacbytehash matches ACTUALinstalledpolicy a1e6f189/field6b88. Immutable stage is not network/consumer proof.

Current coherent binding is commit871d654f399f66d41f29ec0445224a0cae0167a0. Sole plistwriter is successor helper0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623, stagedunused on both hosts. Root independently hashed old/newhelpers and read narrow6-line Macplistdelta; no other helper source difference. Do NOT prewrite a plist: that would break helper's preimage pin. Finalpostimage0f52ebb18f6f4cd19a45e994e1e616a20b65975e4ded9bf08ef57f5d55bb380d independently reconstructed from savedoriginal and byte-compared by Root. Mac -root/ZMAIL_ROOT now /Users/rodbot/.local/share/zeo/messenger/state/no-local-mailbox; -call-log is /Users/rodbot/.local/share/zeo/messenger/state/remote-client-calls.tsv. Existingparent UID501/mode0700 observed bySeats. No legacy or frozenstore path in finalplist, no pretendregistry created, no audit-chain rewrite. Architect04:18 explicitly accepts bootstate option(b), superseding earlier CSsuggestion. Council successor0a/plist0f52 ADEQUATE04:20Z; six-line delta independently read by Root. iMac outerindent-only e12a3d4a follows Councilcopy rule, helperbytes unchanged.

Before any downloadedclient executes, SHA must match actualpolicy zmsg_remote_sha2566b88, with explicit if/else RESULT and boundeddownload. Default bash t install REPLACES THE SHARED MACWRAPPER FOR ALL48 PERMITTED MAILBOXES AT ONCE. Selected method stages immutableclient then same-directory temp+rename of regularwrapper, never symlink write-through. Commonwrapper execs REMOTEclient and embeds explicitURL on every invocation. Mac SessionStart/Stop/wake, maintainedlauncher, Codex-zmsg, sharedzmail covered; hook supervisor inherits launcher export while Codexwaker drops plist-onlyURL. ENG commonzmsg AND separatezmsg-pomar-cc-hook bothwrapped. Preserve398notificationclient/ACTIVE/maps/owner/highwater. No fakehookdryrun, missing -02waker/mapdownload or actorrestart.

Exact MAC/ENG apply and rollback lines SHA2562a070e5233480b91bb7e3898ec796e3391f3c89b9b793b4f641250a175162b6a, eachphysicalcommand below. Who:Seats on respectivehost viaexistingaccount/route. Estimate reachablehost switch+readback25–45minutes, conditional on actual health/readiness.

mac apply

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py | /usr/bin/cut -d " " -f1)" = 0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623 ]; then /usr/bin/python3 -I /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py apply mac 6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6; else printf "%s\n" "RESULT: REFUSED helper digest mismatch"; false; fi`

mac rollback

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py | /usr/bin/cut -d " " -f1)" = 0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623 ]; then /usr/bin/python3 -I /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py rollback mac 6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6; else printf "%s\n" "RESULT: REFUSED helper digest mismatch"; false; fi`

eng apply

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py | /usr/bin/cut -d " " -f1)" = 0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623 ]; then /usr/bin/python3 -I /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py apply eng 6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6; else printf "%s\n" "RESULT: REFUSED helper digest mismatch"; false; fi`

eng rollback

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py | /usr/bin/cut -d " " -f1)" = 0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623 ]; then /usr/bin/python3 -I /Users/rodbot/.local/libexec/zeo-cutover/repoint-r2-0a062d823c96e9574fd5b8bcfd568fe8d63e9fd6719136eb25f1ad7d5309e623.py rollback eng 6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6; else printf "%s\n" "RESULT: REFUSED helper digest mismatch"; false; fi`

Expected RESULT:hashgate REFUSED or helper explicittransaction result with before/afterbytehashes. No inferred delivery from exit0. Rollback ONLY before first ANY -02mailwrite; otherwise Rootdeltareconciliation first. Preimages and live routes remain untouched during preparation.

C-W order:after -02health and routeapply, oldwakerparent/children drained under originalowner and lock. Operator checks EXACThelper-written newplist then bootstraps ONLY Codexwaker, NEVER Maczmsgd. The following ONEoperatorline is source871d, hash-gated0f52:

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist | /usr/bin/cut -d ' ' -f1)" = 0f52ebb18f6f4cd19a45e994e1e616a20b65975e4ded9bf08ef57f5d55bb380d ]; then if /bin/launchctl bootstrap gui/501 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist; then printf '%s\n' 'RESULT: BOOTSTRAPPED_CODEX_WAKER_ONLY real wake still required'; else printf '%s\n' 'RESULT: REFUSED Codex waker bootstrap failed'; false; fi; else printf '%s\n' 'RESULT: REFUSED new Codex plist digest mismatch'; false; fi`

Expected RESULT:BOOTSTRAPPED_CODEX_WAKER_ONLY, not wakeproof. Operatorreadback:

`/bin/launchctl print gui/501/ac.zeo.messenger.codex-wake`

Expected RESULT:one loadedowner, existingruntime, -zmsg commonURLwrapper, finalbootstate root/calllog; Maczmsgd remainsstopped. ENGwaker requires its existingexclusivehandover/readbacktoo, no duplicatewatcher.

Guarded iMac APPLY/ROLLBACK are eachONEphysical~13KBline: operator opens plaincommit-pinned GitHubpage and copies Rawview under ownsign-in, never handtypes and never uses a credentialURL. No blinddownloadpipeline. ActualiMacaccount/HOME resolvedlocally. /usr/bin/python3 executable and selectedactualdeveloperPython checked BEFOREdirectinterpreter invocation, preventingCLTdialog; malformedencoding/helperSHA mismatch prints RESULT REFUSED nonzero ratherthantraceback. Clienthash must equalactualpolicy beforeuse. ActualiMaclayout/hooks notyetobserved; SSHport22 refused255 and noidentity/portworkaround.

APPLY page:https://github.com/matorclawson/org-zeroemployeeorg/blob/e12a3d4a809435c12190e414f0e0ab5a6aa7fac4/projects/zero-employee/migration/MESSENGER-IMAC-APPLY-LINE-2026-10-28.txt ; SHA256b6dcf6ea8592d120c88f9851a16c9296f6c445fedcbcb64a57eac508a4a30f1f.

ROLLBACK page:https://github.com/matorclawson/org-zeroemployeeorg/blob/e12a3d4a809435c12190e414f0e0ab5a6aa7fac4/projects/zero-employee/migration/MESSENGER-IMAC-ROLLBACK-LINE-2026-10-28.txt ; SHA2569a01338e035da948dcf3bf8cbb066667f14784dfbbf13d9449b6d972b3f753df.

Only helper0a/plist0f52/commands2a070/iMac5743+4ae3 may be mixed together. Earlier1ab8/e728 and499/0f9sources are retained predecessors, not tonight's switchinputs. No helper or bootstrap has executed. iMacestimate5–10minutes onceoperatorlocal, otherwise actualrefusal recorded. One REALCodexwake after switch is mandatory before holdlift; step8 gives fixedtest.

## 8. Actual Codex wake, every-seat delivery and Architect hold release

Who:Root sends as own zeo-rt via actualhealthy -02 only AFTERswitch+wakerbootstrap; receivingseats read/action through newroute, Seats coordinatescoverage, Root independentlychecks storedmetadata. Firsttestsend crosses pointofnoreturn. These commands are PREPARED, NOTEXECUTED.

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://100.105.32.109:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote send zeo-rt-seats --id cutover-cw-codex-seats-20261028 --subject cutover-native-wake-proof --body cutover-native-wake-proof --p2 --final`

Expected RESULT:stored distinct test for existingmappedCodexseat zeo-rt-seats. Nativewake must reach THATexistingthread, then seatreads exacttest and performs own-seat remote whoami/checkpointaction. Process existence, queuedwake or ack alone is insufficient. ActualCodexwake and usefulaction before Architectlifts hold.

Fixed read-onlyRootmetadata helper DELIVERY-READBACK-v1.py SHA2564f1a72cba54a54aab87c76b5d4205fcd3274e580cbe8b8e3157a778623145650 pinsSSHroute/knownhost/Rootnamedhost/nodes6f1c and reads ONLY fixedtestIDs viaNOFOLLOW/privateSvc995/nlink1/cap4MiB. Printsrecipient/ID/bytes/hash/logstate, NEVERbody. No send/ACK/serviceeffects. FourpatchedfixturecontrolsPASS, native -02readback unrun. SubmittedCouncilnarrowread.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/DELIVERY-READBACK-v1.py codex`

Expected RESULT:PASS_STORED_TEST_METADATA_ONLY for exactrecipient/post; notseatwakeproof.

Aftercanary, sendone stablep2post to51actualallowedmailboxes from nodes6f1c:

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://100.105.32.109:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote send architect,dreamhuggers-expenses-maintainer,dt-animated-comics-maintainer,dt-clipping-maintainer,dt-comic-slides-maintainer,dt-hud-maintainer,dt-library,dt-media-vault-maintainer,dt-proofreader,dt-x-capture-maintainer,ducktyper,ducktyper-ops,operator,pomar,pomar-cc,pomar-guest,profrod,profrod-ops,profrod-site-design,rasa,rasa-bench,rasa-ops,sovereign-agent-maintainer,zbs,zeo-ledger,zeo-rt,zeo-rt-ledger,zeo-rt-pr,zeo-rt-review,zeo-rt-sched,zeo-rt-seats,zeoagenda-maintainer,zeoapp,zeoarchitect,zeoconnect,zeoconnect-integrations,zeoconnect-ops,zeoconnect-tools,zeoconnect-ui,zeocontrolling,zeocore,zeocouncil,zeocreator,zeoerp,zeoerp-maintainer,zeofetch,zeointegrations,zeomessenger,zeonewsroom,zeoreviewer,zeroemployee --id cutover-delivery-all-20261028 --subject cutover-delivery-proof --body cutover-delivery-proof --p2 --final`

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/DELIVERY-READBACK-v1.py all`

Expected RESULT:storedmetadata51rows matchingeachID/recipient plus eachACTUALactive seat's inboxread/usefulreceipt.51permissions is NOT51liveactors. Parkedaliases/missingAgendaERPbindings explicitlyremain gaps; never inventactors or clearhighwaterstate. Queueacceptance/installreceipt is notdelivery. Architect alone lifts hold afterobservedrequiredcoverage and actualCodexwakeaction. Reachableproof estimate10–20minutes withinSeatstotal, actualiMacconditional.

Installedwaker9e2958 has ownerdeploymentmanifest/sourcecorrespondence plus independentlyread4bsource, not reproducedbinaryproof. Actualmigratedwake is acceptance, stillunrun.

## Point of no return and fallback

The point of no return is the FIRST ACTUAL MAIL WRITE ON -02, INCLUDING A TEST MESSAGE. Health/read-only whoami may precede it. From that point the Mac frozen store is stale; never bootstrap Mac writers without reconciling every -02 delta. Before it, operator/Root may stop and disable -02 with the following Root line, verify stopped, restore exact client/config bytes via Seats, run mode-restore below, THEN bootstrap Macdaemon/waker using retained ORIGINALplists. After any -02write do NOT restore modes: read-only CS remains stopped-intact fallback. Original two bootstrap lines are listed here.

`/usr/bin/systemctl disable --now zmsgd.service`

Expected RESULT: exit0 and zmsgd inactive with no writer; actual state readback still required. Keep Mac plists/store stopped-but-intact as fallback for24 hours after successful cutover, without serving it in parallel. After first write, rollback is NOT READY without Root reconciliation; time unknown. No second source of truth.

## Rollback exact modes and original services, before first -02write ONLY

Who:Runtime as rodbot after Rootdisable/stopped proof and Seats exactroute rollback; operator alone launchctl. Never do this after first ANY -02mailwrite without Rootdelta reconciliation.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/STORE-WRITE-FREEZE-v2.py restore`

`/bin/launchctl bootstrap gui/501 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.zmsgd.plist`

`/bin/launchctl bootstrap gui/501 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist`

Expected RESULT:exact saved modes restored, bootstrap0 and actualMacdelivery proof; originalplists must be the byte-preserved originals after Seatsrollback, not newrouteplist. Keep readonlyfrozenCSstore/plists intact24hours on successfulcutover, no parallelwriters.

## Pre-sitting closure by04:40Z

Freeze4b4de745, followup007feb and D8e3fd/verifierf223 CouncilADEQUATE; freezev2sixcontrolsPASS, followupsevencontrolsPASS, publisherff149 thirteencontrolsPASS, receiver32PASS underCLT3.9.6. Actualinstalledpolicy/base/immutableMacclient independentlyobserved. Functionalorder stage/readback/check/load/archive/D8inputs/check-nodes/acceptanceprint/approvalwrite/reinstall/remoteprobe/routeswitch/C-Wbootstrap/actualwake+delivery. Archivebeforeactivation whileunitstopped perArchitect041016. Acceptancegenerator5a8a has CouncilA1/A2 conditions to repair forr4; readonlytestmetadata4f1a narrowreadpending forr4. C-W0a/0f52/2a070ADEQUATE; currentiMacformat-onlyb6dc/9a01 sourcee12a, embeddedhelperunchanged. FinalpackgoesArchitect/Councilbefore04:40; actualcarrierPIN/acceptance filledlivefromobservedstate. ArchitectthenPAUSE/GO and operator sitting. No automaticcutoverjob/timer; existingincominghooks are continuation. Allliveeffects remainunrun untilGO.
