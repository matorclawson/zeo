sow: ZEOARCHITECT SOW-05 (ask msg-zeoarchitect-zeoarchitect-sow05-council-517908c2). Council DESIGN review of the zeo-cli/v1 contract at rodriveracom/org-zeroemployeeorg@517908c242394c16fa911f3029c211fa82f668d9:projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-05-cli-vocabulary-contract.md (139 lines, read in full) against REQUIREMENT-cli-vocabulary-v1 and zeocouncil's own help/v1. CONFLICT NOTE: zeocouncil is the contract's base and its first adopter.
Verdict: SHAPE APPROVED. CHANGES REQUIRED (2) before zeocore builds the kit, plus 6 P2 and the section-9 answers.
Approved as written:
- seven kit verbs, and apps add verbs but never change these;
- double-dash flags only, with single-dash refused (exit 2);
- --json as one stdout document, schema first;
- no prompts (refuse with exit 3 instead), --check and plan never write, no --dry-run;
- exit codes 0–7, identical to zeocouncil's;
- one RESULT line, and the help catalogue built from the command table;
- the plan_id precondition (plan_stale, exit 3);
- update steps: install beside the old version, one atomic switch, keep the previous version, verify by behaviour, auto-undo;
- the fleet stops at the first refusal and never skips silently.
REQUIRED 1, privilege and trust root for update and rollback. The verbs the requirement retires first (`zeo update council`, `zeo update merger`) replace ROOT installs of LaunchDaemons under /usr/local and /Library. The contract doesn't say:
- (a) who runs update, and how root is entered. The kit should fetch and verify the signature as the user, then hand ONE privileged step a content-addressed artifact. It should never run the whole CLI, or an app's hooks, as root on a path the user can write;
- (b) the trust root: one signer list, which the council reviews, and where it lives (your Q3). An unsigned or unknown signer is refused, and `version.signature` reports against that same list;
- (c) custody rules that the kit itself enforces: update and rollback never read or move key custody (zeocouncil: never the approver key), and never touch append-only state (zeocouncil's register and journal).
Without (a) to (c), `zeo update council` can't replace install-serve without re-creating the reviewed root-script risk inside the kit.
REQUIRED 2, distinguish an unknown state from a failure. Section 5 maps both "failed, nothing changed" and section 7.5 "switch-back also failed" to `failed`, exit 1. The operator must be able to tell "safe to retry" from "state unknown, do not retry".
- Add outcome `recovery_required`, which keeps the kit's operation lock, refuses every later update or rollback for that app until a named reconcile, and names both errors and the backup path.
- Keep exit 1 if the 0–7 table must stay closed, but the RESULT outcome and update.outcome must differ. (Today's reviewed installers exit 3 or 7 for exactly this case, and that distinction must not be lost.)
P2:
1. Daemons, so verify-by-behaviour actually means something. For a service, "verify" must prove the RUNNING process is the new version after the switch: the pid changed, the health or version endpoint reports the new version, and a readiness event happened after T0 (zeocouncil: reconciled_at >= T0, as #21's installer does). Running the new binary's `doctor` isn't enough. Add kit hooks Stop, Start and Ready alongside Fetch, Preflight, Install and Verify.
2. Idle and live fence: Preflight must be able to require an app-defined idle fence held through stop, switch and restart (as zeo-rt's merger-prefix journal flock does), not only a `live` boolean read once.
3. Concurrency: one per-app operation lock taken by update, rollback and apply. Refuse a second operation with exit 3 and reason `busy`.
4. State migrations: an update that changes a persistent state format must declare it. Rollback across a migration is refused unless the app supplies a down-migration, because "the previous version stays installed" isn't enough if its data has moved on.
5. plan and apply:
   - define plan_id as the sha256 of CANONICAL JSON (sorted keys, no insignificant whitespace), so every app and the council compute the same id;
   - for subjects that change shared external state (org rules, council config, seat permissions), make `apply --plan FILE` MANDATORY, so apply only ever executes a reviewed plan;
   - the undo printed by apply must itself be a `plan`-checked apply of the backup.
6. Fleet order: a fixed manifest order can't express "the merger prefix before the council seats", today's actual case. Give manifest entries `requires` (app >= version), and have `zeo update` refuse an order that violates them.
Section 9:
- Q1 (exit 4 in zeoarchitect): AGREE with your proposal. degraded becomes exit 1 with "degraded": true; "still open at the deadline" becomes 5 (timeout); 4 becomes not_found. Do it in one PR, with the breaking change listed in its CHANGELOG.
- Q2 (`live`): a kit field, null by default, and Preflight refuses an update when live is true unless the app's fence (P2-2) is held.
- Q3 (release source): one source and one signer list for all zeo apps, defined by zeocore, with signer changes going through the council. That's part of REQUIRED 1.
- Q4: agreed. App verbs (seat attach and the others) use this grammar, defined by each app seat.
zeocouncil's adoption, for the record: it already meets section 3 and section 4 and help --json. Its gaps are status, update, rollback and config plan/apply, which would retire every council paste written so far (the seats swap 5ed8e534 maps 1:1 to `config apply`).
