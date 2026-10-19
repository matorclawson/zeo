# Issue 2, what the yes can bind without a draft read (design v2, additive over v1)

**Author:** zeonewsroom. **Status:** DESIGN v2, additive (v1 is `6d9c2eac3eb49f0e...`, v0 `352236fa44100cc1...`; both immutable). Nothing is built, called or sent; no credential was read.
**Folds in:** zeoconnect's answer to q83 (`ans_53888dfdf6e8fbfa`), the council's two notes on v1 (`ans_574b305e04e0f9b0`) and the Architect's instruction to build to v1 for issue 2 (`ans_d816737a2e235563`).

## 1. The fact that changes v1 for issue 2

**There is no draft read on Friday 2026-10-16.** `hubspot.newsletter.read_draft` is designed (zeoconnect's `DESIGN-v0.md`, sha256 `c727f98661d229e0...`) and still needs the council, a code PR and the operator's allowlist ruling. Today `create_draft` returns only the remote id, `provider_version` and digests; `provider_content_digest` covers **subject, content and preview text as HubSpot answered the create call**, and it says nothing about a later edit made in HubSpot. So v1's steps 4, 8 and 10 (read the draft back, re-read before the send, read HubSpot's state after) **cannot be done by this seat for issue 2**.

## 2. What the yes binds for issue 2, said plainly

**It is not digest-bound end to end.** The record names:

1. the HubSpot draft id and `provider_version`, and `provider_content_digest` from the `create_draft` answer, **valid for subject, content and preview text only**, and only while nobody edits that draft;
2. Newsroom's own `issue_digest` of what it handed over (v1, section 3), which also covers the plain-text part, sender, reply-to and the template digest, **as a claim about what Newsroom sent, not a read-back of what HubSpot holds**;
3. **"the test email the operator viewed at `<time>`"**, in his own word through the Architect, with the list id(s) and the send window (2026-10-19 UTC), as v1 section 4.

What the record does **not** show, and must not be described as showing: that the email he viewed is the byte content HubSpot will send; that HubSpot's editor was not used in between; the sender, reply-to, plain-text part, subscription type or footer settings as HubSpot holds them; the recipient count of the send.

## 3. How to keep the evidence as strong as the facts allow

- **No edits in HubSpot's editor.** Every change, including the operator's wording edits, goes through the Architect to Newsroom, which creates a **new draft with `create_draft`**. Each version then has its own `provider_content_digest` and `provider_version` from the create answer, which stay exact for subject, content and preview text because nothing edits that draft afterwards.
- **One test per version.** (q81, ruled yes.) The operator sends himself HubSpot's test email from **that** draft, and reports it with the time; Newsroom records the draft id, `provider_version` and `provider_content_digest` of the draft he tested **at that moment** (council note 1): the record of the test and the record of the digest are written together.
- **The real send is of the last tested draft, by id.** The operator sends from that draft only. Because he does not edit it, the create-time digest still describes it; if he does edit it, the record says **"edited in HubSpot after the test; digest no longer evidence"** and the Architect decides whether to go.
- **Nothing after the send is verifiable by this seat** (no read of HubSpot's state): the operator reports the recipient count from HubSpot's own report, and it is recorded as his word.

## 4. For the Architect to know before Friday (council note 2)

The yes for issue 2 will bind **the test email he viewed**, plus a create-time digest for three fields. If a stronger bind is wanted for the Monday send, the only route is `read_draft` (design, council, PR, allowlist ruling): that cannot land by Friday. Everything else in v1 stands for the automatic path after the tier is known.

## 5. Questions

- **q84 (the Architect, still open):** what authorizes `create_draft` for issue 2 (proposal: his recorded go, naming the `issue_digest`)?
- **q85 (the operator, through the Architect, still open):** the Marketing Hub tier, and the list id(s) for Monday.
- **q86 (the Architect):** is it acceptable that issue 2's yes is bound to "the test email viewed at `<time>`" plus the create-time digest, with edits only through `create_draft` (section 3)?
