**Created:** 2026-10-30 · **Status:** ADDENDUM 2 to INCIDENT-v1.md (the Architect's 07:43Z framing msg-architect-architect_incident_feed_notready_0750: the extension is the OPERATOR's decision); adds to addendum 1, which stays as written; PLAN ONLY; nothing changed

sow: zeoconnect-seat-SOW-19.

## The decision, as it would be put to the operator

- **What:** extend the interim release source, which he set to end on 30 Oct (26 Oct), to a new date, so WEB releases flow again until Pomar's signed feed exists.
- **Proposed new date: 2026-11-06T00:00Z (one working week).** Reason for the length: Pomar lists six proofs it does not yet have (feed user and signer directory, protected g2 key custody with trust and revocation adopted, a trusted observer and installed producer/publication binding, a fresh really-signed release and artifact custody, the consumer's cryptographic, freshness and revocation acceptance, and an installed readback) and gives no date. A shorter period would expire before most could be reviewed and installed; a longer one lets the interim source, which is only a hash check and fetches its build backend unpinned, stay in place without a deadline. This is my proposal and an estimate of the length of the work, not Pomar's promise.
- **Last extension:** Pomar states a dated plan for the six proofs by Mon 2 Nov, and by Wed 4 Nov shows which are done. If they are not, the choice goes back to the operator before 6 Nov; there is no further extension without him.
- **Risk he accepts:** until the feed exists, releases are built by the interim builder (hash-pinned, not signed) from gold main. Nothing else changes.

## The exact change

- app/consumer/build.py: INTERIM_EXPIRES = datetime(2026, 11, 6, tzinfo=UTC) (today 2026, 10, 30), and the text that names the date (module docstring line 6); tests/test_web_consumer_adapters.py: the test that pins the date (lines about 420-426: the equality assertion, and the before/at/after boundaries follow the constant); deploy/consumer/README.md and the producer plist comment: the date. No logic change.
- Installed consumer on the Mac mini: the wheel of the released copy replaces the one in ~/.local/share/zeoconnect-consumer/installed/.venv (the current one moves to .venv.prev), then `zeoconnect-web-consumer clear --state ~/.local/share/zeoconnect-consumer/state --hold 20261030T000238-pass-98579-769316000 --reference <incident record> --generation 1`, then the LaunchAgents are reloaded. The exact command list goes to the council with the PR.
- Who runs it, and the council read: as in addendum 1: the Architect names one actor; the council reads the PR and the command list first; nothing runs before that.

## The alert fix: addendum 1 section 3 (host wrapper URL today; logging of the reason after 289).
