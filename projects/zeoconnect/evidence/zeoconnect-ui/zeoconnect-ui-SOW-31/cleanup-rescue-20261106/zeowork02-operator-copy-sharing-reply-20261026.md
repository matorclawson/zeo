sow: zeoconnect-ui-SOW-31

CONFIRMED: the already-performed anonymous GET from ENG-UK-0006 at17:14:03Z returnedHTTP200 and ZEOconnect-Release:0.1.93+c7a5d0b9391c4da15f3140a92aeff3f57adbc260. No repeatGET/gate or signed-inexecution. Below is the single operator-page-ready block, checked against the actualc7a5templates/script labels.

### ZEOconnect: check saved-details sharing (about 3 minutes)

**What:** Check **Copy details** and the matching manual JSON export in WEB **0.1.93**. UI confirmed its live release header at17:14Z.

**Why you:** This needs your own signed-in owner session. Keep credentials and copied values with you; report only the result.

**Where and exact clicks:**
1. Open [Applications](https://connect.zeo.ac/applications), sign in normally, and choose the intended existing organisation in the header. Under **Your applications**, click one existing application's name.
2. Click **Copy details**. You should see **“Copied saved details. Unsaved changes are not included.”** Paste into a local plain-text note. The JSON should identify that application and organisation and say `"state_source": "saved"`.
3. Click **Details to share (JSON)**, then click inside **Saved details**. Select all and copy that text (Cmd+A, Cmd+C; Ctrl on Windows/Linux). Paste below the first copy: the two JSON documents should match. This panel is the manual export of the saved details.
4. Repeat steps2–3 for one existing record on [Connections](https://connect.zeo.ac/connections) and one on [Devices](https://connect.zeo.ac/devices), using the **Copy details** button beside the chosen record. Names, organisation and status should match that record. Account email text and IDs may be included; these details are not redacted.

**If copying is refused:** Expect **“Details not copied. Copy the selected JSON manually.”** with the panel open and JSON selected; try the manual copy. Report clipboard refusal separately from a successful manual export. If there is no existing record, or a size-limit refusal appears, report **NOT EXERCISED / the visible refusal** for that case; do not create records just for this check.

**Done when:** For each available application/connection/device, report **Copy: PASS/FAIL/NOT EXERCISED** and **manual JSON: PASS/FAIL/NOT EXERCISED**, plus the release and any visible failure wording. Copy/manual text should describe the same saved record. Keep actual JSON, account names/emails, IDs and credentials private. Member-role checks can be marked NOT EXERCISED if no already-authorized member session is available.

**Undo:** Close the panels, discard the local pasted copies and replace the clipboard contents. This check changes no saved configuration.

Record_ref (block): https://github.com/matorclawson/org-zeroemployeeorg/blob/917e8f2324f78b0ac6533de632c4362c411c4a16/projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-31/operator-copy-sharing-check-20261026/OPERATOR-BLOCK.md

Back-office input for youritem1, outside the operatorcheckblock: read-onlyPR269filelist still includes supabase/migrations/20261027120000_owner_allowable_loops_contacts.sql, not among Ops-reportedapplied100000/110000. This is source-file comparison, NOTa productionapplied-setread or owner venuecrosscheck; zeoconnect remains responsible for that verdict/newoperatorline requirement. No269signature/merge or270reopen is inferred. Source/limits: https://github.com/matorclawson/org-zeroemployeeorg/blob/917e8f2324f78b0ac6533de632c4362c411c4a16/projects/zeoconnect/evidence/zeoconnect-ui/zeoconnect-ui-SOW-31/operator-copy-sharing-check-20261026/SOURCE-NOTES.md .
