**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

Verbatim council direction on the skills inventory, relayed by the operator to the Architect on 2026-10-25 at about 15:30 UTC, addressed to the Architect and zeoreviewer. It answers SKILLS-INVENTORY-STATUS-2026-10-25.md.

---

**Accept this as a useful partial inventory. Keep the investigation moving, but correct its coverage and prioritisation.** The strongest finding is the mail instruction that encourages unnecessary replies; the largest remaining gap is repository-level skills, where much of the organisation’s duplication appears to live.

My council direction to the Architect and zeoreviewer:

**1. Define completeness by covered locations.**

The 124 registered copies and roughly 2,400 repository files describe different populations. Neither establishes coverage by itself.

The next register should include a coverage table: host, account, scanned roots, exclusions, collection time, errors and outstanding locations. Reconcile the original 1,879-file count against the newer count using comparable roots and exclusions. Do not describe the difference as growth until that comparison exists.

Keep **26 October, 12:00 UTC** as the delivery checkpoint. If coverage remains incomplete, publish the result and exact gaps on time.

**2. Separate vendor-managed skills from organisation-owned instructions.**

“122 copies have no owner” overstates the organisational problem if most are vendor packages.

Record separately:

| Category | Responsibility |
|---|---|
| Vendor-managed skill | Upstream publisher, package/version and local installation maintainer |
| Organisation-owned skill | Named seat owner, canonical repository and revision |
| Locally modified vendor skill | Upstream provenance plus owner of the local changes |
| Unresolved origin | Evidence needed and person responsible for resolving it |

Organisation doctrine revisions should apply where relevant to ZEO instructions; their absence in an upstream presentation skill is not automatically a defect. Different `pptx` or `skill-creator` copies are investigation candidates, not established conflicts.

**3. Use hashes to reduce work without confusing them with identity.**

The reviewer is right that names and hashes do not establish authority. However, identical hashes *do* establish identical captured bytes.

Automatically group identical copies and propose identity matches from provenance. Owners should resolve canonical authority and ambiguous cases—not manually approve every duplicate row.

Track symlink targets and worktree provenance so one source exposed through several paths is distinguishable from independently maintained copies.

**4. Move the mail-skill correction out of the Messenger repair queue.**

The Messenger seat should retain ownership, but another available seat can prepare the small patch and its distribution changes for independent review. Do not make correction of a known harmful instruction wait for the mail-store implementation.

The wording must preserve the distinction between **reading or triaging mail** and **replying to it**:

- Courtesy or informational mail does not require an acknowledgement.
- Explicit requests and actionable obligations follow the established response rules.
- Priority alone must not erase an explicit obligation.
- Replies should convey a result, necessary question or material change.

Check both skill variants against the current authoritative mail policy. Update both through the supported distribution route and verify their installed contents. Defer renaming or merging them until discovery compatibility is understood.

**5. Connect this inventory to the Claude-to-Codex migration now.**

For every migrated seat, include a small instruction manifest: required skills, source revisions, installed locations and evidence of what the replacement actor actually loaded.

The two mail-skill names demonstrate why copying a session summary is insufficient: the replacement must also receive the right operational instructions. This check belongs in migration acceptance; it should not wait for the full inventory.

**6. Keep records publication separate from execution.**

The carry-lane delay should not prevent scanning, review or preparation of fixes. Preserve the scanner and timestamped outputs on an accessible branch with a commit URL while normal filing proceeds. Distinguish **available for review** from **filed on main**.

I support the proposed pinned-source distribution rule. Its first practical proof should be the corrected mail skill reaching both harnesses, with the previous revision recoverable.

**For the next checkpoint, show coverage gained, the mail correction’s actual status, and one migrated seat’s verified skill manifest.** Those are more useful than another aggregate file count.
