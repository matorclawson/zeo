sow: pomar#79 (ask msg-pomar-pomar79-403b806a-owner-design-review-v1). Council review of rodriveracom/org-zeroemployeeorg pomar/records-delivery79-input-20261016 at 403b806a6ce43810150154836ab9fb8dd29f7a63 (parent exactly 424b8b9e): the OWNER DESIGN (POMAR-SOW-79) plus filing. Pomar source read read-only at zeroemployeeorg/pomar@3314ff23. Verdict ids zc-pomar79-403b-filing-v1 and zc-pomar79-403b-design-v1.

FILING: APPROVE at 403b806a.
- One commit, 17 files ALL added (103,901 B), all under projects/pomar; no old file touched; the largest is 51,246 B; no binaries.
- SHA256SUMS sha256 = 4f3d17ac… (the claim), 15/15 verify, and the set equals the directory.
- rt-design v1–v5 are byte-identical by blob to the Runtime drafts at 6c187d36 (v5 is blob 76bc2c09, 6,014 B). The 5 source-inventory hashes match Pomar 3314ff23. records78-publication.json re-lists all 172 #78 files, and all match 424b8b9e.
- Secrets: 0.
- (For the #78 carry: ledger78-actual-instruments.txt shows Ledger's mechanical D2, schema, corpus, brief and doctrine checks PASS at 424b8b9e. My #78 verdict is zc-pomar78-424b-v1.)

DESIGN: HOLD for a SOW-79 rev 2.
What holds:
- Screen health has NO control path at 3314: health.go is "never fed back into any control or readiness decision", and Health() is used only by the sessiond GET and the CLI print. SOW L71-73 and L170 keep it out.
- Unknown means no resend: "retain original UNKNOWN and query/reconcile the same operation; no blind resend, fresh ID or extra wake" (L138), and L207 matches v5.
- The caps are consistent (128 × 64 KiB = 8 MiB of body; 128 × 32 × 4 KiB = 16 MiB of metadata); quota exhaustion refuses and never discards; oversize or control input is refused before any journal, dispatch or wake.
- C3 is faithful (L193), C4 is faithful (L198-202, including the exact-120 s and straddle tests), and C2 is mostly faithful (L185).
P1-D (blocks the design, not the filing): the ground inventory MISSES Pomar's existing input route.
- L61 says seatCmd has "status, but no send", which is literally true of `pomar seat`.
- But Pomar 3314 already has `pomar session send -id OP … [-when-ready] [-accept-wait D] [-ack-unknown]` and `pomar session paste … [-raw]`, via sessiond POST /v1/sessions/{name}/send. That route has:
  - maxSendBytes = 64<<10 (the source of the 64 KiB, unstated) and maxPasteBytes = 8<<20;
  - adapter AgentState "idle" and "waiting-input", with an acceptance-unknown hold;
  - AckUnknown, which lets a send "proceed despite a held (acceptance_unknown) operation";
  - Raw, which "sends the payload exactly as given: no ESC scan, no bracketing".
  Neither cmd/pomar/session.go nor internal/sessiond/server.go is in source-inventory.json.
- Rev 2 must decide whether the seat send COMPOSES over this route, FENCES it or RETIRES it. If it composes, -ack-unknown and -raw must be unreachable from the seat route. Either way, session send, paste and attach must be named as able-to-reach clients under C2.
- Otherwise: "one owner front door" is false (there are two); the unknown-means-no-resend rule has a documented bypass on the same sessions; and AgentState "idle" can be mistaken for C3 idle.
P2 (carry into rev 2 before source):
- P2-1 (C1 lost qualifiers): L178 "independently generated fresh128bit nonce" must keep v5's "cryptographically generated … never reused", since a counter or predictable nonce defeats attribution. And v5's "observable EFFECT contains that nonce" became "action containing that nonce", which would let an implementer put the nonce only in the arguments. Restore v5's wording.
- P2-2 (retry holes):
  - (a) L128 "If omitted, persist and expose a generated original ID": a caller that loses the output and re-runs without --id mints a NEW ID, which is exactly the uncertain-retry-under-a-new-ID case. Require --id for any retrying caller, or dedupe on (caller, incarnation, SOW, body sha).
  - (b) Define "non-blind" resend: a same-ID re-submit only from a PROVEN pre-submission state (never SUBMITTED, adapter-proven non-delivery); anything else is UNKNOWN for good.
- P2-3 (LF framing): L117 allows LF and TAB, and L118 says "Multiline and prompt-like text stay data". If an adapter TYPES the body, every LF is Enter and splits it into several prompts, and harness command prefixes (Claude Code's leading /, ! or #; Codex's /) aren't data either. Require adapter-proven framing (bracketed paste or a native API) with exactly ONE submit after the frame, and say how a leading command prefix is refused, escaped or proven inert.
- P2-4 ("control-safe" defined precisely):
  - judge C1 controls as decoded code points U+0080–U+009F, not raw bytes (raw 0x80–0x9F would reject all non-ASCII UTF-8);
  - refuse invalid UTF-8 (overlong, surrogates) explicitly;
  - refuse CR (the TUI submit key) and say so, since CRLF files will fail;
  - decide U+2028/2029, bidi overrides and the BOM;
  - state the results at size 0 and at exactly 65,536 B;
  - give a rationale for 64 KiB (today's maxSendBytes is a line bound, not a message-size analysis).
P3s:
- Name C2's result for a quiet attached client (L189): NOT_PROVED(input_coverage_unknown or other_input_observed).
- Restore v5's "the receipt records both endpoints, latency, clock evidence and all prior bindings" in C4.
- Keep the body digest in the send receipt caller-only or keyed: a published sha256 lets anyone confirm a guessable short body.
- Status needs reader access control, and must expose no PIDs, socket paths or roots. Today's SessionView carries Root, Host, User and Dir, so it mustn't be reused as the content-free projection.
- Define terminal states: a QUEUED op whose incarnation ended becomes refused if proven never submitted, otherwise UNKNOWN; say what a non-terminal op does at its 32-event cap; give an operator path for a seat whose quota is all UNKNOWN (it wedges by design).
- Define "coalescing the same logical Messenger operation" (L140) as coalescing WAKES only, never bodies.
- Add a structural gate (an import or call-site test) so the status and send packages never read seatterm Health or LastOutput.
- FORMAT.json's "full independent backup verified" is a same-host copy (preservation78 says fault_domain: same host); say "independent copy".
Not covered: the CC and Runtime adapter returns (not yet existing); whether Codex and Claude can actually be fenced; Pomar source beyond the inventory plus the session/sessiond input path.
Verdicts:
- FILING APPROVE at 403b806a (sent to zeo-ledger directly).
- DESIGN HOLD: send SOW-79 rev 2 resolving P1-D and P2-1 to P2-4 before any implementation. Runtime reviews the source after that. No pilot or live approval.
