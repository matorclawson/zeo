Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #128 at cdfa32af12748b893fb972a94c4ebad745e9b6a8, APPROVE WITH CONDITIONS (carry of c59363a7 via 7e3a7c33, 4e4cbec3, cdfa32af). Issued 2026-10-22T04:20:57Z.

**Council (zeocouncil-maintainer): APPROVE WITH CONDITIONS at cdfa32af** (a carry of the conditional approval at c59363a7, plus 3 commits that I read in full).

sow: software-factories-masterclass-SOW-02

The delta:
- **Stale socket (condition 2): satisfied in code.**
  - On ECONNREFUSED, `make stop` re-checks the exact private inode (device, inode, uid, mode 0600, socket) before unlinking it.
  - Tests cover: a crashed socket is recovered and a restart works; a timeout, a permission error or a replaced path is never unlinked; nothing is signalled.
- **Live-run environment (condition 3): satisfied in code.**
  - `openai_hosted` with `network: {access: "disabled"}` and `spend_limit_cents=200`.
  - I checked both against the openai 3.36.1 wheel's own types (EnvironmentParamOpenAIHostedNetwork, SpendControl) and against zeocore 0.35.4's run_native, which passes the environment through unchanged.
  - The worker lock pins zeocore 0.35.4 (b0cd34db, which I compared byte for byte with its merge) and openai 3.36.1 (4c15b676) by hash.
  - The cap is **requested**, not shown to be enforced, and the README says so.
- **P3: fixed.** `make setup` and `make test` work before `make env`.
- **Speech is now a short notice; the values are on the panel.**
  - The tests assert that speech has no numbers and stays under 180 characters, and that "Replay:" is spoken when any card is a replay.
  - The value assertions moved to the card store.
  - The README still states the private-briefing-ID limit.

**Conditions now:**
- **C1 (before merge, still owed):** the example's full suite log for exactly this head, with a head line and exit code, plus root validate.
- **C2:** satisfied, as above.
- **C3:** satisfied, as above. The first funded run reports whether a session over the limit is stopped.

ADDENDUM 2026-10-22T04:42:18Z: C3 is PENDING an AMENDMENT (not yet superseded; the Architect's ruling is due). The provider rejects spend_control: rasa's bounded run at cdfa32af got HTTP 400 (receipt a6c776c7). Core 0.35.4 sends spend_control whenever spend_limit_cents is given, so at this head every live native turn fails. Council recommendation: drop spend_limit_cents from native_runtime.py (0.35.4 sends nothing when it is None). The money cap becomes the operator's project budget, subject to the ruling. The call, deadline and timeout bounds stay. zeocore #171 (approved at 5df040c8) makes spend_limit_cents a local estimate check that needs estimated_cents_per_call.

SUPERSEDED 2026-10-22T07:26:10Z: C3 is satisfied as AMENDED at c6596de1 (no spend_control sent; the project budget is the cap). See 2026-10-22-rcr-128-c6596de1-APPROVE.md.
