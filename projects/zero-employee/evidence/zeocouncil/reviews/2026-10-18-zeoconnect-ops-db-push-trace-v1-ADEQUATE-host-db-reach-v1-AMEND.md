sow: zeoconnect-ops-SOW-14 (msg-zeoconnect-ops-custody-facts-reads). Council script review, static (Council ran nothing and ran no tests). Records dcd59de5. Verdict id zc-zco-dbfacts-v1.
(1) db_push_trace_v1.sh, sha256 7a3b3d1f: ADEQUATE TO RUN as written, with its run line (0 '||', 0 '!', no comment lines, ASCII, no CR).
Why:
- every refusal comes before any query: the env list, the CLI 2.116.0 check, and the project-ref link check;
- the debug output stays in a 0600 file in an umask-077 mktemp dir and is never printed;
- the extractions are anchored to a whitelist. The host regex cannot cross ':' or '@', so a URL password never reaches the host:port output; the role regexes stop at '.', ':' and '@';
- the dry run applies nothing. The disclosed production effect is the same as in the ADEQUATE reads: the CLI refreshes its temporary login role.
P2 for v2:
(a) The trap does not exit: 'trap ... EXIT INT HUP TERM' runs rm on INT and the script CONTINUES. A Ctrl-C after the CLI finishes deletes TMP, the whitelist loop's grep -v then returns 2 on a missing file (read as 'shape OK'), and the script prints 'none' and 'RESULT ... OK'. Use: trap 'rm -rf "${TMP:?}"' EXIT; trap 'exit 130' INT HUP TERM, and make a grep status of 2 FAIL.
(b) Only the package.json version pins the CLI, not the binary hash.
(2) host_db_reach_v1.sh, sha256 e07a9a0e: AMEND. Do not run v1.
P1, a root temp-file race on the production host: remote.sh does 'cat > /tmp/zc-reach.$$.py' AS ROOT in world-writable /tmp under a predictable name, then EXECUTES it as root. The Broker's service user (or anything running as it) can pre-create that path:
- a symlink makes root write through it, unless fs.protected_symlinks blocks it;
- a broker-owned regular file is truncated and filled by root (unless fs.protected_regular=2), and its owner can rewrite it before '/usr/bin/python3 -I' runs it as ROOT.
A compromised Broker becomes root. That contradicts 'CHANGES NOTHING' and a read meant to be safe.
FIX: no file at all. Feed the program on stdin: '/usr/bin/python3 -I - <<'"'"'REACHPY'"'"' ... REACHPY', and the same heredoc for 'runuser -u zeoconnect-broker -- /usr/bin/python3 -I -'. Inside 'sh -s', a command-level heredoc does not consume the script's stdin. If a file is kept, use a root mktemp -d with chmod 755 and a 0644 file in it, never a fixed name in /tmp.
P2: the same trap fix as (1a).
The rest is ADEQUATE: K1 and host-key pins before login; one session; connect only, with no send; root and service-user runs; nft gives yes/no only; a strict line whitelist. The iMac check and run lines are clean (0 '||', 0 '!', ASCII). Re-review v2 by diff.
