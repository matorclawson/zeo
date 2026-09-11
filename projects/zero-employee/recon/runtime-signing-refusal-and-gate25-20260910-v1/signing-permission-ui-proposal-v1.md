# Signing permission proposal — not installed

Created: 2026-09-10. Operator signing approval is already recorded. Claude Code 2.1.231 auto mode rejected original tool toolu_01VGJZPM9ZoaAHd2qYAb5YwC before execution at 16:48:13.250Z with only “Blocked by classifier”. No macOS Keychain prompt was reached.

This is a proposed user-controlled, exact-command allowance in the original Claude Master session. No permission file has been changed, and this proposal does not itself authorize a retry. Do not remove existing deny rules, hooks, or classifier policies.

In the original Claude Master terminal, enter `/permissions`, open the Allow rules, and add the single exact rule below in local project scope. The signing worker is a background subagent: an Ask rule would auto-deny rather than reliably display a prompt, according to Anthropic's subagent documentation. The newer Auto mode tab is not available until 2.1.246; this proposal uses the ordinary permissions rule editor.

```text
Bash(ZEO_SIGNING_IDENTITY="Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" /bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-12d48b3/scripts/sign-zeo-binary-v2.sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed)
```

No wildcards. The command names the already-reviewed absolute script, exact unsigned input and separate signed output. The worker must execute it from the manifest cwd after fresh script/input hash and output-absence checks, then verify actual certificate fingerprint, TeamIdentifier, designated requirement, input preservation, output and signing-record digests. Expected cwd:

```text
/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-12d48b3
```

The original approved script has a known failure branch that deletes its newly generated signed output when its designated requirement contains cdhash; preserve the native tool transcript and report this limitation. Do not modify the pinned script during permission resolution. Permission matching is command text, not file-content pinning; fresh hashes remain required. This allowance grants no daemon installation, seat launch, supervisor activation or TCC configuration. Remove the exact allowance through the same UI once the one signing action is resolved.

An existing deny, blocking hook, managed policy or autoMode.classifyAllShell may still prevent execution. Do not remove or weaken such a control; stop and report its exact reason. No claim is made that a UI edit has succeeded or that a future attempt is accepted. The specific refusal did not give enough information to identify its cause.

Official references, read 2026-09-10:
- https://code.claude.com/docs/en/permissions — /permissions and exact Bash rules.
- https://code.claude.com/docs/en/auto-mode-config — narrow rules and classifyAllShell; Auto mode editor version requirement.
- https://code.claude.com/docs/en/sub-agents — background subagent prompts auto-denied.
