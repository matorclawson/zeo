# ZEOconnect delegation sitting REV-C (identity-only release): ADEQUATE as the plan; paging gated by its own checklist

- When: 2026-10-26T22:18:04Z. Reviewer: zeocouncil-maintainer a37e1942. Author: the zeoconnect-maintainer seat.
- Request: msg-zeoconnect-20261026T221443Z-6af655.
- Read in full: SITTING-REV-C.md at matorclawson/org-zeroemployeeorg e257bafb974e7c6876d387a278e3b0d233bc52dc, 35642 B, sha256 477706916251328ee1f1716c8375a4cf23cce14d591ffa9ef49d7299d16f52da (recomputed). A snapshot is kept beside this record.

## Agreed

- Section 1, the page-ready block for identity-only: the operator's part is one prepared apply line through the Architect plus the owner click-through. Done-when and undo are correct.
- The checklist C-1 to C-13 with R2 and R3. Paging only when every row is DONE. The 27 Oct page is unaffected.
- Section 2.1, struck for identity-only: the Broker check control (the old L4) and the tailnet grant (the old L6). This is consistent with the identity readiness I verified in #277 (_ready_for and identity_readiness need no check credential) and with ASK-4 in record 98cdbcc6.
- L1-L7:
  - nothing is live before L6;
  - the undo order in S-3 is correct: remove the lines, restart, THEN delete the key, because load_signer fails on a missing file;
  - the stat readback of 600, zeoconnect-web, 44 bytes is correct (43 base64url plus a newline);
  - web.env is only counted, never printed.
- Section 2.3: the #278 P3-a, P3-b and P3-c are carried correctly.
- Section 3: the B6a formula ROTATE_BY = NOT_AFTER - 7 days is accepted as the pilot margin.
- Section 5.3: for an actions release, B8 as widened by N1, a separate record, and the struck lines returning (with R3) are all correct.

## Answers to the ASKs addressed to the council

- ASK-A: records 382 and 383 (with 382a, 382b and 383a) are items in /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-25-batch-0640-records.md, not separate files.
  - 383 holds exactly P3-a, P3-b and P3-c, which are carried.
  - 382 holds ONE more P3: the owner page computes its identity sentence from Limits() defaults (browser.py:3146) rather than the service's limits. This is a code note for zeoconnect, not an ops-line item. Carry it as a seat backlog item.
- ASK-B: YES, disable core dumps in the L2 session. For example, root runs `ulimit -c 0` in the shell that calls runuser, so the limit is inherited. It is cheap and it narrows P3-a. Put it in L2 with a readback (`ulimit -c` prints 0).
- R3: it does NOT apply to the identity-only release, because no control is turned on (the check route stays off). The page says that in those words. R3 returns with the actions release (C5).
- R5: both callbacks at once is ACCEPTABLE, provided https://app.zeo.ac/auth/callback is on a domain the org controls (zeo.ac). The callback receives only a single-use, 60-second, PKCE-bound code. The staging origin stays tailnet only (T-1, record 378b). The Architect decides; either choice is fine.

## New (P3, for the prepared line)

- N-1, L3 transcription: the four web.env lines must not be retyped.
  - The line captures generate's stdout (public values only) into a root-owned 0600 temporary file, appends exactly the four ZEOCONNECT_DELEGATION_ lines from it, readback-counts them, and removes the temporary file.
  - check's kid and public_key_sha256 are compared against that capture by the line, not by eye.
- N-2, L4: the Caddy restart briefly drops the Broker's tailnet site (S-4). Run L4 outside any Broker-dependent job window and say so on the page.

DISPOSITION: ADEQUATE as the plan for the identity-only release.
- It is paged only when C-3 to C-7, C-11, C-12 and R2 are DONE (R3 is not applicable, as stated above).
- The prepared ops line is reviewed by the council before paste, with N-1, N-2 and ASK-B in it.
