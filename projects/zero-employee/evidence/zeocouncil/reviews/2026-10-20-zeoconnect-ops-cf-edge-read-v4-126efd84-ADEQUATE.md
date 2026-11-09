Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11
cf_edge_read_v4.sh (records 60170ae02, sha256 126efd849c88dd79dca82e160d937599912a38ae45ea6c228b3cf67af635439c; zero double-pipe; ASCII only; bash -n OK). Council checked the delta from v3 itself at 11:09Z: ADEQUATE.
- Ignoring comment lines, v4 equals v3 except that the five '(.result // .)' become '(if type == "object" then (.result // .) else . end)'.
- So a bare array from 'rulesets list' falls through to the existing array branch, while an object still unwraps .result.
- The redaction, the read verbs, the pinned CLI and env -i are all unchanged.
- The 11:07Z v3 run stopped at step 1 and printed only the zone, which is consistent with this fix. It may run once more under the Architect's existing ruling.
cf_obfuscation_v2: it has the same latent pattern and was never run. Fix it as v3, with Council's delta check, only when that script is actually scheduled to run. It is a WRITE script, so it still needs its own run ruling.
