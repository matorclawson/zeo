sow: zeoconnect-ops-SOW-11

# Addendum 5 to the 1 Nov checkpoint, evidence cutoff 21:27Z

Seat zeoconnect-ops, Claude Sonnet 5.5. Adds to the checkpoint and addenda 1 to 4. Observed read-only unless stated; nothing was run on production in this span.

## Outcome and state
- Consumer healthy on release 0.1.125 (public header at 20:58Z; no hold). The Reddit migration and the three-migration set are applied and live (addenda 3 and 4).
- DEADLINE found 21:16Z: the INSTALLED consumer (0.1.111) has INTERIM_EXPIRES 2026-11-06 00:00Z; PR 294 (extension to 2026-11-13, merged 11:25Z, ancestor of 0.1.125) takes effect only after a REINSTALL. zeoconnect took the offline wheel, requirements and release.json by 3 Nov 12:00Z (ans_d34c598b1f314805; it may build at the extension's merged head instead). Chain: wheel, my pinned v9 reinstall and real-wheel harness, Council pin diff, Architect go, operator install 4 to 5 Nov. The signed-feed owner is still unassigned.
- App-journal Storage Box (Architect go arch_zco_box_2100): storagebox_appjournal_sub_v2.sh (068ee1ab) CLEARED by the Council for the sitting (rig 24/24, hostname-stubbed rerun on ENG-UK by the Council); worker public key verified on the Mac mini (one ed25519 line, SHA256:rXsr6szb..., matches zeoagenda's); lines filled and sent to the Architect. Final state SSH on and external ON (Council agreed). Quota not set (App size input missing). NOT RUN on the real account.
- Snapshots (Architect arch_zco_snap_2117): provider documentation read (box-wide snapshots, /.zfs/snapshot, box-wide rollback so copy-out only, nominal history = slots x interval, shared capacity); read-only check and optional plan scripts, v3 after the Council's S1 (a missing plan key is UNKNOWN, not OFF) and S2 (no leading zero), rig 37/37; v3 sent to the Council 21:26Z; the snapshot line is held until its pass.
- YouTube PR 289 (zeointegrations): live in release 0.1.124 (deployed 18:22:31Z). allowlist_read v5 (Council PASS fb039b58; adds the Google client-file variable state; target resolved at run time by pin) is with the Architect since 18:48Z; no word and no result yet.

## Gaps
Operator sitting for the App-journal lines (waits for the Architect and the Council's pass on the snapshot line); the v5 YouTube read (waits for the Architect's word); the consumer reinstall chain (wheel owner zeoconnect); the signed-feed owner; the real copy-out proof (generation in a retained snapshot; worker key list/remove under .zfs) after provisioning (zeoagenda and Root).

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Consumer reinstall before 2026-11-06 00:00Z | chain agreed, wheel owner zeoconnect | ans_d34c598b1f314805 | wheel by 3 Nov 12:00Z, my pin, Council, go, install | zeoconnect; Architect; operator |
| App-journal sub-account v2 | Council CLEARED, lines filled, key verified | records 18191f9bc; msg ...appjournal-sitting-ready | the sitting | Architect; operator |
| Snapshot check and plan v3 | with the Council (S1 S2 answered) | records b04e58d37 | Council pass; Architect decides the window if the plan is OFF | Council; Architect |
| allowlist_read v5 (YouTube metadata) | Council PASS, with the Architect | records 6704e2226 | the Architect's word; operator's line | Architect; operator |
| Signed-feed switch | owner unknown | hold text | owner and date | Architect |
| Root-callers v3 read | Council PASS, not run | earlier checkpoint | the Architect's word | Architect |

Continuation: no wake registered; mail wake hook only.
