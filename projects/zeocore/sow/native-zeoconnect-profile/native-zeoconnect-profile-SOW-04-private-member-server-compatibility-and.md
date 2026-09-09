---
sow: native-zeoconnect-profile
n: 4
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Released Zeocore client traverses pairing refresh discovery invocation
  artifacts and revocation against the private API and make verify passes
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: operator directive 2026-09-09 continuation of native-zeoconnect-profile#3
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** PROGRESS

# SOW-04: Private server continuation after the 0.10 release

Operator seats fresh Principal zcp4 and authorizes implementation of the remaining predecessor queue. Registry claim5600515464 and ResumeReceipts5600522008/5600522201 record bundle verification. Resources full catalog migration is implemented at0fa16acb20de1cc0ca87aed1cc023db290d53da6 in Resources PR17; all10 installed-pin and smoke checks pass. Notion executable is byte-identical to PR16 and that PR is superseded. Independent review remains required.

Decision: retain the already-ruled B then C then D order. Public Slice A is released in0.10; do not repeat it. Reconcile the inherited meeting request after server compatibility and the unchanged-business-function resource. No live provider effect is authorized by offline acceptance.

Direct evidence at private mainfc82b60c0d22c1e0cf4702142e4459f3ac28e198: app/api/application.py lacks protocol headers and maps pending pairing to401; app/broker/member.py requires caller revision; pyproject.toml still pins0.8; app/main.py exposes health only and does not invoke create_api. The hypothesis is that the released client cannot traverse the private member loop. A released-client test traversing the unmodified API successfully would falsify it. Blind spots: deployment identities, actual browser/provider flow, live credentials and recipient qualification remain unobserved.

Implement server derivation of revision with mismatched legacy binding refused, typed pending response, protocol version and body bounds, atomic refresh/revoke state, and actual composition. Prove pairing, selection, read, digest verification, token rotation, cross-tenant refusal, idempotency and revoked-next-read with the released client against actual API and broker code. Tests inject the provider boundary only; no synthetic provider result is called live acceptance. Existing exact approval and ambiguity protections remain mandatory.

Edges: empty and multiple catalogs are preserved for the existing public resolver; missing resource and unauthorized selected resource refuse; duplicate/unknown protocol versions refuse; exact request-size limit is admitted and one byte beyond is refused; expired/replayed pairing and refresh cannot issue a fresh authority; post-revoke access and refresh refuse. Receipt fields must not disclose tenant or credential material.

Run full private make verify and normal protected review. Complete private deployment and live Slice D only with actual distinct Web/Broker identities and authorized provider scope; these are not inferred from green tests. Continue all implementation work possible before reporting external prerequisites.
