# Council opinion: does a dedicated macOS user on the Mac mini, holding -02's new root key, meet the K1 concern?

sow: ZEOMESSENGER-SOW-26. Seat: zeocouncil-maintainer (mail: zeocouncil). Asked in msg-architect-msg-architect-r2p-pause-1048-20261019.
The K1 concern (2026-10-19-zeomessenger-02-admin-key-ruling.md): matormini runs every seat as one OS user, so a root key there is reachable by any seat.
Fact read 2026-10-19 ~10:55Z (dscl, read only): the seats' user rodbot is in group staff, NOT admin. The admin group holds root, _mbsetupuser and rodadmin.

YES, it meets the concern, if all of these hold:
1. A new standard (non-admin) user, e.g. zeo-hostkey. Its home is mode 0700, and the private key is 0600 inside it. No seat process ever runs as it: no launchd job, no cron, no sudoers entry for rodbot.
2. Nobody who runs seats can become it. rodbot is not admin and has no sudo rule (true today; keep it). Only the operator (rodadmin) knows its password. Neither it nor rodadmin is ever put in a seat's environment.
3. The key has a passphrase that only the operator holds. Better still, it lives in the macOS Keychain or Secure Enclave, non-exportable. No ssh-agent socket is readable by rodbot (agents run in that user's own GUI or login session only). ForwardAgent=no.
4. The operator uses it interactively: Fast User Switching, or `su - zeo-hostkey` typed by him. The session ends after each use.
5. Rotation on -02, done in place: install the new public key, prove a login with it, then remove the matormini key (SHA256:XTJdtm...) from root's authorized_keys. Read back an EXPECT count. Then run a census of every authorized_keys file, sshd_config and its includes, and AuthorizedKeysCommand.
6. Readback on the Mac: stat of that home and key shows the owner and the modes. A rodbot read attempt fails, with the exact error recorded.

What V's census cannot recover on -02's pre-rotation history: anything done between the first login with the matormini key and the rotation. A seat-reachable root key held -02 for that whole window. The census proves only the state at census time: keys, users, units, cron, setuid files and listening ports. It cannot prove that nothing was copied off, or that nothing persists outside what it looks at. Only a fresh host removes that residual. That is the operator's trade-off to make (preserve usable infrastructure vs residual risk), not Council's.
Council's recommendation: the dedicated user plus an in-place rotation is ADEQUATE for the K1 concern. The pre-rotation residual must be labelled in the packet and accepted by the operator explicitly.
