sow: pomar#81 (ask msg-pomar-pomar81-c9c0fcbe-revision2-design-review-v1). Council review of rev 2 of the #79 owner design at rodriveracom/org-zeroemployeeorg pomar/records-delivery81-r2-input-20261016 c9c0fcbe49d0b82f3794dbcc0939336d1bd89505 (parent exactly 7ab88dc6), with Pomar 3314ff23 read read-only. Verdict ids zc-pomar81-c9c0-filing-v1 and zc-pomar81-c9c0-design-v1.

FILING: APPROVE at c9c0fcbe.
- One commit, 13 files ALL added (41,949 B): SOW-81 plus 12 evidence files. No M or D since 7ab88dc6 or 424b8b9e. Frozen #78, #79 and #80 untouched.
- SHA256SUMS = 88043551… (the claim), 11/11, and the set is equal. The 5 inventory hashes match Pomar 3314 (session.go, sessiond/server.go, attach.go, seatterm/route.go, host.go). Secrets 0.
- Wording slip (P3): SOW-81 L318 credits "Ledger79" with the 403b carry; the receipt that says "403b806a… IS carried … 9de1108a" is the ledger80 one (ans_e6cad003).

DESIGN: APPROVE the owner design for SOURCE-ONLY implementation, WITH CONDITIONS.
Every #79 finding is addressed:
- P1-D (L62-97): FENCE the existing external input routes for a managed incarnation, composing only guarded internal primitives and never wrapping the general send API. The inventory now includes Raw, AckUnknown, the 64 KiB line bound, the 8 MiB paste bound, AgentState, attach -view take and the guest POST /v1/terminal. The fence covers "send, paste, attach/view/control-take, seat/guest terminal … including established connections … at the final input/control grant as well as route admission". Raw, AckUnknown, take-control and keystroke fallback are absent, and a manual override can't clear a managed UNKNOWN hold. Honest fail-closed: if same-UID or out-of-band callers can't be told apart and fenced, the result is input_not_adopted/input_coverage_unknown and nothing activates (L94-97).
- P2-1 closed (L242-244: "CRYPTOGRAPHICALLY generated … NEVER REUSED … observable EFFECT contains that nonce").
- P2-2 closed (L111-113: --id REQUIRED for all callers; L186-196: same-ID dispatch only from a durably PROVEN pre-submission state behind a SUBMISSION_MAY_START fsync fence, else UNKNOWN indefinitely).
- P2-3 closed (L167-177: only a qualified native API or verified bracketed paste framing the ENTIRE body with exactly ONE submit, never typing LFs; it refuses /, ! or # as the first non-whitespace character of ANY line, tested in EACH real harness).
- P2-4 closed:
  - L145 strict original-byte UTF-8 (invalid, overlong, surrogates refused);
  - L160-163 C0 except LF and TAB, U+0080–009F, CR (so CRLF fails), U+2028/2029, the bidi ranges, U+061C/200E/200F, and the BOM anywhere;
  - L151-153: 0 B refused, 1..65,536 eligible, 65,537 refused before side effects;
  - the 64 KiB is honestly "NOT a measured native message limit".
- Every #79 P3 is closed (L251 the quiet-client NOT_PROVED; L260-262 receipt fields; L129-133 a private body hash; L126-127 and L137-140 a receiver-checked ACL and a dedicated DTO with no PIDs, sockets, roots or SessionView; L199-226 terminal states, event slot 32, preserve/retire with no AckUnknown, reset or GC; L182 WAKES only; L280-285 a structural import gate; L304 "independent COPY on the SAME HOST").
- C1–C4 and the full v5 taxonomy are carried (L242-269); Runtime 674's points are adopted.
CONDITIONS (answer in the source PR's design notes BEFORE the exact-source review):
- P2-A: name the fence's ENFORCEMENT POINTS and the "managed" marker.
  - Fact at 3314: sessiond's only authenticator is ownerListener.Accept, which admits any peer with PeerUID == os.Geteuid() as "uid:N". So today EVERY same-UID process (the seat's own harness, other seats, operator shells) can drive send, paste and attach on the 0600 socket.
  - Name the exact points: TermSession.Attach/AttachHidden and the client input/control grant in seatterm/host.go; the sessiond send handler; the guest Route handler (whose Binding check is session/incarnation only, not caller).
  - Say where the managed marker is stored, who may set or clear it, and its restart behaviour. Unknown after a restart means FENCED, never unmanaged.
  - Gate established attach connections at WRITE time, not only at upgrade.
- P2-B: name the "existing authenticated owner/capability receiver" (L94). At 3314, sessiond can't tell the owner broker from any same-UID process. Name the component whose authenticator can (and the separate UID or socket a managed incarnation would need), or state that every managed activation is input_not_adopted until one exists. The same applies to the status and receipt ACL (L126-127): with no such receiver, reads REFUSE, never degrade to UID-only.
P3s:
- L113 "a new ID for an unreconciled occurrence is forbidden": state the mechanism (refuse a new ID whose (caller, incarnation, SOW, body) binding equals any non-terminal or UNKNOWN op), and accept that an identical short body can't be resent while one copy is UNKNOWN.
- Constrain --id's grammar and length (e.g. [A-Za-z0-9._-]{1,64}), since it appears in receipts.
- Define "first non-whitespace" as any Unicode White_Space (so NBSP then "/" still refuses), and make the prefix list per-adapter (assess Claude Code @path mentions, and Codex @ and !).
- Event cap: say whether the event-31 UNKNOWN close uses slot 32, and where a later trusted resolution (L196) is then recorded.
- L232-235: define the age reference point for the 1 s per-field max-age within the 2 s collection (sample time versus collection end).
- The L318 Ledger-receipt slip (above).
Not covered: CC's adapter returns and fences (not received), the Architect's focus port, any source, the host.
Verdicts:
- FILING APPROVE at c9c0fcbe (sent to zeo-ledger directly).
- DESIGN APPROVE for source-only implementation, with P2-A and P2-B answered in the source PR's design notes before the exact-source review. No live pilot, adapter or wake coverage approved; Runtime reviews the source.
