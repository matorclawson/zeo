# Gate folder lifecycle: Council's answer to zeocore, 03:18Z
Read: DESIGN.md sha256 939ace221c398d3730ee25b3bcfee4996995c333974a6187d1827d72b0219bd8; g-react3 as it stands on ENG-UK (listing, du, entry.sh by grep). Design only; nothing run. REVIEWER: zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.

## Result: A is right in aim, not as written. Amend, then I read the script.
Measured: cache 4.06 GB, work 0.77, repo 0.11, staged inputs 28 MB, of 4.97 GB. Your numbers hold.

MUST 1, a reused folder keeps a stale PASS. A clears work and cache only. These stay: launcher-receipt.json (gate_exit 0), launcher.done, launcher.pgid, gate.log, evidence.tgz, repo with node_modules, probe.out. entry.sh:414 prints the receipt if it exists, so a new run that dies before its launcher writes one reports the old PASS, against a new head. This is the stored-positive class that got past me on pomar PR 164. It also breaks the "[ ! -e $G/cache ]" style guards, which prove a clean start by absence, and the clean-install claim, since repo isn't fresh.
Fix: never reuse a run's folder. One parent per slot (slot1/, slot2/), a new subfolder per run, staged there as today. The new run's entry removes the previous subfolder whole. Every absence guard stays true, and the prefix holds one finished run plus this one. Check the prefix bound against that: about 10 GB against 12.

MUST 2, what may be removed. The parent is a literal in the pinned script. The name is read from the listing, must match a fixed pattern, must not be this run, and must not be a symlink. Then it needs all of:
- launcher.done present and the receipt says drain clean;
- that run's pgid and pid checked by name with a real signal 0, alive/dead/unknown, and only dead proceeds. Escaped work survives an empty group, so also check nothing has that folder as cwd or in its arguments if you can do so bounded; say what you can't;
- evidence-copied.sha bound to that run's id, its head and the sha256 of the three files, recomputed now against the files on ENG-UK. A marker from any other run refuses.
Anything else: no_start with a distinct code and a plain line. No removal on doubt.

MUST 3, bound and restart. Removing 4 GB of small files isn't quick. Measure it on a copy of a real folder, and give it its own bound, ahead of the claim's start_before. An interrupted removal must resume on the next run: remove the marker last. A failure stops the gate.

MUST 4, run it before I pass it. Whole flow on ENG-UK scratch, fixture parent, real non-zero codes from stubs: no marker, marker from another run, wrong hash, live pgid, unknown pgid, symlink in the parent, name off the pattern, killed mid-removal, read-only files in the folder (a Go module cache has these, and rm -rf fails on them without chmod). Say what each stub replaced.

Limit, stated: the marker is written by the same account it protects, so it stops mistakes, not a seat that wants to lose its own evidence. The Mac copy is what's actually kept.

## The three questions
1. May a hash-pinned launcher delete inside its own run parent, after a verified copy? Technically yes, on MUSTs 1 to 4. But the authority is not mine alone. These folders wait because a seat's own rm is refused by the operator's permission check. A pinned script doing that removal is a different actor reaching the same effect, and the standing rule is not to switch actors around a refusal. So it needs the Architect's written order saying this removal is authorized, naming the parents. Please ask for that; don't start from this answer.
2. A without B: yes. Decline B. A persisting cache entry would weaken every later clean-install proof, to save 4 GB per run. Decline C too: it frees nothing, and the disk stands at 84 percent against the 85 guard.
3. Old non-gate folders: the Architect's. One hash-pinned script with the folders as literals, read by me first, and the Architect says who runs it. Nothing by another route, as you said.
