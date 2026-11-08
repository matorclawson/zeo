# Messenger morning cutover to Hetzner: operator sitting revision5

Created:2026-10-28. Last-updated:2026-10-28T05:57Z. Status:R5 NOTES INCORPORATED; OPERATOR GO NOT GIVEN.
sow: zeo-rt-SOW-715 rev70 retaining69 / ZEOMESSENGER-SOW-28.

R4 e32093df is preserved unchanged and received CouncilADEQUATE in ans_67fa6c9d796f4769, final review2026-10-28-messenger-cutover-r4-e32093df-FINAL-READ.md SHA256b01552832197418d11a8d66c87730e5879f7adbbc93e7e94c58000ab2ee55dec. Architect055520 requests this NEW R5 file incorporating R4-a/R4-b/R4-c. Only wording, the current manifest name and one added success RESULT print change. No source approval is inferred for wider behavior.

This is the ONE morning operator pack requested by Architect042045/050750, due07:00Z. It supersedes the held R3 operational instructions; CUTOVER-PACK-r3-HELD.md preserves the predecessor. Morning route is http://messenger.zeo.ac:7743 throughout. No explicit-IP intermediate client switch. All unrelated backlog, new ENG work and copy jobs remain held. No seat uses Cloudflare CLI/API, including reads. No outside-org publication.

Already executed under Architect050750: ONE stopped-state protected payload/policy update, followed by independent actual Root byte readback. Result PASS_PROTECTED_INPUTS_READBACK_SERVICE_UNCHANGED. New actual protected policy67055029c7c5d42d544c431f141cd815beac747f0072338a1fb17b1a58193c55 and six payload hashes/modes match. Installed service remains oldbaf87, static/inactive/dead/MainPID0. ACCEPTANCE/UNKNOWN/IN-PROGRESS absent. No service reinstall/start, store freeze/transfer/load, route switch, DNS call or test mail has run. Placement intent/result and backup are retained; NEVER replay placement just because this pack is read again.

Evidence: PR123 merged05:09:42Z, source7ab3a8780a421f9cbe6be9d5c55c5afbace95a6f, treeec9f2badd45d451b3079e140768719fee1b43f24. The owner rebuilt that MERGED source once, outer05:13:21..05:13:49.970879Z EXIT0 before E05:28:21. Root independently verified producer files, receipt/log hashes, COMMIT and SHA256SUMS; fetched merged unit bytes match3c193808. Scheduler independently verified both actual build clones. Original gate63suites passed with hermetic-v1 explicitly SKIP. Watchdog wait/exit status and cross-host clock skew remain unobserved; no broader qualification is claimed.

Target: zeo-internal-production-02, fixed Root SSH77.42.13.230, tailnet100.105.32.109:7743. Source Mac live store is /Volumes/ZeoWorkCS/zeo-mailbox/org. Operator alone stops/bootstrap launchd and writes approval/reinstalls; Runtime alone coordinates approved fixed Root operations; Seats is sole route/helper writer. Service-owned store/archive are loaded as zeo-messenger995:983. Architect alone PAUSEs and releases the hold. No automatic cutover job or timer exists; existing incoming Messenger hooks carry review coordination.

## Current composed pins and D2 reconciliation

Root working directory: /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028. Full file hashes below and R5-COMPOSED-OPERATING-MANIFEST-v1.json identify actual held bytes. Producer payload contains only zmsgd/zmsg/zmsg-remote/COMMIT/SHA256SUMS: it does NOT contain the loader/archive/acceptance helpers, relay, installer or unit. Therefore their approval/provenance is stated separately, not falsely attributed to the merged build. Root independently rehashed its actual standalone tool copies; carrier builder embeds those exact D2 helpers and actual7ab source. Load/acceptance read actual protected policy dynamically.

| Root operating artifact | SHA256 |
|---|---|
| R4-TRANSFER-RECEIVER-v1.py | d36ee3032932995caf307ea85082b1e5ad032a683c4276dfb47d55b353f28fd2 |
| R4-TRANSFER-READBACK-v1.py | 9cdcc5190e931d980f435ecabd5ecc0db21790dca7acbc23051e22ad6d20b80b |
| R4-TRANSFER-CALLER-v1.py | 257403eafff56f97abab2a30df657119d1a7a656ffd27d9af377b8f441371566 |
| r4-transfer-tools-7ab3a878/make-transfer-carrier.py | ae2d199652dfd3b882f403b0b6bbe42a44d2b008dea3ba25cb13389080090914 |
| r4-transfer-tools-7ab3a878/zmsg-store-load.py | 71e6a1708edf079bf6731ac69e8b510c6e8beda48d8b59dac5ec554d64ff6f31 |
| r4-transfer-tools-7ab3a878/zmsg-archive.py | fac4e4d3a34c7b3934daf48871c2c764a6e20c2b047cbe1e371bc0ae8c253844 |
| r4-transfer-tools-7ab3a878/make-acceptance.py | 163e802ecaaa5c96871e7505a124e7b765add0268ea73629b40942cd55e130ac |
| STORE-WRITE-FREEZE-v2.py | 4b4de745fabe3d083c3478c7c85a8baa185f7deb4acf9db59473da91a3b3cde2 |
| ROOT-FOLLOWUP-v3.py | 007feb8874e822bba2d12c7a6570694a5db94560f143f42a96d99318405649c7 |
| ARCHIVE-PUBLISHER-v1.py | ff149646e5da196c82616ed2cf303bc96cb3fb83bbc06b609b951c89308a0581 |
| ACCEPTANCE-WRITE-LINE-v4.py | 0170b4a3896d537390634ff406819a111f3a9d2a15e3d5ba34041d22e317e594 |
| DELIVERY-READBACK-v3.py | 644226322fb9ee3259f52860a0b8fc6d2a2dd069820daa770ccfd805080eeeae |
| R4-PROTECTED-INPUTS-CHECK-v2.py | a1f19f9643ace4bcbf5a825cd9dd1ab4861a1611352d9cd727bafab32d026cec |
| r4-payload-7ab3a878/ROOT-PAYLOAD-UPDATE-7AB-v1.py | 7fef430dc31c05342580c4cb0b5c147862ee942c75cebee59825fd682bab8241 |
| r4-payload-7ab3a878/PLACE-PROTECTED-PAYLOAD-v1.py | 304fa20c49f21b34738d71cb4ca547d112cd26626c6860e0a2d6e38b460f6af2 |
| r4-payload-7ab3a878/FRESH-ACTUAL-POLICY-7AB-SNAPSHOT.json | 797ac709f014df1c0105b194f585246188ecb00e4e1462289007fb7b38cf897e |

| Actual protected artifact | SHA256 | Mode |
|---|---|---|
| zmsgd | ee8f707119a00be5affdc86bf8e97e5f3f51febcb7c2d0d98bdbd62c1556370b | 0o755 |
| zmsg | f917be9758a63b07ab409e740d937716030723430f13a9c3d7e7de73b8abc8d3 | 0o755 |
| zmsg-remote | 6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6 | 0o755 |
| zeo | 12b6dfc8c89a0952554580465e62415de142c81fa21f741f4303b7418618888b | 0o755 |
| zmsgd.service | 3c193808e0e7ad8a573867424839e447a4b24d042ac931fd0f080bab6f9e632d | 0o644 |
| install-service.sh | 2b0e0719c4443e76bf054d59dc86b0a249c563f6c6b0a13c0ccc8887efdc6d7e | 0o755 |

Final installed unit after reinstall must be d07cc0cd679041f91f5cb8f8545b9fcdbc6f10361469819039aa0c63cb6c93c5, source unit plus the installer Install section. Fixed Root entry663a493f47912cd2f14cf95d57ae1a6df67db068c445db9cf33491031a0eea62 is unchanged. Relay12b6 is retained BUILD0 provenance, NOT a new build or wider qualification. Public known-hosts pin81c6388f0895390b718eb5822fe60aef7a254b1474405dff61dc4d4d8f882edc is unchanged; private SSH key is referenced, never printed/copied. One actual SSH argument list is used throughout: Root compared current transfer257403ea, prior route-only import3b2d34ff and followup007feb for exact equality, including private known-hosts. The old import is used only for that identical route/pinned-file function, never old transfer main. All operations use Python -I without -O because the inherited protected updater/readback contains asserts.

Archive importer2a6b85e0afddc58f47ce5929cb3ffd4950aa0bb7d1752445ec871fdf701eb892 and store builderfabe001c7d259c3f897e3497d3e0a0f9d93b3fe70a86c2d20d8708f80d5a2a8f are unchanged. All final builders below run with umask077. Receiver fixtures33PASS, updater7PASS, transport caller4PASS, fresh-snapshot acceptance2PASS and preinstall predicate5PASS are LOCAL controls with documented mocks; they are not morning service/data/wake acceptance.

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

The following is FALLBACK ONLY, not a step on the success path. Restore exact modes ONLY during whole-cutover rollback before ANY -02 mailwrite:

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/STORE-WRITE-FREEZE-v2.py restore`

Expected RESULT:PASS exact saved modes restored, journal retained. After the point of no return read-only CS is the safest stopped-but-intact fallback.

## 2. Frozen final history, hot store and carrier

Interpreter binding:all these lines use /usr/bin/python3, observed3.9.6. Real read-only live-root rehearsal used that exact interpreter: store17.964s exit0; union85.353s exit1 because one message changed during build; carrier NOT attempted. This proves the race refusal, not a passing final union or full-duration measurement. Expected frozen union2–3minutes is maintainer estimate, unmeasured end to end. Receiver fixtures first Homebrew3.14.6, then explicit3.9.6 rerun33PASS. Frozen output names must be absent; reconcile prior files, never blind delete/retry. At successful carrier generation set CUTOVER_CARRIER_SHA256 to the ACTUAL printed64-digit hash and show it to operator; every later command uses that exact observed value.

Who: Runtime as rodbot UID501, on Mac mini, after writer-clearance. Estimate8–12 minutes for build/pack, not measured real-root throughput. Verified baseline archive315b6663404dcfde9dd19db3cba1e3e3c81c839c6218873caeff94dda519c585 remains untouched on CS. It omits the later hot-store tail and cannot qualify as final union alone. The maintained tool builds a NEW final union from the frozen old root and frozen CS root; no bulk source copy or legacy write occurs.

`(umask 077; /usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028/zmsg-archive-import.py union --old /Volumes/ZeoWork/zeo-mailbox/org.archive-20261028 --new /Volumes/ZeoWorkCS/zeo-mailbox/org --db /Volumes/ZeoWorkCS/zeo-mailbox/archive-final-20261028.db)`

Expected RESULT: exit0, union source comparison difference_count0 and integrity_check ok; retain actual JSON/source digests. NOT READY: actual final DB and its SHA256, Root, after freeze/build; no invented PIN. If that fixed output already exists, reconcile it rather than rerun or delete it.

`(umask 077; /usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/receiver-fixtures-20261028/make-store-tar.py /Volumes/ZeoWorkCS/zeo-mailbox/org /Volumes/ZeoWorkCS/zeo-mailbox/store-final-20261028.tar.gz)`

Expected RESULT: exit0, actual file count and tar_gz_sha256 JSON. NOT READY: frozen hot-store hash, Root, after successful freeze/build. Retain actual counts and reject links/special entries; never claim a live changing source is frozen.

`(umask 077; /usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/r4-transfer-tools-7ab3a878/make-transfer-carrier.py /Volumes/ZeoWorkCS/zeo-mailbox/store-final-20261028.tar.gz /Volumes/ZeoWorkCS/zeo-mailbox/archive-final-20261028.db /Volumes/ZeoWorkCS/zeo-mailbox/carrier-final-20261028.tar)`

Expected RESULT: exit0, actual carrier_sha256 plus union proof and five exact file hashes. Carrier is private plainUSTAR with six fixed members. NOT READY: actual carrier bytes/PIN, Root, after both builds. Pin those actual values before step3; output presence alone is insufficient.

## 3. Runtime fixed Root transfer and independent readback

Current transfer receiver d36ee303, caller257403ea, readback9cdcc519 and builderae2d1996 received CouncilADEQUATE ans_2e03e9c9aba201c0; 33 local fixtures passed, including refusal of the old-source carrier. Full pins are in the composed manifest below. Who:Runtime as rodbot via pinned Root SSH, no copied private key. Time estimate3–8minutes after carrier exists.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/R4-TRANSFER-CALLER-v1.py /Volumes/ZeoWorkCS/zeo-mailbox/carrier-final-20261028.tar "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:ROOT_STAGED_READBACK_VERIFIED_NO_SERVICE_EFFECTS with independent_readback_verified true. Separate actual byte readback of READY/manifest/data matches local frozen proof; stage echo alone is insufficient. One attempt; UNKNOWN retains evidence and forbids automatic replay. Real caller/SSH positive operation is still unrun;33fixturePASS has platform mocks and does not claim production qualification.

## 4. Root stopped-unit followup: check, load and archive before reinstall

F1 repaired:ROOT-FOLLOWUP-v3.py SHA256007feb8874e822bba2d12c7a6570694a5db94560f143f42a96d99318405649c7 checks installer lock0o022 like installer/receiver, accepts normal0644; stagedfiles still require private modes. Mac guards are explicit RuntimeError checks, effective with -O. Requires private independent stage proof, pinned knownhosts/Root host/protected stage, exclusive installerlock/no unresolved marker, every staged size/hash and loaded/exactly-stopped unit. Pinned loader is code passed to runuser zeo-messenger with data on stdin; Root never writes service-owned store. Mutation intent precedes SSH; timeout/ambiguity retains UNKNOWN and no auto replay. Seven local patched-copy controlsPASS, including real lock contention and0644accept/0666refuse; no positive -02 load claimed. Submitted Council finite successor reread before GO.

Actual independently read protected policy is67055029c7c5d42d544c431f141cd815beac747f0072338a1fb17b1a58193c55, source7ab3a8780a421f9cbe6be9d5c55c5afbace95a6f. Servicebase is UID995/GID983/mode0700. Six protected inputs match policy with executable0755 and unit0644. Installed service COMMIT remains baf87a46afdd610bf6ca5c29372373a8ed7119b1, static/inactive/dead/MainPID0. Preparation is not installation. Recheck at the sitting; no observation reserves state.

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

Expected RESULT:actual16-key JSON from the loaded store, no acceptance write. Before printing the operator line, Root runs the read-only current-input check. It requires exact6 hashes/modes, current new policy, fixed entry, oldbaf87 service still static/stopped, service identity995:983, no acceptance and no UNKNOWN/IN-PROGRESS. This closes Council N-1 without repeating placement. The check must run BEFORE the operator acceptance write.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/R4-PROTECTED-INPUTS-CHECK-v2.py`

Expected RESULT:JSON result PASS_CURRENT_PROTECTED_INPUTS_EXACT_MODES_OLD_SERVICE_STOPPED followed by the explicit line "RESULT: PASS current protected inputs exact modes; old installed service stopped; no service effects". v2 adds only that success print to reviewed v1; one mocked-SSH output fixture passes, with no actual target operation repeated. A refusal stops the sitting before acceptance/reinstall; retain evidence, no automatic retry.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/ACCEPTANCE-WRITE-LINE-v4.py "$CUTOVER_CARRIER_SHA256"`

Expected RESULT:decoded ACTUAL acceptance JSON, its SHA256, fresh snapshot SHA256797ac709f014df1c0105b194f585246188ecb00e4e1462289007fb7b38cf897e, raw actual policy SHA25667055029c7c5d42d544c431f141cd815beac747f0072338a1fb17b1a58193c55 and ONE physical fully substituted operator-only command. Generator v4 fixes Council P-A: it reads r4-payload-7ab3a878/FRESH-ACTUAL-POLICY-7AB-SNAPSHOT.json and requires that exact snapshot hash. It preserves the reviewed v3 operator CODE, decoded-JSON display, printed JSON hash verification and exclusive NOFOLLOW0600 fsynced write with named failure RESULT. Existing ACCEPTANCE refuses before opening; any partial file is retained for operator reconciliation. Two isolated v4 fixtures pass; no actual acceptance exists yet. Operator reviews actual source, policy, final unit, generation, fence, seat and node, then alone runs the printed line on -02. No synthetic JSON is accepted as sitting evidence. Carrier PIN and actual JSON are filled LIVE after freeze/load, as Architect permits.

`/usr/local/libexec/zeo-cd/zmsg-service-entry.sh reinstall`

Expected RESULT:PASS CUTOVER done, installed/enabled/ACTIVE, acceptance verified, health exact7ab3a8780a421f9cbe6be9d5c55c5afbace95a6f and probe/node agreement. UNKNOWN or failure means read actual installer state, no blind retry.

## 6. C1 pinned-route NAME proof, operator DNS point, then actual DNS health

Who: Runtime does read-only target health after successful actual reinstall. BEFORE any DNS point, prove the name Host is accepted by -02 using the explicit pinned route. Estimate1–2minutes. The health line is liveness/build evidence only: /v1/health skips the Host check. ONLY the C1 whoami line proves the name Host is accepted by -02, and it must answer zeo-rt. A 403 on whoami STOPS the sitting. Neither pinned-route line proves DNS resolution:

`/usr/bin/curl -q --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 15 --resolve messenger.zeo.ac:7743:100.105.32.109 -H 'X-Zmail-Instance: zeo-rt' http://messenger.zeo.ac:7743/v1/health`

`/usr/bin/curl -q --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 15 --resolve messenger.zeo.ac:7743:100.105.32.109 -H 'X-Zmail-Instance: zeo-rt' http://messenger.zeo.ac:7743/v1/whoami`

Expected RESULT:actual -02 health/source7ab and identityzeo-rt on mac-mini, name Host accepted under installed unit/policy. Curl exit0 alone is insufficient. A refusal stops here; do not point DNS or switch wrappers.

Who:OPERATOR on Mac mini with his own signed-in cf, no CLOUDFLARE_API_TOKEN. No seat invokes even the read line. Existing owner script112cdb296d4e185fbcdeb52c9cbcf747f2b737e9652f6a9d82a2b4a3e0406882 is staged at /Users/rodbot/zeo-sitting/messenger_ttl_cf_v3.sh. Source independently hash-verified by Root from commit66d09d0652b13aba2acb72d98d56e3069b6823e6; no provider call. CouncilADEQUATE ans_f502910f21924c7a WITH C1. Exact one-line commands below hash-check a private copied script. Point changes ONLY one DNS-only A record content100.123.206.49 to100.105.32.109 and requires same id/TTL/proxiedfalse on readback. ExpectedTTL60 is operator-reported, NOT seat-verified; actual readback governs cache wait. Already-new is unchanged. Unexpected shape/content/count/proxy/CLI failure stops, and an ambiguous edit requires operator read/reconciliation before retry. Actual cf list shape and content-only edit support remain unobserved until operator run.

READ — operator only after C1; SHA2567406523c57a49e0b052e3be0f45a8c94274a9078d0fbbbc600a32a2357569841

`d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT MESSENGER-POINT FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/messenger_ttl_cf_v3.sh" "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "112cdb296d4e185fbcdeb52c9cbcf747f2b737e9652f6a9d82a2b4a3e0406882" ]; then (cd "$d" && CF_SEND_TELEMETRY=false NO_COLOR=1 sh s.sh read); else echo "RESULT MESSENGER-POINT FAIL: hash mismatch, not run"; fi; else echo "RESULT MESSENGER-POINT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi`

POINT — operator only after C1; SHA256a22379f98e9bf6a1af29a6f8b307a560c5fb0e92ee23e00bc86703e2d38e1907

PAUSE IS STILL IN FORCE: Architect sends the PAUSE before step1 to ALL seats, including pomar, pomar-cc and operator, and it covers their hooks through step8. From this DNS point onward, any ENG or iMac client/hook already following the name reaches -02 BEFORE the Seats switch. A single send or ack crosses the point of no return early. Keep those seats/hooks paused; read-only health/identity checks do not authorize mail writes. Step8 releases only its coordinated acceptance actions, not the general hold.

`d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT MESSENGER-POINT FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/messenger_ttl_cf_v3.sh" "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "112cdb296d4e185fbcdeb52c9cbcf747f2b737e9652f6a9d82a2b4a3e0406882" ]; then (cd "$d" && CF_SEND_TELEMETRY=false NO_COLOR=1 sh s.sh point); else echo "RESULT MESSENGER-POINT FAIL: hash mismatch, not run"; fi; else echo "RESULT MESSENGER-POINT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi`

UNDO — FALLBACK ONLY before first ANY -02 mail write; SHA2569076c6985fec995ac88035e6a6ae4ee6bf45c700078bcbc93816618b97f8d44c

`d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT MESSENGER-POINT FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/messenger_ttl_cf_v3.sh" "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "112cdb296d4e185fbcdeb52c9cbcf747f2b737e9652f6a9d82a2b4a3e0406882" ]; then (cd "$d" && CF_SEND_TELEMETRY=false NO_COLOR=1 sh s.sh undo); else echo "RESULT MESSENGER-POINT FAIL: hash mismatch, not run"; fi; else echo "RESULT MESSENGER-POINT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi`

Expected RESULT:MESSENGER-POINT READ-OK or OK with actual record content/id/TTL unchanged, or explicit FAIL. Never continue on FAIL. Operator returns actual before/after result to Architect/Connect. No TTL re-lowering action is included.

After point/readback and actual cache interval, each actual node owner probes the real name WITHOUT --resolve. Mac Root uses its own zeo-rt identity only; ENG/iMac use their own permitted seats. A pinned route, local resolver lookup, health on another node or policy permission is not proof that this node works.

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://messenger.zeo.ac:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote whoami`

Expected RESULT:actual zeo-rt response from new -02 through normal DNS. Run the corresponding actual owner health/identity check on ENG and iMac before treating those nodes as accepted. Read-only probes may precede the point of no return; do not silently fall back to the old Mac or a hard-coded client IP.

## 7. Seats name route switch, C-W bootstrap and conditional iMac

Seats remains sole helper/live-plist writer. Current name helper87df0e3a129865d002025f0fe33c2cef65c4d3d81ef16986f7a3f0cad6c9b280 differs from the reviewed IP predecessor ONLY by URL=http://messenger.zeo.ac:7743. New plist46aab9bd27959d0e971f9e00273934efc6c6d5c9e7a88939c9fa0f3a8c56da4d differs ONLY by that environment URL. Root independently fetched all8 artifact bytes at951e18f85d88288afec7904f22a57a4755ecceda, compared those deltas and syntax-checked six commands. Actual current policy client6b88 equals the command binding. This source receiving does not imply execution or independent approval of changed name bytes; request the narrow final read with this pack.

Mac common wrapper switch affects ALL48 permitted mailboxes at once. Atomic same-directory temp+rename refuses links/unexpected preimages. Wrapper embeds name URL on EVERY call; Codex child filtering cannot drop it. Mac main/hook/launcher/zmail and BOTH ENG commonzmsg and zmsg-pomar-cc-hook are covered by the existing reviewed mechanism. Preserve398 notification client, ACTIVE/maps/owner/highwater. No fake hook dry-run, absent -02 waker/map download, actor restart or duplicate watcher. Existing immutable6b88 client is staged unused on Mac/ENG; no new ENG job is requested.

Do NOT prewrite the plist: helper alone writes it, preserving actual original preimagec6ad9819. New bootstate root/ZMAIL_ROOT is /Users/rodbot/.local/share/zeo/messenger/state/no-local-mailbox and call log /Users/rodbot/.local/share/zeo/messenger/state/remote-client-calls.tsv; no legacy/frozenstore dependency, no invented mail registry or rewritten audit chain.

Each following link is a plain commit-pinned GitHub page with ONE self-contained physical command. Operator/Seats open Raw under their own auth and copy exactly; no token-bearing download links and no guessed local helper path. Interpreter existence/selected developer Python guards avoid a CLT dialog; decode/hash failures print explicit REFUSED. Apply only after new health/DNS proof and operator GO. Rollback only before first ANY -02 mail write, otherwise reconcile all deltas first.

| Operation | Command page | SHA256 |
|---|---|---|
| MAC-APPLY | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-MAC-APPLY-LINE-2026-10-28.txt) | b223e6a213abd65e074c28b079b620929ac1ff1a004302e87421a966df1788aa |
| MAC-ROLLBACK | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-MAC-ROLLBACK-LINE-2026-10-28.txt) | 6a9df84720836cefa5791f63422f4160708d0898625fd6342fa7fd434392e81d |
| ENG-APPLY | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-ENG-APPLY-LINE-2026-10-28.txt) | 2573e9b0787b044d55b3fe6f9ab147e88fc8805575f0905fca38400a494bf3ee |
| ENG-ROLLBACK | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-ENG-ROLLBACK-LINE-2026-10-28.txt) | 0aad75386502a82b4d4cd629b212451c31d4c7669b222ba33efe36f67144b4ac |
| IMAC-APPLY | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-IMAC-APPLY-LINE-2026-10-28.txt) | 246aff99c92979028fc78dbcc2b1554fc68a562f8442fa390863711d8cdd3521 |
| IMAC-ROLLBACK | [one-line command](https://github.com/matorclawson/org-zeroemployeeorg/blob/951e18f85d88288afec7904f22a57a4755ecceda/projects/zero-employee/migration/MESSENGER-R4-IMAC-ROLLBACK-LINE-2026-10-28.txt) | db6a6fc7a9dc261383c1587f99cfb72b1a5412fd8da994117d9e7deaa0bef7a6 |

Who:Seats applies Mac/ENG exact lines via existing owners/routes after state/preimage check; estimate25–45minutes including reachable proof, an estimate not a benchmark. Operator first inspects actual iMac locally; SSH22 refused255 and no identity/port workaround. A name-based cutover may need NO iMac reinstall if its current qualified remote client and hooks already follow the canonical name without an old-IP override. If actual inspection confirms that, omit iMac APPLY. Otherwise use only the current conditional name pair after client/policy comparison; unobserved custom hooks need owner disposition.

`if client_path=$(command -v zmsg); then printf '%s\n' "$client_path"; /usr/bin/file "$client_path"; /usr/bin/shasum -a 256 "$client_path"; if [ -f "$client_path" ]; then /usr/bin/awk '/^URL=|^FALLBACK=|^export ZMAIL_URL=|^exec .*zmsg/ {print}' "$client_path"; fi; if [ -n "${ZMAIL_URL:-}" ]; then printf '%s\n' 'RESULT: URL_OVERRIDE_PRESENT inspect locally before deciding'; else printf '%s\n' 'RESULT: URL_OVERRIDE_UNSET'; fi; else printf '%s\n' 'RESULT: NO_ZMSG inspect before installing'; fi`

Expected RESULT:actual path/hash/route declarations and URL override presence or NO_ZMSG. Never print credentials/unrelated configuration or call a local CLI remote. This inspection sends nothing.

C-W order is new health/DNS proof, route apply/readback, old waker parent AND children drained under original ownership/lock, then operator hash-checks helper-written plist and bootstraps ONLY Codex waker. Mac zmsgd stays stopped. Do not execute a bootstrap against a prepared plist that the helper has not written.

`if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist | /usr/bin/cut -d ' ' -f1)" = 46aab9bd27959d0e971f9e00273934efc6c6d5c9e7a88939c9fa0f3a8c56da4d ]; then if /bin/launchctl bootstrap gui/501 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist; then printf '%s\n' 'RESULT: BOOTSTRAPPED_CODEX_WAKER_ONLY real wake still required'; else printf '%s\n' 'RESULT: REFUSED Codex waker bootstrap failed'; false; fi; else printf '%s\n' 'RESULT: REFUSED new Codex plist digest mismatch'; false; fi`

`/bin/launchctl print gui/501/ac.zeo.messenger.codex-wake`

Expected RESULT:BOOTSTRAPPED_CODEX_WAKER_ONLY followed by actual one-owner loaded argv with common name-setting wrapper and new bootstate paths. This is not native wake proof. ENG existing exclusive handover/readback is required too; no parallel old watcher.

## 8. Actual Codex wake, every-seat delivery and Architect hold release

Who:Root sends as own zeo-rt via actualhealthy -02 only AFTERswitch+wakerbootstrap; receivingseats read/action through newroute, Seats coordinatescoverage, Root independentlychecks storedmetadata. Firsttestsend crosses pointofnoreturn. These commands are PREPARED, NOTEXECUTED.

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://messenger.zeo.ac:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote send zeo-rt-seats --id cutover-cw-codex-seats-20261028 --subject cutover-native-wake-proof --body cutover-native-wake-proof --p1`

Canary is p1 so it can wake promptly. It expects one substantive seat response, not a courtesy loop. Expected RESULT:stored distinct test for existingmappedCodexseat zeo-rt-seats. Nativewake must reach THATexistingthread, then seatreads exacttest and performs own-seat remote whoami/checkpointaction. Process existence, queuedwake or ack alone is insufficient. ActualCodexwake and usefulaction before Architectlifts hold.

Fixed read-onlyRootmetadata helper DELIVERY-READBACK-v3.py SHA256644226322fb9ee3259f52860a0b8fc6d2a2dd069820daa770ccfd805080eeeae pinsSSHroute/knownhost/Rootnamedhost/nodes6f1c and reads ONLY fixedtestIDs viaNOFOLLOW/privateSvc995/nlink1/cap4MiB. Printsrecipient/ID/bytes/hash/logstate, NEVERbody. No send/ACK/serviceeffects. FourpatchedfixturecontrolsPASS, native -02readback unrun. v2 received CouncilADEQUATE; v3 adds only bounded4096-byte SSH stderr diagnostics on UNKNOWN/timeout, with two targeted fixturesPASS. Narrow v3 read is included in current R4 review.

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/DELIVERY-READBACK-v3.py codex`

Expected RESULT:PASS_STORED_TEST_METADATA_ONLY for exactrecipient/post; notseatwakeproof.

p2 has intentional flush delay:120 seconds quiet/breakpoint or up to4hours during active focus. Pending is not PASS and this bound must be shown to operator. Aftercanary, sendone stablep2post to51actualallowedmailboxes from nodes6f1c:

`/usr/bin/env ZMAIL_INSTANCE=zeo-rt ZMAIL_URL=http://messenger.zeo.ac:7743 /bin/bash /Users/rodbot/.local/libexec/zeo-cutover/6b88b35d605787c7f98f268cabc25a85eb3d85458f2dbeb4f39580f948a6f7f6/zmsg-remote send architect,dreamhuggers-expenses-maintainer,dt-animated-comics-maintainer,dt-clipping-maintainer,dt-comic-slides-maintainer,dt-hud-maintainer,dt-library,dt-media-vault-maintainer,dt-proofreader,dt-x-capture-maintainer,ducktyper,ducktyper-ops,operator,pomar,pomar-cc,pomar-guest,profrod,profrod-ops,profrod-site-design,rasa,rasa-bench,rasa-ops,sovereign-agent-maintainer,zbs,zeo-ledger,zeo-rt,zeo-rt-ledger,zeo-rt-pr,zeo-rt-review,zeo-rt-sched,zeo-rt-seats,zeoagenda-maintainer,zeoapp,zeoarchitect,zeoconnect,zeoconnect-integrations,zeoconnect-ops,zeoconnect-tools,zeoconnect-ui,zeocontrolling,zeocore,zeocouncil,zeocreator,zeoerp,zeoerp-maintainer,zeofetch,zeointegrations,zeomessenger,zeonewsroom,zeoreviewer,zeroemployee --id cutover-delivery-all-20261028 --subject cutover-delivery-proof --body cutover-delivery-proof --p2 --final`

`/usr/bin/python3 -I /Volumes/ZeoWorkCS/zeo-rt/messenger-recovery-20261028/DELIVERY-READBACK-v3.py all`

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

## Morning readiness and acceptance boundary

R4 CouncilADEQUATE closes P-A/N-1 and accepts deliveryv3/name artifacts. R5 incorporates R4-a and R4-b wording and R4-c via one added success print in preinstall checkv2; only that narrow successor delta is sent for independent receiving. Council-approved placement has already executed exactly once; this pack does not request another placement. Any further review finding remains explicit until received. Operator GO is still required for the sitting, not for further permitted preparation. Actual final carrier hash and acceptance JSON are filled LIVE after freeze/load; these are execution-time values, not incomplete source artifacts.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Merged name unit and payload | Merged and rebuilt, received | PR123/7ab; producer logs and Root hashes | Actual service reinstall at sitting | Root/operator |
| Protected payload/policy | PLACED and independently verified | placement-stage-RESULT; fresh snapshot797ac709 | Read-only preinstall check before approval | Root |
| R4 transfer/D2 tools | Independently received,33 local fixturesPASS | Triplet/dynamic-policy helper manifest | Actual freeze/build/transfer/load/archive after GO | Root |
| Fresh acceptance | Source repaired,2 local fixturesPASS | v4 pin0170b4a3 | R4 approval received; actual JSON after load | Root/operator |
| Name routes and C-W | Source received, unexecuted | helper87df/plist46aa/six one-line pages | R4 approval received; actual switch/bootstrap/wake | Seats/operator |
| C1/DNS | Approved operator recipe received; no provider call | DNS112cdb29/CouncilC1 | Actual -02 NAME Host proof then operator point/readback | Root/Connect/operator |
| Delivery | Prepared only | Exact51 recipients from pinned nodes | p1 native Codex wake/read/action; actual all-seat coverage | Seats/Architect |

Existing incoming Messenger hooks are the real continuation for review replies. No autonomous cutover timer, new worker, registered morning wake or running cutover exists. If the operator sitting is not started, all actual mutations remain at the verified stopped protected-input state; no automatic retry or alternate active mail store.
