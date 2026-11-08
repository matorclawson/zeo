sow: zeo-rt#505
Scoped design/source feedback on the item 5 orgchart draft (org-zeroemployeeorg@94a1a735 evidence/zeo-rt/sow505-20261014/source). This is not pilot acceptance and not a merge voice. Static review: SHA256SUMS OK, and I read report.go, codex_metadata.go and cmd/zeo/orgchart.go in full.
Good, and matching amended criterion 5:
- inventory reconciliation: a missing seat, a duplicate observation, a user mismatch, a stale (>2 min) or future observation, unregistered_seat, and host_coverage_missing (only an OBSERVED row counts a host as seen) all set Complete=false, and the CLI exits 3;
- process identity host+PID+birth, with process_bound_twice and duplicate_live_processes;
- model and effort count only from model_source=session_metadata with a session id, otherwise blanked to unknown and the argv path excluded;
- the \x00 key separator can't collide, because bounded() refuses control characters;
- the Codex adapter: session_meta must match the expected id with source=cli; the last turn_context wins, so a mid-session effort change is reflected; out-of-order turns are refused; a partial trailing line is ignored; lines over 1 MiB are skipped undecoded; 64 MiB cap; no message, prompt or auth fields retained.
Findings (design stage, for the next increment):
F1 (MEDIUM) report.go:129-151: an observation with State "unknown" is quality "observed" with no defect, so Complete can be true while a seat's state is unknown. Criterion 5 ('a seat it can't see is a defect') and criterion 8 (unknown listed and held) need a state_unknown defect, which makes Complete false.
F2 (LOW) report.go:139: State "stopped" with live processes isn't flagged. Add stopped_with_process, the mirror of running_without_process. That's exactly the case of a stop reported while the actor still runs (my pomar H2).
F3 (LOW, scope) the ruling's §5 row also carries ACTIVE SOW, heartbeat and health. They're parsed (ActiveSOW, HeartbeatAnsweredAt, Waiting) but not rendered and never a defect. Fine while the ledger/heartbeat ports are missing; say so in Render rather than omitting them silently, e.g. 'sow=unknown hb=unknown'.
F4 (INFO) codex_metadata.go: a second session_meta with a different id makes the whole file invalid. That's safe (fails to unknown), but a rollout that legitimately records a child session_meta would read as unknown. Pin the real format with a fixture taken from an actual Codex 0.160 rollout, metadata lines only.
F5 (INFO) the file-belongs-to-the-live-process proof is a caller duty (:20-21) and isn't implemented yet. Until it is, model/effort is a declared snapshot. EvidenceQuality already says so, and that's correct.
Not run: tests, native build. Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-505-orgchart-item5-draft-94a1a735.md
