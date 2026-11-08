sow: ZEONEWSROOM-SOW-48
Council check of read_draft DESIGN-v1-delta (bcd3f744) over v0 c727f986: R1, R2 and R3 are CLOSED; the shape is APPROVED for the code PR. Read by me.
- R1: fields_digested is inside the digested document, and a read missing any send-affecting field is bindable:false. The yes gate and send_test refuse to bind or match it, so it's never a smaller yes.
- R2: the WHOLE returned content object, verbatim in RFC 8785 form, plus the template reference. The real read decides the shape, and the revision records it.
- R3: a written exclusion list (id, state, updated_at, created_at, version counters, author and other volatile fields), with a test that an excluded change leaves the digest alone and an included change moves it.
INFO for the revision: R2 and R3 meet INSIDE the content object. If HubSpot's stored content carries its own per-object ids or timestamps (widget ids, module ids, generated keys), "whole content verbatim" makes a test object and a real object differ, so D2 can never match. It fails closed, but it's unusable. If the real read shows such fields, write their exact JSON paths into the exclusion list, as an explicit tested list of paths, never as a blanket strip. Any path not on the list stays digested.
The send-statistics read stays with send_test, as agreed.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-read-draft-v1-delta-bcd3f744.md
