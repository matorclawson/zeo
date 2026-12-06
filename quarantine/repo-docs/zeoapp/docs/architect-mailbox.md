# The operator's window to the Architect

The native Zeo window starts at **From the Architect**. It reads the existing
registered `operator` mailbox. **Ask the Architect** keeps questions and actual
reply ancestry together. **Projects** shows the Architect's overview alongside
the existing Services destination. Other seats' mail never becomes a card here.

Qualification receipts identify their exact source and scope. Native execution,
GUI, connected delivery, production signing, installation and reboot acceptance
are separate. Services' earlier qualification does not cover this new window.

## The existing interface

Messenger's serving source is
`7cf01eee24fd4a62d76b1cb00a8b6a847e7f7c89`; its deployed CLI digest is
`400b4c5939556d315a29c599ff31147e91eef0eeb0b67efdea74f2705ade10e7`.
The native client uses the existing fixed tailnet origin
`http://100.123.206.49:7743` and `X-Zmail-Instance: operator`. This header names a
seat; the server independently verifies the calling tailnet node on every
request. It does not confer a Runtime or provider grant.

The existing binding permits `operator` from Rod's iMac, `rodimac`, only. ENG-UK
is the build/fixture venue and its operator requests are refused. Architect
approved using the existing iMac binding; no node, account or credential change
is made by this client. Sender attribution in the mail is **claimed**, especially
through the local same-user CLI. Filtering `from == architect` is routing, not
proof of an authenticated human or resolution of the owner's mail-identity work.

`POST /v1/export` with `format: json, mode: all` returns `{exit, output}` whose
output is the strict `inbox-export/v1` projection. The received rows include
per-recipient `log_state` and delivery/acknowledgment/answer clocks. The owner's
temporary contrary report was retracted after the consumer inspected the exact
source and the owner measured an answered/unread synthetic fixture. An answer is
shown from that state, not merely because a reply item exists. Full refreshes
also observe later changes to old messages; a creation watermark would miss them.

Reads pause with Offline, practice/example mode, a hidden or minimized window,
or an inactive app. Foreground refreshes are serial, 20 seconds apart. The outer
JSON/decoded output bounds and the 500-item export bound are unchanged. A refused
or oversized read is unavailable/incomplete, never a healthy empty inbox.
Privacy flags are contact-data flags, not evidence of missing rows. Mail bodies
stay in memory and are not copied to a local organizational database or logs.

Opening an incoming Architect message explicitly acknowledges that selected
message via `POST /v1/ack/{post_id}`. In an own-question conversation, only the
explicitly selected Architect reply is acknowledged; opening the conversation
alone does not choose its latest reply or sweep unseen messages. Read is distinct
from answered and accepted. Acknowledgement means **read**: the message was
opened, not handled, accepted or completed. An actual Send or option click issues one
`POST /v1/send` to `architect` or `POST /v1/reply/{Architect_post_id}`. No write
runs on startup, refresh, a background timer or journal recovery. Arbitrary
recipients, seat switching, enrollment, a credential fallback, redirects and
automatic retries are absent. Source-only typed/wait/conversation-send endpoints
are not needed by this version.

## Questions and choices

The Architect and Messenger agreed `zeomessenger.options/v1`:

```text
Subject: Choose the next action
Priority: p1

Options:
- Continue | Continue the current work
- Reconsider | Ask the Architect to revisit the plan

The question, context and org links go here.
```

The first exact `Options:` line starts the block. It contains 1–9 `- label |
meaning` lines, split at the first ` | `. Labels are unique, 1–48 characters,
trimmed spaces and no pipe; meanings are 1–300 characters and can contain later
pipes. Invalid input displays the whole source as plain text, with no guessed
buttons. Later `Options:` blocks remain ordinary source text. A button sends
`Choice: <verbatim label>` and any human draft following a blank line. Unknown
choice labels are refused locally. Free text is always available. Choice answers
set `final: true`; conversational text leaves that flag false.

Source, status, navigation and the operator's editor have separate roles using
the existing system typography and colors. The source is selectable read-only
text. Buttons are explicit native controls; approved org URLs open only on the
operator's click. The answer is one editor rather than a second Markdown pane.

## A bounded journal, surviving uncertainty

Replies stay attached to the selected unanswered Architect card. A newer
question in its conversation never becomes the target automatically. Each post
shows its own options; another post's explicit Reply action selects that post,
and the composer names the question being answered. An own Ask conversation
requires an explicit choice of the Architect reply to answer.
A stale click after the selected question becomes answered or disappears is
refused; it never turns the draft into a new top-level question. Only the
explicit new-question state in Ask the Architect starts a new conversation.

Every uncertain retry first obtains a successful, complete fresh projection.
If a refresh is already in progress, retry explains that it should be tried
again when that refresh finishes; it does not issue another write.
Matching stored asks and answered replies reconcile only when identity, route
and original submitted UTF-8 bytes agree. Completed requests can then leave the
bounded local history; unresolved intents are retained. An explicit Forget
action clears a local retry after warning that its message may already have
arrived. Recover preserves an unreadable journal privately before starting an
empty one. Recovery refuses a new copy when three or more damaged copies already
exist; any older copies are kept. At that limit, recovery keeps the current
original unchanged and offers **Open saved requests folder**.
After checking which requests reached the Architect, the human can use Finder
to remove a copy they no longer need and explicitly retry recovery. The app
never deletes a preserved copy automatically. Practice/review mode also hides
any previously loaded human content.

Before sending, the app saves the human's own words and stable request identity
under `~/Library/Application Support/Zeo/Messenger/operator-operations-v1.json`,
with private directory/file permissions. The journal has at most 64 operations
and 512 KiB. Each body is at most 32 KiB. At compaction, every unresolved request
is retained; only old completed operations leave the journal, whose actual
messages remain in Messenger. If the bound cannot be met, the new write is
refused before any network call.

After a reboot, pending requests are **unconfirmed**, never automatically sent.
Manual Retry uses the exact saved bytes and identity. Send is keyed by
`request_id`; reply permits one answer per question. Confirmation binds the
returned receipt to that exact request/question. A lost response, cancellation,
conflict or unreadable receipt does not become a success. A question already
answered elsewhere is not resent. The server store and service are existing
durable/launchd facilities; actual end-to-end reboot acceptance remains a
separate check, including the owner's known ZeoWork file-consent startup risk.

## Projects overview

The Architect writes
`/Volumes/ZeoWork/zeoapp/operator/architect-overview-v1.json` on matormini by
atomic replacement, then sends its JSON as an existing p2 mail to `operator`,
subject `architect-overview/v1`. No new cross-seat file-serving route is added.

```json
{
  "schema": "zeoapp.architect-overview/v1",
  "producer": "architect",
  "generated_at": "2026-10-12T17:00:00Z",
  "expires_at": "2026-10-12T18:00:00Z",
  "seats": [{
    "seat": "zeoapp",
    "project": {"organization": "zeroemployeeorg", "project": "zeoapp"},
    "summary": "Preparing the operator mailbox window",
    "next_step": "Qualify and deliver through the Architect",
    "last_message": {"id": null, "at": null, "subject": null}
  }]
}
```

The bound is 200 KiB and 32 seats, leaving headroom under the mailbox output
budget. Duplicate keys, invalid scope/clock shape or excess size are refused.
Expired and backward-clock snapshots show stale. These are Architect reports,
not service health, actor liveness, a deployment receipt or control authority.
An unreadable overview shows an error only in Projects Overview. A valid complete
mailbox projection still permits reading and answering the Architect's messages;
overview parsing does not block replies.
Services retains its own endpoint/freshness rules and producer-owned catalogue.

## Qualification and delivery

`make architect-mailbox-test` runs the grammar, receipt, thread, clock and
reboot-journal fixtures. `make messenger-reader-test` also covers operator-only
mutations through URLProtocol, including fixed recipient, request identity,
Offline and redirect refusal. No fixture contacts a live mailbox. Full
`make verify` includes both and `make architect-mailbox-store-test`. The store
suite covers the chosen-card target, intent before wire, duplicate clicks,
cancellation/generation/Offline, fresh retry, exact reconciliation, local
forget, damaged-file preservation and capacity recovery. Execute only on ENG-UK as `zeobuild`, with the pinned
Xcode/SDK and ordinary shared admission.

ENG-UK has no `/Volumes/ZeoWork`. Architect approved the plain build-user-owned
`/Users/zeobuild/zeoapp/operator-mailbox-20261012` as this run's per-host execution
and output root, with no mount or symlink. The root has been reported to Runtime
for its disk watch. Source repositories on matormini remain on AIPEMedia1; orchestration and
review scratch belongs to `/Volumes/ZeoWork/zeoapp/` there.
GUI availability and all review/release/install questions go through Architect.
Source approval, compilation, GUI interaction, live mailbox acceptance, signing,
installation and reboot are distinct receipts.
