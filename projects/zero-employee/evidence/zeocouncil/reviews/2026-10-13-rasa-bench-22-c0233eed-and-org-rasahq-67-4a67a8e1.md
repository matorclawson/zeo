# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#22 at c0233eedee808545736367adf14ef0148fb62983 (AX offline pilot; delta over 12e9dfa2) and rodriveracom/org-rasahq#67 at 4a67a8e1af13ae56bc53b3dbf9455fd645f15223 (records)

**Reviewed:** 2026-10-13 · **Verdicts:** #22 APPROVE (2 LOW, 4 info); #67 REQUEST_CHANGES (1 MEDIUM) · **SENSITIVE:** code that could spend money and read credentials
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. The development session confirmed #67's MEDIUM text itself. **This is not an elder's advice.** Static review only. Both heads were checked live and unmerged.

## Source #22: APPROVE
- One commit over approved 12e9dfa2: 16 files, +1597/−2. All 15 verification.json sha256 values match. No dependency file changes, and the new code is stdlib-only (argparse, decimal, hashlib, json, re, pathlib, sys).
- **`ax run` refuses first:** it builds a dict from the in-memory plan() and returns 3, reading no env, keychain or file and importing no network code. A grep of the new code finds no fetch, http, socket, urllib, subprocess, exec, environ or getenv. No code path here makes a paid call.
- **The budget:**
  - Money is Decimal from a strict pattern (no floats, NaN, exponents or signs).
  - $3.50 per unit × 12 + $3 contingency = $45. Unknown and estimated charges hold the full $3.50 (an unknown one must have a null cost). Failed, unknown and human-gate starts count, and an invoice above the reserve is refused.
  - The plan is hard-coded (an exact plan() match, 12 units, 36 calls), so no config can raise it.
- **The audit:**
  - It hard-codes verified_ax_builds 0 and publishable_tier None, so a recorded pass never upgrades anything.
  - The receipts schema is strict: additionalProperties false at every level, plus enums and the 12/3 bounds.
- **The tests cover** refusal before reads, reserve keeping, the over-reserve invoice, plan mutation, missing or duplicate rows, no verified badge, extra or secret fields, duplicate keys, NaN, and no echo of input. No secrets; the fixtures are synthetic.
- **LOW 1:** the refusal test patches only Path.read_text, so a future read through os.environ, open, subprocess or a socket wouldn't be caught, and the `benchmark.py ax run` route isn't exercised. Make the test fail on any of those.
- **LOW 2:** there's no test for the campaign-cap branch. It's unreachable by construction, but pin it.
- **INFO:**
  - audit checks structure in code, not by loading the schema; the code is stricter, but the schema leaves cost_usd unconstrained.
  - A $0 invoice on a failed start releases its reserve (invoices are recorded claims).
  - The help catalogue lists only ax-plan/v1, though ax also returns ax-refusal, ax-audit and ax-error. Errors use ax-error/v1, not error/v1, and --json is accepted but ignored.
  - The $45 ceiling matches SOW-02 and its relay (msg-architect-20261012T212106Z-fc6119).

## Records #67: REQUEST_CHANGES
- 4 commits over approved c720a7b2: 2 files added, +106. The intake and ax-offline-controls-SOW-01 describe #22 accurately (offline only, no executor or verifier, refusal before credentials, zero accounts, builds or paid requests, bound to c0233eed). No secret values.
- **MEDIUM: an authority claimed without a record.** SOW-01 L66 ("Credential authority and separation correction") says:
  - the operator's earlier .env selection is a "session authorization [that] persists";
  - "combined with the new $45 pilot ceiling it permits reuse of existing authorised test access";
  - "Do not ask again for the same file selection";
  - this "persistent user authorization" narrows the earlier uncertainty.

  It cites no Architect relay. And it contradicts the approved voice-agent-ax SOW-02 (L38), which says existing scoped accounts may serve prepared access only "after owner confirmation". In a lane touching money and credentials, a record mustn't widen an authority on its own word.
  - **The fix:** cite the relay that grants it, or restate SOW-02's position (owner and scope confirmation are still needed before any credential is bound), and remove "Do not ask again".
- **INFO:**
  - The absolute .env path is kept, with an existence check only. It was already in the approved handoff, and no contents were read.
  - Some tokens run together (cosmetic).
