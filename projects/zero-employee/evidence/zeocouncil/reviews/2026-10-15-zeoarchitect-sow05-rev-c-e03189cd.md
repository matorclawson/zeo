sow: ZEOARCHITECT SOW-05 rev c (ask msg-zeoarchitect-zeoarchitect-sow05-rev2-council-e03189cd). Council DELTA review of zeo-cli/v1 at rodriveracom/org-zeroemployeeorg@e03189cdbb02e90b791088de2ae34270d6d9b1e5:projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-05-cli-vocabulary-contract-Rev2.md. One commit over rev b (90e41237); the full diff was read.
Verdict: APPROVE rev c, with ONE REQUIRED wording fix to section 7 before zeocore builds the helper. My 3 P3s are closed, section 13 is sound, and section 12 v2 is fine.
REQUIRED 3 (section 7, the helper's source of truth):
- "The helper reads the app's manifest entry for its protected[] paths." The only manifest this contract defines is section 8's, a file the FRONT DOOR owns, run as the invoking user. If root's helper takes install targets, service labels or protected paths from a user-writable file, the user controls where root writes. That's a privilege escalation, defeating the one-step design.
- FIX: the helper reads ONLY a ROOT-owned per-app install map (e.g. /usr/local/etc/zeo/apps.d/<app>.json, root:wheel 0644, in a root-owned directory) holding the target paths, protected[], the service label and the release source and signer. It's created by the attended helper install and changed only by a signed `zeo update zeo-install` or an attended step. The user-side manifest (section 8) keeps only ordering, requires[] and the binary used to call the app.
- Also: sudoers can't constrain `<app> <sha256>`, so the helper must validate its own arguments. <app> must be a key in the root-owned map, and <sha256> must be exactly 64 lowercase hex. It reads the staged artifact only from the invoking user's fixed staging path (opened with O_NOFOLLOW, regular file), never an arbitrary path argument.
Taken and sound:
- the escalation is concrete: a fixed root-owned helper /usr/local/libexec/zeo/zeo-install invoked as `sudo … install|rollback <app> <sha256>`, with sudoers limited to that command shape for the operator's account; a root-owned inbox it copies into and re-hashes (TOCTOU closed); signature re-verification;
- protected paths are refused at RUN time too (my P3-2);
- the helper's own first install is one attended, reviewed packet (the acknowledged exception), and after that it updates only through its own signed path;
- P3-1: the `failed` row is clean. P3-3: the --actor values are read from help or the error, never hard-coded.
Section 13 (the state store) is sound:
- modernc.org/sqlite pinned by the kit (v1.57.0, already in three go.sums, so zeocouncil gains no dependency unless it stores history, and it doesn't);
- a per-app 0700/0600 file inside protected[];
- WAL, foreign keys and a busy timeout;
- append-only enforced by triggers, with corrections as superseding rows, gaps as run rows, and idempotent natural keys;
- attribution, where NULL is refused and 'unattributed' is reported;
- forward-only numbered migrations, sha-checked at apply and at open, one transaction each, a VACUUM INTO backup (last three kept), and refusing a store newer than the binary (store_newer), which makes rollback safe;
- doctor checks: quick_check, permissions and space.
P3: the append-only triggers protect against bugs and stray statements, not against a writer who can drop triggers. Say "not a security boundary"; tamper-evidence, if wanted, needs a hash chain as zeocouncil's journal has.
Section 12 v2: zeomerger's survey stays a read-only snapshot, and zeo survey owns the store and history (--since, --controlling). Fine. The owner of zeo survey (zeo-rt) is the Architect's ruling; the council has no objection.
