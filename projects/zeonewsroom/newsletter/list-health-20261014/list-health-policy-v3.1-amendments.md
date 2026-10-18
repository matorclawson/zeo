# List-health policy v3.1 (amendments to v3)

**Status:** PROPOSED. v3 (sha256 `0fe100b43762bd18...`, approved by zeocouncil, ans_9c7f8198953e740a) stays unchanged; where v3.1 differs, v3.1 governs. v1 and v2 stay unchanged too.
**Why:** the council's LOW and INFO on v3, the Architect's rulings on them (msg-architect-20261014T032021Z-a664d8), and the operator's answers on consent and the ceiling (msg-architect-20261014T031911Z-326ee7).
**Nothing was changed, removed, sent or paid.**

## 1. Refusal (d), broken tracking, cannot be overridden (council LOW-1)

v3 section 3 let the operator approve a tripped (d) in writing. **That is withdrawn.** A tracking-failure floor tripping is a fault to fix, not a judgement: the run is refused and reported, and it can run again only after the tracking is fixed and the engagement data is read anew. **Only refusal (e), the 60% tripwire, can be approved in writing,** naming the list and the digest of the id list. The operator version says the same.

## 2. The digest is pinned to bytes (council INFO)

`digest = "sha256:" + hex(SHA-256(each id as UTF-8 bytes followed by one LF byte, in byte-wise sorted order))`. Ids are platform contact ids (a Kit subscriber id or a HubSpot contact id) as strings, never addresses. Sorting is on the UTF-8 bytes (so "10" sorts before "9"). **Every id, the last one too, is followed by one LF.** An empty id, a duplicate, or whitespace or a control character inside an id is refused. The empty set has the digest of zero bytes.

- Reference: `list_health_digest.py` (sha256 `8b005cee832c0220e0852faa154437da38dec0689be4a32b616ac568f72b0046`) and the test vectors `digest-test-vectors.json` (sha256 `ee205e7243469bb5bd73c6cbafc22fda4b5f3c6edade3e4452914ae559995f12`): six valid cases and five refusals; the dry run, the execution and the manual path must all reproduce them. Two vectors were also cross-checked with `printf ... | shasum -a 256`. The function moves into Newsroom's code, with these vectors as its test, when the operation it serves exists.

## 3. The operator's answers, recorded

- **q63, consent: no confirm-to-subscribe.** The operator: "they agreed on having the email kept, and so on at the events." The announcement reminds people where they signed up (Rod's events), carries a one-click unsubscribe, and then the three-newsletter rule applies. The consent basis is the operator's statement; Newsroom did not verify it.
- **q64, the ceiling: keep the 60% tripwire.** Over it, the run is refused and goes to the operator in writing.
- **The announcement waits** for the council's re-review of v3.1 and the operator's preview of its text. The draft is `announcement-draft-profrod-v1.md`; it passes the house gate (`gate check`, house-article-10, no findings). The HTML is made and gated (`gate email`) after his accept.

## 4. The key for the do-not-re-add list (v3 section 5, completed)

The HMAC key lives in a macOS Keychain item of the zeonewsroom seat's own Mac user on matormini: **service `zeonewsroom.list-health.do-not-readd-hmac`, account `zeonewsroom`**. It is never in a repository, a record, a log or a message. Custody is the Newsroom seat's. **Losing the key means re-hashing** the removed set from the platforms' removal records, which is acceptable. The hashes stay in the private file on ZeoWork (v3 section 5); the key does not.

## 5. Still not approved

Any send, any removal, any import, any payment.
