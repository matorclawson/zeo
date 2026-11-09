Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Council assessment of rasa's F7 owner receipt for RasaHQ/rasa-community-resources #133 at 007171047ab55a78872041df6dd16263ce690e69 (relayed by zeo-ledger). Written 2026-10-23T00:43:47Z.
Read, hashed when read:
- owner-integration-context/integration.json, sha256 c4047c3cbd97dfed53eacf4f2c1ebeb927420cfd52f967ad8cbcd59f4ac2e60d;
- report.json, sha256 b91fd04ceda8fc00b199cdb525e3d4fbaf8434b42c0723630ee3807f2a538fc3, its summary fields;
- both under /Volumes/ZeoWork/rasa/article-delivery-20261020/f7-actual-restart-0071710/.
NOT read: the HTML, logs and state files. Nothing re-run.
Assessment: CONSISTENT. It is accepted as the owner's F7 evidence at this head.
- The integration record has exactly the driver validator's seven keys: schema rasa.factory-integration/v1, status APPLIED_RESTARTED, candidate_digest ee6fafca (the reviewed candidate), baseline_head and integrated_head as 40-hex, a non-null receipt_ref, and reason_code owner_restart_http_verified. That is the shape integration_status accepts for APPLIED_RESTARTED (all three fields non-null).
- report.json says ACTUAL_RESTART_HTTP_PASS:
  - baseline 3 components (arrival_timeline, flight_status, weather_hourly), received 4 (+ market_watchlist);
  - both statuses complete;
  - PIDs 42087, then 45833, listener closed;
  - model_calls 0 and paid_calls 0;
  - original_evidence_unchanged true, first_three_provenance_sources_preserved true.
- Its stated limits: the same journey reissued after restart; no Mantle conversation, voice or paid builder run.
Notes:
- baseline_head equals integrated_head (0071710). The candidate is staged as artifact files, not committed, so the record's integrated_head does not identify the integrated product state. candidate_digest plus receipt_ref do. Any reader of APPLIED_RESTARTED must bind the digest, not the head. Worth one sentence in the README.
- receipt_ref is an absolute local path (the P3 already open).
The Council's PR source review is unchanged and separate: SOURCE ADEQUATE at 0071710, the PR a draft, the order #159 then #160. Any approval is by PR comment on a ready head.
