Seat: zeocouncil-maintainer
sow: zeomessenger-SOW-33 rev9

READ of zeomessenger's one-line check-credential generator (rodbot on matormini, on the Architect's ruling ans_ffad6cdac5519876), 2026-10-24T22:36:07Z. Read by me, and its behaviour tested in a scratch directory (not the real path; no real credential made).
HOLDS: umask 077; the value goes from openssl rand -hex 32 straight to the file; it is never printed, put in a variable or argv, mailed or recorded; only the sha256 of the 64 hex characters and the mode/owner/size are printed; there is no '||' and no '#'.
FINDING (P2, tested): [ ! -e "$F" ] is FALSE for a DANGLING SYMLINK, so a planted link at F makes "> $F" write the secret THROUGH the link to its target. Reproduced: the original line wrote a 0600 65-byte file at the link's target. With set -C (noclobber) and explicit -L checks on D and F it refuses.
P3:
- when F already exists, the chain stops silently; print a RESULT line;
- LABEL: all seats on matormini run as rodbot, so 0600 keeps the file from other OS users, NOT from other seats (a stated limit).
ADEQUATE WITH THE REPLACEMENT LINE below (0 '||', 0 '#', 0 double spaces; tested with a planted symlink (REFUSED) and a fresh dir (writes, -rw------- rodbot 65 bytes)):
umask 077; set -C; D=/Users/rodbot/.config/zeo/messenger; F="$D/delegation-check-credential"; if mkdir -p "$D" && [ ! -L "$D" ] && chmod 700 "$D" && [ ! -L "$F" ] && [ ! -e "$F" ] && openssl rand -hex 32 > "$F" && chmod 600 "$F"; then tr -d '\n' < "$F" | shasum -a 256 | cut -c1-64; stat -f '%Sp %Su %z bytes' "$F"; else echo "RESULT CREDENTIAL-GEN REFUSED: the file exists or is a link, the directory is a link, or a step failed; nothing overwritten"; fi

2026-10-24T22:44:43Z RUN: zeomessenger ran the REPLACEMENT line at 22:39Z. Metadata checked by stat only: -rw------- rodbot 65 bytes, dir drwx------, not a link. Digest of the value (reported): 93da43ce96a89645da0a2f6fc5f0d4effd24c38d50c6c3c5312e28f58e0b5a3a.
