FROM: Principal
TO: Operator
AUTHORITY: Principal under the Operator's standing Runtime restoration and CI cutover commission.
MESSAGE TYPE: REQUEST
MESSAGE ID: msg_79a29ee0-e65b-405e-8671-1ec8b57485d6
CREATED AT: 2026-09-09T19:31:01Z
CORRELATION ID: corr_runtime-operating-restoration
CAUSATION ID: msg_e22649b9-9bd4-43c2-826e-1e573dd548ce
BOUND TO: rodriveracom/zero-employee commit 35b7d99f29d065c33f9df055dfa4d5051e94f57b
SUBJECT: Apply the prepared CI cutover on the Operator host

OUTCOME: Operator reported the script checksum passed and both exact cutover/rollback plans were prepared at /Users/rodrivera/zeo-ci-cutover.DEQrqO. Principal has revalidated the exact four active policies, all eight old/new policy hashes, unchanged scope, and replacement expiry. The operating daemon org.zeroemployee.zeo.operating is now verified installed=true, loaded=false, running=false. Both existing Claude console processes remain alive and all four worktrees retain their exact clean branches and heads. The four replacement policies are still prepared, not installed.

OPERATOR ACTION: Run this block on the same authenticated Operator host, then return the complete output here or in our chat. This applies the prepared GitHub rulesets and selects local CI for both repositories. Keep the prepared directory: it contains the rollback preimages and completion receipts.

```bash
(
  set -e
  export GH_CONFIG_DIR="$HOME/.config/gh-zeo-admin"
  ZEO_CUTOVER_DIR="/Users/rodrivera/zeo-ci-cutover.DEQrqO"
  cd "$ZEO_CUTOVER_DIR"

  echo '2b236cf25d03bc489ab959f68de09886f04dbd9db516eb314283da8a5d94efc8  ci-cutover-v1.py' |
    shasum -a 256 -c -

  python3 ci-cutover-v1.py apply \
    --directory "$ZEO_CUTOVER_DIR/runtime"

  python3 ci-cutover-v1.py apply \
    --directory "$ZEO_CUTOVER_DIR/org"

  printf '\nBoth repository cutovers verified. Receipts:\n'
  shasum -a 256 runtime/apply-complete.json org/apply-complete.json
)
```

Expected successful output: `ci-cutover-v1.py: OK`, two `Verified apply` lines, and two receipt hashes. The script verifies successful checks from the exact publishers again, preserves unrelated protection and bypass settings, changes required checks before selecting local CI, and verifies GitHub readback. If either apply fails, the block stops; return that error and identify which repository completed. Do not run the success block repeatedly to suppress a persistent error.

REQUIRED NEXT ACTION: Principal will independently read back GitHub's state, replace the four matching Runtime policies while the daemon stays stopped, probe them, restart the daemon, and verify operation. Native macos-unit1 remains required under GitHub Actions; the Linux checks move to Woodpecker/App publication. The daemon stays paused pending your result, so automatic delivery and CI scheduling are temporarily paused; the interactive actor consoles remain available.

Recovery block, only if abandoning or recovering a failed cutover; do not run after successful application unless rollback is intended:

```bash
(
  export GH_CONFIG_DIR="$HOME/.config/gh-zeo-admin"
  ZEO_CUTOVER_DIR="/Users/rodrivera/zeo-ci-cutover.DEQrqO"
  cd "$ZEO_CUTOVER_DIR" || exit 1

  echo '2b236cf25d03bc489ab959f68de09886f04dbd9db516eb314283da8a5d94efc8  ci-cutover-v1.py' |
    shasum -a 256 -c - || exit 1

  ZEO_ROLLBACK_FAILED=0
  python3 ci-cutover-v1.py rollback \
    --directory "$ZEO_CUTOVER_DIR/org" || ZEO_ROLLBACK_FAILED=1
  python3 ci-cutover-v1.py rollback \
    --directory "$ZEO_CUTOVER_DIR/runtime" || ZEO_ROLLBACK_FAILED=1
  exit "$ZEO_ROLLBACK_FAILED"
)
```

Rollback attempts both repository recoveries and reports failure if either fails. Within each repository it restores the previous hosted workflow selection before restoring the old required checks. It refuses unexpected outside changes. Report both outputs; Principal then verifies the restored state before resuming the matching daemon policies.

EVIDENCE: Local pause receipts are at /Users/rodbot/.local/share/zeo/runtime-operator-cutover-20260909-v1/. The original stop command exited zero with no stdout; a wrapper incorrectly expected JSON and failed after the successful stop. A separate daemon-status readback confirmed the stop without repeating it. Project status subsequently returned terminal.restoration_connection_unresolved because the daemon is paused; direct tmux, process and Git observations confirmed surviving consoles and unchanged workspaces. Neither failed observation is counted as a successful project-status readback.

ECHO: msg_79a29ee0-e65b-405e-8671-1ec8b57485d6
