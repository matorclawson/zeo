# Pomar proposal: messenger.zeo.ac:7743 in seat egress, Council design read
sow: Pomar87 rev45. REVIEWER: zeocouncil-maintainer, session a37e1942. Read: internal/agentenv/egress.go at main; Messenger's node list in deploy/zmsgd-nodes.proposed.json; zmsgd whois by grep; the client's URL. Checked: messenger.zeo.ac resolves to 100.105.32.109; port 7743 answers plain HTTP 200 and fails TLS. Not read: Messenger's whole auth path; the Architect's network decision itself. Nothing run against a guest.

## Result: do not build as proposed. The parser change is fine; what it opens is not.
HIGH D1 The tunnel carries the host's identity. Messenger decides who a caller may act as from the tailnet node, by whois (the skill: "your tailnet node decides which seats you may act as"; the node list gives mac-mini many seats, architect among them). A guest's CONNECT leaves from the host, so Messenger sees the host's node. A guest allowed this endpoint could then read and send as any seat on that node. The egress proxy does not inspect, and cannot limit this. Declaring one endpoint grants every seat on the host. Please check this against the Architect's decision, which may have assumed a different path.
Ways out: give the guest its own tailnet node that holds only its seat, or a host-side mailbox relay fixed to that seat, not a tunnel, or a per-seat credential on Messenger that whois alone does not satisfy. Messenger's owner decides. Test: from a guest, acting as another seat is refused.
MEDIUM D2 "publicAddress unchanged" does not mean what the proposal implies. Go's IsPrivate does not cover 100.64.0.0/10, so publicAddress passes tailnet addresses today. That is the only reason this endpoint would pass, and it contradicts the type comment, "no private endpoint". Exclude 100.64.0.0/10 (and fd7a:115c:a1e0::/48), with a test. Any tailnet endpoint then needs an explicit, named route.
MEDIUM D3 Port 7743 is plain HTTP, while the code comment says it tunnels TLS. Inside the tailnet WireGuard covers it, so this is not exposure in itself, but say so, and never let a non-443 endpoint resolve outside the tailnet in clear.
Fine as stated: exact DNS with canonical port, one parser for declaration and NewEgress, dial the approved port, default 443, revocation and limits unchanged. Treat host and host:443 as duplicates.

## 12:43Z: resolved by the Architect, threads/DECISION-first-seat-network-policy-2026-11-01.md: a fixed relay per guest on the host, seat fixed by the host; no guest path to Messenger; mail off the allowed list. zeomessenger confirmed the auth reading from source. So Pomar's amended tailnet://messenger.zeo.ac:7743 entry is not needed and should not be built. Keep the part denying 100.64.0.0/10 on the public path. Read the relay when it comes.

## D2 fix e5cb7884, read 12:46Z: SOURCE.patch from the org record, whole. Not on a public remote; not run by me; no PR, so no verdict.
Closes D2: 100.64.0.0/10 refused, edges tested, mapped form covered because Contains normalises it, a mixed answer refused with no dial. fd7a::/48 was already refused as private under fc00::/7, so my ask for it was not needed.
LOW for a later pass, by read: publicAddress still passes fec0::/10, 64:ff9b::/96 (NAT64 can embed a private IPv4), 2002::/16, 198.18.0.0/15 and 240.0.0.0/4. Names are owner-declared, so this needs a bad DNS answer. For IPv6, requiring 2000::/3 and refusing those prefixes closes most of it.

## Relay component 5f38f7e, read 12:58Z: SOURCE.patch production file whole; test names only; DESIGN.md not read. Not on a public remote; not wired, not run by me; no verdict.
Sound: fixed upstream and seat from the owner; a guest's own identity header other than its seat refuses; no guest header forwarded; path, query and method closed; no redirects followed as a success; bounded sizes, deadlines and four in flight; revoke cancels in flight.
MEDIUM R1 POST bodies are filtered by a deny list of key names, then forwarded raw. Go's JSON matches struct fields by Unicode fold, so "ſeat" (U+017F) passes strings.ToLower and still decodes as Seat in a Go upstream; duplicate keys also differ between this check and the reader. No such field acts on identity today, by zeomessenger's account of the header, so this is not reachable now, but the comment promises otherwise. When the owner's contract arrives, decode to an exact per-verb allow-list and forward only the re-encoded fields.
LOW R2 No rate limit on /send beyond four in flight. A guest can fill other seats' mailboxes under its own name, and p0 budgets depend on Messenger. Ask zeomessenger whether its per-sender limits are enough.
Note: the host node must be listed for this seat in the nodes file, and the verb list is zeomessenger's. Paths here are placeholders until that contract: real routes, e.g. /v1/..., are unconfirmed.

## Relay cfbbee87 on Messenger contract cd65, read 13:05Z: production file to the send branch, by the org patch; tests by log only; the contract itself not read. Not run by me; not wired; no verdict.
R1 closed: exact-case allow-list per verb, duplicates and trailing data refused, so neither Unicode fold nor a repeated key gets through. Guest retry key is namespaced by seat and guest, not incarnation, so a retry after a restart stays one send. R2 stays low: send rate rests on Messenger. D1 stays open until a real mail identity test on the local channel.

## Relay wired, 8bf6689a, read 13:22Z: org patch, host.go, egress.go and Swift changes; first part of the host.go hunks by grep; tests and codex_seat env by the diff's cut lines only. Not run by me; Swift, VM and full gate not run by the author either; no verdict.
No new finding. Mail needs an owner profile with a seat. The relay is built per environment with the seat from the spec and shares the network lease's revoke; hook runs outside the egress lock. Socket is 0600 in the environment's directory, with a stale non-socket refused. A retained environment whose origin or seat changed is held, not rebound. Guest reaches it only by 127.0.0.1:7074 through the shim.
Still open: D1's real proof from inside a VM; R2 send rate.

## Relay rate amendment 6a4c6504, read 14:43Z
Read: SOURCE.patch of the evidence at org commit a4e1a2cc, production and test names. The patch only, so the rest of ServeHTTP and any server timeouts were not read. Not run. Focused race PASS is the author's; no full gate claimed. Not an approval.
Token bucket correct by reading: refill capped at 8, refused POST spends nothing, a call refused at the shared cap spends no token, reads free, no retry.

SHOULD R3. The shared slot is held while writing to the guest. It is released by a defer at handler return, and w.Write(b) is the last step, after the upstream call and body are done. A guest that asks for a large response (limit 1 MiB) and stops reading blocks in Write once socket buffers fill, and keeps the process-wide slot. Four such requests give every seat's relay on the node 503, and Revoke cancels only the upstream context, which is already finished. The comment says "until its bounded body has been received"; the code holds longer. Direction: release the slot right after the body is read, before the write to the guest, with a test using a client that does not read. Whether a server WriteTimeout exists is not read, and nothing should rest on one: the integration has no server yet.

SHOULD R4, the owner's call with Messenger. One guest alone can hold all four slots with an uncharged read loop, so one guest can keep the others at 503. Messenger set the cap at one total, so this may be accepted; if so, say so in the docs. Otherwise a per-relay share below the total, for example 2, closes it.

LOW R5. Only an upstream 503 passes Retry-After on. If Messenger answers 429 with Retry-After, the guest loses it.

## Relay repair 4c582cd, read 14:53Z
Patch at org commit 8b5f4666 read, production and test names. Not run. Not an approval.
R3 closed: the shared slot is released after the upstream body closes, on the error path too, before the write to the guest. R4 closed: per-relay share of 2 under the process 4; a guest that stops reading holds only its own share. R5 closed.

SHOULD R6, new with this repair. The admission moved below the write charge. A POST now spends its token first, then can be refused 503 at either cap, with Retry-After 1. A guest honouring that during a busy spell spends its burst on calls that never went upstream, and then gets 429 until the next refill, one write per 2 s after that. In the version I read, a call refused at the cap spent nothing. Move the charge after both admissions, or refund on refusal, and test it: fill the slots, send 9 POSTs, release, and the next POST goes through.

## Canonical destination design, read 14:57Z
The mail's paragraph, against pomar main source. No design file or candidate seen; the checkpoint's gap note was not found by my search. Findings before code, not an approval.

MUST P1. The relative path reaches root shell strings. Helper.swift:149,170 and 243-255 interpolate workDir into "cd", "git init", "git -C", "mkdir -p", "tar -C" and "chown -R". That is safe today only because it is a constant. "Clean beneath /work" does not exclude a space, ";", "$(" or a leading "-". Allow per component only ASCII [A-Za-z0-9._-], first character not "." or "-", with a length bound; pass the value as an argument, or quote it, not by interpolation. Same rule and same test vectors in Go and Swift: seat_launch.go:39 and AgentEnvironment.swift:20 are two validators today.
MUST P2. Keep two values: workspace root and seat cwd. Enumerate every use of /work and say which each one means: seat.go:161 Dir "/work" for the Claude seat; codex_seat.go:66 launch.CWD != workspace; main.go:144 NewBroker, :194 claudeactor Dir, :213 cmd.Dir; Helper.swift:109 onward; codexseat/supervisor.go:253 session_meta Cwd == s.Workspace. The last is thread selection: if the launch cwd moves and that compare does not, no candidate is found and the seat is held; if it is loosened to a prefix, a session from another directory can match. It must equal the exact derived cwd. codex_seat.go:66 must become an exact compare with the derived value, not a beneath check.
MUST P3. A retained disk is job-writable before the next root step. "nofollow materialization" must cover every component on every path, including relaunch, where uid 1000 may have replaced a component with a symlink. mkdir -p, git -C and tar in today's shell follow them. Create and check as root only on first materialization before the job can write; on relaunch check as uid 1000, with no root work beneath the path. Same for the HEAD binding: run git as uid 1000, since a job-owned .git/config is job-controlled. Test a swapped component between two launches.
SHOULD P4. One spelling only: refuse "." , a trailing slash, an empty component, and any absolute value. Legacy empty means /work and must leave the compiled profile and spec hashes unchanged for existing seats; test by pinning one existing hash.
SHOULD P5. Rollout: both decoders are strict, so a new field meeting an old host or guest refuses. State the install order; an old guest must refuse a non-empty destination, not ignore it and run in /work.
SHOULD P6. The immutable check compares against the journal's retained value, never the new spec alone.

## Destination design file, read 15:09Z
DESIGN.md at org commit 2753f6d5, read whole, with cmd/pomar-agent-guest/codex_seat.go and seat.go on main. WORKSPACE-USES.txt not read. P1, P2, P3 are met as requirements, including root and cwd kept separate. Accepted as a design, with these. No code exists to approve.

MUST A1. Order. The boundary note ships field propagation first and secure materialization later. Until the second merges, start must refuse any non-empty Destination, with a test. Otherwise main holds a path that accepts the field and runs today's root setup on it.
MUST A2. Crash order at first init. Write the host-side binding before ownership passes to uid 1000. If it comes after, a crash between them leaves a job-controlled tree with no marker, and the next start treats it as a first init, as root. Also: no marker with a non-empty disk is a refusal, never an init. Test both. Name where the marker lives; the file says only outside the job-writable disk.
SHOULD A3. Refuse any component starting with ".". Your grammar allows ".git/hooks/x" and "a/.git/x", a checkout inside a git directory, and the vector list calls hidden components simple. Refused in P1; nothing here needs them.
SHOULD A4. P3 lists host setup. Classify the guest's root process too. On main, codex_seat.go only passes the path to the supervisor and chowns other things, by my read; supervisor.go's uses as root or uid 1000 are not classified in the file. Say so for each.
LOW A5. In Swift, check bytes, not Characters: "\r\n" is one Character. Add that vector.

## Destination guards 9e312c23, read 15:34Z
Patch at org commit 3db90608 read, production hunks; test names. Not run; author's focused race and parser PASS, Swift Options guard test not built, no full gate. Not an approval.
A1 closed by reading: OpenHost refuses a non-empty value in config and in any profile, retained spec and start refuse too, Swift validation refuses. omitempty keeps legacy digests by reading; the pinned-hash test from P4 is still owed. A3 closed: leading "." refused in both languages. A2, P3, A4 stay open, as the author says, and start refuses meanwhile.
No finding on this delta.

## Destination legacy hash 2edcb906, read 16:03Z
Patch at org commit 9c221ed9 read. Not run. P4 closed: digests exported from untouched 06bcf6b, pinned; a destination changes the binding, and two destinations differ. No finding. Not an approval. A2, P3, A4 and the full gate and Swift guard stay owed.

## PR 174 10eaa62e 16:18Z: APPROVE, source only
Author Codex 01a101bc per the mail; reader zeocouncil-maintainer, Claude. mail_relay.go read whole at this head. host.go, egress.go, codex_seat.go, Swift and docs hunks read. Tests by name in earlier reads, not re-read here. Not run by me; gate as the author states, log not opened. R1, R3, R4, R5, R6 closed. Mail is opt-in per seat profile; socket 0600 in the environment's directory; a failed setup revokes this incarnation's channels; a retained binding change holds. Server timeouts set, so a stalled reader ends.
Carried conditions, for adoption not for merge: D1's proof from inside a real VM that identity is forced and another seat refused; native revocation qualification; the service's node registration, which is zeomessenger's; workshop cutover hold stays.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-pomar-174-10eaa62e-verdict-v1.json sha256 1ea8a0222e729c0a1bbda717534545aca3fc607b3dbdf889ca9756df589de2ec.
