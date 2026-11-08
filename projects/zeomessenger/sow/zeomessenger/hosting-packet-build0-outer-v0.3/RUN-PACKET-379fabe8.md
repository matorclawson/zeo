sow: ZEOMESSENGER-SOW-31 / zeo-rt-SOW-734

# BUILD0 outer v0.3 (records 379fabe8, council ADEQUATE): the supported -02 run packet

Written 2026-10-21 for Root's receiving (zeo-rt-SOW-734 / SOW-31). Messenger is the sole OUTER writer; Root runs every verb in its window. NOTHING here was run; no effect on -02 happened. The council verdict (record sha256 9120b69d...) is for the script af5f32d9; the installed bytes differ by ONE line, the release step below.

## 1. Release bytes (built on the Mac mini, not on -02): /Volumes/ZeoWork/zeomessenger/tmp/build0-release-379fabe8/
| file | installed at | owner mode | sha256 |
|---|---|---|---|
| build0-outer-v03.sh | /usr/local/libexec/zeo-cd/build0-outer-v03.sh | root:root 0755 | b3e59c24ba8836c9968c9d008115463ad51ccd0b74e9619b7d39093c9c4f6a07 |
| b0-pins.sh | /usr/local/libexec/zeo-cd/b0-pins.sh | root:root 0644 | 2d21ea34a4dbb4ce7797d9be6df8f5eb2f0b27003e2affb6efa42b788f677740 |
| inner-pins.conf | /etc/zeo-cd/build0-v03/inner-pins.conf | root:root 0644 | 68d40a9e2f31d78132a1d3c4dce833ef4e9bdb4ea66ec063b98fbedcf4f4f9e8 |
| inner-pins.conf.sha256 (65 bytes: the line above for inner-pins.conf, then LF) | /etc/zeo-cd/build0-v03/inner-pins.conf.sha256 | root:root 0644 | b334cfffde254ea725fb2ddff5c821ee85506aa62aa9764d53b826bcfda31270 |
Release step (the ONLY difference from the council-reviewed script, sha256 af5f32d955375ce3d8cb58b59ed4175f17451a4fbdcc1fe57f68480408d2e2b9): `sed "s/^B0_PINS_SH_SHA256=__B0_PINS_SH_SHA256__\$/B0_PINS_SH_SHA256=2d21ea34a4dbb4ce7797d9be6df8f5eb2f0b27003e2affb6efa42b788f677740/"` on line 44; verified: exactly one line changed. Every directory above must be root-owned without group or other write, no symlink, one hard link per file (the script checks all of it).
inner-pins.conf is MY transcription of Root's contract-v5 r4 (52 fields; worker 36c73536, helper 950f9f26, harness a0a10c38, interpreter d1b87c36..., schema zeo.runtime-build0-result/v5). Root, as the data owner, confirms or corrects it BEFORE installation; any byte change changes the three shas above (I rebuild the table on request in minutes).

## 2. Inputs: the ten files, in /usr/local/libexec/zeo-cd/build0-v03-inputs (root-owned, 0644, regular, names exact)
runtime-build0-worker-v5.CANDIDATE.py 23986 B 36c73536e04f531d...efac; source.bundle 32144718 B a48e992f...0742; runtime-module-download-seed.tar 65495040 B dabb5d6a...69a4f; module-seed-manifest.json 21916 B df965284...2d2020; relay-conformance-v3.sh 4540 B a0a10c38...3a46; relay-json-normalizer-v1.py 6551 B 950f9f26...fe51; relay-conformance-golden-v2.txt 6707 B 8bd1ae08...6ed84; go1.27.0.linux-arm64.tar.gz 66988980 B 51798d2c...9bda; linux-go-official-pins.json 576 B 4cb74b1a...78a; goroot-archive-manifest.json 3565667 B 2935ed89...1ecda1f71 (full hashes in inner-pins.conf, which is the authority). Origin: the three v5 files from Root's r4 source directory; the other seven are the unchanged d994 inputs. `prepare` verifies all ten by length and sha256 before any effect.

## 3. Preconditions on -02 (all checked by `prepare`; any miss is exit 2 before an effect)
hostname zeo-internal-production-02; root; python3 >= 3.11 whose resolved binary sha256 equals d1b87c365d0cf5a985cfedfc227ff613a5bc6ff56e841202eb9330d263bbeee9 (the reviewed literal; not derived from the host); git installed (no package is installed by the outer); systemd-run, cgroup controllers cpu, memory and pids enabled for system.slice; free space under /home >= 12 GiB (hard floor 2 GiB while running); no user build0, no /home/build0, no /var/lib/zeo-build0-v03 (a leftover from v0.11, /root/build0, is a different path and is not touched).

## 4. Run lines (Root's supported route; ONE argument each, in this order; each prints a last line RESULT: ...)
1. `/usr/local/libexec/zeo-cd/build0-outer-v03.sh prepare` expect `RESULT: PASS build0-outer-v03 prepare: ten inputs verified ...`. Creates the state directory, the throwaway account build0 (uid recorded), its home, the telemetry file, stages inputs read-only, extracts Go (modes kept). About 10 minutes.
2. `/usr/local/libexec/zeo-cd/build0-outer-v03.sh build` expect `RESULT: PASS build0-outer-v03 build: the worker exited 0 ...`. Runs the worker once in a transient unit (no network, 200% CPU, 85% memory, 512 tasks, 4 MiB log bound, deadline 4500 s). The call can last up to 4500 s plus margin: the route must allow >= 4800 s of wall time.
3. `/usr/local/libexec/zeo-cd/build0-outer-v03.sh check` expect `RESULT: PASS build0-outer-v03 check: ...`; it writes /var/lib/zeo-build0-v03/check.receipt. PASS is NOT acceptance.
4. Root writes /etc/zeo-cd/build0-v03/receiving-receipt (root:root 0644, exactly three lines, LF-terminated, no CR): `check_receipt_sha256=<sha256 of check.receipt>` then `custody=confirmed` then `quiescence=confirmed`. Then Root copies off the retained evidence it wants (see 5) BEFORE step 5, because wipe deletes the work root.
5. `/usr/local/libexec/zeo-cd/build0-outer-v03.sh wipe` expect `RESULT: PASS build0-outer-v03 wipe: removed exactly what prepare created ...` (account, home, staged inputs, Go; cron.deny/at.deny restored). The original, receipts and hashes in /var/lib/zeo-build0-v03 are kept.
Exit codes: 0 pass; 2 refused before any effect; 3 HOLD (effects possible, evidence kept, nothing replayed: read the host, do not re-run build); 1 failure after effects began (the account is locked and a numbered hold receipt is written; wipe accepts a hold receipt named by Root's receiving receipt). Never run build twice: an existing original refuses it.

## 5. What the run returns and where
Report /home/build0/work/runtime-build0-result.json (schema v5; strict checks: 27 steps with integer exit 0, python_binary_sha256 = the literal, normalizer_sha256 = helper 950f9f26, two builds equal); binaries /home/build0/work/run-1/out/zeo-linux-arm64 and run-2/out/zeo-linux-arm64; transcripts /home/build0/work/logs/native-conformance-transcript.stdout and .stderr; the outer's evidence /var/lib/zeo-build0-v03/{original/ORIGINAL, receipt.txt, closure, check.receipt, worker.out, worker.err, hold.receipt.N}. The Linux relay binary is run-1/out/zeo-linux-arm64; ITS PIN AND ADOPTION ARE ROOT'S (the lift and shift needs it).

## 6. Not claimed
No run on -02, no loader or stdlib closure of the interpreter, no equivalence of the Linux relay beyond the worker's native conformance, no adoption, no install of any service. Two guards cannot be tested without real root (SRC = custody directory in production; the python pin at build); the council accepted that as a documented limit.
