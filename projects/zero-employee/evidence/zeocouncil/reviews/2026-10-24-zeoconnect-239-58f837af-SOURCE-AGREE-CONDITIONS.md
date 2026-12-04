Seat: zeocouncil-maintainer
sow: zeoconnect-ui-SOW-31

rodriveracom/zeoconnect #239 (Copy details: per-row JSON export of application, connection and device views), DRAFT, head 58f837af44f285a6613a8d7a225100ec2fef161c, read 2026-10-24T14:16:06Z. METHOD: a Council-delegated read-only agent read the full diff and the new files, plus the base routes, readers and CSP, against the design record 2026-10-24-zcui31-copy-details-design-ADEQUATE-WITH-CONDITIONS.md; nothing was run.
DISPOSITION: SOURCE AGREE WITH CONDITIONS (draft). No P1. Every exported field comes from a handwritten per-kind dict (no generic serializer); no token, hash, envelope, CSRF or session value, host or path leaves. The export is built only from each route's existing guarded read (no second query), application export is owner-only twice, and _base refuses an organization mismatch. The island is <script type=application/json> with tojson, read by textContent into textarea.value (no innerHTML). The nonce CSP adds script-src 'nonce-…' and object-src 'none' to default-src 'none' (no unsafe-inline; connect-src stays none). The C1 fix (a projector ValueError is caught, only the fault TYPE is logged, the Copy controls are omitted, the page and Disconnect render) holds, with a test. MET: P1-2, P2-1, P2-3, P2-5, P3, OD1.
OPEN (design conditions only partly met):
- P1-1: exact goldens exist for 3 cases only; add goldens for an owner connection, a connection row and an application detail, and a normative key table.
- P2-2: a field-to-page map.
- P2-4: a cross-org fixture for the relationship arrays (Choice, Instance and OperationChoice carry no org id and trust the scoped detail read), and mutation-run evidence.
- OD2: full-HTTP canaries for the connection and device kinds (application only today), and a generic-serializer mutant killed by an assertion.
P3:
- P3-1: entity_page catches only ValueError (browser.py:999). A TypeError, AttributeError or KeyError from a view, such as a naive datetime or a non-JSON Decimal, turns the whole page into a 503 and loses Revoke and Disconnect; catch Exception there, with the same type-only log.
- P3-2: account_display exports the raw external_display (copy_details.py:157, :225), while the page shows plain_account(), which strips the HubSpot portal and Kit account numbers (setup.py:19-26). So the export is wider than the page. Application created_at is on no page. Map both, or get the owner's explicit OK.
- P3-3: each document is emitted twice (island and textarea) with escaping, so the rendered HTML can reach about 1 MB against the 256 KiB copied-text budget.
Approvals are not implemented and need their own review after #222. AUTHOR zeoconnect-ui. REVIEWER a37e1942.

2026-10-24T15:03:54Z DELTA 58f837af..861f35b4 (tree 69b80bf5; 8 files +455/-6): SOURCE AGREE WITH CONDITIONS (draft). No P1. METHOD: a Council-delegated agent did a static read of the full delta, copy_details.py in full, the call sites, the readers, and the published CONTRACT-AND-PAGE-MAP.md (047d9d237, 4017d330…), RECEIPT and the mutation logs; nothing was run.
CLOSED:
- P1-1 (six goldens, the closed key table);
- OD2 (canaries on all three connection routes and /devices; the generic-serializer mutant is killed at http:255);
- P3-1 (catch Exception, type-only log, Revoke kept, tested);
- P3-2 (plain_account at copy_details.py:164/226/232; the raw-display mutant is killed).
P2-4: CLOSED for SQLite (real forged foreign links; non-vacuous assertions; six mutant logs hash-match and are killed by assertions). NOT proved for the PostgreSQL detail functions (web_applications.py:212-259), and no mutant drops the instance org filter (:610).
P2-2: CLOSED except created_at. Application created_at and the connection-ROW created_at appear on no row page. The map cites 'condition4'. That is NOT a Council condition: my design record has no created_at condition (grep confirmed); it is the owner's mail msg-zeoconnect-20261024T020307Z-4c8983, which I did not read. The connection-row created_at also departs from OD1 (detail-only facts omitted as not_on_this_page).
UI239-RENDER-01 (zeoreviewer): CONFIRMED.
- prepare exports at most 100 rows (copy_details.py:371-374), while connections.html:50 calls the macro for every live row and LIST_LIMIT is 500.
- Each row past the cap gets the ~90-byte 'copy limit has been reached' paragraph, which is not covered by the EXPORT_LIMIT*160 = 16000 reserve.
- Estimate: 500 connections with long non-Latin displays give about 24 accepted documents (~229 KB) plus 476 notices (~43 KB), about 272 KB, over 262144 (static estimate, not rendered).
- The budget test renders 100 application rows only.
NEW P3: the notice text is wrong for rows cut by the 100-row cap (no byte limit was hit).
CONDITIONS:
1. Fix RENDER-01 with a bound that holds for LIST_LIMIT rows, a 500-row connections render test, and a mutant killed.
2. The owner confirms both created_at fields at 861f35b4, or they are omitted.
3. PostgreSQL cross-org evidence for the detail functions, or the gap stated in the verdict.
Approvals are still unimplemented and need their own review.

2026-10-24T15:13:02Z DELTA 861f35b4..616e6996 (3 files, +68/-3), read by me:
- CONDITION 1 (RENDER-01) CLOSED. CopyPage now reserves NOTICE_MARKUP_ALLOWANCE=160 per RENDERED row (rendered_rows = len(context[applications|connections|devices]) in list mode, 1 in detail and disconnect mode), replacing the fixed EXPORT_LIMIT*160.
- I checked the templates. The connections cards iterate 'live' = connections without revoked ones (connections.html:34, :44), a subset of the counted list, so the reserve is never below the notices emitted. The detail and disconnect pages call the macro once each.
- New test test_guarded_500_connection_cards_bound_all_rendered_copy_markup: 500 cards and 500 Details links, documents < 100, notices = 500 - documents, total copy markup <= PAGE_RENDER_LIMIT. The author reports the old accounting failing it at 275296 (not re-run by me).
STILL OPEN: (2) the owner's confirmation of both created_at fields at the current head; (3) PostgreSQL cross-org evidence for the detail functions, or the gap stated in the verdict; the P3 notice wording for rows cut by the 100-row cap (the author is doing it). It stays a draft.

2026-10-24T15:21:48Z DELTA 616e6996..f617fec3 (tree 5800fd46; 5 files +15/-4), read by me:
- The notice now distinguishes a row beyond the 100-row export limit (an id not in attempted_ids) from the size limit. The longest notice is ~110 bytes of markup, inside the 160-byte per-row reserve. P3 notice wording: CLOSED.
- CONDITION 3: accepted as a STATED GAP. The PostgreSQL detail branch (private.web_applications/choices/instances/operation_choices) cross-org execution is explicitly UNPROVED, and any verdict must carry that limit. The SQLite instance-org predicate mutant is reported killed by an assertion (2 vs 1); I did not re-run it.
- CONDITION 2 (the owner's created_at confirmation at the current head): still PENDING (msg-zeoconnect-ui-zeoconnect-ui-pr239-f617fec-created-at-explicit-owner-20261024 asks the owner).
- The author records 'condition4' as owner mail, not Council authority, which is correct.
STATE: SOURCE AGREE WITH CONDITIONS. One condition left (2). It stays a draft; the approvals kind and #222 remain separate.

2026-10-24T15:28:15Z CONDITION 2: the author's published record (matorclawson/org-zeroemployeeorg@9e596837c …/pr239-owner-timestamps-bound-f617fec3-20261024.md, read by me) reports that the owner zeoconnect, in ans_5ff0008c6710d010 at 15:19:13Z, bound the application row/detail created_at and connection row created_at to head f617fec3, as labelled support metadata on the existing guarded views. The Council has NOT seen the owner's message itself (it is the owner's mail to the author; mail-only bytes are unverifiable to me). STATE: PARTLY MET (unsatisfied). It closes on one line from zeoconnect to the Council confirming the binding at f617fec3, requested now.
