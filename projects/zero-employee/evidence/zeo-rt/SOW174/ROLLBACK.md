# Incident stopgap readback and rollback constraints

Observed 2026-10-11 on matormini / rodbot UID501. No rollback below was executed.
`global-stopgap-accounting-v1.json` records the exact original/current hook,
wrapper, alias, source and destination. Private settings preimages remain LOCAL.
`check-shared-recovery-v1.py` checks the eight current pins/configuration facts;
its PASS does not assert delivery, actor wake or permanent release adoption.

1. Preserve a new private settings backup under the existing recovery root.
   Compare the current UserPromptSubmit hook object with the recorded incident
   command and timeout20. If it differs, refuse: a successor owns that hook.
   Copy ONLY `hooks.UserPromptSubmit` from the verified original backup
   `messenger-incident-20261011/claude-settings-before-network-notify.json`, SHA
   c024e756ddb0620b8bb41cc5bcb146beb6d833f2ae844ba58f857444dee21b60,
   into the freshly parsed current settings. Keep all unrelated keys and hooks.
   Compare the live preimage again, atomically replace, preserve owner/mode, and
   verify the original command `/Users/rodbot/.local/bin/zmail notify --hook
   UserPromptSubmit --tmux` with timeout20. DO NOT restore the entire old file:
   current whole-file SHA8eee7586 differs from the original incident after-image
   8e37efd4; non-hook settings changed later. Other hooks remain identical.
2. Verify the original local CLI SHA081dc2b7 and adjacent relay SHA6f4c7c74
   before restoring the alias. Compare current zmail symlink target with the
   recorded recovery wrapper and its exact SHA1f1c7d01. Replace the symlink
   atomically with the original target `.../messenger/bin/zmsg`; never copy
   through it. Exercise notification through the supported local CLI before
   declaring rollback healthy. No daemon/actor restart follows from this act.
3. Only after step2 and proof no active configured hook/alias still references
   it, preserve and remove the exact SHA1f1c7d01 recovery wrapper. If any hash or
   reference differs, stop and record the specific successor conflict.
4. The adjacent relay `.../messenger/bin/zeo` was originally absent; removal is
   its mechanical rollback. HOWEVER the retained local CLI currently requires
   exactly that SHA6f4c7c74 relay. Removing it today would reintroduce the
   original prompt-blocking failure. KEEP it until the product's verified
   upgrade supplies a replacement relay/CLI binding and the local notification
   check passes independently. Then record the old SHA and preserve its exact
   copy, compare the live file to that pin and remove only that unchanged
   incident-added file through the owner's controlled release. No fabricated
   "safe remove" command is offered while that dependency is still live.
5. Node-map rollback: compare live SHA d3d7c513 to the recorded after-image;
   restore `zmsgd-nodes-before-duck-location-repair-v1.json` only if that matches,
   then compare be148088 before restoring
   `zmsgd-nodes-before-messenger-repair-v1.json`. This reverses the measured
   permissions and reintroduces known denied routes; do not perform it as an
   optimisation. A newer canonical generated registry supersedes both steps.
6. Wake-map rollback: compare current SHA6583194b and restore the private
   `codex-seats-before-duck-wake-repair-v1.json` preimage SHAf2996434. Reload only
   the common helper via `launchctl kickstart -k gui/501/org.zeroemployee.zeo.messenger.codex-wake`
   after verifying no in-flight queue child. Never resume or signal an actor.

No settings backups, credentials, transcripts, raw mailbox contents or token
values are in this evidence directory. The exact private backup paths are
recorded in receipts; their contents are not uploaded. R6/R7 release adoption
and drift reconciliation remain open, owned by Messenger with RT review.
