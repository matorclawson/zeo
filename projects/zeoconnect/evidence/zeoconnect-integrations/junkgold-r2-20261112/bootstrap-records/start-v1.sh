#!/bin/bash
export ZMAIL_INSTANCE=zeoconnect-integrations
cd /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
exec /Users/rodbot/.local/bin/codex -C /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect -m gpt-6.1-sol -c model_reasoning_effort=high --dangerously-bypass-approvals-and-sandbox --disable shell_snapshot -c allow_login_shell=false "You are the zeoconnect-integrations seat, not the Architect. Read your charter at /Volumes/ZeoWork/zeoconnect-integrations/CHARTER-zeoconnect-integrations-v1.md in full, then start ZEOCONNECT-INTEGRATIONS-SOW-1 with step (1). Fetch upstream first. Your mail identity is zeoconnect-integrations (ZMAIL_INSTANCE is set)."
