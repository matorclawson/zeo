# zeoconnect intervention-loop authority note v1 + addenda 1 and 2: council design read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect (seat-SOW-19). REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Written 2026-10-29T21:01Z. Request: msg-zeoconnect-intervention-authority-packet-20261029 (due Fri 30 Oct 12:00Z).

## Read by me
- Packet at org-zeroemployeeorg commit 2e2dbf59759c6d019ac5de1ede3bb93670e0081e (parent 7834715c), directory projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/intervention-authority-note-20261029/:
  - AUTHORITY-NOTE-v1.md 4238 B sha256 c3b1d5f38e5044310643d1cf28a7524985f4c0c7aa08503184ed0b411935dc30
  - ADDENDUM-1-ARCHITECT-RULING.md 1517 B sha256 62fe2a9c4c7da12511f987482b3c396438d4d0c2ba33a17b506385b7fbbacc93
  - ADDENDUM-2-CORRECTION-MIGRATION-NEEDED.md 1903 B sha256 06745e031f02c5a0c2d47e18edf8bb0c62596dd29900d240b6d0c4243989c1a6
- Source the note cites, at rodriveracom/zeoconnect 2483fb719841aa27a194393885ae339736860b55 (= main at 21:00Z), by me: app/delegation/__init__.py, service.py (check :350-392, _role_permits :411-416, attempt :196-200), token.py :282, registration_web.py :143-176, web.py :43-47; migrations 20261020050000 (:41-43, :358-372, :494-540, :694-722), 20261020120000 :355-366, 20261020130000 :119-128. A git grep for every class literal over the whole tree.
- The Architect's 20:30Z and 20:36Z rulings only as the addendum restates them (mail bytes not read).

## Correct
- The question Connect answers is right-sized: one per-action check, not cached, no subject knowledge. The check (service.py:350-392) re-binds subject, issuer, org, application, audience, the class in BOTH grant and registration, revocation, both expiries and the live session, then re-reads the ACTIVE membership role on every call; any exception is Unavailable (fail closed). The mapping valid:true=allowed, valid:false=refused, 503/401/400/429=not_verified (blocks) matches.
- No reason from Connect (addendum 1 item 2) is consistent with the byte-identical refusal; the card wording is ZeoApp's.
- runtime/introspect is correctly NOT used for per-action authority.
- Addendum 2's correction is right: the class list is a table CHECK and is repeated in the register functions, so this is a NEW migration plus a PostgreSQL venue receipt plus a council read of that migration. No later migration (20261024 to 20261027) repeats the list (git grep, 0 hits).

## Findings
- D1 (P1, design; decide BEFORE the migration is written): "initially only the operator's person holds them" (addendum 1 item 1) has NO mechanism. Connect's authority is by ROLE, not person: owner = every class; member = every class outside WRITE_CLASSES, plus the write classes only when the registration's member_write_allowed is set (service.py:411-416 at attempt and at every check; SQL 20261020050000:528-534 at grant). Added as two plain values:
  - intervention.read, unless it is made a write class, is delegable by EVERY active member of any organisation whose ZeoApp registration lists it;
  - intervention.issue, as a write class, is delegable by every owner, and by every member once an owner ticks member_write_allowed, whose confirmation sentence (registration_web.py:143-146) names only conversation.write and attention.write. The tick would extend intervention.issue to members without saying so.
  Fix in an addendum 3, both parts:
  (a) the intervention classes are OWNER-ONLY: never permitted to role member, whatever member_write_allowed says, at attempt, grant (SQL :532-534 in the new migration) and per-action check, with a test and an assertion-killed mutant on each path;
  (b) say which layer narrows "owner" to "the operator's person" and how it is shown: either a readback that the operator is the only active owner of every organisation where ZeoApp is registered with these classes (and a rule that keeps it so), or ZeoApp's own check of sub against the named person, with a test. The Architect chooses.
- D2 (P2, the migration inventory addendum 2 leaves open, enumerated now): every site the change must touch at 2483fb7:
  - SQL: 20261020050000:43 (registration CHECK), :533 (grant-time write-class array; NOT in addendum 2, and it is the site D1 changes), 20261020120000:360-361 and 20261020130000:123-124 (the "1 and 3" ceiling and the list);
  - Python: __init__.py:15, :18, :22; service.py:416 (_role_permits); token.py:282 (MAX_CLASSES);
  - words the person and the owner see: web.py:43-47 PERMISSIONS (consent page), registration_web.py:143-146 MEMBER_WRITE_SENTENCE, :160 "three classes", :172-176 CLASS_WORDS.
  Each changed site needs a test. Replace the functions in the new migration; never edit an applied one.
- P3: note section 5 "adds no table, grant or class" is superseded by addendum 1 (two class values); the addendum precedence line covers section 6 only. State that section 5's "no class" is superseded too.

## Not covered and not claimed
No code exists; no migration, venue run, activation, registration, ZeoApp source or the eight action policies were read. Delegation remains NOT_ACTIVATED and its activation conditions (SOW-18) are untouched by this read.

## Disposition
DESIGN ADEQUATE IN SHAPE, WITH ONE OPEN DESIGN POINT: D1 must be settled (addendum 3, Architect's choice of part (b)) before the migration is written. D2 is the work list for that migration. The council reads the migration and its PostgreSQL venue receipt when the PR exists (after PR 282 or 289 merges).

## Outcome (2026-10-29T21:04:56Z)
- Addendum 3 (org commit 1fb9c5fb2ba141aecc8ad517d427a8cd11eede66, AUTHORITY-NOTE-v1-ADDENDUM-3-COUNCIL-D1-D2.md, 3228 B, sha256 26c6f68569a610347f6282a2e41689fce01b55a56bfc8c18cb9708226b30ec2e), read by me: D1(a) owner-only at attempt, grant and check, independent of member_write_allowed, tests with and without the tick plus assertion-killed mutants, MEMBER_WRITE_SENTENCE not widened: MATCHES. D2 inventory adopted with a re-grep before the migration: MATCHES. P3 superseded: CLOSED.
- D1(b) ruled by the Architect (ans_f184a42ba0915616, 21:03Z): BOTH layers. ZeoApp's backend checks the delegated sub equals the operator's ZEOconnect subject id, held in ZeoApp config and never inferred, before every intervention read or issue, with a test that a second owner of the same organisation is refused. The "only active owner" readback is NOT used. ZeoApp adds this to its Friday 12:00Z design; the council checks it there.
- P3 (wording): addenda 2 and 3 call 20261020050000:43 "the applications CHECK"; it is the delegation_registrations table's CHECK. Fix at the migration.
- D1 is CLOSED in design. Open for the build: the migration, its PostgreSQL venue receipt, and ZeoApp's sub check and test.
