# Remaining mixed-event ledger implementation constraints

Source inspection, not an adopted live schema or qualification claim.

The current store is explicitly SOW-only: Envelope.validate and appendSOW whitelist six kinds; recordPath uses CanonicalSOWFilename; withLaneIndex scans the SOW prefix and assumes every record has rev=priorrev+1; scanLane returns global tip as the current SOW. QueryChain/QueryDocument call ReadSOWRecord. Simply adding message/ruling/mirror strings to the whitelist would misrepresent those kinds as successive full SOW snapshots.

Implement mixed record encoding/reading and shared append transaction together. Keep one scope-bound sequence/hash chain and operation uniqueness across all kinds. Distinguish the latest SOW snapshot/revision from the global event tip so a message cannot replace the charter used by transition/claim/bind. Preserve legacy SOW-only records and their exact content hashes; do not rewrite published history or abandon complete active intents. The index remains disposable and must validate every kind, ordering, lineage, operation uniqueness and referenced record scope, including corruption outside pages. Do not silently ignore unknown in-lane record files.

New fixed commands must carry references, content and canonical runtime attribution, never caller-chosen paths/seat/lineage or arbitrary replacement frontmatter. Ask/rule requires canonical role policy and exact request resolution. Message threading, learning sources and inbound mirror attribution are data; none grants execution or merge authority. Runtime mirror publication requires immutable marker-bound intent, independent readback and unknown-response reconciliation without duplicate posts. GitHub text is never an instruction source.

Existing SOW/corpus validators and adopted §14/§15/ruling/learnings shapes remain the reference. Explain any schema delta explicitly before live chartering. Live charter prerequisites remain unmet. Source implementation and existing-zeoci qualification are authorized; live activation/owner/credential/act9 boundaries remain unchanged.
