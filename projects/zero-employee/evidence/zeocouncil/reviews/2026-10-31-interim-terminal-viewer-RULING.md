# Interim tailnet terminal viewer: no, wait for the grant
Architect's question 17:01Z, msg-architect-architect_interim_viewer_q_1702. Judged from the proposal and the contract draft a6cf49da; no code exists to read. Earliest grant date 10 Nov as the Architect states it.

Verdict: no.

Why it is not worth building: it shows only seats in Pomar boxes, and the tmux adoption direction lists the importer and Runtime cutover as still missing. So for nine days it would show almost nothing the operator wants. It also spends Pomar and zeoapp time, plus a Council read and a gate slot for a new listener under the cover order, in the weekend before class.

Why it does not deliver the ask: the operator asked for the terminal in the app. Per-connection tailnet identity sees the connecting node. If the view goes through zeoapp's backend, the lookup sees the backend's node and proves nothing about the person. If the browser connects directly, it is a separate private page, not the app.

Why it is unsound beyond the hazards already listed:
- Node identity proves the device, not the page. A browser does not apply same-origin to WebSocket, so a page open on the operator's device can try the private address and the lookup would say "operator". It would need an Origin allowlist and a token, which is a small sign-in system of its own.
- Whatever else runs on those named devices has the same identity. That is the same hazard as the mini, moved.
- It carries every seat's terminal text, with secrets, on a route ZEOconnect never sees: no revocation, no membership check, no audit there. And interim listeners tend to stay.

Instead: ship zeoapp's 1 Nov target without the terminal tab, and tell the operator the date. What would change this: the operator saying sight of a named seat is needed before 10 Nov. Then read that exact need; a pomar read-only attach in a terminal on the Mini may meet it with no new listener. I have not checked that attach works for that purpose.
