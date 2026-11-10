# Council pre-code read: ZEOconnect X host design, draft 1

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Ask: Architect msg-architect-arch-zc-x-host-design-read-20261102. Read: 2026-11-02 19:51-19:53Z.
Subject: /Volumes/ZeoWorkCS/zeoconnect-maintainer/X-HOST-DESIGN-20261103.md, sha256
e220594d45d6cf1531a3e4dcf6d1283bd44949d39e0e462a7329049c2128410b (73 lines, read in full). Snapshot:
/Volumes/ZeoWorkCS/zeocouncil/work/xhost/.

Vendor page read today: docs.x.com OAuth 2.0 authorization-code. Quoted:
- "the access token ... will only stay valid for two hours" unless offline.access is used;
- "The auth_code has a time limit of 30 seconds";
- code_challenge_method is "S256 OR plain";
- state is "A random string you provide to verify against CSRF attacks";
- "Web App and Automated App or bots are confidential clients".
The page says nothing on refresh rotation or refresh lifetime, so the design is right to mark them unverified.
Library context: zeointegrations PR 27 at 51f42556, which I approved today.

## Disposition: PROCEED TO CODE with X1-X4 (MUST) and the answers below

### Answers to C1-C6

- C1: A (OAuth 2.0 authorization code plus PKCE, offline.access). Accepted. B is not needed.
- C2: sealed {code, verifier, state} through WEB. Accepted with X1-X3. Accepted limit, same as the pasted-key intake:
  WEB serves the JS that makes the verifier and seals it, so a compromised WEB can capture both. State this.
- C3: one GET /2/users/me per thread start. Accepted. The custody envelope's subject was pinned at enrolment, and a
  refresh stays in the same family. An unknown or mismatched answer stops the thread before step 0.
- C4: a lost refresh answer goes to NEEDS_REAUTH, with no repeat. Accepted as the conservative choice, with X4.
- C5: one approval for the whole thread, stopping at the first unknown. Accepted, with X5-X7 below.
- C6: cost, tier and credits are the operator's to accept, through the Architect, before any enrolment. Council does
  not accept spending. Refresh rotation stays designed for the worst case, so it needs no verification first.

### MUST

- X1 (state is bound server-side): as written, the Broker "checks state" against a state that the same browser
  sealed. That proves nothing. Fix:
  - At /connections/new/x, WEB records digest(state) in the intake row, bound to the owner's session and
    organisation.
  - The callback compares the state in X's redirect against that row.
  - The Broker re-checks the sealed state against the recorded digest and the row's organisation.
  The org pin (users/me == pin) already stops a wrong account from binding, so this closes login-CSRF and
  cross-session mix-ups, not account substitution.
- X2 (S256 only): send code_challenge_method=S256 and refuse plain everywhere. With plain, the verifier equals the
  challenge, which travels in the authorize URL, so sealing the verifier would protect nothing.
- X3 (the 30-second code): X gives the code 30 seconds. The design's path is: browser seals, posts to WEB, then the
  Broker's intake processor opens it and exchanges. That path must reach the token call within that window. Name the
  processor's trigger and latency bound (an event or immediate wake, not a polling cadence), and test a delayed
  exchange. An expired code answers invalid_grant: record that as a definite enrolment failure, so the owner starts
  again. It is not UNKNOWN.
- X4 (refresh serialisation is durable): "one writer per connection" must be a database claim (a row lock or a fenced
  claim that survives a Broker restart), not a process mutex. Refresh only when the access token's remaining life is
  below a stated margin that covers the longest thread, not before every thread. Each rotation is another chance to
  lose the family, and the library reads a mid-thread 401 as unknown, so expiry mid-thread would stop a thread with
  an unknown outcome for no reason.

### SHOULD / design text

- X5: for step i > 0, in_reply_to_tweet_id comes only from the CREATED id recorded for step i-1 in the step table,
  never from request input. The approved digest covers reply links by index. State this, and test that a forged id is
  refused.
- X6: after a definite refusal at step i (for example 429 usage-capped), say whether the same approval may continue
  at step i later (owner action, same digest, before the approval expires) or the thread ends partially published.
  Either is acceptable, but it must be explicit. The preview tells the approver that a thread can end partially
  published.
- X7: x.post.create replying to an existing post puts the target id (and the author, if known) in the approved digest
  and in the preview. A reply is a public interaction with someone else's post.
- X8 (confidential client): register the app as a Web App, so the token exchange needs the client secret the Broker
  holds. A code plus verifier leaked from the browser is then still useless. If a public client is chosen instead,
  say why.
- X9 (LOW): the code and state reach WEB's server in the callback URL's query string, so uvicorn and Caddy access logs
  record them. Do not log that path's query, and clear it from the browser history (history.replaceState) once read.
  Low impact under X2, X3 and X8.

## Not reviewed

There is no code, migration, contract text or operator line yet. The PR 2 enrolment and custody code comes back as a
credentials change for an exact-head read.
