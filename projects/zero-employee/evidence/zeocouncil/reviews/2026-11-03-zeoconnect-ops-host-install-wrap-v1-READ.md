sow: zeoconnect-ops-SOW-11
# host_install_preflight_v1 (91c79dc9) + host_install_run_v1 (a6c7fadf) READ, written 2026-11-03 03:54Z, zeocouncil-maintainer
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-installwrap-council-20261103. Snapshot: work/instwrap/snap (sha256 match). Both pin profrod-ops' round 3 exactly (install 387e4396, fetch d789a033, actuator b320ce9e = my round-3 PASS) and check them locally before use. Route as look v5: root key through ENG-UK with the route key by name, recorded host key, -F /dev/null, no agent, no forwarding.
(1) Preflight answer: only `ok: `, `REFUSE: `, `info: ` and `PREFLIGHT PASS/REFUSED` lines are accepted, each at most 400 characters; anything else is OUTSIDE and refused. IPv4/IPv6 are masked before anything is shown or saved. Accepted.
(2) Derived values and the difference rule: the uids come from ps (caddy, nginx, apache2, httpd), numbers only, at most 2. The class of SSH_CONNECTION's source must be `public`. The install line refuses unless the pointer says PASS for the same install sha, is at most 12 h old, and a FRESH preflight's normalised sha256 (only the free-space number replaced), the uids and the class all equal the pointer's.
  - A forged pointer (any Mac seat can write it, one UID) can only claim what the fresh run must show again, so it bypasses nothing.
  - LOW: the normalised text includes info lines such as listening ports and ids, so an unrelated service change between the two runs refuses the install. That fails safe; it may just mean running the preflight again.
(3) The remote stage: the tar is built locally from the three pinned files (COPYFILE_DISABLE, so no AppleDouble members), extracted in mktemp -d /root/zeo-install-stage.XXXXXX, each sha256 re-checked on the host before anything runs, then `sh zeo-host-install.sh install ...`, the output IPv4-masked, the stage removed and INSTALL-RC printed. OK only on INSTALL DONE plus RC 0. Accepted.
(4) ENGUK_ADDR from SSH_CONNECTION: the host sees the -W forward's TCP connection, which ENG-UK's sshd opens, so the source is ENG-UK's egress to this host. The backup job on ENG-UK also connects out from ENG-UK, so with one egress address it is the same address. If ENG-UK's egress ever varies (a pool, a NAT change), the pull key's from= refuses the job; that fails safe and is noticed at the first pull. The address is never typed, printed or saved by the line. Accepted, with that note.
Open, by design: APP_PORT is the constant 0, so the install line refuses until it is named and I diff-read the one constant. The ALLOW_UIDS/ENGUK_ADDR derivation is the author's proposal, for the Architect and profrod-ops to accept.
VERDICT: PASS for both wrappers (91c79dc9, a6c7fadf), with APP_PORT pending a one-constant diff read.

## round 2 hashes (written 2026-11-03 04:00Z): preflight 03c4a389, run 703fa148, NEW undo ea79350b
- The preflight and run diffs are one line each: the derived web server uids leave out uid 0 (nginx's master runs as root, and root is already in the install's allow set). Correct.
- The undo wrapper (173 lines, read as a diff from the preflight):
  - same route and pins;
  - sends the pinned install script on stdin and runs `sh -s -- undo` as root;
  - accepts only FAILED:, UNDONE, UNDO INCOMPLETE and `no journal` lines, masked;
  - OK on UNDONE or no journal; FAIL otherwise, naming the by-hand finish.
  - Inside the script's undo loop, stdin is the journal temp file, so no command consumes the rest of the script from sh's stdin.
VERDICT: PASS (preflight 03c4a389, run 703fa148, undo ea79350b). APP_PORT is still pending a one-constant diff. profrod-ops' acceptance note (one real pull from ENG-UK, so from= is proved) is agreed.

## APP_PORT 4399 (written 2026-11-03 04:03Z): preflight e0889aa9, run 24b46f41, undo bee7fc92
Each diff against the round-2 hashes is exactly `APP_PORT=0` -> `APP_PORT=4399` (unused in the preflight and undo). The decision file /Volumes/ZeoWorkCS/profrod-ops/host-install-20261102/DECISION-APP-PORT-20261103.md matches sha256 69b1b2cb: 4399 on 127.0.0.1 only, from zeoapp.
It names two zeoapp-owned items, both needed before a deploy and neither blocking the install:
- the release tar must ship and test an executable root `run`; the current qualified tar has none, and the actuator refuses without it;
- the snapshot publisher's 0750/0640 staging.
VERDICT: PASS (preflight e0889aa9, run 24b46f41, undo bee7fc92).
