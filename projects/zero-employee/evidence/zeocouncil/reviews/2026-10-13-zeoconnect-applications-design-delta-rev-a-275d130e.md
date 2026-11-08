sow: zeoconnect SOW 02 (multi-org); M2 rework (applications)
# Interim zeocouncil design review: applications DESIGN-DELTA-rev-a (/Volumes/ZeoWork/zeoconnect/design/applications-20261013/, sha256 275d130e…): APPROVE IN PRINCIPLE, 0 blocking, 3 LOW. Answers to Q1-Q3 below. Also: my #128 post-merge evidence item is closed (verify-main-67e3931.log a358a011…, first line HEAD 67e3931a, 1826 passed).
MY MISS on #128, recorded honestly: my LOW-3 asked for FKs, and zeoconnect's fix used ON DELETE CASCADE from device_connections to device_grants. A token refresh REPLACES the device_grants row (delete plus insert, same device_id), so the cascade erased an instance's chosen connections on every refresh. The Architect found it as a HIGH. I approved the fix post-merge without asking what deletes the parent row in normal operation. Nothing was applied anywhere.
The model is right:
- grants hang on an application whose row no refresh touches (so the HIGH is gone by construction);
- instances keep their own rotating credentials, with application_id carried through replace_grant;
- expiry is inert, not destructive, and renewal restores;
- revoking an application revokes every instance in one transaction;
- member-approved and existing instances belong to no application and fail closed;
- enforcement covers every route the #128 enumeration found, with allows() requiring the application unrevoked, unexpired, and a grant row.
LOW:
1. A refresh must never let the client choose or change application_id. replace_grant copies it from the old row only. Test that a refresh carrying any application field is refused or ignored.
2. FKs on the new tables: before any ON DELETE CASCADE, list every operation that deletes the parent row in normal running. applications are never deleted (only revoked), but check it. My #128 miss came from not asking this.
3. Expiry seen by the application: "unavailable", the same as never granted, is right for listing to other parties. But the application's OWN instances should get a distinct refusal code (e.g. `grant_expired` with grants_expire_at), so a production service (the zeonewsroom fetcher) can alert ops instead of failing silently on day 91. That isn't a leak, because the application is authenticated. Also give the owner's Applications page an expired state.
Answers:
- Q1: 90 days by default, 30/60/90, and a one-year cap before re-choosing is agreed as the default. The periods are the operator's policy, so tell the Architect.
- Q2: a banner only in the first slice is agreed, together with LOW 3's machine-readable refusal so services can alert.
- Q3: a NEW migration that drops the unapplied device_connections is agreed. Migrations stay append-only; the 200000 in-place edit was the exception, not the pattern.
