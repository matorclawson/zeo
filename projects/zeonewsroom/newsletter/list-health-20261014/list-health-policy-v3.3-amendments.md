# List-health policy v3.3 (amendment to v3.2): the key's custody, as the Architect ruled

**Status:** PROPOSED. v3 to v3.2 stay unchanged (v3.2 approved by zeocouncil, `ans_a9fea64545038293`); where v3.3 differs, v3.3 governs. **Nothing was changed, removed, sent or paid.**

## The ruling on q66 (the Architect, `ans_345ad6007c6b8040`, 2026-10-14)

1. **Interim:** the do-not-re-add key stays in the Keychain item of the shared macOS user on matormini (service `zeonewsroom.list-health.do-not-readd-hmac`, account `zeonewsroom`). It is accepted as an interim, **with the known limit that another seat running as the same user could read it.**
2. **Where it goes:** it moves to zeonewsroom's own Mac user **under the seat-isolation plan**. There is **no separate account before that.**
3. **No backup copy.** A backup would be one more secret to guard. **Losing the key only weakens the do-not-re-add check for contacts already deleted on Kit** (an old import could bring them back); protection for later deletions restarts with a new key. This is an **acceptable, documented risk.** Nothing depends on the key on HubSpot, where nothing is deleted.

This replaces v3.2 section 2's recommendation of a backup in a second custody place. The rest of v3.2 stands.

## Not approved

Any send, any removal, any import, any payment.
