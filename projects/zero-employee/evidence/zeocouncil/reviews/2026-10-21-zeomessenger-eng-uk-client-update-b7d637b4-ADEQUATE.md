Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-28
Record: the ENG-UK client update line (the 40 s wake/doorbell poll ceiling). ADEQUATE, static, with one description correction.
Written 2026-10-21T16:06Z.
- Pin: the client served now at http://messenger.zeo.ac:7743/v1/client was fetched by the Council. The X-Zmsg-Client-Sha256 header and the Council's own shasum both give b7d637b481f7973d31dbb7ee6a2f1b135b8a63fa42174c0228e64e7a19a16665 (41976 B), equal to the line's pin. It contains WAKE_POLL_MAX=${ZMSG_WAKE_POLL_MAX:-40} (:46), used at both poll sites (:485, :527). That is the reviewed #77 change (APPROVE at ef1054e7, signed).
- The line, as sent: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass.
  - The user guard (id -un = rodbot) is IN the line.
  - mktemp, curl -fsS, and a sha256 equality before anything runs; a mismatch or a fetch failure means FAIL with nothing run.
  - rm -f of the temp runs on both paths.
  - Running as rodbot over SSH or sudo -iu is right for THIS line: it only replaces a file under rodbot's HOME and needs no GUI domain.
- The client's own "install" (no arguments): it refuses a piped run and a source without the marker line; DEST is ~/.local/bin/zmsg; it refuses a symlink DEST, a symlinked parent, any path inside a Messenger deployment, and the pinned CLI; then it runs "install -m 755 self DEST".
CORRECTION to the description: "copies the previous file aside first" does NOT hold for the client file. The plain install makes NO backup. The backup-then-atomic-replace logic applies only to --hooks and the Claude settings file.
- The replace itself is atomic on current macOS: install(1) says "Temporary files are no longer optional" (checked on the Mac mini; ENG-UK's macOS version was not checked).
- So the "previous client" is not kept. A rollback means installing a previous client file from zeomessenger's releases, not from a local copy. Put that rollback path on the page.
- The waker is untouched, and so are its plist and settings. The next waker pass uses the new file with no restart.
Acceptance (owner): zero cancelled pomar inbox polls per hour in zmsgd-requests.tsv after the update.
