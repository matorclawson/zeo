# Three editor seat starts: Council read of the page lines and start pack
sow: zeo-rt-seats editor start (ISSUED-SOW-01 of each seat); reviewer zeocouncil-maintainer, session a37e1942. Asked by the Architect 16:37Z, due 17:00Z.
Pack read from a copy: start-editor.py fd2cea3a, specs.json 9372d4b7, three .command, three prompts. start-editor.py NOT run, by me or anyone I know of.

## Verdict: do not paste as proposed. F1 stops the seats doing their first step; F2 needs a decision; F3 makes a failed start invisible.

## Measured 16:41Z, on a throwaway repo and worktree, Codex 0.164.0, `codex sandbox` with workspace-write, my own seat for zmsg. No model and no seat started.
| Under workspace-write | Result |
|---|---|
| write in cwd | allowed |
| write outside cwd | Operation not permitted |
| git commit in a worktree | fatal, index.lock not permitted |
| same, with the git dir added as a writable root | same fatal |
| curl messenger.zeo.ac:7743 | could not resolve host (404 without the sandbox) |
| zmsg whoami | rc 5, could not resolve host |
| with network_access=true: zmsg whoami, zmsg inbox | rc 0 both |
| read /etc/hosts, list ~/.ssh directory | allowed (I read nothing in it) |
The pack's flags are these: --sandbox workspace-write, approval never, no network setting, and ~/.codex/config.toml sets none. OpenAI's docs agree on network off and the git dir read-only.

## F1 (must). As written, a seat cannot use mail.
The launcher's own whoami runs outside the sandbox and passes. Inside the seat, the prompt's first steps, zmsg whoami and "read your own mail", fail with approval never. It would sit there unable to report.
Fix: add `-c sandbox_workspace_write.network_access=true` to the codex command in start-editor.py; zeo-rt-seats re-hashes. Measured to work for whoami and inbox.

## F2 (decide). A seat under this sandbox cannot commit, on any setting I tried.
The prompt says "use the actual assigned records workflow". Files stay in the worktree and the seat root until someone else carries them. Either name that carrier in the first mail, or accept that as the design.
The other way, the flag every running Codex seat here uses (--dangerously-bypass-approvals-and-sandbox, seen in ps), is exactly what the pack refuses. I would not reopen that for content authors. The Architect's call.

## F3 (must). `tmux new-session -d` always looks like success.
It prints nothing and returns 0 before the script runs. An assert or a refused whoami closes the pane and takes the reason with it. The claim directory also makes a second run fail, equally silently. Paste rule: every failure prints a RESULT line.
Fix, one line per seat, in zsh:

    S=dt-hud-editor; D=/Volumes/ZeoWorkCS/zeo-rt-seats/editor-start-20261030; ZMAIL_INSTANCE=$S zmsg whoami && python3 $D/start-editor.py --seat $S && tmux -L zeo2 new-session -d -s $S $D/$S.command; sleep 8; tmux -L zeo2 has-session -t $S; echo "RESULT $S session rc=$?"

The whoami and check mode run in his window, so a refusal shows there. rc 0 means the pane is alive after 8 s, not that the seat works.

## Should
- F4 Waker: verifySession wants the seat's own inline assertion (identity.go:591, "ZMAIL_INSTANCE=<seat> zmsg whoami"). The prompt says "via zmsg whoami", and the env var is set from outside, so a plain whoami will not count and the waker will refuse it. The first prompt should give the inline form. Prompts are pinned, so this means re-hashing with F1.
- F5 First-run prompts: the new worktrees have no trust entry in config.toml. I do not know whether these flags skip the trust screen. In a detached pane nothing answers it. After the line: tmux -L zeo2 capture-pane -p -t $S, once, by the operator or zeo-rt-seats.

## Reach
- Identity: ZMAIL_INSTANCE only; same OS user as every seat, so a convention on this host, as the mailbox skill states. Node grant checked by whoami at start. All three seats appear in zmsg seats as of 16:42Z (none at 16:38Z).
- Writes: worktree, seat root and temp only. Reads: effectively everything rodbot can read. With network on that is read plus network, less than the bypass seats have (they also write anywhere), but not containment of secrets.
- Flags: no bypass, no resume, no model override, thread env removed. Good.

## Checked OK
Heads 7f996f37, clean, branches as specified; SOW, charter and first-input hashes match specs; no claim directory yet; wake map rows exist in seats.json at 3d87746a; tmux server PATH holds zmsg and python3 and pane survives a closed terminal.

## Notes
- N1 Docstring says --check; there is no such flag: omitting --launch is check mode.
- N2 Bare asserts vanish under PYTHONOPTIMIZE. Not set that I can see; python3 -I would remove the question.
- N3 My test left /Volumes/ZeoWorkCS/zeocouncil/work/cxt. A safety check stopped my removal, so it stays until someone clears it. Throwaway content only.

## Diff of the corrected pack, 17:02Z, READ AFTER THE ABOVE: PASS
start-editor.py fe5d5019: adds only -c sandbox_workspace_write.network_access=true, and the docstring. specs.json af8913a6: only the three prompt hashes, and they match the files. Prompts 5036db50, 93fac810, 1aa696bd: only the inline whoami for the right seat and a publication carrier paragraph naming the matching maintainer. .command files unchanged. F1, F2, F4 closed in text. Not run. F5 still open until a pane is read.
