# Session attach: design-only slice v1

sow: zeo-rt-SOW-715

Created: 2026-10-18. Owner: zeo-rt-seats. Status: DRAFT FOR OWNER/COUNCIL REVIEW; no implementation, executable capability, native acceptance or deployment claimed.

## Authority and outcome

Architect ans_2ce8a824a06bbd7f and Runtime msg-zeo-rt-rt734-seats-after-build0-session-attach-design-20261018 authorize this independent design while the existing f76 formatter waits immediately after BUILD0. They do not authorize source changes, a profile swap or attach execution. The list intake f76 and authoring86 remain frozen. This record does not reopen the already agreed list PR scope or claim its qualification.

The later attach slice lets an authorized operator select one existing, registered seat session on Mat or ENG-UK and interact with its existing terminal. Detach returns to the initiating terminal without stopping or restarting the agent. It never creates a session, resumes a conversation, transfers seat ownership or changes a SOW/mailbox assignment. Studio targets zbs-studio* and zbs-recwatch always refuse, including aliases resolved to those targets.

This supersedes conflicting attach-specific authority proposals in the old SOW-1 v5 draft: the central register replaces a new hand-maintained host registry; ZEOconnect supplies app identity, not a new OS user or local key. Historical reviews remain useful constraints, not evidence that proposed ports were installed.

## CLI and selection

Proposed grammar: `zeo session attach <name> [--host matormini|eng-uk] [--socket <admitted-socket-id>]`. The name is an exact registered seat or exact observed session name associated authoritatively with that seat. A caller-provided spelling never establishes ownership. No substring, glob, prefix or most-recent match. Duplicate names across hosts/sockets require disambiguation; print bounded candidate identifiers and exit without a PTY or attach. A typed socket ID maps through admitted metadata, never to an arbitrary caller path.

Selection runs fresh metadata discovery; saved list output, a JSON file and a shell environment seat name are not authorization. If another host is unavailable, an explicit host/socket selection may continue only when the authoritative binding and all required checks for that exact target are available. A bare ambiguous selection with incomplete candidate coverage refuses. Unregistered observations can remain visible in list but cannot become attach targets by name alone.

The selected identity includes canonical registered seat/repo, host identity, transport principal, socket identity, server epoch evidence and exact tmux session ID plus creation evidence. Human name is display data. Cwd and agent/activity labels are display-only and do not authorize attachment. All observations are bounded metadata; no process argv, pane capture, transcript or credentials are collected.

`attach --help` and `help attach` describe effects, normal detach and disambiguation without connecting. `attach --json` refuses usage before any interactive effect: terminal bytes are not JSON and will not be wrapped in a misleading success document. Version/doctor/status remain the list kit's separate report commands. Legacy snapshot routes are preserved. Proposed exits retain usage 2 and required-authority-unavailable 6; owner/Council must settle stale-target/denied/backend classifications against the current CLI contract before source. No false success after a failed preflight.

## Registration, identity and grants

Use the single Runtime/Ledger register and its owner-defined, pinned signed snapshot contract when admitted. Registry reserve/current-read/adopt/signature APIs are still unbuilt/unfrozen in the latest owner replies; this design invents no schema, signature or freshness policy. Interim configs d276/844 are enrollment evidence for this seat/repo, not an authentication service or proof of an attach capability. The consumer cannot add missing entries, invent a signed snapshot, write SQLite directly or silently adopt an unmanaged session.

A registered ZEOconnect app with an owner-approved scoped attach grant authenticates the request. Its effective human/operator subject must be explicitly defined by the gateway owner; neither UID 501 nor ZMAIL_INSTANCE, a tmux option, a seat name or a caller assertion substitutes for it. Bind the grant to the seat, repository, host, admitted socket, target session evidence and interactive attach capability. Grant validation/revocation behavior is an owner port, not a newly claimed token format. Missing or unproved access refuses effects. Audit authorization and target/result facts only, never terminal traffic or token values.

Existing transport accounts and file ownership constrain which socket can be reached; they are defence in depth, not app identity. For Mat, preserve the operator's existing riverar entry context and only the already reviewed sudo-to-rodbot route where required; do not introduce a generic sudo command, new user, new key or broadened sudoers rule. A direct rodbot caller still needs the gateway grant. Runtime must pin the actual installed entry path and accepted caller/target identities before native execution. The operator-page path is not inferred from this draft.

No operator request for a key, licence or token remains. ZEOconnect/ops owns inventory and one-time import from existing custody. App access uses Broker operations or an admitted short-lived capability. Do not read a credential file or export an SSH key in this CLI. If a provider/interactive transport grant is missing, coordinate with ZEOconnect/Runtime; no new key request or local identity fallback.

## Observation versus attachment effects

Preflight checks registration/grant, exact host and socket ownership/type, no symlink substitution, target identity, terminal availability and revocation. Local Mat observation uses the explicitly admitted socket path; ENG observation uses the separately bounded metadata route. No default socket fallback, filesystem creation, implicit server startup or repair. A missing, foreign, inaccessible, replaced or unproved target refuses before attach.

Attachment is an interactive effect, not read-only observation. It can display sensitive existing terminal contents to the authorized operator; typing, tmux command mode and resizing can affect the session or execute commands as the tmux account. The tool does not record, mirror, parse or send that traffic to evidence, mail, a model or the Broker. Authorization of metadata listing does not authorize this access. A fixed SSH command that starts a full tmux client does not contain the operator to read-only operations.

The future local adapter uses the admitted absolute tmux executable and fixed socket, with server-start disabled, environment updating disabled and an exact internally resolved target. No caller command, working-directory override, shell fragment, command separator, session creation, send-keys, kill command or detach-other-clients flag. Existing clients keep ownership of their connections. Remote uses one separately admitted interactive dispatcher over a PTY to the fixed host/principal; observed names/paths never become shell text. Its typed request validation and grant verification belong at the receiving boundary, not just the caller.

Remote SSH policy retains strict host-key pinning, fixed endpoint and executable, no user SSH config, no agent/X11/port forwarding, no proxy/local-command injection, no control socket and no known-host updates. The existing read-only SSH route and public host-key pin are not a grant to start a PTY or full interactive shell. Only the reviewed receiving capability may expose that privilege. Preflight has bounded time/output; the authorized interactive phase lasts until detach/disconnect and is not subject to the short list timeout.

## Exact target races and ownership limits

Revalidate grant/revocation, socket/server identity and exact session evidence immediately before dispatch. Any observed change refuses; never rerun name lookup to find a replacement. Socket path, session name or PID alone is insufficient after restart/reuse. Read-only preflight does not serialize a later tmux process opening a new connection. Therefore a two-command shell wrapper cannot honestly guarantee that a replacement between final check and attach is impossible.

Before implementation claims exact-incarnation safety, Runtime must return an admitted receiver design that binds validation to attachment on the selected server incarnation, or Council must explicitly accept and document the remaining same-account race for the interim route. Merely performing another stat, adding a timeout or testing one replacement schedule does not close the gap. No owner generation service, atomic tmux operation or existing dispatcher implementation is asserted here. This is a specific open design decision, not permission to fall back to a name-only attach.

Attaching an additional human terminal does not launch a second provider process and does not acquire/release a conversation launch claim. It cannot change started_by, incarnation, active SOW or mailbox generation. Same-UID seats can reach each other's resources outside the CLI; this design does not claim a per-seat OS security boundary. Revocation denies new attaches; disconnecting an already granted interactive client needs the separately authorized owner procedure and must never kill the target agent.

## Terminal lifecycle

Require a real interactive terminal for stdin/stdout. Capture and restore terminal state on normal detach, failed launch and transport failure; keep diagnostic output separate from terminal traffic. Preserve the original child outcome. Ctrl-b d is the charter's default detach sequence; existing user bindings can differ. Detach/disconnect closes only this client and transport, without an agent exit command or claim release.

First slice refuses invocation inside tmux when safely selecting the initiating client is unproved; give a clear instruction to invoke from an outer terminal. It never silently clears TMUX to create a nested client, switches an unrelated client, or detaches someone else. A later reviewed same-server switch capability is a separate extension. Transport failure reports loss of attachment, not target OFFLINE. Failed terminal restoration is surfaced as a local terminal problem, not a reason to signal the agent.

## Qualification and delivery

The companion qualification matrix specifies future behavioural checks and evidence; none has run. Pure policy/argv tests and PTY fixture tests belong on the admitted isolated worker, followed by fresh focused race, verify-publish against the approved base, full verify and clean-VCS artifact proof for the eventual attach head. Only a received, hash/size/build-info-bound artifact may perform a separately authorized disposable Mat/ENG native acceptance. No production seat or studio terminal is used for qualification; no candidate commands run on Mat during this design slice.

Return this exact committed design to Runtime for the receiver/identity boundary and through Ledger to Council for design review. The later attach implementation is a separate PR after the list slice, first body line `sow: zeo-rt-SOW-715`, with exact head, gates, native evidence and unresolved admissions stated honestly. Keep the first list PR limited to its already approved scope; no attach code, privilege grant or registry writer sneaks into it. This record can be carried as a design-only records change under the existing records review workflow; no extra source PR is opened now.

Primary reference for tmux CLI semantics: [upstream manual](https://github.com/tmux/tmux/blob/master/tmux.1), consulted 2026-10-18. The manual supports attach environment behaviour, server-start risk and terminal/client semantics; it does not prove the proposed authorization or race guarantees. Installed executable/version compatibility remains a receiving check.
