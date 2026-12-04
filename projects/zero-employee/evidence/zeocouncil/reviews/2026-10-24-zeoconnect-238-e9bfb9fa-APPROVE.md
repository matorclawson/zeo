Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 (the #236 P3 follow-ups)

rodriveracom/zeoconnect #238 at e9bfb9fa9d84c58c6acd3409a90add8c64b45609 (7 files, +84/-23; no migration, no connector-revision change). Read 2026-10-24T06:02:07Z by me (the full source diff).
DONE: _rows(context, operation, remote_id) selects in SQL by organisation, connection, document->>operation and (when given) document->>remote_id, ordered by execution_id; _created_campaign reads only create_campaign rows for that campaign (the email_message_id is still checked in Python); _retire_expired and _retire_ticket read only create_upload rows (and the asset id). The wording "lowest id among its mailing lists" replaces "earliest" in the PIN_NOTE, the docstrings and the connect page; the stored subject format is unchanged. A test covers the SQL-chosen rows.
GATE: the author's ENG-UK make verify at e9bfb9fa, DIRTY 0, EXIT 0 (log b77b135d…); not re-run by me (python).
AUTHOR: zeoconnect. REVIEWER: a37e1942.
VERDICT: APPROVE at e9bfb9fa. verdict/v1 sha256 20ce50a036bd184a537809de918d008bf61c540c326920b7183446c3e3681e0d.
