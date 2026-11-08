---
sow: zeomessenger
n: 16
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "the operator, 2026-10-10: 'we requested to have dedicated inboxes for the operator, and that each project gets a council inbox, we need to have an option in the cli to export an inbox into a markdown file, ideally containing inside all messages for that inbox, since for example last reply from that inbox. This way, we can export periodically and have mass responses from the council sitting outside of our organization. Discuss that design with the architect and also with zeo-ledger, document it, and then work on it'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 1bb226032
last_head_work_repo: 015491d0
spec: inbox-export/v1 rev a, proposed and not implemented
held_on: "the Architect's answer on reversibility and the response-stub shape, and ZEO-LEDGER's on who may export a council inbox, whether an export leaving the organisation needs its own record, and the council registration. Sent as msg-zeomessenger-inbox-export-v1-design-discussion. The operator asked for discussion and documentation BEFORE code, so no code exists."
done_when: "the design is on record rather than in mail; every claim about our own store is a measurement at the strength the evidence supports; the three asks are separated into one that is already satisfied, one that is doctrine, and one that is code; and the questions each other seat owns are named as theirs rather than answered by me."
next_three_acts:
  - "the Architect: is the markdown reversible into export/v1's JSON, and what shape should the response stub take"
  - "ZEO-LEDGER: who may export a council inbox given a council has no attestable principal, whether the export itself is a record, and the council seat registration"
  - "the operator: the operator inbox already exists and is idle because doctrine routes him through the Architect; that is a decision, not code"
ledger:
  - claim: a-message-body-can-forge-the-markdown-structure-and-it-is-live-today
    state: FINDING
    commit: zeomessenger@015491d0
    gate: "none - a measurement over the live store, 2,214 posts"
    check: "Measured: 182 body lines begin with #, 53 with ---, and 72 with a code fence; 54 of 2,214 posts contain at least one such line. Rendered raw into markdown, those lines acquire DOCUMENT-level meaning and break the one-section-per-message structure an export depends on, which is the same injection class as the tab that shifted columns in our positional TSV. The proposed fix is to prefix EVERY body line with '> ': a heading inside a body becomes a quoted heading, it is deterministic, it needs no escaping table and it stays readable. Stated at the strength the evidence supports: HEADING FORGERY IS LIVE. The worse case, an unterminated fence swallowing the rest of the document, is LATENT AND NOT LIVE -- 7 posts contain fences and all 7 are balanced, 0 odd counts."
  - claim: my-total-order-watermark-was-cheap-insurance-and-not-a-measured-defect
    state: FINDING
    commit: zeomessenger@015491d0
    gate: "none - a measurement that weakened my own claim before I sent it"
    check: "I wrote that a watermark 'must' be a total order rather than a timestamp, because created_at ties would be silently dropped. Measured over the live store: ZERO duplicate created_at values, 0 tied pairs across 2,214 posts. The relay's microsecond stamps make a natural tie vanishingly unlikely, so a timestamp watermark would work TODAY. The accurate statement is that the (created_at, post_id) pair is cheap insurance consistent with the total order export/v1 already shipped and asserts in a forged fixture -- not a fix for a defect anyone has. Recorded because I nearly sent the stronger version, which would have been the fourth overclaim in this programme."
  - claim: the-markdown-is-a-second-rendering-of-export-v1-and-not-a-second-read
    state: FINDING
    commit: zeomessenger@015491d0
    gate: "none - a design decision, nothing implemented"
    check: "inbox-export/v1 renders export/v1's existing projection rather than reading the store again. One reader, two renderings: the JSON stays authoritative and the markdown cannot drift from it. This matters because export/v1's read path has already been wrong twice in ways a consumer found -- the duplicate delivery record that jq's INDEX resolved silently, and the unreadable file that cat dropped in silence -- and a second independent reader would be a second place for those to recur. Scope is unchanged: the caller's own mail, both directions, and NO cross-seat capability."
  - claim: two-modes-because-the-operator-named-one-as-an-example
    state: FINDING
    commit: zeomessenger@015491d0
    gate: "none - a reading of the request, offered for correction"
    check: "'since for example last reply from that inbox' reads as an example of a watermark rather than the only one, and the stated purpose -- mass responses from the council, produced outside the organisation -- wants a different query. So two modes: --since <watermark> for the periodic export he describes, and --outstanding for everything this inbox has NOT answered, which export/v1 already supports because it carries log_answered_at per recipient. The second is the set someone outside should be writing replies to. Offered as a reading to be corrected rather than as a decision."
  - claim: the-exports-attribution-is-only-as-strong-as-the-store-and-the-file-says-so
    state: FINDING
    commit: zeomessenger@015491d0
    gate: "none - a limit carried into the artifact itself"
    check: "The export carries the store's own per-post sha256, which SOW-15 verified byte-exact as the hash of the body bytes, so tampering outside is detectable if the file returns. But that hash covers the BODY ONLY: from_instance, recipients and created_at are outside it, and sender_identity is the constant 'claimed' on every post. So the markdown's attribution is exactly as trustworthy as the store's, which is claimed and not verified, and the FILE ITSELF must say that rather than leaving a reader outside the organisation to assume otherwise. No new hash is invented: the field exists."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# zeomessenger SOW-16: `inbox-export/v1`, a markdown export of an inbox

**One line:** the operator asked for three things and one of them already exists · a message body can forge the
markdown structure and that is live today · my own "must be a total order" was cheap insurance rather than a measured
defect, and measuring it first is the only reason this document says so · and nothing is built, because he asked for
discussion and documentation before code

## 1. The three asks, separated

| Ask | What it actually is |
|---|---|
| a dedicated inbox for the operator | **Already exists.** `instances/operator.json`, `seat_type: operator`, active, bound to rodimac. **2 received, 0 sent** — idle because the skill's rule 4 routes seats to him *through* the Architect. **A doctrine decision, not code.** |
| a council inbox per project | **New work**, and the slot exists: posts carry `project_id`, populated **0 of 1,869** when SOW-15 measured it. A council today is a *process* — `zmsg-council` hardcodes `zeo-ledger` as the hub — not an addressable identity. |
| a CLI markdown export of an inbox | **The code.** §2 onward. |

## 2. The shape

```
zmsg export --markdown [--out FILE] [--since <watermark> | --outstanding]
```

**A second rendering of `export/v1`, not a second read of the store.** One reader, two renderings: the JSON stays
authoritative and the markdown cannot drift from it. `export/v1`'s read path has already been wrong twice in ways a
consumer found — a duplicate delivery record that `jq`'s `INDEX` resolved silently, and an unreadable file that `cat`
dropped in silence — and a second independent reader would be a second place for both to recur.

**Scope is unchanged:** the caller's own mail, both directions, and **no cross-seat capability.**

**Two modes**, because the operator's *"since for example last reply"* reads as an example rather than the only one:
`--since <watermark>` for the periodic export he describes, and `--outstanding` for everything this inbox has **not
answered** — free, because `export/v1` already carries `log_answered_at` per recipient, and it is the set someone
outside should be writing replies to.

## 3. A body can forge the document, and that is live

Measured over 2,214 posts: **182 lines begin with `#`**, 53 with `---`, 72 with a code fence; **54 posts** contain at
least one. Rendered raw, those lines acquire *document-level* meaning and break the one-section-per-message structure
the export depends on — the same injection class as the tab that shifted columns in our positional TSV.

**The fix: prefix every body line with `> `.** A heading inside a body becomes a quoted heading; it is deterministic,
needs no escaping table, and stays readable as prose.

**At the strength the evidence supports:** heading forgery is **live**. The worse case — an unterminated fence
swallowing the rest of the document — is **latent, not live**: 7 posts contain fences and all 7 are balanced.

## 4. The watermark, and a claim of mine that measuring weakened

I had written that the watermark **must** be a total order rather than a timestamp, because ties would be dropped
silently. **Measured: zero duplicate `created_at` values, 0 tied pairs across 2,214 posts.** A timestamp watermark
would work today.

The accurate statement: the `(created_at, post_id)` pair is **cheap insurance** consistent with the total order
`export/v1` already shipped and asserts in a forged fixture — not a fix for a defect anyone has. Recorded because I
nearly sent the stronger version, which would have been the fourth overclaim in this programme.

The watermark is **one value per seat**, not a growing set — Telegram's `read_inbox_max_id` rather than our
told-file, whose unbounded growth SOW-13 already had to document.

## 5. Provenance, because the file leaves the organisation

Each message carries the store's own `sha256`, which SOW-15 verified byte-exact as the hash of the body bytes, so
tampering outside is detectable if the file returns. A header block carries spec, seat, `generated_at`, the watermark
range and counts. **No new hash is invented: the field exists.**

**And the limit goes in the file itself.** That hash covers the **body only** — `from_instance`, `recipients` and
`created_at` are outside it, and `sender_identity` is the constant `"claimed"` on every post. So the markdown's
attribution is exactly as trustworthy as the store's, and a reader outside the organisation must be told that rather
than left to assume.

## 6. What is open, and whose it is

**The Architect's:** is the markdown **reversible** into `export/v1`'s JSON, or a one-way human artifact? If
reversible, the body quoting in §3 must be losslessly strippable and I would design it differently. And what shape
should the **response stub** take — the format is the decision that is expensive to change later, which is why it is
asked rather than chosen.

**ZEO-LEDGER's:** who may export a **council inbox**, given a council has no attestable principal (SOW-15 §4) and
any local seat can assert `ZMAIL_INSTANCE=council-<project>` under r35 §1.3? Does an export **leaving** the
organisation need its own record beyond §5? And the council registration — `seat_type: council` as a fourth value,
`project_id` populated — which is theirs and the operator's, not mine.

**Sent as** `msg-zeomessenger-inbox-export-v1-design-discussion`. **No code exists**, because the operator asked for
discussion and documentation first.
