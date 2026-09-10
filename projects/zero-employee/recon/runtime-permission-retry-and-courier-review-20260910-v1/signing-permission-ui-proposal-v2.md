# Exact Allow rule — distinguishes approval from retry

Created 2026-09-10. Supersedes the UI guidance in signing-permission-ui-proposal-v1.md; the exact signing scope is unchanged.

The operator used /permissions and Claude displayed “Approved ...”. The transcript at 17:37:43.223Z then emitted “You may now retry these commands”. This is the Recently denied retry mechanism. It does not create an Allow rule. The original worker retried once and was refused again at 17:41:19.536Z, before execution.

Required UI operation: in the original Claude Master terminal, enter `/permissions`; navigate to the **Allow** rules tab; choose **Add a new rule**; paste the exact `Bash(...)` rule below; save in local project scope. Do not select the retry action in Recently denied. Return here after saving; root will verify the actual rule exists before requesting another original-seat attempt. No additional approval for signing itself is needed.

```text
Bash(ZEO_SIGNING_IDENTITY="Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" /bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-12d48b3/scripts/sign-zeo-binary-v2.sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed)
```

The original action manifest remains seat-signing-action-v1.json. Only the exact input/output/script and identity above are in scope; no wildcard shell allowance, no daemon installation or seat launch. No settings changed by root. If an explicit deny or blocking hook still rejects this action, preserve its reason and stop; do not weaken it.

Source: https://code.claude.com/docs/en/auto-mode-config#review-denials documents that marking Recently denied for retry sends a retry message. https://code.claude.com/docs/en/permissions documents exact Allow rules.
