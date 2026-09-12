**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Exact Claude readiness filing permission proposal

Not applied. Operator approval is required for this correction to the recorded provider denial. Installed Claude Code is 2.1.231. Keep the existing session b394d54e-eeb6-453a-864f-b4ee623c4686, tmux zeoruntime-principal-zep9, pane %64, PID 68333. No second candidate is needed.

The exact pending command is:

```sh
GH_CONFIG_DIR=/Users/rodbot/.config/gh-principal gh pr comment 676 --repo rodriveracom/org-zeroemployeeorg --body-file /Users/rodbot/.local/share/zeo/principal-resume-20260911-v2/zep9-readiness-evidence-v1.txt
```

The reviewed file SHA256 is 84694375417d9c2ed92c65b54dad958a44fbb1eccf52ef65abd1eb74576d749c. It reports readiness only; it grants no authority. Its inherited queue is historical and the eventual ResumeReceipt must consume SOW108 and CI75 before claiming current state. Verify the file digest again immediately before retry.

Proposed additive rule (no wildcard):

```text
Bash(gh pr comment 676 --repo rodriveracom/org-zeroemployeeorg --body-file /Users/rodbot/.local/share/zeo/principal-resume-20260911-v2/zep9-readiness-evidence-v1.txt)
```

After explicit Operator approval, add this one rule through the existing session's /permissions interface, or append it to the existing permissions.allow list in /Users/rodbot/code/zeroemployeeorg/org/.claude/settings.local.json without replacing any prior entries. Claude documentation for this installed version says local permissions resolve through worktrees to the main checkout; this is a repository-local rule, not a session-isolated configuration. Its exact command/path scope and prompt removal after successful posting bound the temporary permission. Keep auto mode and existing deny/ask rules. Do not paste this fragment as a whole-file replacement. Retry the ORIGINAL guarded command in the same Claude session; do not post its readiness here. Preserve any new refusal and use the normal review route. Remove only the added rule after successful posting, then independently read back the comment before reviewing one explicit authority cutoff. The later ResumeReceipt is a separate command and is not covered by this rule.

Official references checked 2026-09-11: https://code.claude.com/docs/en/permissions (Manage permissions, Bash rules, worktree-local rule scope) and https://code.claude.com/docs/en/permission-modes (auto mode). Existing settings were inspected for the prospective merge, not changed. No credential files were read. The earlier exposed default-store GitHub token remains an Operator-owned rotation item; its value is absent from this packet.

The exact refusal is preserved in claude-filing-denial-v1.json. The automatic classifier supplied only "Blocked by classifier" as its reason and explicitly directed the user to decide whether to add a Bash permission rule. The applicable role .claude/agents/zeo-principal.md says: "Never route a refused action to another provider, account, seat, permission mode, or transport." This proposal follows its supported correction route and awaits approval.
