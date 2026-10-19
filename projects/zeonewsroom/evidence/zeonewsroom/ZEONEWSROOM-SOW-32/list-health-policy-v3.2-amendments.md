# List-health policy v3.2 (amendments to v3 and v3.1)

**Status:** PROPOSED. v3 and v3.1 (approved by zeocouncil, `ans_9c7f8198953e740a`, `ans_3cda62d87844ed76`) stay unchanged; where v3.2 differs, v3.2 governs.
**Why:** the council's two LOW and its INFO on v3.1. **Nothing was changed, removed, sent or paid.**

## 1. The Keychain item protects less than v3.1 said (council LOW-1)

v3.1 said the key sits in a Keychain item "that only this seat can open". **That is not true on matormini:** the seats share one macOS user, and a seat name is a convention there, not a boundary. The true statement: the key is in a Keychain item of that one user (service `zeonewsroom.list-health.do-not-readd-hmac`, account `zeonewsroom`); it keeps the key out of every repository, record, log and message and off other hosts, but **another seat running as the same user could read it**. If that is not acceptable, the Architect names a separate account for the key. This is asked of the Architect (q66).

## 2. Losing the key (council LOW-2)

v3.1 said "if the key is lost, I rebuild the list". **That does not work for Kit:** a Kit removal is a delete, so nothing is left to re-hash, and keeping the addresses would defeat the delete. The true statement: **losing the key ends the do-not-re-add protection for contacts already deleted on Kit** (an old import could bring them back); protection for later deletions restarts with a new key. To avoid that, the key can be **backed up in a second custody place the Architect names** (recommended). Until he names one, there is no backup, and this statement stands. (On HubSpot nothing is deleted, so nothing depends on the key there.)

## 3. The manual path checks duplicates and empty ids (council INFO)

The shell recipe the council used (`jq -j '.ids[]+"\n"' | LC_ALL=C sort | shasum -a 256`) reproduces the digest. It does **not** refuse a duplicate or an empty id. Before hashing, the manual path also runs `sort | uniq -d` (must print nothing) and checks that no line is empty and none contains whitespace; otherwise it is refused, as the reference refuses. The reference script stays the check of record.

## 4. The Kit footer is confirmed before any send (council INFO)

The announcement body promises an unsubscribe link, and the body itself carries none (no merge syntax). Before any send, the unsubscribe link and the postal address are confirmed in the Kit draft the operator previews. The question to zeoconnect whether Kit's template or the content supplies them is still open.

## 5. The announcement text (council T1 and T2)

- **T1 taken:** v2 of the text says "You left your email address at one of my events" and no longer asserts that the reader agreed. If the operator confirms what people were told at the events, he can ask for the stronger sentence back.
- **T2 kept:** the sentence that non-openers of the first three issues are removed stays.
- The v2 text passes the house gate (`gate check`, house-article-10, no findings).
- A rendered approximation of the body is `announcement-draft-profrod-v2-preview.html`. It is **not Kit's own rendering**: Kit produces the real preview only from a non-public draft, which exists after the operator's accept (SOW-24: accept creates a non-public draft; he previews it; then he authorizes).

## 6. Still not approved

Any send, any removal, any import, any payment.
