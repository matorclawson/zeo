**Created:** 2026-09-10 · **Status:** PROPOSED — operator approval still required

Supersedes transition-permission-review-v1.md's description of the Master console. The console is now in ordinary input with pending text; root has not submitted it. The requested operation and launcher bytes are unchanged.

Approve one bounded daemon replacement and its exact saved permission:
- Add the single rule below to `permissions.allow` in `/Users/rodbot/code/zeroemployeeorg/org/.claude/settings.local.json`, preserving every existing entry.
- Let the original Claude seating owner make one attempt through its normal permission system after checking the launcher digest and current preconditions.

```text
Bash(/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/execute-reviewed-v8-transition-v1.sh)
```

The reviewed launcher briefly replaces only `gui/501/org.zeroemployee.zeo.operating` with the already signed binary, using the tested v8 transition. It checks the recorded identities of all31 existing consoles before and after. It does not sign again, launch seats, transfer Principal authority or install the supervisor. Every attempt writes a private transcript and exit code; failure stops and preserves evidence.

Launcher: [execute-reviewed-v8-transition-v1.sh](execute-reviewed-v8-transition-v1.sh), SHA256 `32681b79334f08a2422c2cc6ac3f0429a6b78c5530af8707ffb31b9e0f7fc86b`. Root re-read all26 lines and verified the unchanged digest this interval. The launcher pins the original v8 script, readback helper, fleet manifest and signed binary; its permission entry has no wildcard.

The exact rule is currently absent. No permission setting changed and no transition ran. Claude Code rejected the original owner's preflight and production command before execution with only “Blocked by classifier.” The refusal events remain in transition-runtime-refusal-events-v1.json and SOW83. This explicit approval is required to change the saved permission and permit that original actor's next attempt; a peer message or broader product vision cannot substitute for it. Approval would not waive any other runtime refusal.

Why Project settings (local): the operating Claude version is2.1.231. [Anthropic's settings documentation](https://code.claude.com/docs/en/settings#where-claude-code-keeps-the-local-file-in-a-git-repository) says worktree sessions use the local file at the main checkout from version2.1.211, subject to documented ownership/platform exceptions. [Its worktree documentation](https://code.claude.com/docs/en/worktrees#what-worktrees-share-with-the-main-checkout) says those saved approvals persist across worktrees. Root verified this main-checkout file exists and the Master worktree has no separate local file. This is a project-local allowance, not a user-wide or shared tracked-policy edit.

You can approve here in plain text: “I approve the exact daemon-transition action and its project-local permission entry described in v2.” Root can then apply the one entry and notify the original owner; no JSON editing or console relay is required from you.
