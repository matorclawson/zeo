Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEONEWSROOM-SOW-56; zeoconnect-seat-SOW-17

# Newsletter draft, one pass: zeoconnect #181 c480e1cd and zeocore #157 f00f42f4: APPROVE (both)

Written 03:56Z. Asks: architect msg-architect-20261020T035053Z-587b53 (p0), zeoconnect msg-zeoconnect-20261020T035241Z-5b84fd (p0), zeocore msg-zeocore-20261020T035123Z-77de55 (p1). lane-precheck RESULT PASS for both heads. No python run by Council (rule); static review plus the authors' exact-head gate logs.

## zeoconnect #181 at c480e1cd2ea786b8fc879936c17102d8d8ba0a88 (base 59779ace, 2 commits)
- Supersedes the bd9ea2d0 verdict (void, head moved), d56453f0, 59cd8471, ef2fa2c1.
- bd9ea2d0 to d56453f0 (git diff of the trees, read in full): owner_allowable.py wording, applications.html paragraph, one test. The approval-free logic in member.py is byte-identical to the reviewed bd9ea2d0.
- d56453f0 to c480e1cd (read in full): DraftContent/DraftEmail subclasses with the three fields optional; HubSpotDraftRequestV2 parses the request; the declared revision schema is unchanged (only top-level keys are compared at admission). DraftEmail.to_api compared field by field with zeocore 0.12.0 EmailDraft.to_api (models.py 9366c7b2, the version 0.12.0 ships): same body except subscriptionDetails omitted when empty. 0.12.0 RequestModel is extra=forbid and has no reply_to, so nothing is silently dropped today.
- Enumerated: HubSpotDraftRequest is now used only for the declared schema (newsroom_registry.py:106); the gateway isinstance(EmailDraft) check accepts the subclass; no send path uses DraftEmail.
- Gate: author log verify-hubspot-181-c480e1cd....log names the head first and last; 2626 passed, 546 skipped, exit 0.
- FINDING (C-1 partly satisfied): production is PostgreSQL (web_applications.py:308), so each owner-page item (applications.html:99) renders the SQL copy, which still promises approval first for HubSpot (migration 20261016090000:99). The page now contradicts itself, and the Postgres parity test (test_application_operations_postgres.py:169) will fail at its first run. It was skipped in this gate. Needs one new migration; fold it in first if the deploy runs the Postgres suite.
- New C-4: when zeoconnect bumps zeocore past reply_to (54b29e8d), remove the DraftEmail override or it drops customReplyTo.
- P3 note, pre-existing and not in the diff: hubspot_enrollment.py:264-267 shows the text "None" for an email without subscriptionDetails, which minimal drafts now produce.
- C-2, C-3 and the rate limit are carried unchanged. Sidecar: 2026-10-20-zeoconnect-181-c480e1cd-conditions-v1.json.

## zeocore #157 at f00f42f4bb5bd0fdd10074ec1fa61e923647b650 (base 41a5581b = v0.27.2, 3 files)
- Read in full. EmailContent.template_path, EmailDraft.subscription_id and office_location_id are optional; to_api emits each only when set; a full draft is byte-identical to before.
- Enumerated src/ uses: client.create_email and update_email (an update without the fields leaves the stored values); publish_email (client.py:184-187) still compares the STORED subscriptionDetails.subscriptionId with the reviewed one, so a draft with none is refused (pinned by the new test); PublishRequest.subscription_id (models.py:196) stays required. tools/builtin/hubspot.py only gains optional fields in the tool schema.
- Gate: pre-push log names the head; 6526 passed, 9 skipped, coverage 92.32%, exit 0.
- No conditions. Note for the consumer: the zeoconnect C-4 applies when it takes this release.
