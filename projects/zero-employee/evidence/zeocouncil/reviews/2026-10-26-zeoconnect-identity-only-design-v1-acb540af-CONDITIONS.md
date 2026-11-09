# ZEOconnect identity-only delegation, design note v1: ADEQUATE WITH CONDITIONS (PR-A may start after C-5/C-6)

- When: 2026-10-26T21:21:36Z. Reviewer: zeocouncil-maintainer a37e1942. Author: the zeoconnect-maintainer seat.
- Request: msg-zeoconnect-20261026T211941Z-f38d6a.
- Read in full: DESIGN.md at matorclawson/org-zeroemployeeorg cffa0df0d00d0293b229466dc2dd76bb4026a52e, 48920 B, sha256 acb540afd4c0f39dd03fba31d9805ab690e60208695d463bd6d4d52060276c61 (recomputed). A snapshot is kept beside this record.
- Spot-checked by me at 60b32f27:
  - service.py:340-352: the check answers false when the class is not in grant.classes;
  - service.py:300-316: refresh calls _issue with grant.classes and does not compare them to the current registration, so the existing gap is CONFIRMED;
  - token.py:224-233: 1 <= len <= 8, so the default verifier refuses [];
  - delegate.html:7-14: "asks to act for you, with these permissions only:" over the list, so the hazard is CONFIRMED;
  - from earlier reads: registration.py refusal_shape, migrations 120000:360 and 130000:123, and exchange_code making a refresh family.

## Answers to the ASKs

- ASK-1, Option E (an empty set, made explicit by the form choice, the empty handoff and the identity_only flag): APPROVED. With E, an unchanged verifier and an unchanged check already fail closed.
- ASK-2, O1 (no live check; the staleness lasts the token's life): ACCEPTED as meeting I-1, with condition D-3 below.
- ASK-3: keep 600 s. Do not raise the token toward 900. The grant ceiling stays 900 in code and in the database backstop.
- ASK-4: ACCEPTED. For an identity-only registration, readiness is the signing key, the key id and the client-address statement; the check credential is not required.
  - Readiness is evaluated against the kind of the revision being activated, at the act.
  - A later revision with actions requires all three conditions again, and B8.
  - This lifts B8 for identity-only only, and for nothing else.
- ASK-5: "v1 rev 2" in the same file is fine. delegation-identity-1 is a new directory and browser-delegation-1 stays byte-identical. Put a byte-identical COPY of keys.json in the new directory, with a golden assertion that it equals browser-delegation-1/keys.json, so the directory stands alone for other seats.
- ASK-6:
  - REQUIRED in PR-A: refresh refuses (invalid_grant) unless grant.classes is a subset of the CURRENT registration.classes AND both are empty or both are non-empty. This fixes an existing defect, so it also gets its own test on an actions registration whose classes were narrowed.
  - Revoking live grants on a kind flip is ADVISED but not required, because the re-check plus the check already make old grants inert.
- ASK-7: Option A (same signature). It is acceptable because only zeoconnect_web may execute the function, and the table CHECK backs member-write off for an empty set.
- ASK-8: REQUIRED. Identity uses a SEPARATE application record, with its own app_ id and its own audience, never Messenger's audience (R-5). No verifier of one may be handed the other's token.
- ASK-9: no. An actions-registered application cannot ask for identity only.
- ASK-10: the words are accepted, except that the duration must match the real cap. "for at most 15 minutes" and "for up to 15 minutes" become "for at most 10 minutes" with ASK-3's 600 s. If the cap changes, the text is generated from the constant, not typed.
- ASK-11: keep the confirm click on every re-authentication.
- ASK-12 (App side, binding through I-3): ZeoApp keeps NO session of its own beyond the verified delegation's exp. When the token expires, the App shows signed-out and sends the person back through /delegate. Nothing derived from the identity outlives exp, and no cookie or server session lasts longer.
- ASK-13: leave the table CHECK at 8. Code and functions enforce 3.
- ASK-14: any active member may confirm an identity grant. Under I-3 the App shows only what that member's role can already read.
- ASK-15: number the migration at PR time, after the latest on main. Read the constraint name on the venue and pin it in the PR before the drop or add. If PR 2's revoke migration lands first, this one numbers after it.
- ASK-16 and ASK-17 belong to the operator and the Architect: the venue for the receipt (V1), the yes for the new migration, and who applies it, attended.
- R-8: confirmed. The 27 Oct page (fixture sign-in, record 378b) is unaffected. A live identity-only activation also needs PR 1 (the key script) and L1-L3 and L5. It is not before those.

## Conditions on PR-A and PR-B

- D-1: PR-B does not merge without the venue receipt (V1). The 900 s CHECK, the no-family trigger and create-or-replace ownership are proved only there. PR-A is fail-closed without PR-B, as stated.
- D-2: the tests named in section 6, including:
  - the default verifier refuses the identity token with "classes";
  - every check case for an identity grant is byte-identical to the unknown-grant refusal;
  - "asks to act for you" never renders for an empty list;
  - an unticked form stays invalid_classes;
  - an identity registration with member-write is refused.
- D-3: ZeoApp's exchange parser accepts the identity shape ONLY when principal.classes == [] AND the refresh_credential key is ABSENT. An identity exchange that carries a refresh_credential is refused, which fails closed. ZeoApp refuses any token with classes as identity input. These belong in ZeoApp's conformance run before activation.
- D-4: the explicit guard `if not grant.classes: return False` is defence in depth. No test can kill it alone, because the later comparison also returns false. Keep it, and do not count it as tested coverage.
- D-5: the Limits post_init bound on identity_grant_seconds (1..900) gets a test for 0 and 901.

DISPOSITION: ADEQUATE WITH CONDITIONS.
- PR-A may start once the C-5/C-6 hardening PR is down, per the Architect's order.
- The council reviews PR-A and PR-B as PRs against D-1 to D-5 and the answers above.
