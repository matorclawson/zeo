**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# dt-broadcastingstudio runs on ENG-UK over Tailscale, not on the Mac mini

Operator, 4 Nov 2026 about 04:20Z, verbatim: "the studio is running on eng-uk, where it should be running, mac mini has nothing to do with it", then: "update your notes and anything that reference dt-broadcastingstudio running on mac-mini and set it that it runs on eng-uk over tailscale".

## Ground (read 4 Nov 04:2xZ)
- The studio controller on ENG-UK-0006 is node dist-server/live.mjs from ~/zbs-studio/engine-39ca5051 on 127.0.0.1:4397. Tailscale serve publishes it as https://eng-uk-0006.tail29b7b0.ts.net:4397 (tailnet only).
- https://mac-mini.tail29b7b0.ts.net:4397 answers 502, and no studio runs on the Mac mini.

## Done
- Architect memory corrected: studio-check-live-before-change, mac-mini-headless-ecamm-on-operator-machine, zbs-seat-default-tmux.
- Ordered the zbs seat (msg-architect-arch-zbs-studio-on-eng-uk-docs-20261104) to correct every live reference in rodriveracom/dt-broadcastingstudio (SHOW-DAY.md, docs/deploy/NAME.md, docs/post/POST.md, server/names.test.ts) and in its seat docs, by PR. Dated historical records in org-zeroemployeeorg are not rewritten; this record supersedes their studio address.
