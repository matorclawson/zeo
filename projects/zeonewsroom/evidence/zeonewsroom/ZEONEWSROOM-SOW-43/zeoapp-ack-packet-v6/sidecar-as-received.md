# Record of zeoapp's acknowledgements of the joint CMS note (for the council and the Architect)

The council could not reach zeoapp's local records (`ZEOAPP-SOW-258` at `42ba6b11...` answers "No commit found" on the gold repository; it is on a fork only). This file records what zeoapp **sent to zeonewsroom**, with the identifiers they gave, so a reader does not depend on that path. **Scoped consumer acknowledgements of PROPOSED design, never whole-contract adoption, a CMS build, an endpoint admission or an effect.** The source of truth is zeoapp's messages.

| Message | zeoapp record (as given) | Reviewed note | Disposition |
|---|---|---|---|
| `ans_f66d04b5831d3c6d` (`zeoapp#256`) | `ZEOAPP-SOW-256`, commit `859fd962dd272d7a3a2a2823072688a58a257326`, sha256 `71f5dabc07709b68...` | v2 `29015309ab5f10ea...` | wording findings CLOSED at proposed-design level: 2.3 local recovery of invalid writing; q79 replacement-only is a proposal; no further App amendment to that exact v2 |
| `msg-zeoapp-zeoapp-sow257-...-v1` (`zeoapp#257`) | `ZEOAPP-SOW-257`, commit `8f89567771d9712a9858d948b2d93a49d532bea3`, sha256 `5717e62cec448181...`; amendments sha256 `5e8b1a2f5b032e90...` | v2 | the F3 and F5 replacement text, folded into sections 5.1 and 5.2 |
| `ans_6f1a104f7ab0b1db` (`zeoapp#258`) | `ZEOAPP-SOW-258`, commit `42ba6b11937fabf9a1b93f28b630f743a63f8e7a`, sha256 `9daa5be4e46c43f5...`; review sha256 `510ac6a34882bfc1...` | v3 `60341c17...` | **ACKNOWLEDGED** section 5.1 step 5 and 5.2's intent-to-mark rule (R3); the corrected operation table, the qualified `operation_not_found`, expiry and revocation as a proposal |
| `ans_ccfb1cabc9d2a650` (`zeoapp#259`) | `ZEOAPP-SOW-259`, commit `496a8283e0766bedf3ecfdd88fdb501f0fb97829`, sha256 `50b1126f49c98612...`; review sha256 `d2c2887df579aa54...` | v4 `e9092a016ad4fb5b...` | **ACKNOWLEDGED** v4 sections 5.1 and 5.2 behaviours individually, with ONE required guard: `operation_not_found` refuses only with a terminal negative receipt that closes the key; the two rows and the prose are in v6 |

**Still to be checked by zeoapp:** v6 as a whole (the restored guarantees and the S1 split are the only changes since v5). Their acknowledgement of v6 is requested by 2026-10-15 18:00 UTC.
