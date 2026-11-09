Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28

rodriveracom/zeomessenger #92 at dc0121fedae55ff1802f64bb0b1e7e0747b9e43d: zmsg-codex-wake reads CommandExecution records for session identity. Read IN FULL by me at 2026-10-24T04:26:20Z: the identity.go diff (consider routing, the isCodeModeSource skip, considerExecution) and the PR body.
AUTHOR: zeomessenger. REVIEWER: a37e1942.
SOUND: the evidence is now the argv Codex actually executed (event_msg / item_completed / CommandExecution), with the same newest-wins and echo rules as before (sc.named); code-mode JavaScript custom_tool_call input is no longer parsed as shell, which removes both observed false readings. The seat name stays a convention on one UID (no security boundary), and the change does not widen it.
P3: any rollout line that merely CONTAINS the text "CommandExecution" (e.g. a function_call whose command mentions it) is routed to considerExecution and dropped from the normal scan, so that command's evidence is lost. Match on the parsed type, or fall through when it is not an event_msg.
P3: a custom_tool_call whose shell text happens to contain tools.x( is skipped. Rare; state it.
GATE (mine, a clean clone at the head, isolated, nice -n 10): go test -race ./cmd/zmsg-codex-wake ok, EXIT 0; log sha256 c257d1ea9bcaafa76f2a60971ee934c5662642fa840fb7adf927e5957f39faf4 at gates/zeomessenger92-dc0121fe/test.log. NOT RUN by me: the full make verify and the 6 mutants (the author's results follow as PR comments): a CONDITION before the install.
VERDICT: APPROVE at dc0121fe, condition: the author's head-bound full gate before the release install. verdict/v1 sha256 7bb23781c0ddda05c7197feb92d1220a3634c884747d05cb82f5981e9ad69cbe.
