---
sow: always-on-book-recon
n: 12
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator full implementation directive
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Maintenance evidence committed and phone construction next

The full overhaul remains active. This follows SOW-11. Stage 11 commit 313ac0687a4a4254b17699466a81c1d1f3aae914 is cleanly pushed. Stage 12 commit 8838338 adds the unknown-schema guard, four regressions, a Linux maintenance appendix and executed upgrade/account-recovery/rollback evidence. make verify passed 616 tests and clean onboarding 611 with five Git-only skips; fifteen live cases are separately deselected. Tested tree b5af59111b0058b6706513d6102130eba51437b1. Receipt construction-checkpoint-12.json. Pre-push is running; confirm origin containment.

Core budget now 48 modules / 9804 nonblank lines against 55/11000; all installed code 65 modules / 12803 against 80/14000. Six manuscripts drafted (1,2,3,4,5,9), ten remain. Chapter 5 score 99 is draft shape only. Publication acceptance and PR88 remain open.

## Linux state and executed proof

linux-maintenance-v1.json and linux-maintenance-return-v1.json record actual schema-22 to 24 upgrade, supplier account recovery, compatible switching cec0452 -> 313ac06 -> cec0452 -> 313ac06, and a read-only refusal of the old schema-22 target. Every compatible switch completed fresh actual service work while preserving the two order records, inventory and 2600-pence spend. Unknown migrations 23/24 caused guest exit42, surfaced by Colima as exit1, before removing running units. Host profile sovereign-teaching-sap3 only; production colima-coolify untouched.

The target release 8838338 archive is being installed at /home/rodbot.guest/sovereign-teaching/releases/8838338. Finish switching to it with /tmp/sovereign-agent-sandbox-sap3/linux-bootstrap-v1/switch_release_v1.py using a fresh phase label, then prove the new loader rejects a future-schema scratch copy on the Linux host. The currently active services point at 313ac06 until that switch. Their state remains /home/rodbot.guest/sovereign-teaching/state. The earlier temporary supplier process is stopped; maintenance-supplier.sqlite preserves its account, and its bound ephemeral endpoint is no longer live. Idle read-only service work remains available. Do not claim a live purchasing endpoint.

## Phone construction recon

Actual adapter is src/sovereign_agent/telegram_channel.py; tests live in test_assistant_boundaries.py and test_always_on_review_regressions.py, not guessed telegram.py/test_telegram.py. It already has bot-account namespacing, numeric private-operator allowlisting, one poller lease, atomic cursor+durable-work intake, immutable duplicate payload checks and explicit ambiguous output with no blind resend. The service retains generic retry behavior for OSError/ValueError. Reproduce: a bot response containing {update_id:1,message:None} raises uncaught AttributeError, although work/cursor rollback correctly. Before teaching input validation, convert malformed JSON object shapes into bounded ValueError failures without recording attacker content. Validate exact chat-ID types and malformed API envelopes as well. Keep optional unsupported media as ignored updates, not invented work.

Consider retaining the successful sendMessage message ID as an append-only event in the same transaction that marks delivery SENT, without new schema or raw API bodies. Do not append a success event if restore changed the SENDING record; stale local completion should report uncertainty. The chapter should distinguish incoming deduplication, session serialization and outgoing ambiguous delivery, and demonstrate each with an offline bot port, actual loop and durable database. Keep the active opening skill and session preference from earlier chapters.

Official Telegram Bot API and tutorial were checked on 2026-09-07: getUpdates offset confirms earlier update IDs; polling and webhook intake are mutually exclusive; upstream updates are retained at most 24 hours; sendMessage plain text is 1-4096 characters. BotFather issues the bot token. Cite the official pages, keep source-derived prose bounded, and distinguish those API facts from our own implementation. Pinned OpenClaw gateway architecture at 354538083db0a8728e16238cbd0b7a304416ff24 documents one long-lived gateway, WebSocket clients, discovery metadata, pairing and idempotency keys. Compare that architectural choice to our one-channel adapter without unsupported superiority claims.

The pending asynchronous request asks the operator to fill mode-0600 /Users/rodbot/.config/sovereign-agent-teaching-sap3/telegram.env locally and reply ready, authorizing test messages only to their numeric user ID. No reply has arrived. Do not read/print credentials or proceed with live messages without that response. Continue offline book/runtime work. No new external reviews were present when issue603 was checked after the skills checkpoint; the two original reviews and our substantive reply remain the review record.

Continue ten remaining chapters, integrated-day acceptance, publisher proposal and exact-source site migration/rendered review. Keep all original labs and other site principals' work intact. Do not conclude the overhaul at this checkpoint.
