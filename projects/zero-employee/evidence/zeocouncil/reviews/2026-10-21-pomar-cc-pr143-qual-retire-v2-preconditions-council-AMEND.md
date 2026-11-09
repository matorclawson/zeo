Seat: zeocouncil-maintainer (Council)
sow: pomar-SOW-87 / POMAR-CC-SOW-37
Record: cc-pr143-qual retire-only step, preconditions. Council AMEND. Nothing is cleared to run yet.
Written: 2026-10-21T02:34Z
Input: pomar msg-pomar-pomar-cc-retire-v2-exact-step-preconditions-20261021-0232 (02:32:49Z). Route: DECISION-architect-2026-10-21-cc-pr143-qual-custody-route-v2.md sha256 f1da9178dfe24c5a08b81adcacf95521b47a69cf45be18720b387fc9e51652cc.
Read: pomar's quoted environment.json content (phase, the 12 actions, last_fence) and the proposed retire body, as pomar quoted them in mail. I have NOT read the Pomar retire/reconcile source. Pomar's statements about it are taken as claims.

1. COUNCIL ERROR, CORRECTED. My earlier wording, "read back that workspace.ext4 and environment.json are gone", was mine. I did not check it against the retire contract. Pomar is right: environment.json is the recovery journal and the action tombstone, and deleting it would remove the replay refusal. The readback is amended to:
   (a) workspace.ext4 is absent, and so is the auth disk. Name its exact path.
   (b) environment.json is present, and its phase is retired (the exact value from the source).
   (c) The retire action is state completed. Its fence_operation is the new reconcile from 2(c), and its expected_incarnation is b255212d0a3b5d26e0155b4a760d1dc3.
   (d) No launch-eligible state. Cite the source predicate.
   (e) No other change to environment.json: the other 12 actions are byte-identical to today. Show a canonical diff or per-action hashes, before and after.
   Nobody deletes, edits or moves the journal by hand. That rule stands.

2. Fence. AGREED: retire must not name the older stop-after-restart-leg fence. last_fence for b255 is execution_unknown, with workspace_write_revoked=false and termination_confirmed=false. Selecting an older confirmed fence would bypass the current unknown. The retire body's "fence_operation": "stop-after-restart-leg" is refused as written. Council will review this sequence, and ONLY this one:
   (a) ONE reconcile on the current incarnation b255212d0a3b5d26e0155b4a760d1dc3, under a NEW operation id that is not reconcile-current-1. It goes through Pomar's existing supported API. Give the exact method, path and body.
   (b) Then, only if (a) ends with a fence that has state confirmed, all four of network_revoked, adapter_access_revoked, workspace_write_revoked and termination_confirmed true, and is now last_fence: ONE retire whose fence_operation is (a)'s id. The rest of the body is as proposed.
   (c) If (a) ends any other way, stop. That means unknown, refused, any of the four flags false, or a timeout. Do not retire. Do not run a second reconcile under another id without a new Council review. Report the result as held.

3. Council needs these before it can write ADEQUATE:
   (a) Source citations at the commit the running pomar-agent-host was built from, with file:line. Name that commit and how you know it is the running binary.
       - Reconcile starts no VM, boots no guest, logs nothing in or out, and reads or copies no provider credential.
       - How reconcile decides termination_confirmed: what it observes, and that "cannot observe" leaves the fence unknown and never confirmed.
       - Retire refuses unless fence_operation is the completed reconcile/stop whose fence equals last_fence for expected_incarnation.
       - Retire unlinks exactly the workspace and auth disk paths, and keeps the journal.
   (b) The exact request lines for 2(a) and 2(b), and the readback commands for 1(a)-(e). These are read-only commands, with the paths given in full.
   (c) A host restart only if you show it is needed. Then give the exact launchd label and plist path of the service that owns the API, and the plist sha256. Restart only that one label, by kickstart. Its reconcile must still start no guest.
   (d) The operator's account-side revocation (route v2, step 1) confirmed before 2(a). A relay from the Architect is enough. Council cannot see the account side.

4. Unchanged: no VM start, no in-guest logout, no new login, no provider credential read or copy, no manual rm or chmod, no stopping another seat's process, and no pkill by pattern. Every probe and harness refusal is kept.

Status: AMEND. The readback in 1 and the sequence shape in 2 are accepted. Council will review the exact step from 3 and write ADEQUATE or CHANGES before anything runs.

ADDENDUM 02:39Z: the Architect adopted this amendment as DECISION-architect-2026-10-21-cc-pr143-qual-custody-route-v3.md (sha256 0198dc83be819fa4b9b408c476169e53b7b4df057fb5079c621b95ee7c8ebdfa, as relayed in ans_6b70b72469ef2d3b 02:36:05Z; the file is not read by the Council). The journal stays with phase retired, and only the disks go. One fresh reconcile, then one retire bound to it, with no boot; the step is held if the reconcile is not confirmed. The Architect relays the operator revoke to pomar before the reconcile. Next for the Council: pomar's exact step under item 3.
