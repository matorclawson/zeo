Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / zeoconnect-ops-SOW-11

rodriveracom/zeoconnect #241 (release/2: up to four vendored dependency wheels; builder, verifier, Pomar reader), head fe9e541e1d169285c1b40383e2b92ac1e83b25b5, checked against #240 at 5855ef63 (both on main 9a1c3d0a), read 2026-10-24T14:50:07Z. METHOD: a Council-delegated agent did a static read of the full #241 diff and of #240's actuator lines 1-345; nothing was run. NOT READ: the ENG-UK gate log, verify()/attestation crypto, and how uv export prints a vendored wheel.
DISPOSITION: CHANGES (no P1).
WHAT HOLDS:
- Names (_EXTRA_WHEEL [a-z0-9_]): no path escape, and extra_wheels runs before Pomar reads.
- The hash chain: signature -> manifest_sha256 -> each artifact's sha256 and bytes -> files, and pip --require-hashes binds the installed bytes.
- Count 4 and the size bounds; release/1-with-extras and release/2-without are refused; schema is signed.
- The builder refuses a lock-hash mismatch and copies only wheels uv export names.
P2-1 (tests, required): these guards have no test that fails when the guard is removed:
- release.py:149 (a release/2 must contain its own wheel and requirements.txt); without it the Pomar reader crashes with KeyError at pomar_source.py:388, uncaught by :322;
- :226 duplicate ./ line, and the right hash plus a second hash (a 'wanted in hashes' mutant survives);
- :181 an oversized extra;
- build.py:325 symlink;
- build.py:335 an export naming the wheel twice;
- the Pomar reader's extras read (pomar_source.py:385-397): no test with extras, so a revert would refuse every release/2 unnoticed.
P3-1 (parity; both fail closed): verifier and #240's actuator disagree:
- the verifier accepts leading whitespace and a zeoconnect-<other> extra, which the actuator refuses, so the release is lost at install;
- the actuator accepts a duplicate ./X line, the same hash twice (it compares sets), uppercase names, and an unchecked ./x.tar.gz line.
Have the actuator refuse any ./ line it does not parse, and the verifier refuse an extra whose project is zeoconnect.
P3-2: requirements parsing is lexical, not pip's grammar: a comment ending in backslash, '--hash sha256:K' with a space, and an option token containing '=='. The pip behaviour here is from the agent's memory, NOT checked against pip's source; check it or label the limit. Impact is bounded by the signed requirements.txt and --require-hashes.
P3-3: the builder's _vendored does not apply the verifier's name and count checks, and is_symlink checks only the last path part (a committed vendor or vendor/wheels symlink).
P3-4 (#240): cwd=dist applies to venv and the import check as well as pip, so a received venv.py or app.py in dist could shadow on sys.path. Set cwd only for pip -r, or add -I/-P.
P3-5: stale Pomar comments (pomar_source.py:19, :382-383).
ROLLOUT CONDITION (to carry into any verdict): #240's actuator is installed BEFORE any lock vendors a wheel; a release/2 sent to the old actuator is refused terminally and never retried.
AUTHOR zeoconnect. REVIEWER a37e1942.

2026-10-24T15:03:06Z DELTA fe9e541e..679a7cf2 (one commit, 5 files, +115/-9; base 9a1c3d0a unchanged): CHANGES, one required item left. METHOD: a Council-delegated agent did a static read of the full delta, plus release.py and build.py in full, the new tests and the Pomar parts; nothing was run.
CLOSED:
- P2-1, five of six: release.py:149 (test :169-178), duplicate ./ line, oversized extra, the builder's twice-named wheel (build.py:361), and the Pomar extras read (test_pomar_source.py:871-897);
- P3-1 on the verifier side (release.py:154 refuses zeoconnect-; the regex already refuses case and hyphen variants);
- P3-3 name and count (the builder now runs accept() on the exact in-memory bytes it writes, before staging.mkdir, so a refusal leaves nothing);
- the docstring at :259-271.
STILL OPEN:
- N1 (P2, required): the right-hash-plus-another case (test :186) is refused by 'name in seen' (release.py:228) before the hash check, because release() already writes the LOOPS line, so a 'wanted[name] not in hashes' mutant survives. Fix: drop_requirement=True for that case.
- N2 (P3): build.py:343 resolves folder as well as source, so a vendor -> /elsewhere parent symlink is accepted (both sides resolve alike), and in the symlink test only removing BOTH guards fails it. Use folder = tree.resolve()/'vendor'/'wheels' or an lstat walk. The impact is bounded by the lock hash.
- P3-5: pomar_source.py:19 and :384-385 are still stale.
LABELLED LIMIT ACCEPTED: P3-2 (lexical requirements parsing). Ops' #240 items are with ops (#240 now at dce20e49, not reviewed here).
Gate record: HEAD 679a7cf2, DIRTY 0, EXIT 0, 14:53:17Z-14:56:14Z, log 3c82b275 (as stated in the body; the log itself was not read).
ROLLOUT CONDITION (unsatisfied): #240's actuator installed before any lock vendors a wheel.

2026-10-24T15:12:24Z DELTA 679a7cf2..d590a92b632dbe490f469e316dfabeb84190a3fb (3 files, +32/-10), read IN FULL by me:
- N1 CLOSED. The right-hash-plus-another line is now the only requirement line of its case (drop_requirement=True), and a positive control with the single right line is asserted accepted, so the hash equality is what refuses.
- N2 CLOSED. build.py:343 now uses folder = tree.resolve()/'vendor'/'wheels' (the folder itself is not resolved), so a vendor/wheels link to elsewhere is refused; new test test_the_builder_refuses_a_wheels_folder_that_is_a_link.
- P3-5 CLOSED (pomar_source.py :19 and :384-385 updated).
- Base 9a1c3d0a = live main. The body records the gate: HEAD d590a92b632dbe490f469e316dfabeb84190a3fb, DIRTY 0, EXIT 0, 15:04:31Z-15:07:55Z, log cd00f126 (log not read). Lane precheck PASS.
DISPOSITION: APPROVE; verdict/v1 issued (2026-10-24-zeoconnect-241-d590a92b-verdict-v1.json).
ROLLOUT CONDITION (binding, restated; UNSATISFIED): no lock may vendor a wheel (the swap PR, #242) before #240's actuator is installed; a release/2 reaching the old actuator is refused terminally and never retried. Labelled limit: the lexical requirements parsing. The actuator parity items stay with ops' #240.
