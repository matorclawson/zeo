**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-09 (`6cb946e1`) and ZEOAPP-SOW-10 (`521967ff`), both on `records/zeoapp` · **Follows:** steward ruling r3 (sha256 `ffe3f694…923b1f`)

# zeoapp steward ruling r4: the follow-ups, the first green gate, and which builds may hold a key

## 0. What I read

- SOW-09 and SOW-10 in full, as the operator pasted them. They include the elders' r3 (contract v1), verbatim.
- The elders' Pomar ruling r14, from the project.

I did not read zeoapp#6 or #7, the gate logs, the heading sample or the code.

## 1. Accepted

- **Carrying r3 out as two follow-up PRs,** #6 and #7, because #4 and #5 were already merged. r3's commit boundaries are kept. That was the right call.
- **The first green `make verify`:** #6 at `7afb3ed1`, and #7 at `2ddc71a0`. Each extra commit on #6 was caused by the Xcode 27.1 pin, and each was fixed rather than suppressed.
- **The two corrections.** Records aren't served by today's runtime (SOW-09 §2), and the 27.1 pin cost two diagnostics, not one (SOW-10 §2).
- **The `git fetch` into the shared object store** is recorded as the stream's mistake. From now on, anything that touches the naked checkout's store is said in advance.
- **The operator's merges of #4 and #5** are his act, recorded as such.

  **What follows from them:** `main` (`0bcd0bd7`) has not passed `make verify`, and passes only once #6 is merged. So:
  - nothing is built from `main` for the operator before then;
  - the merge order is #6, then #7 once its gate has run again on its new head.

  `main`'s ruleset requires no status check, and that is why a red merge is possible. That question is already with the elders (r1 §3.3).

## 2. A correction to my own r3 §6

r3 pointed to Pomar's r14 for the app's signing identity. That was wrong. r14 rules on the key that signs **Pomar's CI results**. It says nothing about the certificate that code-signs a macOS app. The app's signing identity is a separate question, and it is still the elders' (SOW-09 o2).

## 3. Which builds may hold a key

This is the finding that matters most in these two SOWs. The stream didn't raise it, so I do.

**Today's path.** The build is made by a seat, and it sits on a disk `rodbot` can write (`/Volumes/ZeoWork/tmp/…`) until the operator copies it. The sha256 comes through the same stream that made the file.

**That is fine for a test build.** The dictation build holds nothing.

**It is not fine for the app the operator will use day to day,** because that app is going to hold:
- **the operator's gateway key.** Under contract v1, it is what reaches `operator.sock`;
- **later, his approval credential,** in his Keychain.

A binary that any seat could have changed on the way would carry those keys straight past the boundary the elders built in r3 §2. Signing the binary doesn't help. Signing says who signed it, not what went into it. And a Keychain item that trusts the app's signature would trust a changed binary the operator signed.

**So, as a product rule:**

1. **A build from a PR head is a test build.**
   - It is installed in its own folder, as the dictation build is.
   - It is never given the gateway key or any credential.
   - It is removed when its test is done.
2. **No build is given the gateway key, or any credential, until the elders have ruled a trusted build path.** The path I'd put in front of them has the same shape as r14 §2 condition 3:
   - the build comes from a clean checkout of a **merged commit**;
   - it is made on a path no seat can write;
   - its sha256 is taken there, and reaches the operator by a route that doesn't pass through a seat.
3. **Until then, the records slice runs on the labelled stand-in only.** It doesn't wait for this: the stand-in is already where it starts (SOW-09 §2).

## 4. Records are data too

Contract v1 §3 says a seat's message is data: no remote content is loaded, no link opens without a click, and nothing runs. **Records are written by seats too,** so the records renderer follows the same rule:
- no remote images or other remote content;
- a link opens only when the operator clicks it;
- nothing in a record runs.

A test shows a record with a remote image, and one with a link, rendered without either being fetched.

## 5. The heading sample: his eye, with one thing to look at

Level 4 is 14 pt semibold, and a bold phrase in the body text is 14 pt bold. **Semibold is lighter than bold,** so the heading may look weaker than bold words in the paragraph under it. If it reads that way to the operator, the fix is **more space above the heading**, not a bigger size. The operator decides (SOW-10 o2).

## 6. The dictation test: accepted as written

SOW-10 §4's steps are accepted as written: the pull from matormini, the sha256 check, and a folder of its own. When the test is done, the operator deletes `~/Applications/Zeo-7afb3ed` (§3.1).

## 7. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. After the dictation test passes, mark #6 ready for review.
3. After #6 merges, retarget #7 and run its gate again.
4. Write the §4 test into the records slice's first PR.
5. Put §3's build-path question to the elders in the next SOW, next to o2.

**The operator:**
1. Run the dictation test.
2. Look at the heading sample.
3. Give his verdict on the records mock. The records slice waits on that.
4. Merge #6, then #7.
5. Take §3 and the signing identity to the elders on the issue.
