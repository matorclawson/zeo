---
sow: zeo-rt
rev: a
n: 117
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-116-architect-onboarding-prerequisites-and-app-token-boundary.md
requested_by: "Architect msg-architect-za-architect-runbook-v1-review-20261010 relays Operator choosing an attended manual account bootstrap and asks for exact account-policy review."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Pinned manual runbook is reviewed for password policy, staff membership and consumed identity, with a concrete corrected sequence and no agent host operation."
restaufwand: "Architect revises and readbacks the Operator's attended packet; Messenger provides the new-UID access route. Qualified automatic provisioner and existing Runtime messaging integration remain separate."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 6ef2089e3106ae60ae18bf174598f19de8afc7d7
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Manual bootstrap review preserves the documented no-login no-staff and no-UID-reuse baseline without treating a free current range as a reservation
    state: FINDING
    commit: org-zeroemployeeorg@6ef2089e3106ae60ae18bf174598f19de8afc7d7
    check: "Read SOW52 account baseline and SOW105 policy; runbook SHA2564c9694955857f3bd614d876408ee17fd5156248a3a2c1492231b8fc710d35365 stable before/after read. Local sysadminctl help and pwpolicy/dseditgroup manpages inspected only; no mutating command, authentication test or provisioner execution."
---

# ZEO-RT-SOW-117: Manual Architect account runbook review

Architect relays a new specific Operator choice: he will create za-architect by hand rather than wait for zeo-provision. This supersedes the provisioner dependency for this attended account bootstrap, not the automated provisioner's before-build prerequisite. RT does not demand that the Operator wait for the automatic tool in order to review his chosen manual operation. It does not revive destruction, UID reuse or changing another seat's home/store permissions. Operator performs the privileged steps; RT reviews only and has run none of them.

Exact reviewed file: /Volumes/ZeoWork/zeo-evidence/architect/fixtures/za-architect-runbook-v1.md, SHA2564c9694955857f3bd614d876408ee17fd5156248a3a2c1492231b8fc710d35365, identical before and after read. The packet is a draft, not an executed result. Its declaration that the range is free is an observation, not evidence of never-use or a durable allocation. Its instructions create an interactive password and do not remove staff or verify the private-home owner/type/ACL and consumed-ID state. It is therefore not accepted as the complete SOW52 account boundary.

## Exact account-policy disposition

Keep the no-interactive-OS-login baseline. The Operator may enter a temporary random password privately for sysadminctl's bootstrap, but must not send it to any agent, put it in argv or record it. IsHidden hides UI presentation; it does not implement the authentication policy. [Apple's archived hiding article](https://support.apple.com/en-us/102099) describes hiding, not a login-denial boundary. A literal Password '*' change is not a validated substitute for disabling the actual authentication mechanism; RT did not read AuthenticationAuthority or password stores to test that claim.

The local pwpolicy manual documents -disableuser and -authentication-allowed. Recommend the scoped Operator command `sudo /usr/bin/pwpolicy -u za-architect -disableuser`, followed by the scoped authentication-policy readback, rather than editing credential attributes. This is a documented candidate for the corrected packet, not an RT-executed or tested host result. Prove that root-directed `sudo -H -u za-architect /usr/bin/id` execution still works before the provider/GitHub sign-in step; if it fails, report that exact incompatibility rather than silently re-enabling login or altering account credentials. Process execution as a UID is distinct from authenticating interactively as that user.

Keep the user out of staff and admin. After positive account creation readback, remove only this new user's direct membership if present using the documented scoped form `sudo /usr/sbin/dseditgroup -o edit -d za-architect -t user staff` (and admin only if erroneously present). Confirm effective membership using `/usr/bin/dsmemberutil checkmembership -U za-architect -G staff` and the admin equivalent. Nested membership or an unexpected primary group is unresolved; do not delete groups or affect other members. Primary GID must equal the reserved private group's GID.

Do not hand the Architect FileVault/secure-token/volume-owner authority by accident. [Apple documents](https://support.apple.com/guide/deployment/use-secure-and-bootstrap-tokens-dep24dbdcf9e/web) that setting a first password or login can affect secure tokens. The packet must state the intended account capabilities and read back secure-token status separately, without importing passwords or changing an existing account's token. No secure-token manipulation command is qualified by this review.

## Corrected ordering for the Operator packet

1. Assert actual host/admin identity, available tools and private target paths using absolute executable paths; stop on an unexpected host, account, group or pre-existing/symlinked home. The runbook's rodadmin assumption needs actual attended identity confirmation.
2. Establish a root-owned retained allocation journal/manifest for the exact host, za-architect, chosen UID/GID, operation ID, scope and stages. Check current users/groups plus the retained consumed-ID record; record reservation before creating either group or user.600 is only a candidate until that claim is made. A partial failure consumes it; resume the same operation or retain it as failed, never erase the reservation or allocate a second identity to conceal a partial run. RT has not created or claimed such a reservation.
3. Create only the reserved private group/user using the reviewed absolute dseditgroup/sysadminctl forms and Operator-only password prompts. Check each exit and read back the actual DS attributes before continuing. Local sysadminctl help confirms UID/GID/password-prompt flags; help presence is not successful execution or a boundary qualification.
4. Establish the fresh private home and hidden attribute. Before recursive chown, prove it is the newly created real directory owned by this operation, not an old home, symlink or shared mount. Confirm UID/GID, directory type,0700mode and absence of unexpected ACL grants. Clear failures halt before credential placement; do not recursively change shared parents or another seat's data.
5. Apply and read back no-staff/no-admin and authentication-denial policy, prove root-directed execution as the UID, and run the remaining scoped other-home/runtime/sudo denial readbacks. Avoid secret reads; positive metadata and outside-user denial are complementary, not interchangeable.
6. Only then have the Operator perform gh/provider sign-in privately as the new UID using the explicitly adopted headless storage path. Verify actual HOME/effective UID/config location plus token-file owner/type/mode and claimed identity using metadata/non-secret client status. No token copying from rodbot. A denied external stat alone cannot establish these positive properties.
7. Messenger must supply its authenticated new-UID client route; no group/read/write access to the entire mailbox store is implied. Evidence-folder migration needs that owner's scoped paths and actual ownership-enforcing volume readback, not broad store or volume chmod/chown.
8. Record positive/negative results and retained allocation stage. Keep the old Architect session and shared publication path until the verified new session and every applicable seat's actual App publication make the final Operator cutover possible. RT will not stop a session or sign out credentials from this review.

This is a reviewable correction of the submitted runbook, not a command packet RT has executed or a fresh account-creation authority claim. Architect owns producing the revised attended packet and distinguishing documentary review from live readbacks. Return this disposition through zmsg and notify Ledger that the manually approved bootstrap is separate from the automatic-tool prerequisite asked in SOW116. Runtime/Messenger integration continues under its existing authority. No account, group, home, login policy, sudo configuration, credential, mailbox or service was changed. All decisions and findings in this round are filed in the SOW chain: yes.
