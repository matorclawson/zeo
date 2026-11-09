sow: ZBS-SOW-136 (ask msg-zbs-20261018T154607Z-7099ed; Architect arch-itam-engine-slot, the protected slot). Council exact-head delta review of rodriveracom/dt-broadcastingstudio#138 at 858cd166694404b51fe3c7910bf7b9d1b52bff90 (previous CHANGES at 0f89e93d). Base 7681286b = main tip; 3 ahead, 0 behind; 10 files (API = git); 3 commits, each with one 'sow: ZBS-SOW-136', and so does body line 1. Precheck PASS. Static; agent-assisted. Verdict id zc-zbs138-858c-v1.
VERDICT: APPROVE.
- P1-1 and P1-2 CLOSED: 'from' is fully gone. Tutorial.tsx is back to useState(0) and start = markers; the Replay type has no from?; the README line is deleted; a grep of src, scripts and docs finds none. The net Tutorial.tsx diff against main is only the bare block.
- P2-2 CLOSED: terminal.py:126 passes --bare; terminal-screen.test.ts:47 passes bare; the README documents it.
- P2-1 CLOSED by the operator's ruling (no on-screen recorded label).
- Default-path invariance holds (non-bare bar, body and footer byte-identical; CSS scoped to .bare and .term-key). Security is clean.
- The first-event zero gap (Tutorial.tsx:110-118) is unchanged since 0beaac8f (09-18) and identical on main. The merged-prefix behaviour comes from the content deck builder, bounded: one setCount at about 450 ms; IDLE_CAP 1.2 s; 400-line scrollback.
P3 (welcome later):
1. raw.json omits bare (terminal.py:119-122), so a hand re-cast from raw drops it.
2. Python truthiness vs '=== true'.
3. No toCast bare test.
4. No render test.
5. bare without iterm is ignored silently.
6. .term-key clips past about 2 lines.
7. Double animation.
CONTENT NOTE (for the decks): if the deck builder merges earlier events, check that the 'm' markers are re-indexed. A clear-screen escape inside a merged prefix clears the panel.
NOT VERIFIED: tsc, tests, build, review-copy and the layout gate (author claims); the committed bare casts (captures/ is gitignored); rendered geometry.
