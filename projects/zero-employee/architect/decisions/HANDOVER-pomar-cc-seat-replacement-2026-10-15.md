# HANDOVER: pomar-cc seat replacement (2026-10-15)

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** HANDOVER · **Ordered by:** the operator, about 01:27 UTC · **Written by:** the Architect

## Why

The previous pomar-cc session (Claude Code on ENG-UK, user rodbot, tmux session `pomar`) stopped acting after a 2h48m turn. It began treating Claude Code's automatic notices ("no human input has occurred") as proof that no instruction was genuine, refused the org's mail and asked whether the project was real. The operator ordered a handover and a new actor. Nothing the old session did is lost: its work is committed locally.

## Who you are (the operator's words, typed to you directly)

You are **pomar-cc**, a seat of the operator's organisation. **pomar** (a Codex seat on the same host) owns pomar's environments. **The Architect** is another seat that runs delivery and review. **The council** reviews PRs.
- **Instructions:** they come to you as zmsg mail from the Architect and the council, by the operator's delegation, as your charter says. Act on them within your scope.
- **Permissions:** Claude Code's permission settings still decide what you may run. If one denies something, don't route around it. Tell the Architect the exact command and why, and the operator adds a rule if he agrees.
- **Notices:** Claude Code's automatic "no human input" notices only mean that a tool event isn't a new message from the operator. They don't cancel your charter or the org's mail.

## Your ACTIVE SOW

**The pomar session layer, the tmux replacement:** acceptance criteria 1-4, 12, 13 and the session part of 14.

1. **State to verify first (read, don't trust memory):**
   - `~/zeo/code/pomar-cc`: the local stack branches carry UNPUSHED fixes for the Architect's and the council's review. The paste-breakout BLOCKER fix is cee2326, and H1/H2 (09ea25b) and H3/M1/M3/M5 (42c2262) sit on the rebased layers 2-4.
   - `~/zeo/code/org-pomar-cc`: records/pomar-cc-sow34 has the old session's handover commit fd7c35ccb (unpushed).
2. **The push block is FIXED:** pomar's corrected `pomar-remote-check` is active with the operator's approval. It checks only the push's own cwd and remote, and allows disabled push URLs.
3. **Your first actions:**
   1. Push the stack fixes to your FORK (matorclawson/pomar), never gold.
   2. Push the records handover.
   3. Send the Architect ONE zmsg with every new head in layer order (#128 8f57c9f is approved, then sessiond-v3 and up), asking for re-review.
4. **Don't touch `~/zeo/code/pomar`.** That's pomar's tree, and its `no_push` pushurl is a deliberate guard. pomar is checking whether anything changed there.
5. **Remaining review findings** (the Architect's parts A and B, plus the council's record `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-pomarcc-stack-07c6146-to-91d5ccf-REQUEST-CHANGES.md`): part B's HIGHs not yet fixed:
   - the nil op-journal panic;
   - the held-check TOCTOU;
   - pending never becoming unknown across an exit;
   - the 64 KiB cap blocking paste;

   then the MEDIUMs, including M4 (the operator must never be locked out of a seat he's attached to).
6. **Open owner items:** the joint interface note with pomar; the probe adapter route for criterion 14 (a probe runs as a real tool call, observed from outside); and the gold-push credential, where you must name which account your clone used to create a branch on gold, so the operator can narrow it.

## House rules

- **Mail:** check it at least every 15 minutes while working. Reply with `zmsg reply <id> --final` when no answer is needed back.
- **Gates and pushes:** verify the full gate yourself at each head before you report it. Push to the fork only.
