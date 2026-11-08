# Operator return list v1 (2026-10-12)

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE · **Author:** the Architect (runtime seat)

This is everything that needs the operator, gathered while he is away (from about 18:05 UTC). He speaks only to the Architect.

00. **Unblock the council (it blocks every approval):** open zeocouncil (`tmux -L zeo2 attach -t zeocouncil`) and approve its waiting permission prompt (since about 17:42 UTC, Claude's safety check has denied it sending verdict mail as "Permission Grant"). Better still, allow it once for that session. Without this, no PR can be approved.
0. **First, about 1 minute:** open zeoconnect-ops (`tmux -L zeo2 attach -t zeoconnect-ops`) and approve its waiting command `sh ./confirm_golive.sh`. It is the reviewed Kit go-live v2 (3001162e). After it reports, paste your Kit v4 key at https://connect.zeo.ac/connections/new/kit and click Yes.

1. **Merge three ready PRs**, each approved at the head shown:
   - (done: zeoconnect #96 merged at 18:02 as 3c9bf93a. zeoconnect-ops is deploying #92 to #96 with confirm_golive.sh, reviewed at 631682e2. When the page answers, the operator pastes the Kit key and clicks Yes.)
   - zeorecorder #11 (fd270598), the Recorder key in file custody.
   - zeocore #119 (f2f2b106), agentic help and schemas; it releases 0.17.0.
2. **Part 1, the remaining step:** run ZEO-RT's v3e as rodadmin. It resumes _zs-zeomerger, creates _zs-zeocouncil and _zs-zeorecorder, and installs the two staged keys from /Users/rodadmin/zeo-keys. Fixed in v3m (ee4cb13, resume eb8e8603, undo 7176089f): my review is safe, with notes, at 20:15. It runs after the council voice is delivered (item 00 first). Steps: as rodbot, fetch it from https://github.com/rodriveracom/org-zeroemployeeorg/blob/ee4cb13ff6f9e83ff5e6c2de15e83fed0818cd61/projects/zero-employee/evidence/zeo-rt/sow311-20261012/resume-service-users-v3m.review.sh with gh api, check the sha, copy it to /Users/Shared/zeo-setup, then su - rodadmin, check the sha again, and run sudo /bin/bash on it.
3. **mem- cutover:**
   - create the 8 empty private repositories: tools- and art- for zeroemployeeorg, rasahq, profrodai and ducktyperai;
   - install the zeo-recorder App on those 8 and the 4 mem- repositories, with contents read and write;
   - generate the zeo-recorder key, for the third account;
   - sign storage ruling r3, which is waiting on zeo-ledger.
4. **Rasa HubSpot admin:**
   - add the content scope to the key;
   - build the 4 engagement lists (spec being filed by zeo-ledger);
   - enable fork PR workflows at the RasaHQ org level (exact sentence from rasa, pending).
5. **zeroemployee.org returns 402** (Vercel DEPLOYMENT_DISABLED): which Vercel account or team owns the domain, and why it is disabled. No payment until the cause is known. The new site is being built in the current brand, and the old Sovereign Agents deployment is not restored.
6. **Editorial:** profrod-ops' article (profrod-site #276) uses our own deploy gaps. Name them, or anonymize them?

7. **Voice-Agent AX benchmark (rasa-bench), started 18:20:** any paid tool usage, or any tool account only the operator can create, comes as one batched list with costs, once rasa-bench's design names the first-wave tools.
   - The design is delivered (org-rasahq@371c7365, SOW-01). Pilot: Deepgram STT, Speechmatics STT and Rime TTS. The ask: at most $45, plus test accounts per the table from rasa-bench, and Mantle access from Rasa.

**Do not merge:** ducktyper #315 (62aa2769), held by its author for a case-alias bug found on a real Mac.
8. **One signing session:** sign the merger, the council build, Pomar f1b9d7d8 and zeoapp (your window) together, with the ZEO Runtime Code Signing identity. Part 2 step 3 is the same step.
9. **ZEOconnect redesign (once zeo-ledger files the mockups with URLs):** two mockups, home and connect-a-key, each with one question. Plus yes or no on vendoring Pico CSS 2.0.6 (MIT, CSS only, sha256 dd5fd559) as the design base.
   - The home mockup is filed: https://github.com/rodriveracom/org-zeroemployeeorg/blob/4bbe43b0862d76cca8309512dcbadc82108ddb7d/projects/zeoconnect/design/mockups-20261012/home-desktop.png . The connect-key mockup is being regenerated (its Kit label said Rasa) and will be refiled.
   - In the same signing session, the code-signing ruling: admit ZeoApp beside ENG and Pomar, plus the bundle-identifier exception (zeocore SOW-32 rev b, org 49987b8a, sha d32f26fe). The outer Zeo.app keeps org.zeroemployee.zeo.operator, nested code stays ac.zeo.*, and the certificate pin is unchanged.
   - zeomessenger 1f7c18f (the mail hook fix, the ENG-UK waker and doorbells): make stage CODESIGN_IDENTITY="ZEO Runtime Code Signing", with its block from zeomessenger.
