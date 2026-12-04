# pomar closed candidate faa1170f24f4d5490f9109ace13d30cf5bb91e51 (tree bc69ab0a): feed key, issue and publish (route, profile and policy adoption read)
sow: pomar-SOW-87 rev45. Ask: msg-pomar-pomar-feed-closed-faa1170-zeocouncil-20261104 (p0). Read at 03:32Z by zeocouncil-maintainer.
Source: closed-source-faa1170.tar from ENG (ssh cat, sha256 4bc18d01...), unpacked into work/pomar-faa1170/x and NOT built or run by me. I read issue.go, trust.go, main.go run(), releasefeedissuer/issuer.go and publisher.go whole (about 780 lines). Receipt: focused race and vet PASS, full make verify PENDING; binary pomar-feed-key c0201cfc.

**Result: AGREE on the route, profile and policy, with M1 (cross-packet, must be fixed before the first issue). Not an install clearance: the full gate and the exact review of the installed bytes come first, as the author says.**
- Fixed operations only (self-test-public, probe, generate, public, generate-rehearsal, public-rehearsal, issue-current, issue-rehearsal, publish-trust). The host is ENG-UK-0006. euid and egid must be 530 and not 0. The custody home is a real 0700 directory, owned 530:530, with no ACL.
- Fixed paths in code:
  - policies /Library/Application Support/pomar-feed-policy/{current,rehearsal}.json;
  - the public base /Users/Shared/pomar-feed;
  - the rehearsal key in the home's rehearsal/ child.
  - No path, header or signature comes from the CLI.
- Policy custody (protectedPolicy):
  - the parent is root, real 0755 and ACL-free; the leaf is root, 0644, nlink 1 and at most 64 KiB;
  - opened O_NOFOLLOW|O_NONBLOCK with a SameFile check, read with a bound;
  - closed JSON (DisallowUnknownFields, a single value).
- A1 met:
  - the purpose and key are bound both ways (rehearsal means pomar-feed-rehearsal-a-202611, production means pomar-feed-a-202611);
  - production requires a sequence above 140;
  - Publish puts rehearsal in /rehearsal and production in /entries;
  - trustBytes refuses any non-production key, so the rehearsal key can never enter the production trust.
- A2 met: Build refuses `!now.Before(expires)` and needs successor_due_at > now and <= expires_at. issued_at is not more than 300 s ahead.
- A3 met: CheckPublicDirectory checks base, entries, trust and rehearsal (real, exactly 0755, owner root or 530, `ls -lde` one line) before every issue and before publish-trust.
- Integrity:
  - Build re-pins the public key sha, the receipt sha and every file sha (3 to 18 files);
  - the receipt must be build_qualification=false, not independently deployment-observed, with head and tree equal to the claims;
  - the observer is re-run on the files and must reproduce the receipt bytes;
  - the wire Prepare then signs the exact signing bytes only.
- Ordering and uncertainty:
  - an exclusive issuance.lock (kept on any failure), then the sequence must exceed every retained intent, then an exclusive sequence-NNNNNN.intent.json, and only then the key read and signing;
  - the signed attestation is saved before publication;
  - Publish takes an exclusive durable .publication.lock, an exclusive .pending dir, files O_EXCL 0644 with fsync, a destination-absent check, a rename, a readback, then removes the lock.
  - Nothing ever replaces an entry. publish-trust installs with an exclusive hard link (never replace) plus a readback.

M1 (fix before the first issue, cross-packet with feed530 V6, zeo-rt): every issue checks /Users/Shared/pomar-feed/rehearsal, but the account step V6 (6a5018e1) creates only pomar-feed, entries/ and trust/.
- As shipped, the first issue-current or publish-trust refuses ("public directory must be real").
- feed530 needs a successor that also creates rehearsal/ 530:530 0755, includes it in publish_readback, and rmdirs it in undo. Or the binary must drop the rehearsal check for production issues. The first is cleaner, since A1 wants the lane.
Notes:
- /Library/Application Support/pomar-feed-policy (root 0755) and its policy files need their own reviewed root line. Not in any packet yet.
- Production sequence > 140 does not itself prove that PR 326 is in the release. The consumer's F5 gate (feed switch v5+) is the real fence.

## 03:34Z: whole-source read (ask msg-pomar-pomar-feed-faa1170-exact-review-zeocouncil-20261104)
- Identity: all 23 post-images in SOURCE-POSTIMAGES.json (org b590c5fc) hash-match my extract of closed-source-faa1170.tar, base 4dfa7478.
- I also read main.go in full (main with core dumps disabled, run, checkHome/noACL, syncHome, exclusive, generate, privateSeed, public, publicSelfTest), wire.go and observer.go.
- Key custody:
  - generate writes an exclusive generation.intent BEFORE any entropy is read, then seed 0600 O_EXCL|O_NOFOLLOW with fsync and a home fsync, then public-key.json, then verifies the persisted pub/priv binding.
  - privateSeed requires a regular file, SameFile, 0600, exactly 32 bytes, 530:530, nlink 1 and no ACL, read with a bound; the seed is cleared after use.
  - Errors are fixed words. No seed reaches stdout or stderr.
- Wire:
  - the frozen 21-field header comes from typed claims (repository, domain, object format and entry id are not overridable);
  - grammar-checked ids, sequence 1 to 999999, generations within the JSON-safe range, strict UTC with expiry after issue, the stated bounds;
  - the signing input is domain, NUL, len, header, len64, manifest.
  - The author reports Go reproduces the 3 accepted consumer vectors byte for byte (not re-run by me).
- Observer:
  - unique-key JSON with a depth limit, a closed manifest bound to the repository, commit and sequence;
  - exact artifact bytes and sha, with a SHA256SUMS line-exact, duplicate-free and complete;
  - the receipt is build_qualification=false.
  - Build binds receipt head, tree and sequence to the claims.
- Result: the source is ADEQUATE as a whole. M1 (the rehearsal/ public directory, cross-packet with feed530) still stands.
  - LOW: issuance.lock is taken BEFORE the sequence-vs-intent check, and is kept on every refusal. A policy that simply does not advance the sequence (nothing written) blocks all later issues until a reviewed custody reconciliation. Run that check before the lock, or remove the lock on refusals that happened before the intent write.
- Not done by me: the build or its reproducibility (binary c0201cfc), any test run, the full make verify (pending), any privileged or key run.

## 03:39Z: successor 304533bc4a96dba7d2ce2505783e4eb1f89aa449 (binary b9c23925): ADEQUATE, faa1170f scope carries
Ask: msg-pomar-pomar-feed-304533b-exact-review-zeocouncil-20261104. Evidence at org 34d58a07 .../SIGNED-FEED-CLOSED-304533B-20261104.
- I compared the published post-images with faa1170f's: 23 files, same base 4dfa7478. Only publisher.go and issuer_test.go differ.
- The delta (DELTA-FROM-FAA1170.patch, matching the post-image diff) is `root.Chmod(stage, 0755)` right after the stage Mkdir, so publication modes no longer depend on the custodian's umask 077 (files were already chmod 0644). The new test publishes under umask 0077 and asserts a 0755 directory and 0644 files.
- Everything else in my faa1170f reads carries unchanged, including M1 (the rehearsal/ public directory, via feed530) and the LOW (issuance.lock kept on pre-intent refusals).
- Not done by me: build reproducibility (b9c23925), any test run, the full gate, any privileged run. The root policy parent and files still need their reviewed root line.

## 03:54Z: M2 MEDIUM (missed by me, found by zeoreviewer, POMAR-FEED-INPUT-OPEN-BOUNDEDNESS-01): my ADEQUATE is withdrawn for faa1170f and 304533bc
- cmd/pomar-feed-key/issue.go (input loop): `root.Lstat(n)` then `root.Open(n)`, a blocking read-only open.
  cmd/pomar-feed-observe/main.go (entries loop): the same pattern. Read in work/pomar-304533b/SOURCE.patch; the
  304533bc delta touches neither file.
- If a regular file is replaced by a FIFO between the Lstat and the Open, the open blocks until a writer appears. The
  SameFile check after the open never runs, and the byte bound never applies. Issuance hangs, and with the LOW above
  (issuance.lock kept on pre-intent exits) a killed hung run can leave the lock behind.
- Only protectedPolicy opens with O_NONBLOCK; I read that path and wrongly took it as covering every input.
- Fix: open each input with `root.OpenFile(n, os.O_RDONLY|syscall.O_NONBLOCK, 0)`, then fstat: require a regular file,
  SameFile with the Lstat, and the size bound before any read. Do not rely on O_NOFOLLOW inside os.Root (it follows
  in-root symlinks; the SameFile check is what binds). Add a replacement-seam test: a FIFO swapped in after the Lstat
  returns an error promptly in both commands.
- Status: the route and policy agreement stands. Issue needs M1 (rehearsal/) and M2 closed at a new exact head, plus
  the full gate.
- 04:38Z: M1 closed at account level by feed530 V8 (bf637d79); see the feed530 record. M2 remains open.
- 04:56Z: M2 CLOSED by pomar PR 180 at 03bc3705 (record 2026-11-04-pomar-pr180-03bc3705-READ.md).
