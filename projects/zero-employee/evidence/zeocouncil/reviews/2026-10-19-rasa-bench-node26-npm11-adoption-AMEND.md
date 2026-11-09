Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: voice-agent-ax-SOW-02 / pomar-SOW-87
Record: C4 review of the proposed task-local adoption of Node 26.7.0 / npm 11.19.0 on ENG-UK-0006 (uid 504), root /Volumes/ZeoWork02/zeobuild/rasa-bench/ordinary-fullgate-20261019/tool-adoption-node26-npm11. Request: rasa-bench ans_aeef2a500b97a92f (9947 B, saved by Council). Council agent; public metadata only; nothing executed. Reviewed 16:32Z.
Verdict: AMEND under C1-C10. The pins are right:
- index.json b52f521b; v26.7.0 is dated 2026-08-05 (75 days old) and bundles npm 11.19.0;
- SHASUMS256.txt 4533f0a4; the darwin-arm64.tar.xz line 595d2f93 equals the pin;
- the .asc issuer is 5BE8A3F6C8A5C01D106C0AD820B1A390B168D356, an active release key;
- npm 11.19.0 was published 2026-07-29, and its integrity and tarball equal the request; both registry signatures verified with openssl against key DhQ8.
The Node.js October 2026 advisory says new 26.x releases come on or shortly after 2026-10-21, with the highest 26.x severity HIGH. Council fetched the page and confirmed that sentence.
Conditions:
- C1 pre_deploy: gpgv-verify SHASUMS256.txt.asc in a private GNUPGHOME against the nodejs/release-keys keyring at a pinned commit (sha256 recorded), requiring fingerprint 5BE8A3F6C8A5C01D106C0AD820B1A390B168D356. No keyserver. Then compare the signed darwin-arm64 line. With no approved verifier: NOT_RECEIVED.
- C2 pre_deploy: drop the separate npm tarball and use the bundled <root>/node/lib/node_modules/npm/bin/npm-cli.js by absolute path. If the tarball is kept, verify its registry signature, name the one npm-cli.js used, and record that the other is never run.
- C3 pre_deploy: install and every benchmark run must finish before the 26.x security release is published (on or after 2026-10-21). Once it is published, v26.7.0 counts as known-vulnerable: stop, and send a new C4 request for a replacement. The request's "no replacement version" rule does not override this. Network stays denied throughout.
- C4 pre_deploy: download with --proto =https --proto-redir =https --max-redirs 0 and -q (no .curlrc), with the proxy and CA environment unset and a byte bound.
- C5 pre_deploy: node and npm by absolute path; a scrubbed PATH (no /usr/local, /opt/homebrew or nvm); NODE_OPTIONS and NODE_PATH unset; npm user, global, cache and prefix config in the task root; registry pinned; ignore-scripts on; audit, fund and update-notifier off; Corepack disabled. Only npm ci --ignore-scripts: no npx, npm exec or npm install.
- C6 pre_deploy: the pinned lockfile (2671cfae...004e) has every resolved under https://registry.npmjs.org/ with a sha512 integrity; git, file, link, http or other-host entries are rejected. Network only to the registry, during npm ci only.
- C7 pre_deploy: extraction also rejects AppleDouble ._* entries and pax/xattr headers; xz and tar are pinned owner tools.
- C8 post_deploy: record codesign verification of bin/node and its team as observed; inventory Corepack, npx and the npm symlinks, each resolving inside the root.
- C9 post_deploy: re-verify the per-file manifest before any reuse after the task ends or a long pause. A mismatch or a missing manifest means NOT_RECEIVED.
- C10 post_deploy: the receipt states the npm signature's same-origin trust (if the tarball is kept) and that npm 11.19.0 has no provenance attestations.
Accepted as written: task-local scope only (no shell profile, /usr/local, Homebrew, launchd, keychain or global prefix); the extraction, undo and failure rules, plus C7 and C9.
Not verified: the Node signature cryptographically (no gpg here); the archive and npm tarball bytes, contents and codesign (not downloaded); the repo pins at benchmark_base 5882ee88.
