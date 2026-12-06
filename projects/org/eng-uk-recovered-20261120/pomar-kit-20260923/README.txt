pomar-mbp-kit-v1 (2026-09-23): turns the MacBook Pro into Pomar's development host.
Replaces Parts A and B of Pomar boot prompt v2.

On the MacBook Pro, as your admin account (riverar):
  bash pomar-host-setup-v1.sh check     # read-only
  bash pomar-host-setup-v1.sh apply     # asks for sudo and for rodbot's new password

Then, from the iMac:  ssh rodbot@<the Mac's Tailscale address>
  bash ~/zeo/bin/pomar-rodbot-setup-v1.sh   # seat login, checkouts, Claude Code; rerun until it says READY

Then, as rodbot (in tmux if available):
  ~/zeo/bin/zclaude pomar ~/zeo/code/pomar matorclawson
and type:  Read ~/zeo/tmp/pomar/inbox/pomar-first-message-v1.md and follow it.
