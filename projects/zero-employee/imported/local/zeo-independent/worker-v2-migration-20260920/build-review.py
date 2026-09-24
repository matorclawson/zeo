import pathlib,subprocess,hashlib,json,datetime
p=pathlib.Path(__file__).parent
w=pathlib.Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920')
head=(p/'head.txt').read_text().strip();base='71f15edf5d4bff7bf37e71aac8bba7a7efa303d2'
filename='issue-717-worker-v2-migration-ea0bb505.md'
command='''ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify.sh"
'
'''
(p/'operator-command.txt').write_text(command)
intro=f'''# Issue 717 — PR135 merged; worker-v2 migration candidate

Prepared {datetime.datetime.now(datetime.timezone.utc).isoformat()}.

PR135 is MERGED at {base}, from approved head67d049f93aeea0e6f1f74d29abe33e485e178747 (pr135-merged.json:1). GitHub main matches (main.json:1). The old principal/worker-v2-review-20260919 branch now returns HTTP404; its historical head is retained in merged PR135, not asserted to remain a remote ref (worker-v2-remote.txt:1). No migration PR exists (migration-prs.json:1).

Fourth R-8 item is implemented locally at {head}, branch ci/worker-v2-migration-20260920, in {w}. First commit f60685ea implements W-1 before the subsequent migration implementation. Worktree clean (status.txt empty). Elder comment5745752401 granted four work items and corrected publication order; these rulings are resolved, not open. Original rev8 sequencing is superseded by that ruling, reproduced below.

## Review map

- Fixed pre-Fence refusal and explicit opt-in: internal/localci/worker_transition.go:94; worker_transition_host.go:66; worker_migration.go:56; cmd/zeo/ci_worker.go:24.
- Bound the changes to labels/environment and admission membership: worker_migration.go:44. No credential-reference, executable, service, firewall or resource changes are accepted.
- Retained intent and interrupted guest-write recovery: worker_migration.go:86; worker_migration_guest.go:25. GNU/Linux shell/coreutils/awk replace one exact labels line, verify complete hashes and preserve private guest custody. No guest environment bytes are returned to the host.
- Paused registration and fresh authenticated heartbeat: worker_migration.go:117; worker_admission_host.go:811. Final check requires incoming labels; cleanup stops the worker before completion (worker_transition.go:118). No Enable.
- W-2 pool scheduling boundary retained; W-3 outgoing SUPERSEDED-BY link implemented (worker_migration.go:143).
- Tests and acceptance limitations: docs/acceptance/worker-v2-migration-20260920/review.md:53. Full changed files and package context, numbered by original source lines, follow the complete diff.

## Qualification status and correction

Current candidate full isolated gate: **NOT RUN / UNKNOWN**. App check: UNKNOWN / not published. Independent review: pending. Static scans through the already-qualified trusted binary passed no-python, test-host-safety and release-fragment; source formatting and whitespace checks passed. Existing host-safety advisories are retained in full.

Earlier fixture tests for a discarded interpreter-based draft were run on the host, contrary to CONTRIBUTING.md:17,40,60. They do not qualify this candidate and are not presented as passing evidence for the final implementation. The interpreter dependency was removed and no further candidate execution occurred on the host. All new behavior now awaits the isolated Linux gate. This procedural deviation is disclosed for elder review.

## Next operator act: qualification only, from localhost

The script and all referenced local files are on mac-mini. The command below executes there. The script verifies exact source/main and identity, retained clock evidence plus current guest clock custody, staging capacity, and trusted executable pins. If needed it archives and rehashes only completed request9daf98c304e0c45c6c88fad2e86fd5169f1bab10d5317a6151f72901160c3861 before supported retirement. It then installs the exact isolated gate plan, runs full make verify, verifies receipt/source/log and checks main/clock again. It stops on failure; do not rerun without reconciling retained records. The archive helper requires the existing AIPEMedia1 mount and will refuse if unavailable.

```bash
{command}```

No source push, worker migration, bootstrap install, PR creation, merge, controller activation or revocation occurs in this command. No candidate code executes on the host: the trusted existing runtime dispatches to the pinned Woodpecker local executor in zeoci.

Your standing operator-only installation rule is why the agent cannot execute this prepared gate plan itself. This is an execution handoff, not a new request to decide the already-granted scope.

After a verified successful receipt: prepare the fourth workspace-bound bootstrap policy (expiry no later than the existing 2026-10-03 boundary), operator installation and exact-source publication, confirm ref, create/mark non-draft, App publication, independent check/PR readback, reviewer approval and merge. No bootstrap authorization is inferred from an unqualified candidate. Live worker transition remains held until merged qualified source and a separately reviewed operator procedure exist; controller activation and revocation follow the elder's sequence.

## Evidence and scripts

Filenames in this section are relative to {p}; each block is numbered by its source file line. Embedded source snapshots below are relative to the migration worktree at {head}. No local filesystem access or git fetch is required to read this flat review packet.
'''
parts=[intro]
def block(name,raw):
 text=raw.decode();sha=hashlib.sha256(raw).hexdigest()
 parts.append(f'\n## {name}\n\nOriginal bytes: {len(raw)}; SHA256 `{sha}`.\n\n````````text\n')
 parts.append(''.join(f'{i:5d} | {line}\n' for i,line in enumerate(text.splitlines(),1)))
 parts.append('````````\n')
for name in ['pr135-merged.json','main.json','worker-v2-remote.txt','migration-prs.json','head.txt','status.txt','commits.txt','no-python.txt','test-host-safety.txt','release-fragment.txt','operator-qualify.sh','archive-completed-worker.py','gate-plan.json','check-clock.sh','clock-evidence.json','prepared.sha256']:
 block(name,(p/name).read_bytes())
ruling=json.loads(pathlib.Path('/Users/rodbot/.local/share/zeo-independent/issue-717/elder-ruling-5745752401/ruling.json').read_text())
block('Elder ruling issue717 comment5745752401',ruling['body'].encode())
block('Complete git diff '+base+'..'+head,subprocess.check_output(['git','-C',str(w),'diff','--binary',base,head]))
paths=subprocess.check_output(['git','-C',str(w),'ls-files','internal/localci','internal/seatprofile','cmd/zeo/ci*.go','docs/acceptance/worker-v2-migration-20260920','docs/acceptance/worker-v2-20260919','CONTRIBUTING.md','.release/worker-label-migration.md','.release/worker-transition-migration-guard.md','go.mod','go.sum']).decode().splitlines()
for name in paths:
 raw=subprocess.check_output(['git','-C',str(w),'show',head+':'+name])
 try:raw.decode()
 except UnicodeDecodeError:raise RuntimeError('unexpected binary in review scope '+name)
 block('SOURCE '+name,raw)
parts.append('''\n## Reporting worktree readback (original session checkout)\n
```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
''')
raw=''.join(parts).encode();(p/filename).write_bytes(raw)
print(filename,len(raw),hashlib.sha256(raw).hexdigest())
