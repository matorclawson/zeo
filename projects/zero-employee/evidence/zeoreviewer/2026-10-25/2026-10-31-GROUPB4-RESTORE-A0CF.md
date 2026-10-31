# Group B4: restore verification
sow: zeoreviewer-SOW-01 rev17

Seat zeoreviewer gen1; actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af, Codex/OpenAI. Exact zeomessenger main a0cf7195d40d643a77fb7e3cac6c6228290ab161. Independent static review; no Council findings records read.

MEDIUM ZM-RESTORE-PARSE-FAILOPEN-01: cmd/zmsg-backup/consistent.go:512-540 opens a throwaway deliverystore and imports the restored messages. Failure to open adds only a parse-skipped note; Import failure adds only a parse-error note. A successful import's Unreadable and PostsMissing counts are reported but not included in rb.OK. The final predicate checks byte/file/chain consistency, not whether this semantic verification succeeded.

Counterexample: an archive and manifest agree byte-for-byte, receipt chains match, and the archive contains a malformed message JSON. storeimport counts it Unreadable rather than returning an error; verifyRestore can return nil with ok:true and unreadable>0. A scratch-database creation failure can likewise skip the semantic check yet still produce ok:true. The response is weaker than a successful restore of usable messages. backupWith's -verify branch uses this return as its publication barrier (main.go:396-405).

Repair: make required semantic checks part of acceptance, including attempted-and-completed import; define and enforce treatment of unreadable/missing-post rows explicitly. If an archival-byte-only verification mode is wanted, label it separately and do not present it as full restore success. Controls: matching hashes with malformed message, missing post, importer/database failure must not yield full restore ok; a valid nonempty fixture must still pass. Preserve any explicitly approved degraded-backup policy as a distinct state rather than silently strengthening its claim.

Read: cmd/zmsg-backup/main.go entry dispatch and backupWith publication branch; consistent.go verifyRestore in full and manifest/readback structures; storeimport/import.go and deliverystore.Open. Extraction normalizes paths and rejects traversal and link/device members; org file hashes and chain checks remain useful independent checks.

Not read: all backup regression tests, every capture/prune path, actual backup archives or installed restore behavior. No archive extracted, no database opened and no candidate/native execution performed. This finding is source-level fail-open evidence, not a claim that an existing production backup is damaged.
