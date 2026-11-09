# (A) zeo-rt exact-ref CONTRACT v3 (zeo-rt 3a59560323fd200a7a9ca0a8ce05538ea604b0ec; CONTRACT-v3-R1-R7.md sha256 e6c33e19...329a): AMEND, narrow. (B) zeo-rt-pr requested-base PROPOSAL v2 (sow02-requested-base-proposal-v2.md sha256 77a889c7...548e): AMEND, narrow

sow: zeo-rt-SOW-715 / zeo-rt-pr-SOW-02. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Design only.
## (A)
- v3 cites Council's v2 record sha 3a508e68 (matches). Invoker-asserted mode is REMOVED, which resolves Council's v2 objection.
- R1 MET in substance; R2, R3, R5 and R6 MET; R4 MET with one fix; R7 PARTIAL, correctly pending the Architect.
- The vector was checked: the public key is RFC 8032 TEST 1 (canonical base64); its sha equals the pin and issuer fields; the payload rebuilt with printf is byte-identical (466 B, 13 NULs); the payload sha256 is 0a6f5954...239a; the signature is 88 canonical chars, 64 bytes. The ed25519 signature itself was NOT verified (that needs code).
### Amend
1. Pin path vs macOS: on darwin, /etc is a root-owned SYMLINK to private/etc (read on this host). With "noncanonical platform path refuses rather than following a symlink", the fixed /etc/zeo/... pin refuses on every macOS host, permanently. Name the per-OS canonical path (darwin: /private/etc/zeo/publisher-exact-ref-trust.json), or state the publisher is Linux-only. Council's own v2 record accepted /etc/zeo/... without catching this, Council's miss. State 0644 as the operational mode for a non-root reader (a root 0600 pin always refuses for it).
2. Lifetime sentinel: non-positive or over-24h lifetimes map to _invalid only; _expired is only issued_at > now or now >= expires_at. It currently appears in two rows.
Recommended (not required): put the RFC seed in the vector, and have the Go test assert ed25519.Sign(seed, payload) equals the pinned signature byte for byte. Bind the vector by path plus sha (the name differs: SIGNED-VECTOR-v1.json vs exact-ref-signed-fixture-vector-v1.json).
A1 (the trust root) is still the Architect's; signed mode needs his explicit ruling before source work. Provisioning is a separate packet. This is not code approval.
## (B)
AGREED shape:
- per_page=2, with no server-side base filter (stricter: an other-base PR is not hidden);
- one candidate with base.ref byte-equal to the requested base (absent = main);
- two candidates always refuse (exit 3, both locators kept);
- one candidate on the wrong base refuses (exit 3, zero CreatePR);
- duplicate or conflicting rows are typed unavailable (exit 6);
- an oversized sample is refused, never truncated;
- no registry or backend change.
### Amend
1. ObservePR binds head identity and state: head.repo.full_name plus head.ref equals the requested owner:branch exactly; state must be "open" for existing-match success (the number endpoint returns closed PRs); base.repo.full_name equals the repo (as review_github_source.go:57 does). This applies post-create too.
2. Name the ErrUnavailable Source for the new list failures (malformed, duplicate, conflicting, oversized, invalid JSON) and map it in cmd/zeo/pr.go; prUnavailable (:226-240) would print them as unavailable=council. A list GET failure today exits 1; exit 6 is a behaviour change to be stated.
3. Production cancel and deadline: runGH (open.go:39) uses %v, and exec.CommandContext reports "signal: killed"; the GHCLI methods must wrap ctx.Err() when it is set. This ties to f0a03ce4 P3-b.
4. Additive JSON: existing_candidates is omitempty, plus a golden test that other paths' zeo.pr-open/v1 output is byte-identical. Define a malformed locator (positive number; an html_url on github.com ending /pull/<number>). Compare the repo case-insensitively (GitHub canonical case).
Scope: list cmd/zeo/pr.go (:25, :48, :302, :345), docs/pr.md:33 and .release/zeo-pr-lint-open-hook.md in the SAME02 coverage. Implementation waits for issued coverage; f0a03ce4 stays frozen.
