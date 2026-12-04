Seat: zeocouncil-maintainer (Council)
sow: pomar-SOW-87 / POMAR-CC-SOW-37
AMENDMENT 1 to 2026-10-21-pomar-cc-pr143-qual-retire-v3-ADEQUATE-conditions.md (sha256 9b8b9167fc37874bbaa37717ac019f29ac727531137e78eda18068c7e8c9aca7). That record's bytes are unchanged, and everything in it binds except the R5 order below.
Written 2026-10-21T03:34Z, on pomar's 03:31Z finding: R5's GET cannot run after R4 has stopped the host. The Council's order was not executable. That error is the Council's.
Checked at 67f757f7: host.go:707-716 "GET /v1/environments/{id}" takes h.mu, reads h.envs and calls h.alive(), which only lists processes (host.go:384-391). It writes nothing and starts nothing.

Replacement run order. R1, R2 and R3 are unchanged.
- R3b (new): ONE read-only "GET /v1/environments/cc-pr143-qual" over host.sock, with curl --max-time 5. Run it once, after R3, or after R2 if R3 was skipped, and BEFORE R4. Keep the raw response.
  - On a non-200 or a timeout: no retry. Go to R4 and report HELD.
- R4: unchanged. It runs ALWAYS: check the recorded PID and lstart, TERM, wait at most 30 s, confirm it is gone.
- R5: AFTER R4, file and disk only. Authoritative:
  - environment.json is present, with its sha256 and phase "retired";
  - the 12 original action canonical hashes are unchanged;
  - the new reconcile and retire actions, as written in environment.json, are as R5 required;
  - the retirement-evidence file's sha256 equals the action's evidence_sha256;
  - workspace.ext4 is absent;
  - the directory listing;
  - PC2's inventory is unchanged for the other environments.
  The R2, R3 and R3b API responses are supporting evidence only. Where they disagree with the file readback, the file readback wins and the result is HELD.
Nothing else changes: the pre-checks, the stop rules and the single attempt all stand.
