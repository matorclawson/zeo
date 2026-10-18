# Newsletter list-health policy v4.1 (consolidated): the one text the operator approves

**Status:** PROPOSED. **v4.1 supersedes v4** (sha256 `81228b817ac5b00b...`, never approved) by one correction, in section 9: where the ids of a prepared run live and for how long (zeoconnect's `ans_69f38d1c222d4bfe`). This file replaces reading v1, v2, v3 and v3.1 to v3.4 together: it is **the whole policy in one place**, so the operator approves **one file at one hash**, and the standing approval is bound to **this file's sha256** (not to a set of amendments). Earlier versions stay unchanged as history.
**Built on:** the operator's ruling of 2026-10-14 (`RULING-newsletter-list-health-v1`, sha256 `bd0dd82c2150c7e3...`), the Architect's rulings on q63 to q68 (`ans_af1c1dbcc2917620`, `msg-architect-20261014T031911Z-326ee7`, `ans_345ad6007c6b8040`), and the council's reviews (v3 `ans_9c7f8198953e740a`, v3.1 `ans_3cda62d87844ed76`, v3.2 `ans_a9fea64545038293`).
**Nothing was changed, removed, sent or paid.** No subscriber data is in the repository.

## 1. The rule

Each list (Prof Rod on Kit, Rasa on HubSpot) gets **one announcement, then three newsletters**. Anyone who **opened or clicked none of the three** is removed **automatically**: on **Kit** by **unsubscribing**, on **HubSpot** by being left off a **new static list** for each send. **Nothing is deleted.** The counts go to the operator, through the Architect, after each run. Every send still goes to the operator's preview first (the human final touch).

## 2. Who is judged (the cohort and eligibility)

- The **cohort** is the list as it stood when the announcement was sent, minus anyone who unsubscribed, bounced or complained before the run. Later joiners get their own announcement and cohort.
- **Eligible** = cohort contacts with a **delivery record** for the announcement and each of the three newsletters. A contact who missed a send is **not eligible in this run** (not removed, not counted as unengaged).
- A run happens **no sooner than 14 days** after the third newsletter. The announcement does not count as an open or click.
- **Engaged** = one open **or** click on **any newsletter sent up to the moment of execution** (announcement excluded). HubSpot events the platform marks as filtered (`filteredEvent`) are not counted (proposed; depends on what the Broker passes through). Apple Mail opens automatically, so opens over-count: the rule keeps a few too many rather than removing real readers. Readers whose mail program blocks images and who never click look unengaged and are removed: a known cost of the ruling.

## 3. The refusals (nothing is removed if any holds)

| # | Refusal | Enforced by |
|---|---|---|
| a | delivery data missing for any send for any cohort contact | Newsroom |
| b | engagement data missing for any send | Newsroom |
| c | the digest of the sorted id list differs between the dry run and execution, after engagement is re-read at execution | Newsroom, and the Broker (it stores the approved digest; `execute` carries no ids) |
| d | a send's open-or-click rate is under 2%, or under a quarter of the median of the other sends: tracking looks broken | Newsroom; **cannot be overridden**: fix the tracking, then read again |
| e | the removal set is **more than 60%** of the group judged | Newsroom on the eligible group, **and the Broker on its own Confirmed count**; over it, the run **needs the operator's click**, naming the list and the digest |

The digest is SHA-256 over each platform contact id as UTF-8 plus one LF byte, sorted byte-wise (ZEONEWSROOM-SOW-31 `list_health_digest.py`, `digest-test-vectors.json`). Ids are platform contact ids, never addresses.

## 4. Per platform

- **Kit.** The removal is `POST /v4/subscribers/{id}/unsubscribe`. Kit says **only Confirmed subscribers count toward billing**, so unsubscribing ends the cost the operator wanted to avoid ([billing](https://help.kit.com/en/articles/2502651-the-subscriber-profile-page-and-status)). **It is account-wide** (all future mail of the Kit account; Kit v4 has no per-list unsubscribe), so the rule runs only on an account that carries this publication alone (open: the Architect confirms account 2695186). Kit **keeps the record, history and tags**, and **no delete endpoint was found**; so the operator's intent is met **for billing, not for the data**, and removing data is a separate ruling. "Only each person can resubscribe" is Kit's guidance, not a control Newsroom or the Broker can enforce. Kit **skips cancelled addresses on import** ([page](https://help.kit.com/en/articles/4169945-troubleshooting-importing-subscribers-post-import)), so no do-not-re-add list or key is kept.
- **HubSpot.** Nothing is deleted and nothing is set to non-marketing by this rule. Each send targets a **new static list** (`POST /crm/v3/lists`, `PUT /crm/v3/lists/{id}/memberships/add`, scope `crm.lists.write`), so the audience is fixed when it is created. The history stays in HubSpot (it belongs to the Rasa license). Reading engagement needs scopes the key does not hold (`content` for events, `crm.objects.contacts.read` for the address-to-id lookup): an **operator ruling**, so until then the HubSpot half does not run.

## 5. The approval (q67)

- **The operator's written approval of this exact file (its sha256) is the standing approval for every three-newsletter run** under it. No per-run click.
- **Two exceptions need his click:** a run that trips the 60% ceiling (refusal e), and a run under a policy version he has not approved (a different hash).
- zeoconnect implements it as a **named, revocable grant bound to this hash**, operator-authored, bounded (account, count per run and per day, window at most 90 days, expiry), chained and notified to the Architect; **never a blanket switch.** The caller supplies the hash it claims to run under, so the "unapproved version" exception is **caller-asserted**; the grant binds the hash, and the operator's approval record names it.
- **Caps (proposals, a ruling):** 200 ids per slice, 2,000 per run, 2,000 per day; a larger set takes more days, each run approved or granted anew.
- **The Broker enforces what protects an irreversible write from its own data:** it computes the digest, count, removal share and preview in `prepare`, stores them under a run, and `execute(run)` carries no ids; slices are part of an approved manifest; an id is never done twice; a revoke stops before the next per-id call.

## 6. Address checking, consent, and the announcement

- **Before the announcement,** the addresses are checked: neither Kit nor HubSpot documents a check before a first send (`platform-checks-v1.md`). A verification service is recommended for these lists, with **two written quotes** and the operator's yes before any payment; the service sees every address, so Rasa's privacy owner clears the processing first. On Kit, ask Kit support whether a never-mailed event list can be sent to (Kit's import guidance expects subscribers "engaged in the last 12 months").
- **Consent:** no confirm-to-subscribe (the operator: "they agreed on having the email kept, and so on at the events"). The announcement reminds people where they left their address and has a one-click unsubscribe; **the basis is the operator's statement, not verified by Newsroom.**
- **The announcement is not sent** before the operator accepts the exact text (`announcement-draft-profrod-v2.md`, passes the house gate) as a Kit draft he previews, and the council's second look. Kit's footer (unsubscribe link, postal address) is confirmed in that draft before any send.

## 7. Stop rules

**Kit:** complaints 0.3% stop all sending, 0.1% hold the volume; hard bounces 2% stop that group. **HubSpot** (it suspends at a 0.1% spam rate itself): hold at 0.05%, stop at 0.1%; hard bounces 2% stop that group.

## 8. After the first three

The standing rule (agreed): no open or click in **6 months** means one "still want this?" email, then stop mailing; reviewed every quarter.

## 9. Evidence and retention

Per run, private under `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/list-health/<list>/<run-id>/`: `dry-run.json`, `execution.json`, `report.md`, with ids, counts and digests, **never addresses**. The records repository carries counts and digests only. Newsroom's id evidence files are kept for **the same window as the candidates (q56, the operator's number)** and **never longer than the list exists**. **The Broker keeps the ids of a prepared run and deletes them 30 days after the run ends**; its digests, counts and per-id outcomes stay.

## 10. What does not exist yet (the rule cannot run until it does)

The Broker operations (per-contact engagement reads for Kit and HubSpot, Kit unsubscribe, HubSpot static-list create) are in design with zeoconnect and the council (SOW-34 to SOW-37) and need the operator's rulings on scopes and caps. Until then, an admin removes in each app from the digest-matched list Newsroom prepares.

## 11. Not approved by this document

Any send, any removal, any import, any payment, any scope. The operator's approval names this file's sha256.
