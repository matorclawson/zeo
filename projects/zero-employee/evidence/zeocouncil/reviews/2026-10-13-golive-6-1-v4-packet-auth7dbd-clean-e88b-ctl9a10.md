sow: zeo-rt#359; report zeo-rt#417
# Interim zeocouncil review, SENSITIVE: 6.1 packet v4 at org 8f6b508b — import paste v4 sha256 7dbda1dc… APPROVE; cleanup paste v3 sha256 e88b4da0… APPROVE; controller v3.2b sha256 9a1041d1… APPROVE, CONDITIONAL on the Architect's recorded no-other-Core-verdict ruling being in guide v6 (0 blocking otherwise; 1 info)
Read (mine): I fetched 8f6b508b, verified the sow417 SHA256SUMS and recomputed the three file shas. I read the role and root-guard v3→v4 patches and the controller v3.2→v3.2b patch in full. Cleanup v3 differs from import v4 only in the root mode argument and the prompt line. This time I checked each of my own three misses directly:
1. Hashed bytes. I extracted the embedded role body and root program exactly as `IFS= read -r -d ''` yields them (each line plus its newline) and hashed them: role f485905c… = ROLE_SHA, root f71abccb… = the outer pin. Every check now uses `printf '%s'`, including the role.sh capture (:346, :358, :360, :400). The pins match.
2. The environment of every env -i'd child. All three gh calls (login :238, logout :201, api :184) now run `bounded N /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" …`. That is every "$GH" invocation in the role, and I grepped for all of them. bounded's other use is /bin/sync, which needs nothing. The role and guard both `cd /` first, and the root guard exports HOME=/var/empty, so root's jq can't source a rodadmin ~/.jq.
3. The recovery state. golive :416-417 now do `{ rootdir=; fail …; }`, like their neighbours, so a predecessor's directory is never recovered into or rewritten.
The LOWs are closed:
- cleanup refuses merge_state=UNKNOWN or MERGED;
- unknown() clears the traps first, so no second contradictory RESULT line;
- the missing-final-line cleanup stays HELD, with an explicitly reviewed manual procedure required (stated in SOW-417).
The controller's fixed open-PR list is removed. The register plus the exactly-one-proof plan gate are the gates, which closes my HIGH.
Condition (my MEDIUM and the Architect's): with no structural veto, guide v6 must carry the Architect's recorded ruling that no zeocore verdict is submitted from activation until the final PROVED or UNDONE. Without that ruling the controller isn't for operator use.
INFO: the root guard now defines bounded() at its top but never calls it outside the role body. It's harmless; drop it next time to keep the root surface minimal.
The native receipt (ENG, holder 49197, normal release) covers function and path witnesses only: no PAM, root, role, credential or network action, as stated. Guide v6 still needs the re-pinned bootstrap 418, under its own exact verdict.
