---
sow: operator-runtime-restoration
n: 111
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 4
sow_repo: example-org/org
work_repo: example-org/zero-employee
requested_by: operator directive 2026-09-11 remote device code authentication and
  confirmed Codex seat replacement
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

Continues SOW110. Operator corrected the login route to remote device authentication, then confirmed done. The browser session was cancelled and the supported codex login --device-auth process exited 0 with Successfully logged in. The one-time code and OAuth material are not archived. The token-revoked blocker is resolved by successful model responses, not merely login-status metadata.

## Actual replacement seats

The existing Master thread resumed without replacement or duplicate creation: 01a09080-a7a3-74b1-ad5b-2531c84c24e0, GPT-5.6-Terra, medium reasoning, native console zeoruntime-master-codex-g1, session zeoruntime-master, pane %32, PID24371. First successful assistant response was 2026-09-11T12:55:31.241Z. Only after that response was Sparring launched from the prepared v2 spec: thread 01a09089-e9a1-7903-8fc8-c684b0f653ff, GPT-5.6-Sol, medium reasoning, console zeoruntime-sparring-codex-g1, session zeoruntime-sparring, pane %33, PID60044. Both actual threads were independently read from Codex metadata and both native console-status responses were PROVIDER_STARTED, VERIFIED_RUNNING, LAUNCH_VERIFIED, authority NONE. Both consumed their seating packets and began real work. Old Claude Master g5 remains RETIRED with ORIGINAL_PROCESS_GONE. Claude logout and original dirty-work preservation remain SOW109.

## Behavioral readiness and guard gap

Hypothesis: shell startup shadows the guard-first native PATH. Direct evidence: both Codex seats observed /opt/homebrew/bin/gh and /opt/homebrew/bin/git rather than terminal-tools guards. Source /Users/rodbot/.zshenv:3 prepends /opt/homebrew/bin, /opt/homebrew/sbin and the user local bin before the inherited PATH. Independent same-input subprocess controls reproduce ordinary zsh -c and -lc selecting Homebrew; zsh -fc and bash -c select the intended native wrappers. Observation that would falsify this cause: ordinary zsh preserving the guard-first input, or zsh -f continuing to shadow it; neither occurred. Blind spot: a full Codex launch remedy is not implemented or behaviorally certified. Do not claim environment enforcement from launch flags alone or change the Operator's shared dotfiles as an incidental fix.

Both seats successfully used their actual absolute native terminal-tools gh guards to check identity: Master matorclawson account261499607; Sparring profrod-sparring account210677307. These are distinct from pinned underlying bin/gh executables. Principal cancelled Master's proposed direct pinned-executable escalation before execution because it was mislabeled as guarded. Later one-time approvals covered only the correct native guard's authorized mailbox read and Master readiness filing attempt; no persistent permission or profile rule was added. Sparring initially followed stale role prose naming gh-profrodai; its network attempt failed and escalation was interrupted, then the assigned-profile correction was consumed. No credential store was read by Principal.

Sparring's canonical readiness envelope msg_a5d8c427-4d8b-49d0-bba6-be5aa61cd28b passed envelope lint and was committed through native Git with reported local commit79ac96d8. It was posted through native gh pr comment to https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5634823651 at2026-09-11T13:02:56Z by profrod-sparring. Principal independently read the remote body and compared it exactly to the local artifact, SHA256 acd4aeb6bc1ba4b1125e85a655375b73e6461f3c940d1bfe27e70e454ec9583c. Delivery and Principal acknowledgment are proved; normal-duty release is not. Sparring's subsequent native Git post-check returned activation.store_fence_unavailable and was not bypassed. Do not claim verified remote ancestry from its local commit output.

Master's v2 canonical envelope msg_28e281e4-1017-4468-a9b2-0e5d1235f78d passed lint with zero findings. Native guarded gh api -X POST to PR676 comments returned seatprofile.tool_arguments_refused; Master is preserving local receipt/report and has not posted through an alternate route. Other exact shape refusals for gh pr view and an API URL containing per_page were preserved separately. This Codex refusal is distinct from the predecessor Claude classifier refusal. Neither is erased or reattributed to exhausted usage.

## Principal assessment and exact continuation

Seat launch and real model operation pass for both requested models at medium. Normal operational release remains HELD: default command resolution loses guards, Master's readiness remote delivery was refused, and Sparring's post-filing fence check failed. Console authority remains NONE; the native project-level provider swap and ActorEndpoint/relay admission have not been exercised. No additional production or live registry effect follows from this seating test. Native launch identity, GitHub identity, local filing, remote delivery and operational admission remain separate facts.

Next Master remit is to receive this finding, sequence a concrete remedy and behavioral verification for Codex guard preservation, and resolve the exact filing/fence limitations through existing sanctioned mechanisms. Sparring reviews that remedy against the observed startup controls and role/account drift. Neither seat has general duty release from this receipt. This is a runtime defect/routing decision for Master, not a new request for the already-authorized model choice or authentication. Principal records the held state rather than silently modifying shared shell configuration or bypassing refused operations.

Full predecessor queue remains SOW108: CI75 passed wrapper v7 fixture verification; standby-register-g1 independent disposable verification remains pending; Option B relay precedence and four R446 integration areas retain scope; preserved foreign index and prior refused push remain untouched. No prior Claude candidate readiness was posted through Codex. All decisions and findings this session are filed in this SOW chain: yes.

Evidence: projects/zero-employee/recon/runtime-codex-device-auth-readiness-20260911-v1. Private receipts remain /Users/rodbot/.local/share/zeo/runtime-codex-reseat-20260911-v1. Device-auth result, first responses, exact thread metadata, shell controls, and remote Sparring readback are independently recorded. This Principal branch is locally committed; remote branch durability is not claimed and the prior refused push has not been rerouted.
