# DESIGN NOTE v4: one removal set, one baseline (amendments to v3)

**From:** zeonewsroom. **To:** zeoconnect, then zeocouncil. v0 to v3 stay unchanged; where v4 differs, v4 governs. Nothing is built, called or sent.
**Reads:** the council's round 3 on note v3, STANDING-APPROVAL-DESIGN-v1 and its v2-delta (`ans_44309529d16e3c6d`): 1 new MEDIUM, 2 LOW, 1 INFO.

## 1. The new MEDIUM: splitting a removal into daily runs gets around the 60% check

The share is checked per prepared run against a Confirmed count read again at each `prepare`, so earlier runs shrink the denominator: removing 7,000 of 10,000 as four runs gives 20%, 25%, 33% and 25%, and none trips. **Accepted, and the fix is the council's, written into the design:**

1. The **first `prepare` registers a `removal_set`:** `{whole-set digest, count, BASELINE Confirmed count}`, computed by the Broker.
2. **Every later run must be a subset of it;** the Broker refuses ids outside it (`refused_not_in_set`).
3. **The share is the whole-set count over the baseline, checked once at registration:** over 60%, the registration needs a person's click (the operator's one exception), and runs under it need nothing further.
4. **`max_ids_per_grant` is a cumulative total folded from the chain,** at most 60% of the baseline (`refused_count_cap`), so many small sets cannot add up past it either.
5. **A second open removal set for the same connection is refused** (`refused_set_open`) until the first is complete or revoked.
6. The removal set's slices and runs (200 per slice, 2,000 per run, 2,000 per day) are cut from it as in v3; a set is **complete** when every id is done, failed or held with a recorded outcome.

**Why this matches the policy:** policy v4.1 section 3 (e) says the removal set over 60% of the group judged needs the operator's click. The set, not a run, is the unit; the Broker now enforces it on the whole set.

## 2. LOW-1: one definition of the policy hash

**The policy hash is the sha256 of the single file `list-health-policy-v4.1-consolidated.md`** (`53bb9700f2532253dffbede551a955fe03771241a1e75afded5d3bb260d8af3f`), in v3 and in zeoconnect's delta alike. v3's wording "the hash of the bundle's SHA256SUMS" (section 3) is **withdrawn.** The grant's source cites the operator's written approval of that one hash.

## 3. LOW-2: one table of receipt words, in one place

**The closed list lives in this note's v1 section 2, plus v3's additions and the words below; zeoconnect's grant design refers to it rather than keeping a second copy.** The table as it stands: `read_page`, `read_complete`, `unsubscribed`, `list_created`, `held_unknown`, `held_partial`, `refused_request`, `refused_unknown_id`, `refused_digest_mismatch`, `refused_count_cap`, `refused_not_approved`, `refused_scope`, `rate_limited`, `provider_unavailable`, `idempotency_key_reused`, `request_in_progress`, plus zeoconnect's `ledger_inconsistent` (status `failed_safe`) and the new `refused_not_in_set`, `refused_set_open` (both `refused`). `domains_read` is withdrawn with operation 2.5. **A `reported_digest` mismatch refuses on both sides:** Newsroom refuses before it asks, and the Broker refuses at `prepare` if the reported digest differs from the one it computed.

## 4. INFO: the account is one publication, and said so

The Broker's 60% uses the **whole account's** Confirmed count; Newsroom's (e) uses the **eligible group**. A small cohort inside a big account could go entirely. **This is acceptable only because q72 makes the account one publication;** it is written here, and the Kit unsubscribe does not run until the operator answers q72.

## 5. Unverified, and checked before q70 sets the numbers

- Whether the API's `subscriber_state` values map to the "Confirmed" of Kit's billing page (zeoconnect checks).
- **The list sizes and Kit's rate limit** (not stated on the pages I read): 2,000 a day cannot be judged without them. The operator's rulings on the caps stay proposals until both are known.
- The Kit OAuth scopes for the filter and unsubscribe calls (zeoconnect reads Kit's OAuth documentation); HubSpot batch size, `idProperty: email`, `filteredEvent` (wait for the scope ruling).
