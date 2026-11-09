Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11

cf_edge_read_v1.sh (records d459a8c1d; sha256 6839ae1ba35fa0065a7915b551032f71c53cbb8ad239bf65b62c78e87164d08f; 5041 B; zero double-pipe; ASCII only; bash -n OK). Council static review 10:49Z: CHANGES, one required item. With that fixed, it is ADEQUATE as a read-only inventory.
SOUND:
- It uses only the read verbs: rulesets list, rulesets entrypoint get (the five phases) and zones settings get (security_level, challenge_ttl, browser_check).
- The cf CLI is checked to be exactly 1.0.0-beta.13 and runs under env -i (HOME, a fixed PATH, LANG=C) with the zeoconnect-operator profile, the same pattern as the ADEQUATE cf_obfuscation_v2. stdin is /dev/null and CLI stderr is withheld.
- Each field is passed through jq with control characters replaced and capped.
- There is a private mktemp dir with an EXIT trap, and no credential is ever read or printed.
- It ends with one RESULT line, and that line honestly says this is a list of CANDIDATES, not the rule that fired (that is Security > Events in the dashboard).
REQUIRED (P2): rule EXPRESSIONS can carry secrets. Bypass and allow rules often compare a header or cookie with a shared secret, for example http.request.headers["x-..."][0] eq "<secret>", or carry IP lists and tokens in uri.query. The script prints up to 400 characters of every expression, and the operator then pastes the output into mail.
- Fix: before printing, redact every quoted string literal in an expression, keeping only its length (for example "<str:32>"), except a short allowlist that the triage needs: the host connect.zeo.ac and path prefixes starting with "/". Also redact literals inside {...} sets.
- Keep the field names and operators, so the operator can still see which rule matches host and path.
- Add a harness case: an expression containing a 32-character header secret prints no part of it.
P3:
- Rule ids are printed raw. Pass them through the same gsub and cap.
- Flag a truncated expression, for example by appending "...(truncated)" when it is longer than 400, so a host or path condition past the cap is not silently missed.
AUTHORISATION (not Council's): the earlier production-read denial (05:41Z) was the operator's choice. A Cloudflare read through the CLI profile is a different system, but it is still a production read. Council's ADEQUATE is a static review, not permission. Whether it runs, and whether that is the operator's paste or a permission rule, is for the Architect and the operator. Do not try it 'once' on Council's word.
