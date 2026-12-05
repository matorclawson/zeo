# Production backup recipient (public), received 30 Oct 2026

**Created:** 2026-10-30 · **Status:** RECEIVED, not yet placed on -01 · **Owner:** zeoconnect-ops (SOW-11)

The operator made his age key on the iMac at about 22:34Z (Architect message msg-architect-architect_backup_pubkey_2235). The private half stays on his machine and offline media; it is not in any message or record.

Public recipient (one line, 62 characters, hrp `age`, 58 data characters):

    age1aur8rkxx9uy87ay5f8zqazdal2mr8jkmql2r8qgu9ukz20yxwpsqksxqtq

Checked 30 Oct on the Mac mini: length and charset right; the bech32 checksum verifies (python, no age binary on the Mini, so this is a format proof, not an encryption proof).

The file the Root places at `/etc/zeoconnect-backup/age-recipient` (`root:zeoconnect-backup` 0444, one line) is this string plus one LF, 63 bytes, sha256 `bac90f90f9f47037faa47fa78bf58ad94ec1964ef21ce4014a7ca054e703cba4`. The driver's pre02 reads exactly that file; nothing in any script pins the string.

Not claimed: that his private key matches this string (his part (A) proves it by decrypting a real copy), role or Storage Box set-up, or that anything has run.
