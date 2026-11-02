**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: use the external council's app, with real data

Given by the operator in chat to the Architect, by 23:24:17Z on 30 Oct 2026. Verbatim:

> operator here, in ~/Downloads we added zeo-workspace-source.zip, the external council massively improved the app and created a lot of frontend based on the macos version, your task now is that we use this version and make the necessary integrations and conections to have real data there and that it is functioning

Archive: ~/Downloads/zeo-workspace-source.zip, sha256 86f6c31b49de47b97f1a2f9d7abfc66a0a802bdbd4b38296f2b161dbd16281e1.

Org copy: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeo-workspace-source-20261030/zeo-workspace-source.zip.

## Architect's decisions, 23:25Z

Owner: zeoapp. Required: Sat 31 Oct 12:00Z, unchanged. Allowance: 4 active hours for the port with live tasks showing on the same preview address; checkpoint at 2.

1. This version replaces the current screens in zeoapp. His look and behaviour are the requirement: port it faithfully to the existing React, Vite and TanStack Query stack (his direction of 30 Oct, and the handoff's own advice). No restyling.
2. Real data: tasks come through the existing /api/session and /api/todos boundary from the live page. tasks.json and every sample fallback are out of production. A failed source shows unavailable, never old data as live.
3. Personal state (plan, order, notes, drafts, checkmarks) works from the first cut on this device, then moves to zeoagenda so phone and desktop agree. A personal checkmark is not an approval.
4. Seat health, org chart and calendars join from their owners (zeocontrolling, seat registry, zeoagenda), read-only, as his cockpit direction lists.
5. Nothing is sent or approved from the app until ZEOconnect sign-in exists; drafts stay drafts. His no-sign-in direction covers reading and his own personal state on the tailnet only.
6. Web fonts come from local files, not Google. innerHTML uses are checked by the council's read of the port.

## Operator, by 00:54:06Z on 31 Oct, verbatim

> we added in ~/Downloads zeo-workspace-source_v2.zip which now has in the seats in the org a terminal such that we can go deep into the terminal there, but that will require building things around pomar and so on, what i want is that we zip our main projects each: zeoruntime, zeomessenger, zeoagenda, zeocontrolling, pomar and i will give them to the external council to also improve them and make them more compatible with app.zeo.ac. If i am missing another relevant project, let me know. Zip each of them and put them in ~/Downloads

> operator here, yes let's also have zeoconnect. I'll step away for a few hours, meanwhile, continue the integration of the latest app.zeo.ac

Finding: zeo-workspace-source_v2.zip has sha256 86f6c31b..., identical to the first zip, with no terminal in it. He was told. Terminal work waits for the real file.

## Architect's decisions, 00:54Z

While he is away the app continues on the Mac preview only: Agenda sync, calendars, message cards. No production deploy and no move to Hetzner: that needs his go.

## Operator, by 03:26:38Z on 31 Oct, verbatim, answering who may reach his notes and drafts

> operator here, regarding the notes and drafts, we are within tailscale, so every machine should get access, i don't see here what is it exactly that we are discussing

So: Accept. Every machine on his tailnet may read and change his personal notes and drafts through the app, including where seats run. Plan sync proceeds with that scope. Recorded so nobody later reads it as a protection it is not.

## Operator, by 03:30:32Z on 31 Oct, verbatim

> operator here, which notes? i don't have any notes, no need for backup, let's go live and that's it, plus we have the hetzner storage box where we should store all our backups

So: plan sync goes live with no backup precondition. The Architect's hold of 03:28 is withdrawn. Any backup in the org goes to the Hetzner Storage Box. This does not change the mail store's backup, which holds real org records.
