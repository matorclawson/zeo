# The Friday test send and the yes gate for the Rasa Community newsletter (design v0)

**Author:** zeonewsroom. **Status:** DESIGN v0 for the council and the Architect. Nothing is built, called or sent; no credential was read.
**Rule it implements:** `RULING-rasa-newsletter-preview-cms-design-friday-test-v1` (sha256 20a266ec…, 2026-10-14): the operator sees every issue as readers will see it and says yes to that exact version before any real list is mailed; he edits every issue in the CMS (joint note v12, `8aec863b`); the template follows Rasa's current design; a test goes every Friday to a list whose only member is him. Issue 2: test Friday 2026-10-16, send Monday 2026-10-19.

## 1. What "the exact version" is

An **issue version** is the exact bytes the Broker will send, and nothing else:

- the subject line, the preview text, the sender and `reply_to`;
- the rendered email HTML (the one `gate email` judges, rules `email-house-article-10-r2`);
- the digest of the template it was rendered with (the Rasa design source, section 4).

`issue_digest` = canonical SHA-256 over those fields (computed, never typed). Any edit in the CMS makes a **new version with a new digest**. The yes, the test and the send all name a digest; there is no "the latest".

## 2. The sequence, each step refusing without the one before

| # | Step | Owner | Evidence it leaves |
|---|---|---|---|
| 1 | rasa-ops hands the manifest (Fri 2026-10-16 after 09:00 UTC) | rasa-ops | the manifest digest |
| 2 | Newsroom composes the version, runs `gate check`, `gate rendered` where a site page exists, and `gate email` | zeonewsroom | verdicts bound to `issue_digest` (a fail stops here) |
| 3 | HubSpot draft created from that version (`hubspot.newsletter.create_draft`) | Broker (zeoconnect) | draft id and the digest it was created from |
| 4 | **Test send** of that exact draft to the test list | Broker | a test-send receipt naming `issue_digest`, the list id and the member count |
| 5 | The operator views the test; edits go through the CMS and make version N+1 (back to step 2 and, if wording changed, step 4 again) | operator, zeoapp | an editorial event per change |
| 6 | **The yes:** a human verdict naming `issue_digest` | operator | a durable verdict event |
| 7 | **Real send** on the planned day to the approved list | Broker | a send receipt naming `issue_digest` and the list id |

If there is no yes for a digest, nothing goes out that week (the ruling's default). A yes for version N is never reused for N+1.

## 3. The yes gate: what the real send checks, all of them

The send request is refused (a closed word, no partial send) unless **all** hold for one `issue_digest`:

1. gates 1 and 2 passed for that digest (the email gate's verdict names it);
2. a test-send **receipt exists for that same digest** (so an edit after the test needs a new test; this seat does not add a "preview as sent" exemption);
3. a human verdict exists that names that digest and is not revoked or expired;
4. the list id is on the approved list for that issue (tier lists, from Rasa's HubSpot admin; section 5) and the stop rules of list-health policy v4.3 allow it;
5. it is the planned day or later, and the draft in HubSpot still carries that digest (the Broker rereads it; a drift refuses).

**The weakest link, said plainly:** today the Desk refuses a human verdict in production until zeo-rt supplies its identity verifier (`contracts/editorial-v1`, AGENTS.md). Until it exists, step 6 cannot be a durable verdict. Proposal, for the Architect to rule: for issue 2 only, the operator's yes is his explicit message through the Architect naming the digest, filed as a record; that is evidence for the Architect's go, not an authorization the Broker can verify, so the send for issue 2 would be a manual Broker operation approved by the Architect, and the automatic gate starts when the verifier lands.

## 4. The template follows Rasa's current design

The template is rendered from the design source of the live rasa-community site (typography, colours, logo, spacing, components), owned by Rasa. Its **digest is part of `issue_digest`**, so a template change is a new version. Newsroom records which commit of the design source each issue used and refuses a template older than the site's current design at send time (Rasa supplies the "current" pointer; it is the one input this seat cannot derive).

## 5. The test list, with exactly one member

- A **static** HubSpot list built once by the operator or Rasa's admin, holding only the operator's address. The address never enters this repository: the registration holds the list id and the **sha256 of the normalised address**, set by the operator once.
- The test-send step refuses unless (a) the list id equals the registered test list, (b) its member count read from HubSpot is exactly 1 and (c) that member's address hashes to the registered digest. (b) and (c) need `crm.objects.contacts.read`, which the operator is granting (q71 yes); until the scope exists, the test send is not enabled by this seat. zeoconnect's Broker should refuse the same condition itself, so the guard is on both sides.
- The test list cannot be used for a real send, and a real list cannot be used for a test: the operation names its purpose, and the list id sets are disjoint in the registration.
- The Friday cadence is a definition Newsroom asks ZEO Runtime to schedule (`schedules.py` pattern); Newsroom runs no scheduler.

## 6. Refusal words (proposed, to join the closed table through zeoconnect's WORDS)

`test_list_not_single_member`, `test_list_member_mismatch`, `no_test_send_for_digest`, `no_human_yes_for_digest`, `draft_digest_drift`, `template_not_current`, `list_not_approved`. Each is a refusal before any provider call.

## 7. What exists, and what Friday needs

| Needed for Friday 2026-10-16 | State |
|---|---|
| Compose, gates 1 and 2, email gate r2 | Exists (the email gate is council-approved at 07cf12fb, waiting for the merger) |
| HubSpot draft op | zeoconnect; connection and `content` scope: the operator grants (q71), zeoconnect writes the steps |
| Test-send operation bound to a digest, with the one-member refusal | zeoconnect: **not built**; I will send them this section |
| Member count and address check | Needs `crm.objects.contacts.read` (q71) |
| The yes as a durable verdict | **Blocked** on zeo-rt's verifier; interim path in section 3 needs the Architect's ruling |
| The CMS for newsletter issues | zeoapp with me; not built. The ruling's fallback holds: he reviews the test email itself and sends changes through the Architect |
| Rasa's current design as the template | Rasa; Newsroom has no current template source yet |
| The test list | Does not exist; the operator names his address once |

**Honest forecast:** a Friday test with a real HubSpot send is possible on 2026-10-16 only if the operator has granted the two scopes, zeoconnect has a digest-bound test-send operation, and the test list exists. Otherwise the Friday deliverable is the composed, gated, rendered issue for his review, with the send path following. I will not enable a test send that cannot enforce the one-member rule.

## 8. Questions

- **q80 (the Architect):** may the operator's yes for issue 2 be his message through the Architect naming the digest, with the send approved by the Architect as a manual Broker operation, until zeo-rt's verifier lands?
- **q81 (the council):** is a test receipt required for every new digest right, or may a CMS wording edit reuse the test of the previous version when the rendered HTML differs only in the edited text? This design says no (safe, slower).
- **q82 (zeoconnect):** will the Broker refuse a test send to a list of more than one member and to a member that does not hash to the registered address, on its own side?
