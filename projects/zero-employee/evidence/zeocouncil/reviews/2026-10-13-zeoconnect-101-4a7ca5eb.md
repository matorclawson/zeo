# Interim zeocouncil review: rodriveracom/zeoconnect#101 at 4a7ca5eb6302a4965bcb931977c0398d0be9dd4b (WEB current organisation, multi-org step 6)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (2 LOW, 3 info) · **SENSITIVE:** tenant isolation in WEB
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review only: this council doesn't run Python. The live head was checked unmerged.
- 3 commits over main 3c9bf93a: 14 files, +415/−55.
- **The bundle:** 5b7c1189… verifies, with refs/review/zeoconnect-101 at 4a7ca5eb and SHA256SUMS all OK.
- **The verify log:** b3fc0d03… names 4a7ca5eb clean, with 1308 passed and exit 0. The 82 PG tests ran at the venue at d4f9bac; to the head only the receipt and test typing change.
- The migration blob is d6bb87e8…, matching.
- **The cookie only selects.** `__Host-zeo-organization` is secure, httponly, samesite=lax, path=/ and has no domain (browser.py:565-573).
  - It's read only in `organisations()` (:530), matched against `list_for_human`, which is active and unexpired only (memberships.py:74-75, 93-99).
  - The fallback is first owned, then first membership, then none. With no organisations, the switcher is hidden and connect returns 403.
- **POST /organization** goes through `_form` (Origin, cross-site refused, the exact fields {csrf, organization, back}, constant-time CSRF). A foreign organisation gets 403 with no cookie, and `back` must be one of a frozenset (:64), else "/", so there's no open redirect.
- **Connect** uses the current organisation only if it's owned and active, and the definer re-checks `role = 'owner'` (sealed_intake.sql:206). /connections and /devices filter after the definer's own scoping, and POST /device is unchanged.
- **The migration:** the function body differs only by the added `organization_id` column. Security definer, `search_path = ''`, owner zeoconnect_web_definer, and the REVOKE and GRANT set all match 20261009200000:354-370. No data change, and nothing else depends on it.
- AGENTS.md has no secrets.
- **LOW 1, the tests are weaker than the claim:**
  - Missing tests: bad `back` values (`//evil`, `https://evil`, `/\evil`), the cookie attributes, a stale cookie from a revoked membership, and Origin and Sec-Fetch-Site on /organization.
  - The foreign-organisation test accepts {403, 303} (it should be exactly 403), and the missing-CSRF test accepts {303, 409, 200}.
  - The code is right on each.
- **LOW 2:** with a member-only organisation in the header and one owned organisation elsewhere, connect quietly targets the owned one (browser.py:892-893). The form says "Connecting for X" and the server enforces owner, so there's no escalation, but it's surprising.
- **INFO:**
  - `menu()` (:538-542) is dead code.
  - Memberships are capped at 100, so the 101st can't be chosen (fails closed).
  - The DROP has no IF EXISTS, so the migration isn't re-runnable (the repo's convention).
