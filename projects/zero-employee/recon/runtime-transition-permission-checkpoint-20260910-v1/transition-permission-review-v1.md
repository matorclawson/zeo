**Created:** 2026-09-10 · **Status:** PROPOSED — requires operator approval

The signed binary is already verified. This proposal authorizes one specific operation: replace the ZEO operating daemon with that signed binary, using the independently tested v8 transition. It briefly stops and restarts only `gui/501/org.zeroemployee.zeo.operating`. The script checks the recorded identities of all 31 consoles before and after; it does not launch seats or transfer authority.

Claude Code rejected both the original seat's read-only preflight and the assembled transition command, giving only “Blocked by classifier.” Neither rejected tool ran. This is a Claude Code permission decision, not evidence of an OpenAI refusal or a macOS privacy prompt.

Approve these two linked parts together:
1. Add exactly the following entry to `permissions.allow` in **Project settings (local)**, preserving every existing entry.
2. Have the original Claude seating owner execute this command once through the normal permission system after independently checking the launcher digest.

```text
Bash(/bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/execute-reviewed-v8-transition-v1.sh)
```

Settings file: `/Users/rodbot/code/zeroemployeeorg/org/.claude/settings.local.json`.

The [26-line launcher](execute-reviewed-v8-transition-v1.sh) fixes PATH to system directories, verifies the v8 script, readback child, fleet manifest and signed-binary hashes, then runs the unchanged v8 transition. It saves stdout/stderr and the exit code in a new private evidence directory. Launcher SHA256:

```text
32681b79334f08a2422c2cc6ac3f0429a6b78c5530af8707ffb31b9e0f7fc86b
```

The launcher is newly prepared to make the requested permission one exact command. It has been statically syntax-checked only. It has not been run, and no permission setting has been changed. The underlying v8 transition passed 28 owner tests plus four independent negative cases and a positive control. After any bootstrap attempt, a failure preserves evidence and stops; it never automatically rolls back.

No wildcard, global Bash grant, permission-mode change, signing repetition, macOS privacy-setting change, supervisor installation, seat launch or authority transfer is included.

The Master terminal currently has a separate `ps -p 89190 -o pid=,command=` approval dialog. Choosing **1. Yes** approves only that read-only inspection and clears that dialog. It does not approve deployment. I have not answered it or sent Enter.

On your explicit approval here, I can add this exact local rule and return the reviewed command to the original actor. You do not need to paste JSON. A generic “retry” of an old denial is not the persistent allowance proposed here.

Anthropic documents [exact Bash permissions and compound-command handling](https://code.claude.com/docs/en/permissions#compound-commands): compound operations are checked by subcommand. The proposal uses one explicitly reviewed launcher command to make the scope inspectable and the user grant exact; it is not executed without this new approval.
