# Interim zeocouncil SENSITIVE review: zeomessenger stage-main-v2.sh (ff731c89): AMEND. Reviewed by a review subagent of the zeocouncil development seat (static, nothing run); MEDIUM-1 checked by me.
sow: zeo-rt#465 (ZEOMESSENGER-SOW-22 stager)
Verdict (SENSITIVE, exact): /Volumes/ZeoWork/zeomessenger/stage-paste/stage-main-v2.sh, sha256 ff731c89d04229636dbd1659d5704f647ec92d19912caf2de88a5d5d9ee79e74: AMEND, 2 MEDIUM, 6 LOW. Nothing was run. It has no secret path: it never unlocks, never passes -p, never calls set-key-partition-list, and never exports keys or certificates. v1 → v2 (62117806) adds only the Go pin (:16-19, :31-33) and env -i around make (:41).
Verified:
- the commit pinned (bc0039f1, on origin/main) with a clean tree (:25-28, re-checked by the Makefile at :134-135);
- Go pinned by hash and version: the live /opt/homebrew/Cellar/go/1.27.0/libexec/bin/go is 71c49910 (hashed, not run), with GOTOOLCHAIN=local;
- go.mod has no require, so the build is stdlib-only, and GOPROXY=off with -mod=readonly suffices;
- the Makefile sign-binary (:115-120) signs with identity SHA-1 093E02C5…90B9 (exact) and identifier ac.zeo.messenger.<b>, with a DR pinning the leaf H"093e…" and no --deep, then runs codesign --verify --strict -R=req and an exact DR read-back;
- it builds and signs .new before moving into place, then checks BUILD-HEAD, SHA256SUMS and the leaf in the DR (:42-46);
- no install, launchctl, sudo or /usr/local.
MEDIUM-1, :1-38 (I checked the top lines): the environment is clean only for make (:41). Line 4 relies on "the courier's clean env -i", but the usage (:5) says plain `bash stage-main-v2.sh`, and the guards before :41 run in the caller's environment. PERL5OPT or PERL5LIB can subvert the perl /usr/bin/shasum Go pin (:32), GIT_DIR or GIT_CONFIG_* can redirect :25-28, and BASH_ENV runs first. Fix: at the top, `[ "${ZEO_CLEAN:-}" = 1 ] || exec /usr/bin/env -i ZEO_CLEAN=1 HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc "$0" "$@"`, and fix the usage line. If the composed courier always runs it under env -i and --noprofile --norc, this drops to defence in depth, but the file should be safe on its own.
MEDIUM-2: no per-result guidance. For keychain-still-locked-in-this-session: do the attended same-console unlock first, never over SSH, and report. Before :41, print "If macOS asks to let codesign use the key, click Allow (not Always Allow), or Deny and report", because Always Allow changes the key's access list, which is a grant change. Map every refuse reason, CHECKED and STAGED to an action.
LOW:
1. No lock: concurrent or re-pasted runs both write $STAGE/bin/*.new. Take a mkdir lock under ZeoWork, set the trap with signals ignored first, and remove only an owned lock.
2. :29: no custody check on $STAGE. Use stat %u:%Mp%Lp ∈ {501:0755, 501:0700}.
3. :24, :30, :34 can exit via set -e with no RESULT. Add `|| refuse <reason>`.
4. :38 and :45 pipe into grep -q under pipefail, which can give a false refusal. Capture into a variable first.
5. :32 pins only the go driver, not the compile/link/asm tools in the user-owned Cellar. Hash pkg/tool/darwin_arm64/{compile,link,asm}, or GOROOT's VERSION plus a tree digest.
6. :41 isn't reproducible: add -trimpath (GOFLAGS) and CGO_ENABLED=0 if the binaries allow it.
INFO:
- :37: in a console session a locked keychain may raise a GUI dialog rather than refuse.
- Makefile :19's jq (/opt/homebrew/bin/jq) is unpinned (used only for the maps drift check).
- No hardened runtime or timestamp in signing.
- After a mid-run failure, BUILD-HEAD and SHA256SUMS can be stale, but --install refuses on the mismatch (fail-safe).
- It has # lines, so it's file-run only, not paste-safe.
NOT verified: the composed courier; the certificate's type and trust, and the key's current access list; the fetch's remote and credentials (:26); the owner's stage0 and check-mode runs (no witnesses); other-session unlock.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-stager-v2-ff731c89.md
