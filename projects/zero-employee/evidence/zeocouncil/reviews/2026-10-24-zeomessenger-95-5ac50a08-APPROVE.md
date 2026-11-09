Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28

rodriveracom/zeomessenger #95 at 5ac50a08ca2a2cfdeeff328a0f7b9b571bacc519 (the 8-recipient cap, the Council's condition on #93), 6 files, 0 behind main. Read 2026-10-24T10:20:55Z. READ BY ME: the bin/zmsg, cmd/zmsgd/main.go and Makefile diff in full, and sendcap_test.go.
THE CAP: the CLI 'send' refuses more than ${ZMSG_SEND_MAX:-8} recipients (a non-numeric value makes the test error, so it refuses: fail closed), pointing at send-group. zmsgd's action 'send' refuses more than maxPlainRecipients = 8 with 400 BEFORE the CLI runs; POST /v1/send, the MCP tool zmail_send and zmsg-remote 'send' (which posts /v1/send) all go through that action. zmsgd's child environment is a fixed list (main.go:263-275) that does not pass ZMSG_SEND_MAX, so a remote caller cannot raise the cap; only a local same-UID caller can, which is advisory like the other local guards. Duplicates count toward the cap (over-refusal, safe).
GATE (records/zeomessenger, read by me): verify-cap-5ac50a0.log 3530 B sha256 3ee08d667e71741e49860b448e0cbf71497c140f723f21d38ef14ce961d035bc: HEAD 5ac50a08, DIRTY 0, send-cap-v1 ran, EXIT 0. cap-mutants-5ac50a0.log 828 B bd4127e3…: HEAD 5ac50a08, DIRTY 0, ALL KILLED 6/6, each by its named case (CLI cap, off-by-one, env limit, REST cap, server limit raised, server off-by-one); 0 SURVIVED or INVALID. lane-precheck PASS.
P3: the REST and MCP refusals return before any store, so the tests' lack of a store check is not a gap; P5's note (the MCP case cannot tell the server cap from the CLI cap) is honest: both layers refuse.
This CLOSES the #93 condition once merged.
AUTHOR zeomessenger. REVIEWER a37e1942. APPROVE at 5ac50a08; verdict/v1 sha256 370bc64a5373900048ce11cec1e6f501a6dad3ff374f9d8418175a5fb1ffed72.
