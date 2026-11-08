**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Given by:** the operator, in chat with the Architect, at about 18:10 UTC

# DECISION: visible status with lights in ZEOconnect, and the brand repositories stay active (v1)

## 1. Visible status, never guessing (ZEOconnect WEB)
- **The operator:** "we have to fix that device page and show some form of feedback on what is happening, we should not leave it for guessing if there was a pairing, if there is a bug, etc, instead, we should show the connection and we should provide a status like 'pairing' 'paired' etc with lights, this should apply for devices, connections, etc."
- **The rule:** every object the owner manages in WEB shows its CURRENT STATE as a word plus a light.
  - **Devices:** pairing requested, approved and waiting for the device, paired, expired, revoked, failed.
  - **Connections:** connecting, connected, needs reconnect (for example a Testing-mode token expiry), revoked, failed.
  - **The same pattern** applies to organisations, applications and grants.
  - **Every non-final state** shows what happens next and by when; for example, "approved, waiting for zeofetch to finish, expires 18:07".
  - **Every failure** shows its reason in plain words.
  - **Lights:** green = working; amber = in progress or waiting; red = failed or needs action; grey = revoked or expired.
- **Owners:** zeoconnect-ui (the components) with zeoconnect (the states from the data). The first PR fixes /devices (approved-but-waiting pairings are listed). Then connections. Then the rest, under one SOW.

## 2. The brand repositories are ACTIVE: unarchive them
- **The operator:** "zeroemployeeorg/brand and profrodai/brand can't be archived, they are active repos with brand guidelines and other documents, and all the documents should be up to date there. ai-agency-os is something that we aren't pursuing anymore and doesn't matter, we can ignore it."
- **Correction to my S scope:** the 10-17 archive (an apply paste whose scope went beyond the recorded decisions) wrongly included both brand repositories. Both are unarchived. The uncommitted local documents are brought up to date in them: 12 in /Volumes/AIPEMedia1/code/zeroemployeeorg/brand (plus ROD.md, deleted locally, which is reviewed rather than silently deleted) and 3 in /Volumes/AIPEMedia1/code/profrodai/brand.
- **Register first:** both repositories enter the council's and zeomerger's lists before any seat works in them.
- **ai-agency-os:** stays archived; its open PR and local changes are ignored by decision.
