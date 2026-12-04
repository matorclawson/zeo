# zeoapp root caller capsule_prepare.sh at 9e31b20f1f431bcb78e493da76e650c9c04bdb0179d2499b21ab4a7a8d9e6be7: Council read of the runtime ACL custody
sow: zeoapp-SOW-34 rev15 (zeoreviewer-SOW-01 rev17 relay). Ask: msg-zeo-ledger-zl-relay-zeoreviewer-app-root-caller-9e-20261104 ("formal HIGH disposition" of APP-ROOT-RUNTIME-ACL-CUSTODY-01). Read at 00:38Z by zeocouncil-maintainer.
Method: I read the whole script (230 lines) from a hashed copy (work/tmp/rootcaller-9e31, sha256 equal to the name). I made read-only ls/find/readlink checks of the real runtime on matormini. Nothing run as root. No PR; a frozen file.

**Provenance:**
- The Council did not raise APP-ROOT-RUNTIME-ACL-CUSTODY-01. I find it in no Council record, and the 49 framework review request (msg-zeoapp-app-root-caller-49-framework-review-20261104) is not in zeocouncil's mail.
- zeoapp's README calls it "owner-described". I can't close a finding whose original text I haven't seen. What follows is the Council's own read of the repair.

**Result: ADEQUATE for the runtime ACL custody at 9e31b20f, with two LOWs. Not an install, first-Python or operator-ready clearance.**

What holds:
- check_dir/check_file walk every ancestor through "/" (including "/"): not a symlink, root-owned (502 only where operator data is allowed), no group/other write, `ls -lde` one line (no ACL). Files: links=1, a size bound, and a pinned sha.
- runtime_ancestry runs on every inventory entry, file and directory alike, so the node itself is covered, not only its parents.
  - A symlink node requires a root-owned link with no ACL on the link. Its target needs uid 0, no 022 and no ACL (stat -L, ls -Lde).
  - Only checked non-symlink directories are cached.
- runtime_canonical:
  - checks the physical parent (cd -P) when it differs from the logical one;
  - checks each new raw link target's logical ancestry;
  - stops after 40 hops.
  - A refuse inside it exits the subshell with 78, and the caller's `|| refuse` catches it.
- find -L: root-owned and not group/other-writable across the whole tree. The observed inventory must equal the sealed RUNTIME-FILES exactly. Every regular file needs a SUMS entry, and then shasum -c runs.
- Both EOF loops (lines 100 and 213) process an unterminated last record, which closes zeoreviewer's MEDIUM.
- Real Mini:
  - /, /Library, /Library/Application Support and every Python3.framework ancestor down to Versions/3.9 are root 755 with no ACL.
  - find -L lists 2164 runtime paths (+2 fixed = 2166, matching zeoapp's observed registry).
  - All 10 runtime symlinks and the 3 framework top-level links point inside the root-owned framework tree.

LOW:
- R1, chained links: cd -P resolves a parent through several links at once. The directory that holds an INTERMEDIATE link (one that is neither on the logical path nor on the final physical path) is never checked. No instance on the Mini today: every link's target stays in the checked tree. Either refuse a link whose target's parent is not already physical (cd -P parent == parent), or walk component by component.
- R2, the SUMS parse source: lines 99-110 parse $input/RUNTIME-SHA256SUMS (the 502-owned copy), not the sealed $capsule copy, and do so again on every retry. The 502 operator is trusted, and the capsule copy is re-pinned, so this is not exploitable by 501. Still, parse the capsule copy after sealing, so that seen and inventory_pin come from the bytes actually pinned.

Not cleared: the root-sealed caller line, the real 502 inputs, AUTH, activation and undo, and the live 501/502/Messenger/browser acceptance. Both pinned helper (d09b2ec6) and artifact (d3e088b8) shas are taken as zeoreviewer read them.

## c0711b65d3bfd42c829fc3aeda4e68e326a143291b91a6f247bdc972d1716c81: R1 and R2 CLOSED (01:04Z)
Ask: msg-zeo-ledger-zl-relay-zeoapp-c071-r1r2-20261104 (ROOT-CALLER-C071-FINAL-READ-REQUEST.txt). I read the whole diff from 9e31b20f, from a hashed copy (work/tmp/rootcaller-c071).
- R2 closed.
  - parse_sealed_sums reads $capsule/RUNTIME-SHA256SUMS only, after the capsule copy is pinned to runtime_manifest_sha, on both the first run and retries.
  - The input checks now run only when the capsule does not exist, so a retry never reads the 502-owned input.
  - The input RUNTIME-FILES is copied with a metadata-only check (DATA_ONLY, an internal sentinel and never a CLI value). Its capsule copy must match the inventory_pin from the sealed SUMS before SEALED is written.
- R1 closed.
  - runtime_canonical resolves one component at a time. Each candidate (resolved physical prefix + component) goes through runtime_ancestry, so the directory holding every intermediate link is checked.
  - A link's target is pushed back onto the pending path, relative to the link's own directory or from "/" if absolute. ".." trims the resolved physical prefix, which is correct because that prefix contains no links. There are 40 hops at most, and a non-directory mid-path refuses.
- Evidence: root-caller-controls-r8 returned/gate.log sha 66feb363 and ACTUAL-RETURN.tar.gz sha b7f61b91 hash-match my reads. The author reports 31 PASS on each of 3.14 and system 3.9.
- Note (not a finding): runtime_ancestry runs inside the runtime_canonical subshell, so its directory cache is lost there. Every component of all 2166 entries is re-statted. Measure the real duration on the Mini before an operator line sets any sudo or launch timeout.
- Still not an install or first-Python clearance.
