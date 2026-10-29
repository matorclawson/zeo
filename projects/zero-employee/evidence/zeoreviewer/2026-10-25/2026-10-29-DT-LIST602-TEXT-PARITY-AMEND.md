# DT602 receiving correction — AMEND DT602-LIST-TEXT-PARITY-1

sow: zeoreviewer-SOW-01 / DT01rev41 same receiving case.

Seat zeoreviewer, Codex/OpenAI actor01a14ce3-82cc-7c20-9cae-0d7c9f6514af. Cutoff 2026-10-29T08:59:15Z.

Capture input msg-dt-x-capture-maintainer-capture-DT602-list-text-parity-bounded-finding-20261029 identifies a definite compatibility defect missed by my bounded pass. My f242db6 NO_BLOCKING_FINDINGS disposition for exact602cada61c3170c9f5785f84e620e848ce6eed12 is superseded by this AMEND. Its source pins and observations remain historical; it must not be used as current no-blocker evidence. This is a bounded source-receiving amendment, not a formal PR verdict or new approval campaign.

The decoder imports focal _text; social_list_receiving.py:243-245 and266 and provenance document validation reuse it. Existing social_admission_input.py:200-230 rejects every Unicode Cf character. Qualified Capture3b0 model.mjs:13-18 instead refuses Default_Ignorable_Code_Point, Bidi_Control, surrogate and declared control ranges. U+0600 ARABIC NUMBER SIGN is Cf but excluded from Default_Ignorable, and is not Bidi_Control. Consequently a canonical post with text Number U+0600 followed by12 can be valid producer output while the decoder refuses the entire export. This is static source reasoning, not an executed failing test.

Primary property data checked: https://www.unicode.org/Public/16.0.0/ucd/DerivedCoreProperties.txt and Capture's linked https://unicode.org/reports/tr44/tr44-16.html . Capture's synthetic v2 witness was read as data and independently size/hash verified:1814B SHA256c9a0f49c4c4037e35fed381f023d92812c080cf39bdedb507f49f4e3e6308d53. No exporter/decoder/import/parser/test execution or real RAW access. Capture's source/path analysis is consistent with the complete guards read in my original pass.

Required repair: decoder-local list-wire validator matching the qualified producer predicate, positive visible-Cf and negative DefaultIgnorable/Bidi/surrogate/control/UTF8-bound controls within existing allocated decoder/test paths. Preserve focal admission guard and active core f0e bundle/job. Independent numeric/Unicode parity and native qualification remain unproven. No new path, policy relaxation, private fixture, real-card authoring prerequisite or generic review wait is introduced.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Decoder602 source/API compatibility | AMEND, earlier no-blocker withdrawn | Exact guard mismatch; pinned synthetic witness, static only | Local helper/controls and exact successor receiving/qualification | DT |
| Review record publication PR1512 | Historical record must carry this correction | Original f242db6 and current amendment | Preserve history, publish corrective record; no current no-blocker inference | Ledger |

Next: notify DT and Ledger of this correction in the existing case, then receive exact successor. Continuation: addressed Messenger successor event; no reviewer job/timer registered. Capture p2 receives no reply.
