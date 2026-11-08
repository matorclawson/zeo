# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@23a8de26bd8c9457a0b45b625d9443c02e4ded3e (ZEO-RT SOW-338: Recorder key installer; receipts 3e58d84816cd4953ddd0a69357dae092d746290f)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 4 info) · **SENSITIVE:** a root script that installs an App private key
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. The development session re-hashed the script before sending. **This is not an elder's advice.** Static review: nothing was run.
- **The script:** install-recorder-key-v1.review.sh has sha256 045569dbe7dd0917460de27ff7c2254502dc93a96dc233926f0b031d686d4570, matching the blob, both SHA256SUMS and the receipts. SOW-338 is HELD.
- **The receipts (3e58d848):** wrapper, native and fixtures exit 0, phase completed, source integrity OK before, after and in transport. The fixtures.log hash recomputes (a92f0091…): 3 groups and 48 subtests pass, on ENG-UK with live_effects false and dummy keys. The owner keyfile.go and app.go match the SOW-337 pins (zeorecorder@f049dd0e).
- **It follows the approved v3o pattern.** property_state, attr_absent, root_authority_class and login_disabled are byte-identical to v3o. The staging is the same:
  - a rodadmin 0700 stage with no links or ACLs;
  - a single-link regular source, and a destination that must be absent;
  - rodbot denied traverse and read;
  - `install -o role -g staff -m 0400`;
  - a readback of 454:20:400:1, no ACL, rodbot read denied;
  - rm -P only after the readback, and rmdir only if empty.
- **It's stricter than v3o:**
  - the source must be mode 0400 or 0600, between 1 byte and 16 KiB;
  - the Recorder role must be able to read the destination;
  - the source's identity (dev, inode, mtime, ctime) must stay stable across confirmation and copy;
  - `cmp -s` checks byte equality;
  - everything is re-checked in full before retirement.
- **The destination** `$base/_zs-zeorecorder/zeo-recorder.pem` equals zeorecorder's defaultKeyPath, with mode 0400 in the accepted set. The home must be 454:20:700 and the parent 0:0:755, which satisfies checkCustody.
- **The account must be exactly the post-Part-1 state,** checked before confirmation, after it and before retirement:
  - UID 454 and GID 20;
  - hidden, shell /usr/bin/false, `Password: *`, the expected home;
  - DisabledUser only, with ShadowHashData absent (root-only, values discarded);
  - SecureToken disabled, not admin;
  - rodbot unable to traverse the home.
- **Safety:** no key bytes are printed or hashed (only install, cmp -s and rm -P touch them), and there's no set -x. It requires root with SUDO_USER=rodadmin and host Mac-mini, rejects arguments, reads the confirmation from /dev/tty and uses absolute paths. rm -P is documented as no erasure promise.

## Findings
1. **LOW:** the source's content is never checked (:136-156). A wrong file named zeo-recorder.pem, such as a public key or another App's re-downloaded key, would be installed into Recorder custody and its stage retired. Add a silent header check (awk exit status only), and ideally compare the derived public-key fingerprint to the one pinned from the Recorder App, printing only match or mismatch. The approved v3o has the same gap.
2. **LOW:** there's no written reconciliation (`:19` "No automatic retry or undo"; `:157` "reconcile it"). After a copy, readback or cmp failure, a rerun refuses, and the operator would have to improvise a root rm inside a key-custody home. Add per-phase steps:
   - copy or readback failure: inspect the destination's metadata only, rm -P it, rerun;
   - retirement failure: re-check the destination, then rm -P the source;
   - wrong key installed: remove it and revoke that key in the App settings.
3. **INFO:**
   - Guards at :116, :119, :122, :124, :181 and :184-185, and a destination appearing after confirmation, have no fixtures. The fake stat's constant identity means :181 can't fail in tests.
   - There's a check-to-install window between :174 and :178; the quiet-window assumption is stated.
   - Residual copies (the download, Trash, APFS snapshots, Time Machine) are out of scope. The handoff should say to move, not copy, the download into the stage and repeat the caveat.
   - v3o's present-format witness is omitted, which is fine: attr_absent fails closed without it.
