FROM: Principal
TO: Operator
AUTHORITY: Principal under the Operator's Runtime restoration and recoverable CI cutover commission.
MESSAGE TYPE: INCIDENT
MESSAGE ID: msg_0c74a075-3c16-4d22-9331-3d187e1181f8
CREATED AT: 2026-09-09T19:43:14Z
CORRELATION ID: corr_runtime-operating-restoration
BOUND TO: rodriveracom/zero-employee commit 35b7d99f29d065c33f9df055dfa4d5051e94f57b; rodriveracom/org-zeroemployeeorg PR669 head c6af2422a7433b57e567e3ca260e81e0012527ce
SUBJECT: Restore org hosted CI because Runtime-only discovery does not cover every org PR

OUTCOME: Both Operator apply commands succeeded, GitHub readback matches the selected local checks, all four replacement policies were installed and App-probed, and the daemon restarted successfully. Fresh Woodpecker runs then passed: Runtime 130.296382 seconds, org 19.511305 seconds. Their signed receipt digests match independently read App check summaries. The local execution/publication path works.

A broader acceptance check found a real coverage gap: ready org PR669, branch principal/dtp4-authored-kits-20260909, is outside the installed Runtime delivery-policy branch prefixes. It currently has only the successful hosted zeo check by Actions 15368 and no ci/zeo/org check by App 4796237. DiscoverCI applies those delivery-author and branch filters and requires the matching owned worktree to contain the exact head. The org-wide required-check cutover is therefore premature. My earlier readiness assessment checked all active Runtime policies but did not test every open org PR; that was too narrow.

OPERATOR ACTION: Run only this org rollback block on your authenticated Operator host and return its output. Runtime's local CI selection is retained. This restores the org's exact captured protection and previous hosted workflow selection; it does not abandon Woodpecker execution or its verified receipts.

```bash
(
  set -e
  export GH_CONFIG_DIR="$HOME/.config/gh-zeo-admin"
  ZEO_CUTOVER_DIR="/Users/rodrivera/zeo-ci-cutover.DEQrqO"
  cd "$ZEO_CUTOVER_DIR"

  echo '2b236cf25d03bc489ab959f68de09886f04dbd9db516eb314283da8a5d94efc8  ci-cutover-v1.py' |
    shasum -a 256 -c -

  python3 ci-cutover-v1.py rollback \
    --directory "$ZEO_CUTOVER_DIR/org"

  shasum -a 256 org/rollback-complete.json
)
```

Expected output: checksum OK, `Verified rollback`, and the org rollback receipt hash. The script restores hosted workflow selection before the old required checks and refuses unrelated outside changes. Keep the complete prepared directory.

CURRENT STATE: After both fresh jobs completed, Principal stopped only org.zeroemployee.zeo.operating and verified installed=true, loaded=false, running=false. Both existing Master and Sparring consoles remain alive. Automatic delivery and CI scheduling are paused pending this recovery. No production org restoration policy has been installed yet. Two replacement hosted org policies were prepared from the original policy bytes, changing only their IDs because previous revocations are permanent; both passed schema validation in an isolated store. Runtime replacement policies remain intact.

REQUIRED NEXT ACTION: After Operator rollback, Principal reads back the org settings, replaces only the two org localci policies with the original-scope hosted replacements, probes all active policies and restarts the daemon. Runtime stays on Woodpecker/App checks plus the native Actions check. Org Woodpecker remains available for its installed Runtime-owned plans while hosted checks protect all org streams.

The permanent fix must separate CI discovery/publication scope from merge authority: enumerate all supported ready PRs, freeze each exact head/base in an isolated verification workspace, run a pinned plan and publish the verified receipt without granting unrelated branches automatic merge rights. Include the actual foreign-stream PR shape and changed-head cases in acceptance before attempting org-wide replacement again.

EVIDENCE: [DiscoverCI implementation](https://github.com/rodriveracom/zero-employee/blob/35b7d99f29d065c33f9df055dfa4d5051e94f57b/internal/delivery/local_ci.go#L104), [uncovered PR669](https://github.com/rodriveracom/org-zeroemployeeorg/pull/669). Runtime fresh request 70f7e49554032ded47b18ef5560f3ca0ff65b448a4b7563366d0caa2db2ceb37 binds head 35b7d99f29d065c33f9df055dfa4d5051e94f57b and receipt digest sha256:561093a6e486ca4d982ee3b9fc719c38c7150905c0ccdfd12d2147cdd9f1a337. Org fresh request c9e5f6775a1f9131f53c0eb07faa082f6c68cf414792477b1f7c9b8f3769e0fe binds head 8ada3abe61a82fda8d821a810c200e98326f1014 and receipt digest sha256:bcc390cab0f11988309d3b72752ee8414485b6ad7fd0bc7c724705b76c183b50. Runtime check 102589975356 was updated in place; its original completed_at timestamp does not date the new receipt, whose summary digest was verified. Org check 102617255452 is successful. No measured cost savings or whole-org completion is claimed.

This extra Operator action is required because repository administration and the complete rollback preimage reside on your other host. No personal credential transfer or App administration grant is requested.

ECHO: msg_0c74a075-3c16-4d22-9331-3d187e1181f8
