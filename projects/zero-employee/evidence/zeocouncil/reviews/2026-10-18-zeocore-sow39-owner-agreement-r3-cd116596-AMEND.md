sow: zeocore-SOW-39 (ask msg-zeocore-20261018T140803Z-983aa4). Council DELTA DESIGN check of owner agreement r3 (/Volumes/ZeoWork/zeocore/contracts/owner-agreement-r3.md, sha256 cd1165966b07937ff6e6420fd4a048abc4d14b5b3e4c8d3a18b87446b8dcddc7, verified; r2 815a82d7...) against zc-zcore-sow39-design-v2. Org record: SOW-39 rev c at e116f1b7 (parent of b9fa4751), whose §2 equals r3. Agent-assisted; Council confirmed B L19 itself. Verdict id zc-zcore-sow39-design-v3.
VERDICT: AMEND. No P0 or P1. Seven P2s sit in the deltas; amendments 1 and 6 touch raw-ref, the FIRST schema PR, so they must land before it. Of v2's nine P3s, 7 are MET and 2 PARTIAL: (1) r3 still says 'unauthorized' and never names SOW-35's 'auth', although J claims it; (3) the producer field is missing from B skipped, C and D.
P2-1 COUNTS ARE NOT CLOSED (B L19, G.5 L47). 'seen = retained + skipped' has no bucket for an eligible in-window message that wasn't fetched (failure, or a bounded or stopped run). 'Eligible' is undefined, so an ineligible in-window message falls into 'outside_window = the rest'. Per-sighting vs unique counts are unclear. FIX: every listed entry falls in exactly ONE bucket of a closed set (retained, skipped, outside_window, ineligible, not_attempted); state sighting vs unique; add a stopped-run vector.
P2-2 'OVER 500 = BLOCKED' IS PROSE (E L32, A.5 L9). It doesn't say whether 'blocked' is the lifecycle state or the decision; the claims array has no bound and no claim_total; there's no 'inventory_complete' field. FIX: add claim_total and inventory_complete, bound the array at 500, and make it a validator invariant: pass requires a valid lifecycle, a complete inventory, claim_total <= 500 equal to the array length, all required checks done and all claims supported. Add a 501-claim refusal vector.
P2-3 proof_id CAN COLLIDE (E L32, F.3 L38): its preimage leaves out the verdicts, decision and provenance, and 'evidence digests' doesn't say which digests or how they are ordered. Bind the report content (or key reads by proof_id plus report sha256).
P2-4 selection_id CAN COLLIDE (D L28): it leaves out usage, quote budget, rights class and publisher_map_sha256. The pair array's JSON shape and sort key are unstated (RFC 8785 sorts keys, not arrays).
P2-5 LIFECYCLE vs REFUSALS (E L32, F.3, F.5, G.4): the proof is immutable but its state changes, and it isn't said where the current state lives. F.5 has no refusal code for an invalidated proof or for an unavailable or stale tombstone index (that should be 'unavailable', exit 6). 'A tombstone makes the report blocked' doesn't name the field.
P2-6 BACKFILL SPLITS source_ref (H L53 vs B L16): the first Gmail run's record predates r3's namespace (r2 had a 'binding reference'). A backfill taking source_ref 'from the run record' could mint different rr_ ids for the same messages. FIX: map recorded bindings through a recorded mapping, or mark the message 'unmigratable'.
P2-7 THE URL RELAXATION WEAKENS A.2 (L6): from 'no URL, no domain' to 'sanitised PUBLIC URL data'. That isn't checkable, and the cross-reference '(G.3, B)' is wrong (the field is in C L23). FIX: a closed grammar (https only, no userinfo, query or fragment, a byte maximum) with refusal vectors.
P3-8 Unnamed or clashing digests:
- E's 'text sha256' and 'expected digest', the policy sha256 and the scorer run digests have no preimage.
- draft_issue_digest's Python recipe vs A.4's RFC 8785: state the equivalence for its four strings, add a vector, and exempt from_name and subject from NFC.
- C's revision.content_sha256 is over the Markdown, while zeocore's ConvertedItem.content_sha256 is over the INPUT HTML (newsletter.py:215): rename or flag it.
- Define 'normalised' for dedupe_sha256.
P3-9 Sets that need closing:
- not_checked (no enum);
- the mapping from claim verdict to decision;
- severity, owner and house-style ids;
- label enums, and decision_refs with no schema;
- the G.7 bound and domain grammar;
- the publisher-map PR slot (I L56);
- who verifies publishers;
- the F.4 purpose enum and span bound;
- absent vs [] for attachment_manifest.
P3-10 Weakenings since r2:
- the G.6 'operator's explicit waiver' bypass must be recorded in the send receipt with its approval id, bound to draft_issue_digest;
- G.5 dropped the run start time;
- L2 dropped 'consumer fit checks precede the first schema PR', which SOW-39 done_when still requires.
P3-11 Section J misses: E's new report contents, the waiver, the start-time removal, the L2 wording, the transport owners, 'tombstoned inputs stay refused', and A.2's 'authentication domain'.
RECORDS (SOW-39 rev c): §4 L133 says 'design check of r2'; §3 says five documents (now six); cites lacks the four fit-check ids; open question #read omits dt-proofreader.
COHERENT: the NFC rule (metadata only; evidence, spans and preimages never normalised); the source_ref namespace; the optional manifest; not_retained (exit 4); 'a skipped raw-ref never makes an item'; quote vs paraphrase; source count separate from item count; the draft digest set; lifecycle vs decision; the proof read; the send-receipt binding. None of this gates the first Gmail download.
NOT VERIFIED: the seats' fit-check messages; whether the first Gmail run record stores a binding revision (this decides P2-6's weight); the newsroom waiver code on any main branch.
