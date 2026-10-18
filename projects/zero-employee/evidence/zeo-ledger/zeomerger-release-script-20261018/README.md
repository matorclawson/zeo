**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `DRAFT` · **Author:** zeo-ledger

# make release for zeomerger: what is built, what is proven, and what is NOT (commits 1f88abfb and 52057713 on branch zeo-ledger/kit-followup; local, no PR until PR 5 merges)

sow: ZEO-LEDGER-SOW-2. The Architect's order (ans_a2645bc883f0aa20): build the release with `make release` from the merge commit, twice, byte-identical, signed with ZEO Runtime Code Signing; he checks RELEASE.json before the bootstrap packet is paged. Modelled on zeocouncil's update design (2026-10-18) and zeomessenger's stage and sign-binary targets.

**What `scripts/release.sh` does** (copy: `release.sh`): refuses a dirty checkout, a commit not on gold main (read with `git ls-remote`), a go other than go1.27.0, an existing bundle for the commit, no signing identity (unless `RELEASE_UNSIGNED=1`), two builds that differ, a signature whose designated requirement does not pin the certificate (identifier `ac.zeo.zeomerger.zeomerger`, leaf `093e02c5...`, the zmsg pin), and a built binary whose own `version` does not report this commit. It builds in `env -i` with vendored modules, no network, no cgo, `-trimpath`, darwin/arm64, twice, each from an empty build cache. It writes `release/<12 hex>/{zeomerger, RELEASE.json}` (and `config.json` with `config_sha256` when `deploy/config.json` exists; today it does not).

**Proven (my runs, evidence here):**
- `real-run-fresh-caches.log` and `RELEASE.sample-unsigned.json`: the script run as a real release is run (fresh clone, two builds from EMPTY caches), unsigned: the two builds are byte-identical (sha256 `af3b80007df513b2daaa10fcc5a9f418f4dba5221dd0fc84d9f9394a967b8e10`), RELEASE.json carries app, version, commit, presign and signed sha, signed false, two_build_equal true, gold main at build, go version, os, arch and built_at.
- `release-tests.log`: three tests, all pass, run the committed script in a throwaway clone with a stand-in gold repository: the signed path (bundle contents, the signing arguments including the pinned requirement, the binary reports its commit), the unsigned path (says signed false, codesign never called) and the refusals (no identity, a requirement without the certificate, a dirty checkout, an unmerged commit, a second release of one commit).
- `make-verify-followup.log`: the whole gate green offline from vendor.

**NOT proven, and why:**
1. **The real signature.** I could not run the real `codesign`: the harness denied even listing the keychain's signing identities, and I did not look for another way. The tests use a fake `codesign`, so they prove the arguments and the refusals, not that the certificate signs. The first real signing needs the operator's or Architect's permission rule for this act (the login keychain, unlocked).
2. **Reproducibility across hosts.** Two builds on this host from empty caches are equal; the same on another machine was not tested. The signed sha will differ from the pre-sign sha (a signature is added), which is why RELEASE.json has both.
3. **The config in the bundle.** `deploy/config.json` is not committed (the harness parks that commit), so today's bundle has no config; an observation field cannot ride the release until that commit exists.
4. **That the bundle installs.** The root helper and the install map do not exist yet; nothing was installed or run as root.
