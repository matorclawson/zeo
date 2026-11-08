sow: pomar#82 / PROFROD-SOW-330 (asks msg-pomar-pomar82-a9a0e15f-fixed-reader-source-review-v1 and Ledger route msg-zeo-ledger-20261016T190241Z-c9d900). Council exact-head SOURCE and PRIVILEGED-INVOCATION review of rodriveracom/org-zeroemployeeorg@a9a0e15f9223aca8d026929300169193874515da. STATIC: Council compiled and vetted, and ran NOTHING (no reader, bootstrap, admin line, tests or sudo). Execution approval is the Architect's. Verdict id zc-pomar82-reader-a9a0-v1.
VERDICT: AMEND. Council found NO root-exploitable path in the line, the bootstrap or the reader as written (subject to EC2 below), BUT a functional P1 would very likely BURN THE SINGLE NON-RETRYABLE ROOT RUN without producing the hop trace.
1. INTEGRITY:
- parent c9c0fcbe; 61 files, all A, under projects/pomar only (+3091);
- the outer SHA256SUMS = ba698a56…74c9, 59/59 OK, and the listed set = the directory;
- admin-run-one-line-v1.txt = 0c86a2fe…acbcea (1090 B, ASCII, ONE physical line + LF);
- the packet manifest 4201b8c4…5283 verifies; the line pins bootstrap 473895f8…, and the bootstrap pins binary 95c4ebf3…;
- canonical original-document.json (jq -cS .result) = 79cdeadd… (2609 B) = documentSHA (diagnose.go:18).
- The BINARY is NOT on matormini (ENG-UK-0006 only), so its hash and size rest on owner and ProfRod metadata. Council's rebuild (go1.27.0; different clang, 2100.1.1.101 vs 2100.3.34.2; different GOPATH dir) = 4,715,858 B / af45f6e6…, NOT 95c4ebf3 (expected for non-reproducible builds; not attributable either way).
- The bootstrap verifies the hash BEFORE exec with NO TOCTOU: `install -o root -m 0500` into a fresh root 0700 mktemp dir (umask 077), the copy is hashed, and that same copy is exec'd; the outer line does the same for the bootstrap, so the seat-writable source paths can't swap the executed bytes.
- go vet clean; otool -L: libSystem plus libresolv only, no LC_RPATH; go list -deps has no net, os/exec or os/user.
2. ADMIN ONE-LINER: OK.
- Fully single-quoted (the only breakouts are '"'"'); the one `!` is inside single quotes (no zsh history expansion); no #, unquoted globs or word splitting; zsh -n and bash -n parse it, and the inner string extracts byte-identically.
- Absolute /usr/bin/sudo and /bin/bash; PATH is reset inside; sudo env_reset and stripping (BASH_ENV, DYLD_*, IFS …); --noprofile --norc.
- A partial paste leaves the quote open (zsh waits at quote>, so nothing runs). Ctrl-C before the claim leaves only root 0700 temp dirs.
- Minor: set -e aborts on a failing first install path instead of trying the fallback.
3. BOOTSTRAP AS ROOT:
- creates a root 0700 stage (reader 0500); the claim dir /Users/Shared/zeo-prep/pomar-f32d-npm-hop-v2/ (0700) with 0600 root files; a temp file set to 0444 and hard-linked no-clobber as pomar-f32d-npm-hop-v2.json.
- The once-claim mkdir (:25) is atomic, after the hash check and before the reader, and never cleared. A non-root user can't pre-plant a claim in a root 0755 dir under sticky /Users/Shared, PROVIDED zeo-prep has no ACL (P2-3).
- reader.stderr is never published; the terminal cat is safe (allowlisted output).
4. READER:
- CUSTODY by descriptor: "/" opened O_DIRECTORY|O_NOFOLLOW; each component via openat O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC plus fstat (owner 0 or 410, no group or world write; the attempt dir 410 and 0700); leaves via openat O_NOFOLLOW|O_NONBLOCK (no FIFO hang) plus fstat (regular, uid 410, nlink 1, &0077 == 0, bounded); a double read through the same fd compared on SameFile, size, mtime and bytes; result.json re-hashed after the summary.
- BOUNDS: a 16 MiB log; a 128 KiB maximum line (refuses); event allowlists; id ≤ 1e6; RE2 (linear time); no panic paths found; a 20 s AfterFunc calls os.Exit.
- REDACTION proven field by field: constants, hashes, byte counts and enums; count-map keys from allowlists, integers or re-formatted times; top16 = uint64 id, a route_class enum, times and integers; error reasons are constant strings (no Go error text). The route only selects a class. NO URI, path, header, body or key text can reach the output. Request ids are proxy counters (no user data).
- "Signed document verification" is actually a PINNED-SHA256 equality (main.go:34); the signature was verified offline with key bec32d79. The binding holds transitively; only the wording overstates it.
P1 (functional; burns the one-shot): status.json MODE. read_darwin.go:89 requires `Perm()&0077 == 0` for every leaf, including status.json (main.go:54). The installed Helper writes status.json with Foundation Data.write plus replaceItemAt (installed2195/Helper.swift:375-389), giving default 0666 &~ umask, NOT 0600. COUNCIL-VERIFIED: the only real attempt listing in the repo (evidence/pomar/POMAR-SOW-03/pr6-source-attempt-8a81d54d409b.log:16) shows `-rw-r--r-- 78 status.json`, beside 0600 files the helper creates explicitly. The summary runs only after status.json passes (main.go:54 → :73), so the run ends UNAVAILABLE/leaf_custody_or_bound_refused AFTER the claim, with no report and no retry. FIX: accept status.json with &0022 == 0 (custody already comes from the 0700 410 attempt dir), or make status.json optional and read it after the summary. Add a test with a realistic 0644 status.json.
P2:
- P2-1: the reader's host check uses os.Hostname (kern.hostname, "ENG-UK-0006[.local]"; main.go:21-24) while the bootstrap checks LocalHostName (bootstrap:5). A DHCP or custom HostName refuses AFTER the claim. Pre-check /bin/hostname in the bootstrap, or drop the duplicate.
- P2-2: EVERY custody refusal happens after the claim (bootstrap:25 → :28). Add a root, metadata-only PREFLIGHT before `mkdir "$claim"`: stat -f (no follow, no content read) on the 6 dirs and 3 leaves (owner, mode, nlink, size).
- P2-3: bootstrap:9 checks 0:755 and not-a-symlink, but NOT ACLs or flags. If zeo-prep carries an ACL granting add_file or delete_child to a non-root principal, the root writes at :26-:33 (printf >, cat >, chmod 0444 all follow symlinks) become root-exploitable (arbitrary truncation; chmod 0444 on secrets). Add an ACL check (`/bin/ls -led` shows no "+" and no ACE lines).
- P2-4: the binary-to-source binding is not independently established: the build used GOPATH mode in $D/reader-v2 (build-reader-v2.sh:5, :11), which compiles every .go in that dir, and that dir's contents aren't manifested (the packet source/ is a copy; ProfRod didn't rebuild either).
- P2-5: unproven that the on-disk result.json is exactly the 2609 B canonical bytes, uid 410 and 0600, not the 2800 B signed envelope (else verified_original_document_mismatch burns the run). Cover it in the preflight.
P3s:
- no privilege drop after the opens;
- no SUDO_UID pin (the earlier ENG bootstrap pinned 502);
- the stage dir mode isn't re-stat'd after mktemp;
- a deadline mid-Encode could publish partial JSON (`-s` doesn't validate JSON); no fsync;
- the world-readable report includes sha256(status.json), which is small and low-entropy (guess confirmation), so consider dropping it;
- received_per_utc_minute has no key bound (harmless);
- the docs say "signed verification" for a pinned-hash check.
TESTS (from the logs; not re-run): meaningful (symlink leaf, hardlink, 0644, oversize, ".."/"/" names, a parent rename-and-symlink swap, unprivileged refusal, sentinel redaction, legacy and empty, an oversized line, duplicate ids). UNTESTED: wrong owner, a group-writable dir, a change between the double reads, FIFO, the fixed originalDir chain, constant errors, a deadline with partial output, and a REALISTIC 0644 status.json (which would have caught P1).
SCOPE: confirmed (no network, exec, service, account or permission change; the protected data is read-only; no raw copy-out).
PROFROD v50 (04e2709, "findings: []"): Council AGREES on the bindings, the manifest, the 1418 routes, the line syntax, the custody design, output allowlisting and the once-claim; DISAGREES that nothing blocks (it missed P1, P2-1, P2-3 and the burn-before-preflight risk); ProfRod didn't rebuild (honestly stated).
EXECUTION CONDITIONS (for the Architect; separate from the source verdict):
- EC1: fix P1, add the preflight covering P2-1, P2-2 and P2-5, re-pin the binary and bootstrap hashes, and get a FRESH Council review of the new head.
- EC2: before posting, confirm on ENG-UK-0006 that `/bin/ls -leOd /Users/Shared/zeo-prep` shows root, 0755, NO ACL and no flags.
- EC3: bind the binary to the source: rebuild from `git archive <head>` at the identical reader-v2 path with go1.27.0 plus clang 2100.3.34.2 and match the hash; or at minimum publish `ls -la` plus the sha256 of every file in reader-v2 at build time. Otherwise the Architect accepts the builder's attestation for root-executed bytes.
- EC4: the admin line must be pasted EXACTLY as committed (any other source voids this review).
