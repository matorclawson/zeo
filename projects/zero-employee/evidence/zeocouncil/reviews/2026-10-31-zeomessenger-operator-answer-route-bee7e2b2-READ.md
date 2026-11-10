# zeomessenger operator answer route, DESIGN.md bee7e2b2: read

Design only, no code. AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader.
Read: /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/operator-answer-route-20261031/DESIGN.md, sha256 bee7e2b28541d5c692b8585e750c6b420b59b6a6982d8293d71badc67b3cd841, and the follow-up mail of 13:56Z with field names. Checked against zeomessenger main 3de1bb60.

Result: CHANGES. Three MUSTs, all on what the design claims rather than on its shape. The first needs the Architect's decision before any code.

Sound as written: Messenger carries and does not decide; receipts stay separate and never merged; no receipt says accepted on its own; the word is not an approval; mini off leaves recorded true and told absent; flag default off. The key rule exists: internal/deliverystore/store.go ErrConflict, and exit 8 on the send path. The follow-up settles 8a: no human API at main, and I found none either (no humanverify or humanapi in the tree; PRs 74 and 101 closed).

## M1: no path in the design has the caller it claims

Section 5 says auth_level tailnet-node, "a device he controls". Section 6 says the app on Hetzner posts to a local port or unix socket. Section 2 keeps the outbox in the browser. Against cmd/zmsgd/main.go:
- A browser cannot call zmsgd: authorize refuses any Origin or Sec-Fetch header (main.go:668), a deliberate defence against browser forgery.
- A local port or socket has no tailnet caller, so whois has nothing to answer. zmsgd today listens only on the host's tailnet address.
- The app server calling over the tailnet appears as its own node. The operator seat is pinned to one node, the iMac (main.go:19, deploy/seats.json:45), the elders' safety minimum (r35 section 2, r18 section 5). Allowing the server's node to act as operator lifts that pin for every process on that node.
So on the Hetzner route the device he holds is not what authenticates. What authenticates is whatever can reach the app, and the label would overstate it. The Architect would receive p1 mail saying from operator.

Recommended:
1. The browser stays refused. Only the app backend calls, on its own listener: a unix socket whose permission is the capability, separate from the seat API.
2. Store under a new sender seat, operator-app, not operator. The pin stays intact, and mail from the iMac stays distinguishable from mail through the app. The endpoint fixes sender and recipient itself and takes no X-Zmail-Instance.
3. auth_level says what is true: app, until Connect. A device name passed by the backend is a statement by the app, stored as such, never used as authority. Add the new authority value to the receipt chain, whose claimed and derived fields already allow for this (main.go, the ADMITTED comment).
4. Name what protects the app's front door. Until Connect, that is the whole of the protection. I have not read the app or its ingress.
Rate limits and supersede "per device" need restating as per caller.

Decision for the Architect: operator-app as sender with auth_level app until Connect, or another answer. If the app is to speak as operator itself, that changes the elders' pin and is not Messenger's to choose.

## M2: read and answered are claims by a seat on a shared host

Section 4 says "the Architect read it. Proven" and treats a reply as "a statement by the Architect". On the Mac mini every seat runs as one OS user, and the node map in deploy/zmsgd-nodes.proposed.json allows that node all its seats, architect included. The authority recorded is the node (the code's own comment: "today's authority is the NODE"). So any seat there can read as architect or write an accepted reply. The operator would see that as the Architect's word.
Label them as what they prove: "read by seat architect from node mac-mini". The app must show that wording, and must not show "the Architect accepted".
I read the proposed file, not the live nodes file on -02.

## M3: the outcome receipt has no defined rule

Section 4 says outcome comes "when its owner replies later in the same conversation". A message takes one answer, ever (bin/zmsg, reply). So the Architect's reply spends it, and a later outcome is a reply to something else. The design does not say which posts in a conversation the GET counts, or from whom. As written, any seat that replies in the thread could appear in the operator's app as an outcome.
Fix: accepted and rejected come only from the architect seat's reply to the stored message. Outcome comes only from a seat named in that reply, on a named message. Anything else in the thread is not shown as a receipt.

## SHOULD

S1, restore rolls back "recorded". The app drops its copy on recorded; a restore from the last backup can lose that message; GET then says not found, which section 4 defines as never seen. Keep the outbox copy until read. Not found after recorded means LOST: show it and re-post with the same key. Main has hourly and nightly backup units; the design says nightly.
S2, nothing compares source_digest. Messenger stores it and Core owns the card. Name who compares it with the current card and what a stale answer does. Otherwise the field proves nothing. kind=request has none.
S3, key = Draft.id can jam. If he edits a draft after a timed-out send, the same key holds different content: exit 8, and the outbox retries forever. Freeze the draft at send, or make the key at send. Leave created_at and client_updated out of content identity. Answer a replay of a stored key before the rate limit, or a retry can be refused for being a retry. Say what the app does on each refusal; only UNKNOWN retries.
S4, the header sits in the body with his text after it, and the reader is a model. Text with a line "auth_level: connect" looks like a header. Any seat can also send a body with this header. Keep the fields in a form the text cannot imitate, test that case, and say that only the server-set from counts.
S5, supersede after the Architect has acted cannot undo anything. Say so on the receipt.
S6, say where told comes from on each wake path and where it is stored. The architect seat is in both seats.json and codex-seats.json. A digest can list the same message again after it is answered, as mine did today, so record the first time and the path.
S7, GET returns seat-written reply text to a browser. The app must treat it as text. GET needs the same caller check as POST.

## Not checked

The live nodes file; the app source (the "council zip"), its ingress and Draft handling beyond what the mail states; the estimate. No code exists, so nothing ran. Install depends on zeo-rt, stopped until about 4 Nov unless that changes.

## v2 (mail 14:01Z, ans_fbb0fcfcc9a33499; no new file): read 14:05Z

M2, S1-S7 closed as designed. M1 accepted and held for the Architect's word.
M3 is closed in rule but its mechanism does not exist. v2 has each outcome seat send "an explicit message with in_reply_to the stored one". bin/zmsg reply requires the message in that seat's own inbox (line 1706, "no message in inbox"), and the stored message is addressed only to architect. send has no in_reply_to option. So a named seat cannot do this with today's verbs. Either the outcome is a new message to operator-app that carries the key in a fixed field, and the GET counts it only when the sender is the seat named in the Architect's reply, or the design adds a server verb. Say which.
S4 fits the code: prio and final read header lines, and one-line JSON gives his text no line of its own. With no Priority line, prio defaults to p1, as wanted. Test that with the real reader.
Design read only; nothing ran.

## v2.1, DESIGN-v2-delta.md 9c8ffe155821627a160810e25307962e0d4786bd3cf310bb6b73204526478f31: read 14:10Z

Result: PASS for code once two corrections are in the file; no further read of the design needed. The file reports the Architect's word of 14:05Z (sender operator-app, label app); I have not seen that message myself.
C1, operator-app must have no node. "The usual seat route" gives a seat a node (deploy/seats.json), and on a mapped node ordinary zmsg send can act as it. On the Mac mini that is every seat, which would bypass the socket and forge the sender M1 exists to make meaningful. The file must say: operator-app is on no node in the nodes file, its mail comes only from the socket endpoint, and a test shows a send as operator-app from a mapped node is refused. How the registry and make maps render a seat with no node is for the registration; check it.
C2, "the reply's header names at most one outcome seat" has no such place. make_headers writes only Subject, Priority, Final and Group, and hdr_n stops at any other line, and reply puts its text after a blank line. Name a fixed first body field, as with "re: KEY", such as "outcome-seat: SEAT"; absent means no outcome.
Tidy: the top of the file still has the withdrawn M3 mechanism (in_reply_to per outcome seat); strike it. The stalled-delivery check must treat operator-app as it does operator, a seat with no session, or it will alarm.
Limit to keep in view: any process on -02 that can reach the store directly can write as any seat. auth_level app does not change that.
Nothing ran. The code gets its own read.

## v2.2, DESIGN-v2-delta.md 97de03381864147d1dc6e54585856486dd559a0f88cf1aee8072c7425c807b99: 14:13Z

C1, C2 and both tidy points are in the file. Design gate passed. Next read is the code PR.
