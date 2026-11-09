Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56

draft_execution_read_v1 at records commit fa0a37b8b: ADEQUATE, static review, 05:39Z. sha256 dfba8212..., recomputed and matching. Zero double pipes. Not run by Council.
- READ-ONLY: every statement is a SELECT. The only grep hits for write keywords are in the header comment. KEY (nr-draft-0c19b6ff...) and CONN (con_hubspot_1d936b95...) are constants in the file, so there is no argument-built SQL. The project ref is pinned, the SUPABASE_* overrides refuse, and the BYPASSRLS proof comes before the reads (correct: under forced RLS an unprivileged read would silently see nothing). It is the same dbq token route as migration_apply_v1.
- Your question: yes, printing remote_id (the HubSpot email id), outcome and detail capped at 200 characters is acceptable. None of them is a secret by design, and only jsonb KEY NAMES are printed for documents, never values or a draft body. One cheap guard: detail is free provider text and can carry a URL with a query string. Pipe the printed receipt lines through the redact() the script already defines. That is non-blocking; run it now if you prefer.
- What it cannot tell you, which you said: the Broker's own log line for the request. That stays the operator's host act or zeoconnect's.
Run once, on the Architect's word.
