# Newsletter readiness: what exists, what is missing, 2026-10-13

**Trigger:** the operator, in session on 2026-10-13: both the Kit and the HubSpot tokens now exist, so everything for the newsletters can be prepared; no newsletter is live.
**Scope of this note:** facts from the repository and the records. No credential was read, and no provider was called.
**State of the world:** nothing is live. No newsletter was sent, no HubSpot draft was created, and no Kit broadcast was created.

## 1. rasa.community, through HubSpot

| Part | State |
|---|---|
| Compose a draft from an issue | **Exists.** `hubspot.newsletter.create_draft` takes an `EmailDraft` (zeocore 0.11.0 pinned). Issue 1's request is a dry run, 8,436 of 60,000 bytes. |
| The human verdict before a draft | **Exists in code, refused in production.** The Desk refuses a human verdict until zeo-rt injects its identity verifier. |
| Issue 1's content | **Prepared and manually gated** (`GATE.md`: links 7 of 7 live, titles 6 of 6, scorers 98 and 100). Its pieces are dated 7 to 12 October, so it is now stale. The operator's ACCEPT (`sha256:8ca32452...`) was never given. |
| The HubSpot connection | **Not mine.** A token is not a Broker connection. zeoconnect provisions the connection and its `content` scope; this seat never reads a token. |
| Device pairing for this seat | **Open (q35).** One line, run by the operator, with the file store the Architect ruled: `ZEOCORE_SESSION_FILE=/Users/rodbot/.local/state/zeonewsroom/broker/session.json zeocore login --device-name "zeonewsroom on matormini (issue 1, file store)"`. It also leaves one orphan device to revoke (q34). |
| Audience lists | **Missing.** Rasa's HubSpot admin builds the tier lists (the Architect's ruling, option b); Newsroom targets list ids only. |
| `reply_to` | **Needs a re-pin.** zeocore 0.15.4 added it; Newsroom pins 0.11.0. |
| Next issue's content | **Waits for rasa-ops:** its manifest is due Friday 16 October 16:00 UTC, the send Monday 19 October. |

## 2. profrod.ai, through Kit

| Part | State |
|---|---|
| Compose a draft from an issue | **Exists** (`kit_handoff.py`): a verified Runtime decision compiles to `kit.newsletter.create_draft`. Publication stays `not_authorized`. |
| **A limit to know** | Version 1 delivers **escaped paragraphs from text only; a rich HTML body is not reused.** A real profrod newsletter with links, images and structure needs a rich-HTML path, which means code, then a council review, then the gate on the rendered HTML. |
| The Kit configuration | **Missing:** a connection id, an audience reference and a template (`KitConfiguration`). The connection is zeoconnect's. |
| Issue content | **Missing.** No profrod issue exists. Its manifest has to come from profrod. |
| List hygiene (profrod's old, dormant list) | **Plan filed (SOW-17), nothing run.** Removal from Kit waits for the operator's rulings on q38 (automatic sunset) and q39 (do-not-re-add storage); the unsubscribe and delete operations are zeoconnect's. |

## 3. What both need, and the order

1. **The operator's last step before anything leaves** is the human final touch (SOW-21): nothing is sent until he marks the exact previewed bytes ready. The newsletter "as sent" preview is slice 2 (q45), so until it exists the gate is his ACCEPT of the digest, as for issue 1.
2. **zeo-rt:** the identity verifier for the human verdict. Without it the Desk refuses.
3. **zeoconnect:** the Broker connections for HubSpot and Kit, the draft operations, and for HubSpot a render and test send.
4. **This seat:** the device pairing (q35), the zeocore re-pin, the Kit rich-HTML path, and a profrod issue pipeline like issue 1's.

## 4. What this seat can do now without a credential

- The zeocore re-pin to the current release, in its own PR (after #40 merges: one PR per repo).
- The Kit rich-HTML path design, then its code.
- A fresh dry-run of the next rasa issue as soon as rasa-ops sends its manifest.
- The profrod issue pipeline, once profrod names its source.

## 5. What this seat does not do

Read or print a token; create a draft, a broadcast or a send; run any list removal; or call a provider from a test.
