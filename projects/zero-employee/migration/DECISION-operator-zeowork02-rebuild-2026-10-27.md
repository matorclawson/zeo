**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Decided by:** the operator, about 00:29Z ("let's do as you say for zeowork2") · **Recorded by:** the Architect at 00:31Z

# DECISION: make ZeoWork02 match ZeoWork without losing data, then move work off the saturated ZeoWork

## The operator's words
> "we know that zeowork is a slow drive that is saturated, why do we keep using it? zeowork2 has twice the capacity and should also be faster" (about 00:23Z)
> "what's stopping us from reformatting and making it fit for purpose? ... make it comparable to zeowork such that work can move freely between them" (about 00:25Z)
> "let's do as you say for zeowork2" (about 00:29Z)

## Facts at 00:24Z
- **ZeoWork** (disk9s1, USB SSD): 1.8 TiB, 74% used. Case-sensitive APFS, ownership enabled.
- **ZeoWork02** (disk5s1, USB SSD): 3.6 TiB, 24% used, 891 GiB in use since 17 Oct. Case-insensitive APFS, ownership disabled.
- ZeoWork02 holds: dt-library's adopted Rasa production route and tonight's evidence; rodbot/aipemedia1-archive-20261025; pomar-cc-data; zeobuild (zeoapp); about 30 seat folders. A reformat in place would destroy them.
- The operator's 00:29Z read-only check: both drives readable, the ZeoWork listing in 0.04 s, the Messenger script fingerprint correct. The earlier SSH read failures were transient, consistent with a busy ZeoWork. Full disk access for remote users has been on since day 1.

## Decided
1. Add a NEW case-sensitive APFS volume, with ownership enabled, to ZeoWork02's existing container. It shares the free space, and nothing existing is touched. One prepared rodadmin line for the operator's page.
2. zeo-rt moves everything from the old ZeoWork02 volume into the new one, owner by owner, with checksum readback, deleting nothing before it is verified. dt-library's production root goes last, after the Rasa issue is out, with dt-library's receipt.
3. Delete the old volume only after every owner confirms. One prepared line.
4. Then move work off ZeoWork onto the new volume, in stages:
   - scratch, tmp, gates and clones;
   - seat worktrees;
   - the mailbox store and the records last, at a quiet hour the operator names;
   - each stage with readback and undo.

## Owner and time
zeo-rt: the lines and the staged plan by 27 Oct 08:00Z, to the operator's page. Nothing runs before then.
