# Session attach design v2 — Council A1-A9 amendment

sow: zeo-rt-SOW-715

Created: 2026-10-18. Owner: zeo-rt-seats. Status: DESIGN PROPOSAL, not implementation or executable admission. This complete attach design supersedes v1's conflicting attach clauses; v1 remains immutable history. Source heads f76 and authoring86 stay frozen.

Authority: Architect authorized design only in ans_2ce8a824a06bbd7f. Council zc-rt715-attach-c3c7-v1 requires A1-A9; its full review was read at /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-18-zeo-rt-seats-sow715-attach-design-c3c7f662-AMEND.md. PR889 carried v1 as records only. Runtime ans_c06b4f31d3072624 explicitly cannot yet supply the Mat entry, ENG receiver or grant port. None is claimed installed here. The Council review's verified r3/R-38 references are attributed to Council; this revision does not claim independent verification of those original rulings.

## First slice and target authority

The first implementation slice is a READ-ONLY tmux client, with ignore-size enabled. It observes the selected existing registered terminal and permits normal client detach; it is not a writable operator terminal. The charter's eventual writable interaction is a later separate slice, limited by the filed ruling in ruling-request.md. No target process or session is created, resumed, signalled or stopped; no SOW, mailbox, seat owner or conversation claim is changed. No process other than this CLI's own child tmux client may be ended by the CLI; its exact-client detach is allowed as specified below.

Council N1 qualification is mandatory: on the admitted version, keys bound directly to `switch-client -r`, or reachable through `switch-client -T` key-table chains, must be proved unable to clear `#{client_readonly}`. Setting read-only at attach is insufficient. The receiver/monitor must also detach this exact client when `#{client_readonly} != 1` or its value becomes unproved. Reactive detach cannot undo an interval of writable access and does not replace preventing that transition. Refuse any route where this invariant cannot be enforced and qualified; never silently upgrade to the separately ruled writable capability. No such enforcement is asserted built or qualified.

Council zc-rt715-attach-c6f5-v1 expects this N1 proof to fail on stock tmux because such bindings remain effective. Therefore the stock-tmux route refuses as designed; design adequacy is not evidence of a usable read-only implementation. Any mitigation that changes that result is a design change requiring re-review, not an implementation detail silently authorized here. No experiment or mitigation has been performed.

Proposed CLI remains `zeo session attach <name> [--host matormini|eng-uk] [--socket <admitted-id>]`. Help explicitly says read-only and explains the later input capability is unavailable. JSON, missing TTY and invocation inside another tmux client refuse before interactive dispatch. No nested fallback, clearing TMUX, detach-other-client or unrelated switch-client action. Legacy snapshot routes remain unchanged.

Fresh bounded metadata resolves an exact registered seat/session, host, socket and server/session tuple. No glob, substring, MRU, arbitrary path or command is accepted. Duplicate or incompletely covered names require an explicit admitted host/socket selection. Names, cwd, agent/activity and stored list JSON are never authority. No process argv or terminal capture is used. Missing, inaccessible, foreign, symlinked, stale or unproved targets refuse; no repair, server startup or socket fallback. Studio names zbs-studio* and zbs-recwatch, their resolved aliases and grants that expose them refuse.

Registration uses only the Runtime/Ledger authority and its reviewed current-read/snapshot contract. Interim configuration enrollment is not a new signed API. A registered ZEOconnect app with an owner-approved subject and scoped short-lived grant is required as policy and audit. UID, environment, tmux options and caller seat names cannot authenticate that app. Receiver contracts and signature/freshness semantics remain owner-defined and unbuilt; no fallback format or parallel registry is introduced.

## A1-A2: one connection, guarded exact ID

Replace v1's unresolved two-command check/attach proposal with Council's single tmux-invocation design. The admitted absolute tmux executable connects once with server startup disabled to the fixed admitted socket. Within that connection, `if-shell -F` evaluates a server-side format predicate for the selected exact session ID and queues a fixed read-only `attach-session` only on success. No external shell is invoked for the condition or branches. ENG must perform the same operation in the receiving account, not a remote observation followed by a separate name attach.

Conceptual template only, NOT an executable or qualified quoting recipe:

`tmux -N -S <admitted socket> if-shell -F -t <literal $N> <guard-format> <fixed attach-session -E -f read-only,ignore-size -t literal-$N> <fixed refusal>`

The guard compares selected server pid and start_time, exact session_id and session_created; optional pane identity strengthens but does not replace those fields. All expected values come from validated typed metadata. It also checks grant/server scope, count and effective output settings below. Empty, missing, unsupported or wrongly typed format values refuse. The false branch is fixed, non-shell and nonzero; its concrete error mechanism must be qualified against the admitted tmux version. No target absence may fall back to the MRU session.

The eventual serializer must prove that the intended `$N` reaches both tmux target parsing and the attach branch literally, without shell or tmux environment expansion. A pasted template or another stat is not that proof. Qualification must kill/replace the session around condition/branch execution and show either the exact original target or nonzero refusal, never another session or server startup. If these tests fail, do not ship or fall back to a name-based/two-command route. Council accepts only the same-UID forged-server residual; it does not accept an interim check/attach race. No supported-version or concurrency qualification is claimed by this design.

## A3: navigation authority covers the server

A read-only client can still navigate using switch-client or choose-tree, and destruction behaviour can redirect it. Therefore a seat-only grant requires server_sessions==1 in the same guard. A shared server instead requires an explicit server-wide grant covering every reachable registered target, not merely the initially selected seat. Fail closed if any reachable target is outside the grant, unregistered or protected studio work. Metadata discovery does not automatically enlarge grant scope.

No new dedicated tmux server is created to satisfy this rule. Existing shared Mat sockets may therefore be unavailable to a seat-only grant; report that limitation honestly. Whole-server authority is an explicit review decision, not an inferred permission. Changes in server membership or settings during a client lifetime are a same-account trust concern; the receiver must monitor scope changes and detach the affected client, or refuse that server when this cannot be enforced. Client navigation is never claimed to be confined merely by an initial target ID.

## A4-A5: gateway and writable-input ruling

Per Council's verified r3 citations, zeo-gateway uses restrict plus a forced command with NO PTY. It is NOT the attach transport and must remain unchanged. It serves seat terminals through operator.sock with no input method; neither read-only list authorization nor an app grant converts that route into a shell or PTY.

The filed input ruling allows a later WRITABLE slice only for operator ZEOconnect subject 2083dee0, in a local terminal of his own login session on the seat's host. It is shell-equivalent, labelled in help and first output, exactly one named seat per attach, maximum 60 minutes and revocable by detach. Audit stores start/stop, seat, host, subject and byte count, never keystrokes. App/web/gateway writable input is not permitted. This read-only slice is not that later capability. The ENG PTY route remains NOT RULED and unavailable; pomar proposes its separate route later. A receiver-denies-PTY result refuses; no -tt, alternate key/account, gateway key change or fallback route. Local Mat still needs the admitted operator entry and policy before native use. Exact ruling reference and verified hash are in ruling-request.md.

No operator key, licence or token request is made. ZEOconnect/ops owns existing custody/import and any admitted transport grant. App identity comes from ZEOconnect, never a new user or hand-placed key. No account, key, sudoers or gateway change is authorized by this design. The companion ruling request records the exact dispositions; it does not provision a route. ENG native attach remains unavailable, and writable input remains outside this slice despite the later operator-local ruling.

## A6 and A8: output and Mat trust model

Read-only input is not a terminal-output security boundary. The same server-side guard requires effective allow-passthrough, set-clipboard and get-clipboard to be off for all reachable targets/settings covered by the grant. Missing controls or unknown effective values refuse rather than degrade. Do not change production server options as a preflight repair. SSH disables escape processing with `-e none`, alongside fixed endpoint/key pin, no user config, forwarding, local command, proxy, control socket or host-key updates.

Those option checks are point-in-time checks: a same-UID server owner can change settings later, forge a server or emit hostile output. Titles and hyperlinks are also untrusted terminal output. Recommend that the operator terminal refuse OSC 52 reads and clipboard control; do not claim this CLI can force its preferences. Output is re-rendered by tmux but is not sanitized or safe merely because the client is read-only. No terminal contents, keystrokes or credentials enter records, mail, a model or a Broker audit. Audit only grant/subject reference, target/client tuple, decision and outcome.

On Mat, the app grant is POLICY AND AUDIT, not a security boundary against same-UID processes; any such process can invoke tmux outside the CLI. The real boundary is the user boundary. Existing riverar-to-rodbot entry and socket ownership remain receiving constraints, not app identity. Runtime has not supplied that admitted entry, and a generic sudo wrapper is not a substitute. No new user or local key is proposed as identity.

## A7: client revocation and bounded lifetime

Grants are short-lived and bind the initial tuple plus explicit server scope where navigation is allowed. The first-slice maximum is now APPROVED at 300 seconds or grant expiry, whichever occurs first. The filed ruling requires BOTH client-side and server-side finite enforcement; a CLI timer alone is insufficient. No renewal or automatic reconnect: every reconnect needs a fresh grant and the full guard. An admitted receiver must track the exact attached CLIENT identity as distinct from the agent/session and monitor revocation, read-only state, scope changes and expiry. It uses detach-client on that client only. Never kill a target agent, session, server or another client, or release a launch claim.

N2 names the local enforcer: on Mat, the CLI uses detach-client on its own exact client, bound to client_pid/client_name plus validated receiver identity, or ends only its own child tmux client. This client-only end is allowed under the prohibition on killing the target. Runtime supplies the server-side cap and enforces the corresponding ENG receiver if a route is ever ruled; Mat's CLI policy is not a same-UID security boundary. These enforcement ports are not claimed installed.

Without an admitted revocation monitor, a signed grant check alone cannot end an active attach on revocation. Disclose that latency and still enforce both finite ends; if either end, the exact-client binding or N1 read-only protection cannot be enforced, refuse attachment. A monitor-less disclosure is not a waiver of N1 or of the dual-ended cap. No watchdog availability or instant revocation is asserted. All writable access remains outside this slice.

Normal detach and connection loss restore the initiating terminal and preserve the child outcome. Default Ctrl-b d is documented with the existing-binding caveat. Loss of the client is not proof the agent stopped; no exit input, signal or conversation-claim release is sent. Preflight is time/output bounded; the active phase uses its finite grant lifetime rather than the list timeout.

## Qualification and delivery

The companion matrix adds every A9 case and retains v1's applicable refusal, ownership and terminal-restoration requirements. None has run. Future tests/formatters/builds remain isolated-worker-only, with exact committed-head gates and artifact receiving before separately authorized disposable native acceptance. Unsupported versions refuse; no flag/format downgrade. No production/studio target is used for acceptance.

Request exact-head Council design disposition and Runtime receiving-boundary agreement for this v2. A records carry is a separate change after Council names its head; v1/PR889 stays untouched. The eventual implementation remains a separate source PR after the list slice, with `sow: zeo-rt-SOW-715`, original gates and native evidence. No source, input, PTY or deployment approval is inferred from a records merge.
