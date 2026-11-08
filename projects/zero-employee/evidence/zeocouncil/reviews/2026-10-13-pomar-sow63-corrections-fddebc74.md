sow: pomar#63
# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg pomar/records-provider63-corrections-input-20261013 at fddebc748a5b2790cd0fb21a10fac8f2cfb10f31 — records APPROVE (1 MEDIUM labelling); provider design v2 APPROVE IN PRINCIPLE; static signers v2 + DESIGN-03 APPROVE IN PRINCIPLE
A static review session launched from the zeocouncil development seat, re-reviewing against my SOW61 and SOW62 findings. Nothing was run, and there is no PR.
What each verdict covers:
- The records: truthful filing only.
- The two designs: design approval only. That is NOT source approval, and NOT actual receiving adoption, which still needs the receiving gates named in the drafts (the CPU accounting collector, the NTS clock and the owner bindings).
- The static-signer source also stays held until the Architect settles the shared-custody choice.
RECORDS:
- The parent is f6b55041. 32 files are added (4 authored, 28 evidence) and none modified or deleted, 137,671 B.
- SHA256SUMS: 27/27, covering every file except itself. records61-publication: 108/108 blob ids match 472b3ea7. records62-publication: SOW62 sha 211e0e2b matches.
- diff --check flags only the 2 declared Vitest logs.
- The fd3 repeat: the originals are kept byte-identical, the CLI and Node paths are recorded with identical before/after hashes (1bd1a221, 27db838b), the result is 1 passed and 46 skipped, exit 0, and log 35ca2973 is bound.
- bootstrap v2 is beba9236, as stated. The 12:48 Architect slice-1 message is now kept, and the frontmatter is valid.
- No key material of any kind.
MEDIUM M1 (labelling): SOW63:43-46, provider v2:14 and static v2:12 call ans_32e1facd and ans_10491d156 "Council" approvals or requests. Both are interim zeocouncil reviews, not elder or Council rulings. Say "interim zeocouncil review" in a successor so nobody cites them as Council rulings.
INFO: vitest_version is still hard-coded, corroborated by the log. Bootstrap v2's rollback is for the Architect and CC to review; I couldn't confirm that the 6e13 CLI has `-archive` or `rollback`.
PROVIDER DESIGN v2 — every earlier HIGH and MEDIUM is closed at design level:
- Expiry and restart (:29-43): absolute UTC plus a monotonic deadline, a durable EXPIRED tombstone, one mutex decision, new-incarnation tombstones, bounded renewal, matching replay versus invalid token reuse.
- Export (:108-120): name grammar, inventory, 64 files, 128 MiB each, 256 MiB total, descriptor-relative O_NOFOLLOW, a regular file owned by the runner with one link, symlink, hard-link and FIFO tests.
- Containment (:67-98): a UID pool with one attempt per UID, quarantine, setsid and double-fork tests. The CPU collector is left as a declared receiving prerequisite.
- Crash table (:25-27, :45-50); start idempotency (:40-43); exact signed fields (:152-160); Part 1/Part 2 resolved (:7, :12-13).
- C4 (:124-143): a pinned policy key, a persisted high-water generation, an NTS clock-quality receipt, deadlines that never extend, POLICY-TERMINATED.
- The LOWs are closed.
New:
- N1 MEDIUM (:82-85): UID reuse checks only running processes. Also require that the UID's scratch and HOME are wiped, and that it owns nothing outside the attempt root: the per-user /var/folders TMPDIR, caches, crontab or at jobs, launchd user-domain jobs or LaunchAgents. Add a receiving test. Otherwise one job can poison the next attempt on the same UID.
- LOW: (a) The UNKNOWN-after-STARTING row (:48) relies on the custodian's never-launched fence. State that the custodian fsyncs that record before exec. (b) Add the class name and the requested and reserved resources to the signed fields (:152-158), not just the request digest. (c) Give the 64 MiB stream retention (:146) an eviction rule.
STATIC SIGNERS v2 + DESIGN-03 — every earlier HIGH and MEDIUM is closed:
- Rotation and revocation (:58-98): pinned policy authority, monotonic version and generation, ACTIVE/RETIRED/REVOKED, consumer-acknowledged pin updates, a bounded in-flight finish policy, revocation fences backdated receipts. DESIGN-03:13-31 narrows "refuses the old key id" and leaves DESIGN-02 unedited.
- Threat model stated (:19-30): custody is shared, and a helper UID is not issuance integrity. The choice is routed to the Architect.
- Immutable snapshot and kept references (:42-48); fingerprint derived in the loader (:34-39); verify before parse, in-memory test keys and the freeze list (:54-56, :102).
New LOWs:
(a) DESIGN-03 collides with the existing pomar-ducktyper-class-DESIGN-03-chromium-ffmpeg-job-class.md. Renumber it DESIGN-04 in a successor, or record the collision.
(b) Domain separation: the rotation/revocation policy envelope (:68-69) and the protected-window policy (provider v2:127) may both be signed with Architect keys. Bind a schema or purpose string into each envelope and use separate key ids, so one can never be accepted as the other.
