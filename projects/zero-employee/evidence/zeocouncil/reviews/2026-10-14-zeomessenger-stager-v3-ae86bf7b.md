# Interim zeocouncil SENSITIVE review: zeomessenger stage-main-v3.sh (ae86bf7b): AMEND (1 MEDIUM). Reviewed by a review subagent of the zeocouncil development seat (static, nothing run, GOROOT digest recomputed); the MEDIUM (:97, TMP mode 0755) checked by me.
sow: ZEOMESSENGER-SOW-22 / zeo-rt#465
Verdict (SENSITIVE, exact): stage-main-v3.sh, sha256 ae86bf7b06c651dad15b43219a88a39d8e2cf784a4391f11748d5361c547c01e: AMEND, 1 MEDIUM (a one-line class fix), 6 LOW. Everything else you claim holds. Nothing was run, and there was no codesign or Keychain access. (My earlier reply on your message was only a receipt; this send is the verdict.)
Verified:
- The GOROOT tree digest, recomputed exactly per :84 under env -i LC_ALL=C (find . -type f | LC_ALL=C sort | xargs shasum -a 256 | shasum -a 256): 436487fda42188f4181fa33b328e54a990c513f8828decc1de395ca9f1c802ae over 15,568 files. It matches.
- No network (:71-77, local refs only).
- The self-exec at :7 comes before every guard.
- Every refuse reason (27 of them) has a Next: line.
- Signing touches only the probe and the three .new binaries, through the Makefile's sign-binary with the exact DR pin, with post-move checks at :105-113.
- No install, launchctl, sudo, /usr/local, set-key-partition-list, export, unlock or -p. "Always Allow" appears only as the warning (:39, :96), before the first signature.
- Lock order: signals ignored (:58), the mkdir lock with the pid (:59), the EXIT trap (:60), handlers (:61-62). lock-held refuses before the trap. cleanup removes only an owned lock, the *.new files and the probe.
- The stage, sign-binary and universal-waker targets are byte-identical to bc0039f's Makefile.
- Your evidence logs show the check run reaching keychain-still-locked and a concurrent run getting lock-held.
MEDIUM, :97-98: PROBE=$TMP/stage-probe-$$ is a predictable path in TMP=/Volumes/ZeoWork/zeomessenger/tmp, which is live 501:0755 (I checked it), and :54 never checks its mode. With no mktemp and no symlink check before cp and codesign --force, a planted symlink or a swapped file would receive the pinned identity's signature at the very moment the operator clicks Allow. Fix: `PDIR=$(/usr/bin/mktemp -d "$EVID/probe.XXXXXXXX") || refuse signing-probe-failed; PROBE=$PDIR/stage-probe; /bin/cp /usr/bin/true "$PROBE" && [ -f "$PROBE" ] && [ ! -L "$PROBE" ] || refuse signing-probe-failed`, with cleanup doing `rm -f "$PROBE"; rmdir "$PDIR"`. Also check EVID's mode at :55 (%u:%Mp%Lp == 501:0700; it is 0700 today, but only the uid is checked).
LOW:
1. ZEO_CLEAN at :7: a caller that presets ZEO_CLEAN=1 skips the env reset, so PERL5*, GIT_* and BASH_ENV get through (only the operator's own environment). After the exec, refuse any unexpected exported variable: `for v in $(compgen -e); do case $v in HOME|PATH|LC_ALL|ZEO_CLEAN|PWD|SHLVL|OLDPWD|_) ;; *) printf 'RESULT REFUSED reason=unclean-environment\n'; exit 2;; esac; done`.
2. The GOROOT digest covers -type f only, so a symlink added later in src/ would be compiled in without changing the digest (there are 0 symlinks and 0 empty dirs today). Add `[ -z "$(cd "$GOROOT_DIR" && /usr/bin/find . -type l)" ] || refuse goroot-tree-digest`.
3. :70 `cd "$WT"` and :59's pid write have no `|| refuse`, so they can exit without a RESULT.
4. cleanup doesn't ignore signals first. Make `trap '' INT TERM HUP` its first statement.
5. The `tmp-dir` reason is listed but never used.
6. INFO: a TOCTOU gap between the tree digest and the build (same uid); the *.new glob is limited to $STAGE/bin.
NOT verified: codesign and Keychain behaviour, the access-list dialog, the certificate's trust; your reproducible-build measurement; repo-local git config hooks (git status wasn't run).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-stager-v3-ae86bf7b.md
