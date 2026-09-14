---
sow: runtime-woodpecker-retirement
n: 18
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator tooling boundary and Elders issue703 comment5666229249
---

The actual enabled interruption succeeded at bounded Runtime source8495c44fe236c4bdcfcfc069991eb521d184bf0c, qualified by request d061ae923e956d93f8ac257610407b3b918d5a10273faecab2a725811405e766 and published with receipt digest sha256:24c2fc9b9a4e5166ab02223a059dd6b5ca33053fc2cd96eb67e02f798bb45094. That qualification ran16:36:29.498463Z to16:42:16.444711Z. Source identity remains distinct from the subsequent hardening commit.

Canary startup began16:43:27.985404Z. Go recorded PREPARING16:43:29.817795Z and ENABLED16:43:37.533422Z after a fresh authenticated heartbeat. The independent observer saw scheduling enabled with pipeline15 still queued at16:43:37.561684Z and sent SIGKILL to the exact launchd service at16:43:37.566287Z. Launchd restarted once. Go fenced transport, paused the agent and recorded BLOCKED ci.worker_prior_execution_requires_reconciliation at16:43:38.666472Z. Launchd reported runs=2, last exit code=0 and not running, rather than a retry loop. All54 observations through16:44:14.376387Z kept the work pending with started=0; the final observation was paused. JSONL digest167e1ef4d08aba9c50268dc5aa104c31c7b947b39d162057bdcc7032c56b47a2 is preserved. The durable ownership claim remained after restart.

Before reconciliation, direct guest inspection proved MainPID=0, inactive service, no containers and no worker tunnel listener. The actual provider detail showed pipeline15 and its workflows/children pending and unassigned. Supported Go reconciliation then cleared the matching claim; no ownership file was manually removed or fabricated. The owned launchd service was unloaded. This proves this queued-work interruption; it does not claim an active-job interruption.

Review found two lasting-capability corrections. First, an empty Docker inventory alone is insufficient while an agent might already hold work. Go now stops the verified pinned worker during fencing, requires MainPID=0 at quiescence and fetches pending pipeline detail to reject assigned or started workflows before ownership release. Second, the private firewall-repair shell file had become a required startup input. In accordance with the Operator's tooling boundary, repair logic is now implemented in Go. Installed policy supplies only ordered rule data:24 rules in five chains. Runtime retains the separate complete-firewall fingerprint, bounds duplicate removal, preserves unrelated shared-chain rules and restores rule priority. Temporary Python/Ruby tools remain actor tooling, not service dependencies.

These corrections are committed as39352f8b5c56a807b73567e812ecd46934b54b7d after complete isolated make verify v10 passed. The superseded v9 test was explicitly stopped at exit137 when its source was superseded, not counted as a pass. Exact-source signed qualification request17cd6e2a6f6217a3deddb7ec4b41e830c713c80bbd09166e29b48f0442365808 is now running; no current-source host execution is claimed yet. Policy org-worker-20260914-v4 and distinct crash/negative artifacts are prepared but not yet installed or executed. Next is final-source qualification, repeat crash/reconciliation proof and the nine missing-prerequisite cases, then the remaining elders' connected acceptance sequence. Production services, protected rules and inference remain preserved. This is an intermediate durable finding, not the consolidated acceptance return.
