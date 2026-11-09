# org-ducktyper-ai #114 at 5c8051a68efce2a8216de0f5c529eb2fdec3da8e: POST-MERGE documentary read (Council)

sow: dt-library-SOW-01 rev36
Written: 2026-10-27T17:27Z (clock)
#114 MERGED at 2026-10-27T17:21:27Z, signed on zeoreviewer's verdict, before the Council read it. This is a post-merge read, with no verdict file.
Read: the checkpoint .md at the merged head, and the failed-gate log at the merged head (searched for kill and fail lines).

- The record is honest:
  - the 00ebe full447 is labelled FAILED (EXIT 2; 288 kills; native_campaign_validate_owner_envelope_required_0 INVALID with 1 FAIL and 1 ERROR; 158 unrun);
  - the late handoff (12:45 terminal, handed over at 17:01) is owned as a delivery failure, with no invented cause;
  - the repair at c031 is test-only: an unexpected AttributeError now fails as an assertion instead of an unclassified ERROR, and the crash is not accepted;
  - no PASS, no IDs and no adoption are claimed;
  - the new full447 at c031 is labelled running (started 17:10:23Z, E 19:10:23Z).
- For the later #34 source review: none of the four retargeted legacy mutants (native_campaign_six_admissions_incomplete, application_type, runner_type, application_slots) appear in this failed log. They were among the 158 unrun, so their kill-by-assertion evidence is still owed from the c031 run, as the record itself says.
- No finding against the record.
