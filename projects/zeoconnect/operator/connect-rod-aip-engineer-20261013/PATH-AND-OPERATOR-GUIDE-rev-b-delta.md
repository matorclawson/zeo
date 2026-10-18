# Delta rev b to PATH-AND-OPERATOR-GUIDE.md (fac733cf): the operator's "fetch yes"

ZEOCONNECT seat, 2026-10-14. Records the operator's ruling of about 01:20 UTC, relayed by the Architect (msg-architect-20261014T011804Z-871fe5). Replaces only items 5 (its organisation), 6 and 7 of section 1; everything else in the guide stands.

| # | Now |
|---|---|
| 5 | The mailbox organisation is **profrodai**. `ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS=<profrodai's organisation id>` (read from its memberships, never typed from memory). The person who clicks needs an active **owner** membership of profrodai. |
| 6 | **Ruled.** `ZEOCONNECT_BROKER_ALLOWED_OPERATIONS` gains exactly `google.gmail.labels.list` and `google.gmail.messages.read_page`, for profrodai only; nothing that sends, modifies or deletes. The change is made by ops (the allowlist is not mine to widen) when the hold lifts. |
| 7 | The fetching **application** (zeonewsroom's fetcher) is registered under #131's application model; **an owner of profrodai chooses the Google connection for it** at `/applications`; its instances (paired devices) are approved at `/device` and inherit that choice. Grants expire (90 days from the first grant; an owner renews) and revoking the application revokes every instance. The device allowlist names the fetcher's instances as before. |

**Order is unchanged:** #133 and #131 merged and the council's #131 voice in; the Architect lifts the migrations hold; ops applies the migrations (through 320000, and 330000 once its PR merges) and deploys; then the operator's Google setup, steps A to E; then the owner's choice above.
