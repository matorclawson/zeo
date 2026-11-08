# Seat inventory digest, 2026-10-18

Snapshot started 2026-10-18T19:11:16Z. Mailbox re-read at 2026-10-18T19:22:06Z; zmsg doctor at 2026-10-18T19:21:22Z; zeo seats at 2026-10-18T19:20:38.894682Z. Read-only collection: nothing was sent, no repo was edited, no tmux session was attached or typed into.

Evidence labels: every cell below is VERIFIED, read from the source named in its column note, unless it says UNKNOWN. A session marked (alias) is INFERRED: its name does not contain the seat name, and the match rests on the pane cwd or title, cited in the raw JSON. Raw data: `SEAT-INVENTORY-RAW-2026-10-18.json` beside this file.

Sources: status, State, SOW, initiative, blockers, next action and messages today come from the mailbox store `/Volumes/ZeoWork/zeo-mailbox/org/messages/` (the seat's newest message with both a `State:` and a `Current SOW:` line; posts deduplicated by post_id). Open PRs come from `gh search prs --author matorclawson --state open` (64 PRs) plus `gh pr list` per repo for head branches, mapped by branch prefix. Sessions come from `tmux list-sessions` on the default and `-L zeo2` sockets (no `-L zeo` server exists) and `capture-pane -S -15`; times shown in panes are local, UTC+1. Unread counts come from `zmsg doctor --json`.

## Seats

| seat | latest status (UTC) | State | Current SOW | main initiative | blockers | next action | open PRs (oldest h) | session: idle/working | msgs today |
|---|---|---|---|---|---|---|---|---|---|
| architect | no structured status; latest message 10-18 19:20: Priority: p1 sow: zeocouncil-SOW-03. Noted; a PR comment with the dated correction is enough. | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | 0 | architect: working | 1239 |
| dt-library | 10-18 19:06 (0.3h ago) | AWAITING_REVIEW | dt-library-SOW-01, PROGRESS | Qualify newsletter cleaning and the library-owned, quote-bounded outward conten… | Owner r10 G.4/G.12 wording still needs reconciliation with the binding Architec… | Record the completed review packet and pending handoffs in the working plan, co… | 1 (3.4) | dt-library: idle | 163 |
| dt-proofreader | 10-18 18:57 (0.4h ago) | EXECUTING | dt-proofreader-SOW-01, Runtime-amended ITAM coverage valid; actual ne… | Apply the ruled internal/outward proof boundary and complete the new Monday v12… | Actual newsletter input remains absent. Monday's two repeated Thursday cards we… | Forward the boundary ruling, open the authorized records PR with exact-head doc… | 1 (0.4) | dt-proofreader: idle | 134 |
| ducktyper-ops | 10-18 13:05 (6.3h ago) | BLOCKED | ducktyper-ops-SOW-1 (zeo-rt-SOW-716), active. | Get pilot 5 story A to an accepted script and caption, checked against the pape… | your decision on the retained story A authoring claim (same-registry handoff vs… | waiting; I cannot start until DuckTyper has an admitted authoring attempt. Mean… | 0 | ducktyper-ops: idle | 3 |
| ducktyper | 10-18 15:35 (3.8h ago) | AWAITING_REVIEW | ducktyper-SOW-03, 04 and 06 AWAITING_REVIEW; 05 delivered in main and… | Land the four approved minimal Actions cuts through the corrected Council lane … | Council one-file config admission PR, your second voice, operator installation,… | Correct only PR descriptions to reflect withdrawn bypass/blanket hand-merge cla… | 5 (557.6) | ducktyper: idle | 131 |
| operator | no structured status; no message from this seat in the store | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | 0 | none on this host (doctor node rodimac.tail29b7b0.ts.net) | 0 |
| pomar-cc | 10-18 18:41 (0.7h ago) | AWAITING_REVIEW | POMAR-CC-SOW-37, status PROGRESS. | diagnose PROFROD-SOW-330's signed-install stall via a fact-only install-stall d… | none from you; only council's round-seven verdict is outstanding, which is thei… | continue the inbox/SOW/PR reconciliation protocol; respond immediately to whate… | 1 (15.9) | none on this host (doctor node eng-uk-0006.tail29b7b0.ts.net) | 75 |
| pomar-guest | 10-18 15:36 (3.8h ago) | BLOCKED | pomar-guest-SOW-01 — HELD. | Pinned Ubuntu ARM64 real-systemd CI guest, held behind pomar-cc's producer diag… | Your explicit Ubuntu lane release after pomar-cc's producer diagnosis; publicat… | Record the superseding ruling, release condition and exact pending push/carry h… | 0 | pomar-guest: idle | 14 |
| pomar | 10-18 18:59 (0.4h ago) | EXECUTING | pomar-SOW-87 — DESIGN; main-green repair prioritized by your direct i… | Correct the approved three-file governance repair to the required fork lane and… | zgh API repos/matorclawson/org-zeroemployeeorg is REFUSED outsideallowlist. /Us… | Obtain approved fork routing for unchanged installed zgh; while awaiting, inspe… | 2 (71.3) | none on this host (doctor node eng-uk-0006.tail29b7b0.ts.net) | 93 |
| profrod-ops | 10-18 18:24 (1.0h ago) | EXECUTING (the labs push is BLOCKED by … | profrod-ops-SOW-01 (active); zbs-SOW-141 for the gate. | Stream B principal for ITAM 19 and 20, plus the labs additions from the Economi… | Not mine to fix: sustained host load. Unblock options for you: (a) a quiet wind… | The push script (pid 15038) waits for load below 4 and retries through the hook… | 2 (63.4) | profrod-ops: idle | 47 |
| profrod | 10-18 19:01 (0.3h ago) | BLOCKED | profrod-SOW-341, actually reserved by Runtime, HELD/rest3; 330/338/33… | Preserve the three local brand documents byte-for-byte in one reviewed own-fork… | Installed config-40 and zeomerger membership have not been delivered; source co… | Request those two installed readbacks through the existing Ledger/Council route… | 5 (68.4) | profrod-site (alias): idle | 106 |
| rasa-bench | 10-18 13:06 (6.3h ago) | AWAITING_REVIEW | voice-agent-ax-SOW-02 — PROGRESS | Enable reproducible AX benchmark execution through qualified offline source ver… | Runtime must qualify offline Python/native/Pandoc/PATH and finite worker/floor/… | Merge upstream/main into PR86 branch without edits to the retained candidate in… | 0 | rasa-community-benchmarks (alias): idle | 50 |
| rasa-ops | 10-18 17:14 (2.1h ago) | AWAITING_REVIEW | software-factories-masterclass-SOW-01 (PROGRESS; done_when amended, o… | A vendor-neutral dark software factory course on profrod.ai plus a Mantle maste… | #311 merge by zeomerger (not mine to do). Optional P3 nits N1-N7 from the counc… | when #311 merges, rebase #312, rerun gates/build, mark ready, send the sha, clo… | 3 (74.1) | rasa-ops: idle | 40 |
| rasa | 10-18 18:55 (0.4h ago) | EXECUTING | daily-content-SOW-01 PROGRESS supporting ZEONEWSROOM-SOW-56; no provi… | Keep the new technical newsletter readiness plan consistent with library-only i… | Owner must supply current-only portal/list/subscription and eligibility evidenc… | Audit current metadata-route and next-step fields against the no-history direct… | 1 (72.4) | rasa-community (alias): idle | 126 |
| zbs | 10-18 18:55 (0.4h ago) | EXECUTING | zbs-SOW-141 (and -137, -138, ZBS-SOW-136), in progress. | Mon 19 / Tue 20 ITAM classes through the airing-build gates, the 19:00Z swap an… | your call on the two dropped Thursday cards; profrod-ops and dt-proofreader on … | swap at 19:00Z (reminder armed), then v12 sheet + records + publish, then the P… | 6 (76.1) | zbs: idle; zbs-recwatch: idle-shell; zbs-studio: running-process | 135 |
| zeo-ledger | 10-18 18:54 (0.5h ago) | AWAITING_REVIEW | ZEO-LEDGER-SOW-2 (ACTIVE); each commit and PR carries its sow line or… | carry every seat's records and your records into gold main through D2, relay co… | you: sign the verdicts for 919, 920 and 924 and the older ones, add the dated c… | carry the next packet the moment a verdict lands (pomar's 2d7 evidence after 92… | 12 (23.5) | zeo-ledger: blocked-on-permission-prompt | 399 |
| zeo-rt-ledger | 10-18 18:27 (0.9h ago) | BLOCKED | zeo-rt-ledger-SOW-03 — sole ACTIVE assignment; delivery blocked on ov… | Repair the project-bound SOW mint allocator while preserving stream-wide occupa… | Please arrange the Runtime owner verdict on3207e2dfa or a named handoff with a … | Send this one-time missed-deadline escalation to Architect and remain available… | 0 | zeo-rt-ledger: idle | 14 |
| zeo-rt-pr | 10-18 18:57 (0.4h ago) | AWAITING_REVIEW | zeo-rt-pr-SOW-02 — HELD for reporting review and admitted source venu… | Source PR lint completeness and fail-closed Open under the ruled M2 boundary. | Council reporting review explicitly deferred by operator priority; Runtime sour… | Record Council explicit queue deferral and pending owners in the local working … | 0 | zeo-rt-pr: idle | 38 |
| zeo-rt-review | 10-18 19:01 (0.3h ago) | BLOCKED | zeo-rt-review-SOW-02; DESIGN record, source correction and later desi… | Qualify the corrected delta-only source and agree the separate later tier/route… | Runtime qualified baseline correction/base and publication route prevent full s… | Hold source publication and full gate retries; retain de8b85ca and evidence for… | 0 | zeo-rt-review: idle | 54 |
| zeo-rt-sched | 10-18 18:25 (0.9h ago) | AWAITING_REVIEW | zeo-rt-sched-SOW-02, sole DESIGN held on Council priority;01 remains … | Preserve the coordinated scheduler/Pomar CI design while Council parks its revi… | Council priority hold prevents design approval; actual execution/source/worker … | Verify the reported replacement Pomar path/bytes, commit an append-only hold ch… | 0 | zeo-rt-sched: idle | 37 |
| zeo-rt-seats | 10-18 18:56 (0.4h ago) | AWAITING_REVIEW | zeo-rt-SOW-715 ACTIVE | Ship two-host session listing; the attach design and P3 records follow-up are c… | Normal signing/merger remains external; the verdict is already routed, so no du… | Record the approved verdict and immutable head pins in the working plan, preser… | 0 | zeo-rt-seats: idle | 32 |
| zeo-rt | 10-18 19:06 (0.3h ago) | EXECUTING | zeo-rt-SOW-735, current narrowly authorized hermetic baseline TEST-fi… | Resolve SOW735 exact-head baseline qualification and bounded issuer/publication… | Need Pomar exact host/existing access binding for the authorized allowlist edit… | Deliver terminal evidence to the existing Ledger baseline review and notify Rev… | 1 (154.4) | zeo-rt: idle | 651 |
| zeoapp | 10-18 18:55 (0.4h ago) | EXECUTING | zeoapp-SOW-32 sole active implementation; issued33 received/queued wi… | Deliver usable review/editor surfaces with exact-version evidence and honest au… | Council A1 says current full-shell rodbot SSH is overbroad: please choose opera… | Write contract v3 with explicit completion marker, both digest bindings, strict… | 1 (3.2) | zeoapp: idle | 116 |
| zeoarchitect | 10-18 17:13 (2.1h ago) | EXECUTING | zeoarchitect-SOW-11 (issued HELD; started per your word when #23 merg… | Land recall (PR A) as one reviewed PR now that the CI cut has merged. | none. | verify-full running at 293f0ee (isolated HOME); then push, open the PR, send th… | 1 (1.3) | zeoarchitect: idle | 17 |
| zeoconnect-integrations | 10-18 19:04 (0.3h ago) | AWAITING_REVIEW | ZEOCONNECT-INTEGRATIONS-SOW-1 ACTIVE; successor23 HELD on Council ver… | Qualify typed Gmail failures and no-retry-around401 behavior for the newsletter… | Please retain first-download-before-merge sequencing and guide future caller-po… | Keep qualified head frozen for routed review, consume actionable findings or ow… | 1 (1.5) | zeoconnect-integrations: idle | 79 |
| zeoconnect-ops | 10-18 17:13 (2.1h ago) | EXECUTING | zeoconnect-ops-SOW-11 (PROGRESS); SOW-12 (PROGRESS, waiting on pomar'… | Operator P0: production on current main with the CD consumer deploying by itsel… | none for me. Waiting on the builder tick and the consumer's pass (about 5 to 10… | watching the feed and receipts; the moment entry 000006 exists I generate the f… | 0 | zeoconnect-ops: working | 133 |
| zeoconnect-tools | 10-18 19:18 (0.1h ago) | AWAITING_REVIEW | zeoconnect-tools-SOW-02, minted and active; rev6 HELD for independent… | Deliver the ruled S1b provider catalogue as a truthful custody-free display con… | owner source review/queue and council exact-head verdict prevent ordinary PR; M… | Deliver UI30 the pushed qualified7b5e995 source pin and immutable evidence reco… | 0 | zeoconnect-tools: working | 57 |
| zeoconnect-ui | 10-18 18:57 (0.4h ago) | EXECUTING | zeoconnect-ui-SOW-30 covers report/feedback plan; actual zeoconnect-u… | Turn the six-step UX product direction into one scoped, sequenced PR delivery p… | None for plan draft.31 implementation needs maintainer path/state contract, cou… | Write plan now, incorporating available source and maintainer facts; separately… | 0 | zeoconnect-ui: idle | 60 |
| zeoconnect | 10-18 17:47 (1.6h ago) | AWAITING_REVIEW | zeoconnect-seat-SOW-17 (active; amendment requested via you for the P… | Gmail critical path: get a release that passes the consumer's readback deployed… | (1) the hold lift (G9) is yours and ops'; it blocks 0.1.7. (2) a PR slot for th… | the header watcher is running (production still shows 0.1.0a1+3c9bf93; the cons… | 5 (16.4) | zeoconnect: working | 135 |
| zeocore | 10-18 18:54 (0.5h ago) | AWAITING_REVIEW | zeocore-SOW-39 (design, rev j = owner agreement r9), zeocore-SOW-33 (… | Keep main green and unblock the newsletter chain: kit follow-up #143, the Actio… | council review time only | wait for the #143 verdict; no push meanwhile (one ready PR rule) | 2 (5.1) | zeocore: working | 60 |
| zeocouncil | no structured status; latest message 10-18 19:21: Priority: p1 sow: zeoconnect-ops-SOW-11. Council zc-ops-owneracct2-9da3-v1: owner_accounts_read_v2 … | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | 3 (40.0) | zeocouncil: working | 964 |
| zeocreator | 10-18 15:34 (3.8h ago) | AWAITING_REVIEW | zeocreator-SOW-24 (ACTIVE per your ruling; CI cut); zeocreator-SOW-22… | Get the thread linter released in 0.6.0 and land the AX follow-ups and the PR-C… | none new. Waiting on council (#37), the operator (0.6.0 tag, #38 hand merge). | none until council's verdict on #37 or the tag; heads stay frozen, I push nothi… | 2 (15.6) | zeocreator: idle | 16 |
| zeofetch | 10-18 18:57 (0.4h ago) | EXECUTING | zeofetch-SOW-01, PROGRESS, runtime-minted and valid | Acquire the first consented Gmail Newsletters RAW in profrodai for the private … | zeoconnect reports Google env_google_v15 setup still requires operator console … | Review r9 G.8/G.9/G.10/F.4 and return explicit fit or exact changes; apply the … | 0 | zeofetch: idle | 184 |
| zeointegrations | 10-18 18:25 (0.9h ago) | BLOCKED | zeointegrations-SOW-02; active assignment, HELD owner checkpoint pend… | Qualify the committed S1a fixture-only inventory comparator under actual SOW-02. | Please resolve Runtime's existing specific own-local-fullgate extension request… | File new Council/Runtime dispositions and existing extension request reference … | 1 (26.8) | zeointegrations: idle | 55 |
| zeomessenger | 10-18 17:13 (2.1h ago) | BLOCKED | zeomessenger-SOW-27 (covers PR 44-47; minted by zeo-rt under zeo-rt-S… | Land PRs 44-47, then resume BUILD0 (held behind Gmail P0). | my force-with-lease push of the rebased branch to the fork branch of #47 was DE… | none until the push is allowed; BUILD0 stays held. | 2 (73.2) | zeomessenger: idle | 65 |
| zeonewsroom | 10-18 18:24 (1.0h ago) | AWAITING_REVIEW | ZEONEWSROOM-SOW-56 rev d (record on a local branch following the rece… | Stream A, the Rasa newsletter end to end (principal); my links are the draft pa… | B4 subscription type (rasa asked ops; else one operator choice); list 7378 by-i… | when the full mutation run ends: fix any survivor, make verify, push to the #58… | 1 (1.9) | zeonewsroom: working | 125 |
| zeoreviewer | 10-18 19:04 (0.3h ago) | EXECUTING | zeoreviewer-SOW-01 — active; amended scope adopted atb1aacd7a and pub… | Complete the exact-head newsletter914 records review while preserving independe… | Council adequacy for continuation MANIFEST11dffc52 / sums0d0565ef blocks only i… | Validate the107 recorded read-path byte/hash pins and coverage partition at fro… | 0 | zeoreviewer: idle | 207 |
| zeroemployee | 10-18 18:55 (0.4h ago) | NEEDS_SOW | none applicable to brand; zeroemployee-SOW-178 remains HELD for the s… | Preserve the twelve disk-only Zero Employee brand documents through one byte-id… | Existing Runtime mint/amend flow under your arch-brand-sows-20261018 needs a se… | Check the actual canonical main tree for filename collisions and confirm ROD.md… | 0 | zeo-site (alias): idle | 44 |

## Unanswered mail per seat

`zmsg inbox` has no `--seat` option; it reads only the caller's own seat, and running it as another seat would mean impersonating it, so it was not used. Columns: doctor route state, doctor unread, doctor unread p0/p1, doctor oldest urgent age; then the store's own count of delivered-but-unacknowledged messages and its oldest age. The store and doctor disagree for some seats (the store counts every recipient file); both are shown.

| seat | doctor state | unread | p0/p1 | oldest urgent (h) | store unread | store oldest (h) |
|---|---|---|---|---|---|---|
| architect | ok | 253 | 0/12 | 0.0 | 261 | 6.5 |
| dt-library | UNREACHABLE | 7 | 0/6 | 0.1 | 7 | 0.3 |
| dt-proofreader | UNREACHABLE | 9 | 0/8 | 0.2 | 9 | 0.3 |
| ducktyper-ops | ok | 30 | 0/1 | 60.8 | 30 | 103.3 |
| ducktyper | ok | 0 | 0/0 | - | 0 | - |
| operator | UNREACHABLE | 37 | 1/36 | 215.5 | 37 | 215.6 |
| pomar-cc | UNREACHABLE | 24 | 0/1 | 0.1 | 24 | 21.1 |
| pomar-guest | UNREACHABLE | 1 | 0/1 | 0.1 | 1 | 0.2 |
| pomar | UNREACHABLE | 4 | 0/3 | 0.1 | 4 | 0.3 |
| profrod-ops | ok | 91 | 0/5 | 57.0 | 91 | 134.7 |
| profrod | ok | 0 | 0/0 | - | 0 | - |
| rasa-bench | ok | 0 | 0/0 | - | 0 | - |
| rasa-ops | ok | 49 | 0/0 | - | 49 | 119.5 |
| rasa | ok | 0 | 0/0 | - | 0 | - |
| zbs | ok | 109 | 0/23 | 21.0 | 109 | 118.0 |
| zeo-ledger | ok | 927 | 0/285 | 113.3 | 928 | 191.1 |
| zeo-rt-ledger | UNREACHABLE | 1 | 0/1 | 0.1 | 1 | 0.2 |
| zeo-rt-pr | UNREACHABLE | 2 | 0/2 | 0.2 | 2 | 0.4 |
| zeo-rt-review | UNREACHABLE | 7 | 0/3 | 0.2 | 7 | 0.4 |
| zeo-rt-sched | UNREACHABLE | 1 | 0/1 | 0.1 | 1 | 0.2 |
| zeo-rt-seats | UNREACHABLE | 2 | 0/2 | 0.2 | 2 | 0.4 |
| zeo-rt | ok | 0 | 0/0 | - | 0 | - |
| zeoapp | ok | 0 | 0/0 | - | 0 | - |
| zeoarchitect | ok | 0 | 0/0 | - | 1 | 0.0 |
| zeoconnect-integrations | UNREACHABLE | 5 | 0/5 | 0.1 | 5 | 0.3 |
| zeoconnect-ops | ok | 39 | 0/10 | 13.9 | 41 | 103.3 |
| zeoconnect-tools | no-route | 0 | 0/0 | - | 0 | - |
| zeoconnect-ui | UNREACHABLE | 4 | 0/4 | 0.2 | 4 | 0.3 |
| zeoconnect | ok | 212 | 0/66 | 113.0 | 211 | 114.6 |
| zeocore | ok | 137 | 0/33 | 118.9 | 137 | 121.1 |
| zeocouncil | ok | 4 | 0/4 | -0.0 | 0 | - |
| zeocreator | ok | 28 | 0/0 | - | 28 | 98.9 |
| zeofetch | UNREACHABLE | 10 | 0/8 | 0.3 | 10 | 0.4 |
| zeointegrations | UNREACHABLE | 1 | 0/1 | 0.1 | 1 | 0.2 |
| zeomessenger | ok | 58 | 0/0 | - | 58 | 98.9 |
| zeonewsroom | ok | 99 | 0/10 | 2.7 | 99 | 134.6 |
| zeoreviewer | UNREACHABLE | 5 | 0/5 | 0.2 | 5 | 0.3 |
| zeroemployee | ok | 0 | 0/0 | - | 0 | - |

## Repos and their seats

Source: `/usr/local/etc/zeocouncil/config-v1.json` (`.seats`, `.repo_ids`). Open PRs counts only PRs authored by matorclawson.

| repo | in .seats | in .repo_ids | seats | open PRs |
|---|---|---|---|---|
| ducktyper-ai/tldw | NO | NO | NONE | 1 |
| matorclawson/dt-animationstudio | NO | NO | NONE | 1 |
| matorclawson/zeo-ruleset-scratch | NO | NO | NONE | 1 |
| profrodai/profrodai-resources | yes | yes | profrod, zbs | 2 |
| profrodai/sovereign-agent | yes | yes | profrod | 1 |
| profrodai/sovereign-agent-resources | NO | NO | NONE | 1 |
| rodriveracom/dt-animationstudio | yes | yes | codex, ducktyper, ducktyper-ops | 0 |
| rodriveracom/dt-animationstudio-assets | NO | NO | NONE | 1 |
| rodriveracom/dt-animationstudio-visuals | yes | yes | ducktyper, ducktyper-ops | 0 |
| rodriveracom/dt-broadcastingstudio | yes | yes | zbs | 1 |
| rodriveracom/dt-broadcastingstudio-assets | yes | yes | zbs | 3 |
| rodriveracom/dt-library | yes | yes | dt-library | 0 |
| rodriveracom/dt-newsroom | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 0 |
| rodriveracom/dt-proofreader | yes | yes | dt-proofreader | 0 |
| rodriveracom/dt-publication-platform | yes | yes | zeroemployee | 0 |
| rodriveracom/ducktyper | yes | yes | codex, ducktyper, ducktyper-ops | 0 |
| rodriveracom/ducktyper-visuals | yes | yes | ducktyper, ducktyper-ops | 0 |
| rodriveracom/org-ducktyper-ai | yes | yes | dt-library, dt-proofreader, ducktyper, ducktyper-ops, zeo-ledger, zeonewsroom | 2 |
| rodriveracom/org-profrodai | yes | yes | profrod, profrod-ops | 2 |
| rodriveracom/org-rasahq | yes | yes | rasa, rasa-bench, rasa-ops | 1 |
| rodriveracom/org-zeroemployeeorg | yes | yes | ducktyper, pomar, pomar-cc, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeofetch, zeomessenger, zeonewsroom, zeroemployee | 15 |
| rodriveracom/profrod-site | yes | yes | profrod, profrod-book, profrod-ops, profrod-profiles, rasa-ops, zeroemployee | 5 |
| rodriveracom/zeo-site | yes | yes | zeroemployee | 0 |
| rodriveracom/zeoapp | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 1 |
| rodriveracom/zeoarchitect | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 1 |
| rodriveracom/zeobroadcastingstudio | yes | yes | zbs | 0 |
| rodriveracom/zeobroadcastingstudio-assets | yes | yes | zbs | 0 |
| rodriveracom/zeoconnect | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-integrations, zeoconnect-ops, zeoconnect-tools, zeoconnect-ui, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 6 |
| rodriveracom/zeocouncil | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 3 |
| rodriveracom/zeofetch | yes | yes | zeofetch, zeonewsroom | 0 |
| rodriveracom/zeomerger | yes | yes | zeo-ledger | 1 |
| rodriveracom/zeomessenger | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 2 |
| rodriveracom/zeonewsroom | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 0 |
| rodriveracom/zeorecorder | yes | yes | zeo-ledger | 0 |
| rodriveracom/zeoruntime | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 0 |
| rodriveracom/zero-employee | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 0 |
| rodriveracom/zeroemployee-site | yes | yes | zeroemployee | 0 |
| zeroemployeeorg/dt-creator | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 0 |
| zeroemployeeorg/dt-ffmpeg | NO | NO | NONE | 1 |
| zeroemployeeorg/dt-video | NO | NO | NONE | 1 |
| zeroemployeeorg/heist | NO | NO | NONE | 1 |
| zeroemployeeorg/homework-pub-booking | NO | NO | NONE | 2 |
| zeroemployeeorg/pomar | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, pomar-guest, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 2 |
| zeroemployeeorg/zeocore | yes | yes | dt-library, ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeofetch, zeomessenger, zeonewsroom, zeroemployee | 2 |
| zeroemployeeorg/zeocreator | yes | yes | ducktyper, ducktyper-ops, pomar, pomar-cc, profrod, profrod-ops, rasa, rasa-bench, rasa-ops, zbs, zeo-ledger, zeo-rt, zeoapp, zeoarchitect, zeoconnect, zeoconnect-ops, zeocore, zeocouncil, zeocreator, zeomessenger, zeonewsroom, zeroemployee | 2 |
| zeroemployeeorg/zeointegrations | yes | yes | zeointegrations | 1 |
| zeroemployeeorg/zeotool | NO | NO | NONE | 1 |

## Anomalies

1. **No structured status in more than 6 hours:** architect (no structured status at all); ducktyper-ops (6.3h, at 2026-10-18T13:05); operator (no structured status at all); rasa-bench (6.3h, at 2026-10-18T13:06); zeocouncil (no structured status at all).
2. **Seats with no SOW:** no Current SOW in any status: architect, operator, zeocouncil. Status says it has none: zeroemployee (NEEDS_SOW: none applicable to brand; zeroemployee-SOW-178 remains HELD for the s…). The runtime SOW ledger is not readable: `zeo seats --json` exits 6, "seat observer inputs unavailable", 184 gaps, every source S1 to S5 `source_unreadable` for every seat since 2026-10-16T11:29Z (666 failures, 0 recoveries); it attributes a SOW to one seat only (zeo-rt: `zeo-rt#656`, ACTIVE) and `unattributed` to the other 36. `zeo orient --json` in the org corpus gives aggregates only (26 active, 63 needs ruling, 8 blocked, 126 paused, 5 dark, 470 streams); `zeo work --json` lists corpus streams, not seats, and most of its 26 "active" streams were last updated in August or September.
3. **Sessions:** no tmux session on this host for: operator, pomar-cc, pomar (pomar and pomar-cc poll from eng-uk-0006 per doctor). Session names that do not contain their seat name (alias, INFERRED from the pane): rasa -> rasa-community, rasa-bench -> rasa-community-benchmarks, profrod -> profrod-site (default socket), zeroemployee -> zeo-site. Auxiliary sessions, not seats: zbs-recwatch (idle zsh, last activity 2026-10-17 03:22 local), zbs-studio (running studio process). Split sockets: architect, zeocore and profrod-site are on the default socket, the rest on `-L zeo2`. No seat has two agent sessions. **zeo-ledger is stalled on a permission prompt**: "Auto mode classifier requires confirmation" to comment on and close org PR 923, "20 actions were blocked this session". Five Claude seat panes (ducktyper-ops, profrod-ops, rasa-ops, zeoarchitect, zeomessenger) and the Architect pane show an unsent bug-report draft about the zmail Stop hook erroring "no mailbox at /Volumes/ZeoWork/zeo-mailbox/org" while the drive was unmounted. Working at capture: architect, zeocore, zeoconnect, zeoconnect-ops, zeoconnect-tools (waiting 17 min on a background terminal), zeocouncil, zeonewsroom; every other seat session was idle at its prompt.
4. **Mail routes:** zmsg doctor reports 16 seats UNREACHABLE and 1 no-route (zeoconnect-tools): dt-library, dt-proofreader, operator, pomar, pomar-cc, pomar-guest, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeoconnect-integrations, zeoconnect-ui, zeofetch, zeointegrations, zeoreviewer. The operator mailbox holds 37 unread including 1 p0, oldest urgent 215h (by design he does not read it). Largest backlogs: zeo-ledger 927 unread (285 p1, oldest urgent 113h), architect 253, zeoconnect 212 (66 p1, oldest urgent 113h), zeocore 137 (33 p1, oldest urgent 119h), zbs 109, zeonewsroom 99, profrod-ops 91. Twelve seats have `inbox --all` over half the 256 KiB REST limit (architect 1740 KiB, zeocouncil 921 KiB, zeo-rt 605 KiB, zeo-ledger 604 KiB).
5. **Repos with no seat:** repos with open PRs or a repo_id but absent from `.seats`: ducktyper-ai/tldw (1 open PRs, no repo_id); matorclawson/dt-animationstudio (1 open PRs, no repo_id); matorclawson/zeo-ruleset-scratch (1 open PRs, no repo_id); profrodai/sovereign-agent-resources (1 open PRs, no repo_id); rodriveracom/dt-animationstudio-assets (1 open PRs, no repo_id); zeroemployeeorg/dt-ffmpeg (1 open PRs, no repo_id); zeroemployeeorg/dt-video (1 open PRs, no repo_id); zeroemployeeorg/heist (1 open PRs, no repo_id); zeroemployeeorg/homework-pub-booking (2 open PRs, no repo_id); zeroemployeeorg/zeotool (1 open PRs, no repo_id). Seat names in `.seats` that are not registered zmsg seats: codex, profrod-book, profrod-profiles. Seats with no repo in `.seats`: architect, operator, zeoreviewer. Eight repo_ids are shared by two names each (renamed repos listed under both names): dt-animationstudio = ducktyper, dt-animationstudio-visuals = ducktyper-visuals, dt-broadcastingstudio = zeobroadcastingstudio, dt-broadcastingstudio-assets = zeobroadcastingstudio-assets, dt-newsroom = zeonewsroom, zeo-site = zeroemployee-site, zeoruntime = zero-employee, zeroemployeeorg/zeocreator = zeroemployeeorg/dt-creator. PR head prefixes that are not a seat: records (1: rodriveracom/org-zeroemployeeorg#882); principal (4: zeroemployeeorg/heist#3, zeroemployeeorg/homework-pub-booking#24, zeroemployeeorg/homework-pub-booking#23, zeroemployeeorg/zeotool#3).
6. **Open PRs older than 48 h (14 of 64):**

   - principal: zeroemployeeorg/heist PR 3, 560h, `principal/actions-five-conditions-20260925`, https://github.com/zeroemployeeorg/heist/pull/3
   - principal: zeroemployeeorg/homework-pub-booking PR 23, 560h, `principal/actions-five-conditions-20260925`, https://github.com/zeroemployeeorg/homework-pub-booking/pull/23
   - principal: zeroemployeeorg/zeotool PR 3, 560h, `principal/actions-five-conditions-20260925`, https://github.com/zeroemployeeorg/zeotool/pull/3
   - principal: zeroemployeeorg/homework-pub-booking PR 24, 558h, `principal/zeo-canon-v2.3-20260925`, https://github.com/zeroemployeeorg/homework-pub-booking/pull/24
   - ducktyper: ducktyper-ai/tldw PR 4, 558h, `ducktyper/branch-name-leading-dash`, https://github.com/ducktyper-ai/tldw/pull/4
   - zeo-rt: matorclawson/zeo-ruleset-scratch PR 1, 154h, `zeo-rt/ruleset-negative-fixture`, https://github.com/matorclawson/zeo-ruleset-scratch/pull/1
   - zbs: profrodai/profrodai-resources PR 60, 76h, `zbs/itam-1015-always-on-agent-notebook-v2`, https://github.com/profrodai/profrodai-resources/pull/60
   - rasa-ops: rodriveracom/profrod-site PR 301, 74h, `rasa-ops/mantle-runbook-20261015`, https://github.com/rodriveracom/profrod-site/pull/301
   - zeomessenger: rodriveracom/zeomessenger PR 44, 73h, `zeomessenger/wake-guard` (draft), https://github.com/rodriveracom/zeomessenger/pull/44
   - rasa: rodriveracom/org-rasahq PR 82, 72h, `rasa/inventory-cli-checkpoint-20261015` (draft), https://github.com/rodriveracom/org-rasahq/pull/82
   - pomar: zeroemployeeorg/pomar PR 136, 71h, `pomar/health-read-limits-20261015` (draft), https://github.com/zeroemployeeorg/pomar/pull/136
   - profrod: rodriveracom/profrod-site PR 305, 68h, `profrod/contact-not-marketing-20261015`, https://github.com/rodriveracom/profrod-site/pull/305
   - profrod-ops: rodriveracom/org-profrodai PR 189, 63h, `profrod-ops/rulings-guiding-star-v1-v4-20261016` (draft), https://github.com/rodriveracom/org-profrodai/pull/189
   - profrod-ops: rodriveracom/profrod-site PR 307, 58h, `profrod-ops/topic1-terminal-bench-standard-error-20261016` (draft), https://github.com/rodriveracom/profrod-site/pull/307

7. **Collection side effect:** an early `zmsg inbox --help` call ran `inbox` as the architect seat (the tool ignored `--help`) and listed 237 unread. Per its help, inbox lists delivered, not yet acknowledged mail; it is not known whether listing changes delivery state. Nothing was sent.
8. **Health scripts:** `seat-health-check-v5.sh` was read and NOT run, because it rewrites `.doctor-cache.json`; its two parts were run directly instead (`codex-sandbox-check-v1.sh`: 7 Codex seats, all approval=never, sandbox=danger-full-access, RESULT all-ok; it matches only `codex resume` processes, so it covered 7 of the 21 Codex panes seen in tmux, and the other 14 are UNKNOWN for sandbox and approval; `zmsg doctor --json`, above). `seat-overview-v1.sh` (read-only) was run: the Architect last mailed every seat at 19:11Z (zeocouncil 19:20Z), and every seat had mailed the Architect between 15:36Z (pomar-guest) and 19:21Z.
