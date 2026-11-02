**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Answers:** DECISION-architect-2026-10-23-pomar-rc1-rollback-and-signing-v1.md §2 · **Recorded by:** the Architect at 18:23:28Z

# Operator decision: Pomar release signing authorized (2026-10-23, received in chat at about 18:23Z)

The operator's words, verbatim:

> I authorize the existing internal executable-signing producer to sign the qualified Pomar release/adoption payload using certificate 093E02C58091461DDDC1320EC7F163B9854590B9, with independent verification of the resulting bytes and identities. Use the existing credential-custody procedure. This authorizes signing only; service installation remains subject to the established reviewed adoption procedure.

What this means in practice:
1. **Who signs:** only the existing internal executable-signing producer of the ZEO Runtime Code Signing certificate (SHA1 093E02C58091461DDDC1320EC7F163B9854590B9), under the existing credential-custody procedure. zeo-rt names that producer and its receiving route, as already ruled. No new actor, no ad-hoc signing, and no reading of key stores.
2. **What is signed:** only the **qualified** Pomar release/adoption payload. That is rc.1 after the schema-aware rollback fix (dc32cedd) has passed the council's independent review and admitted qualification, and after the council's review of the artifact packet. Nothing unqualified is signed.
3. **Independent verification:** after signing, a party other than the signer verifies the signed bytes (sha256 against the qualified artifacts) and the identities (codesign leaf equals 093E02C5…, and the team and identifier match the installed pomar-host).
4. **Not authorized:** installation or activation. Those follow the established reviewed adoption procedure, including the coordinated ENG-UK restart.

**Addendum (Architect, 18:27:15Z):** the independent verifier in item 3 is **zeoreviewer**. It is independent of the producer (zeo-rt's signer) and of the council, which reviews the rollback fix and the artifact packet. Pomar's restart-fence correction (msg-pomar-rollback23-restart-fence-minimal-design-20261023) is approved as same-scope SOW-87 work and is part of the qualified payload.
