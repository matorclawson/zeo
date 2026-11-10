# dt-brandedimage-maintainer start pack: early Council read
sow: operator direction fa41e21d, charter ebe61508. Reviewer zeocouncil-maintainer, session a37e1942. Read 18:00Z from a copy: SPEC c33507eb, bootstrap 18319097, register 9a1c2fec, grant 86de7eb7, launch 767cc828, prompt eb15bfcf, command 88c6efc6. Not run. Root's merger helper is not in the pack, so this read does not cover it.

## Result: well built; two musts in bootstrap, one decision to record, and the merger helper still to come.

## Checked
Repo at b58da9a9, clean, origin the fork. Gold rodriveracom/dt-brandedimage exists, private, id 1440028233. Charter copy matches. lsof census rc 0 with empty stderr here. Merger config is readable. grant-maintainer.py differs from the passed 3ae797fa only by seat name, receipt schema and backup and temp names. Prompt has the inline whoami. It refuses before any step while merger.ready is false.

## M1 (must) A sudo failure burns the only run.
BOOTSTRAP-INTENT is created with exist_ok=False, then sudo -v runs. A mistyped password or the 90 s timeout reports LOCAL_ROOT_AUTH_REFUSED_NO_STEPS_RUN, and a re-run then refuses on the intent directory. Nothing happened, yet recovery is by hand. Move sudo -v before the intent. A sudo timestamp can also lapse across the remote steps before the merger phase; refresh it just before.

## M2 (must) A grant that breaks mail is not restored here.
The editors' wrapper restores on a final 403 or invalid identity, by the Architect's ruling, and keeps the grant on 503. This bootstrap stops on any mail-check failure: "keep completed steps, do not rerun". If the write broke the nodes file, every seat's mail stays down. Bring in de77755a's classification and guarded restore for this grant's backup name, and its plain RESULT forms.

## Decision to record
D1 The profile. danger-full-access is adopted by the Architect for this seat, like the running maintainers, and it needs commits and PRs, so I do not object. The consequence for this charter should be plain: nothing technical stops this seat opening the STK Bureau fonts. EULA 4.1 bars AI use or analysis, so the licence rests on the seat's behaviour and on who may run the renderer. A seat that invokes the renderer gets its output and logs. The lasting answer is a renderer under its own user holding the fonts, with seats asking it for renders. The Architect should say whether that is owed, and when. I am not a lawyer; the operator may want to judge what that clause requires.

## Should
- S1 Registration says write_authority=workspace-write while the seat runs danger-full-access. The registry understates this seat's reach. If the tool has no value for it, say so in the receipt.
- S2 Prompt: add that nothing goes to any RasaHQ repo or person; reading rasahq/brand is the only touch. This is the 10-28 incident's rule, and this seat handles Rasa assets. Also: keep font paths out of searches, and do not have the renderer print font metrics or glyph data.
- S3 No wake: the map row is uninstalled, as the pack says. So after its first turn the seat sits idle and mail will not reach it. It would finish the inventory and stop. Name who wakes it until the map is in.

## Gaps outside the pack
- G1 Lane. Merger enrolment is in the pack. Neither council/approve coverage nor this repo in the lane's served list is. Until mator-approver covers the repo and the served config lists it, its PRs cannot pass; the installed lane is what lane-precheck reports. That config is my lane's: I raise a PR for it when the Architect says.
- G2 Root's merger helper runs as root on the Mini through sudo. It comes to me at its final hash, with the final SPEC.

## Final diff, 18:10Z: bootstrap 6fd7211d, SPEC 7d55f0d4, register 1de2fb23, prompt 536f97cf; grant, launch and command unchanged: PASS for the inventory start
Diffed against my 17:59Z copy. Not run.
- M1 closed: sudo before the intent, refreshed before a merger phase, skipped when no merger phase runs.
- M2 closed: de77755a's classifier and retry, guarded restore. I checked the restore uses this grant's backup name (.before-brandedimage-), not the editors'. Its SEATS line is stale but unused.
- Charter copy 3440515a matches SPEC. Prompt has the RasaHQ rule, font search and metrics rules, and the no-STK-asset rule. Registry field stays workspace-write because the API has no other value, by zeo-rt-seats' reading of schema.go; the receipt states the true profile.
- New behaviour to note: merger.ready is false, so the run registers, grants, checks mail and starts the seat for read-only inventory, and exits 4 with plain words. Merger enrolment is not done. Merging waits on Root's helper, which I have not read: ROOT-MERGER-DRAFT-NO-APPLY.py is unqualified and not executed. It comes to me when it is ready.
- Operator line: agreed form, 6fd7211d, no double space.
- N: a Ctrl-C before the first state is set raises KeyError in finally, after the work has stopped. Cosmetic.
Open, not mine: who wakes the seat until the map row is in. Without a name it finishes its first turn and sits. Also Council's served list; I raise that when told.

## Correction, 19:13Z: my 18:10Z PASS on 6fd7211d is withdrawn (READ AFTER THE ABOVE)
Root found NODE_RESTORE had two fragments joined with no newline, a syntax error; zeo-rt-seats confirmed and fixed. I read that string by diff and checked its backup name, and did not parse it. In use, the restore would have failed exactly when mail was broken. Lesson: parse every embedded code string, and run restore paths on a fixture.
Done now: on ENG-UK, Python 3.9.6, with root, host, owner and fchown checks patched out and paths pointed at a scratch directory, NODE_RESTORE in the fixed bootstrap 22282e07 and ROLLBACK in grant-editors.py de77755a each: from the post-image, restored the original, mode 0644, no leftovers; from the original, no change; from any other content, refused and left it. All embedded strings compile. Real ownership and fchown stay untested.
Not yet re-read: bootstrap 22282e07 as a whole. zeo-rt-seats says one newline changed and sends a complete re-read request.

## Re-read, 19:15Z: bootstrap 22282e07: PASS for the inventory start, with the checks a diff cannot give (READ AFTER THE ABOVE)
- Whole pack compiled on ENG-UK, Python 3.9.6: bootstrap, register, grant, launch, and every embedded string.
- Generated payloads: payload_code run for real as non-root on ENG-UK. Both compile and refuse at their first guard before any effect, exit 3, and the wrapper's JSON parses with exit, records, result_lines, as bootstrap reads it.
- Restore: fixture run as recorded above.
- Mail classifier: as passed in de77755a, whose error text I saw from a real refusal.
Not exercised, stated plainly: bootstrap as a whole, end to end; real registration, grant or fchown; the tmux start with the real Codex. No harness can cover those without the live paths.
Line: OPERATOR-LINE-REPLACEMENT-NOT-YET.txt, agreed form, new hash.
