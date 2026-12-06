# Linux qualification amendment

sow: zeroemployee-SOW-187

Architect's 17 November ruling `msg-architect-arch-zeroemployee-linux-qualification-20261117`
and FINAL `ans_2afc2c4809a61606` select Linux amd64 with Node 24.19.0 for the
distribution gate. The exact installed Node and npm receipts are supplied by
`msg-zeoconnect-node24190-installed-zeroemployee-20261117`. This amendment is
source for independent review, not a passing gate, merge or deployment verdict.

The old Darwin manifest and Seatbelt profile remain unchanged. Linux uses the
additive manifest beside them: official Node archive SHA256, actual extracted
binary SHA256, npm 11.17.0 CLI hash/path, the locked Linux esbuild archive/member
witness, custody and the outer launcher identity. Node and npm must match those
bytes and be root-owned without group/other write. No environment-selected hash,
platform, scratch root or automatic registry fallback is accepted.

The Linux sandbox is **none**. Apple Seatbelt is unavailable; bubblewrap and an
admitted Linux profile are absent, and user-namespace/AppArmor behavior has not
been qualified. Architect explicitly allows this finite no-Apple-sandbox route.
Linux jobs have ordinary egress and a shared build uid. The source's owning-path
checks are application controls, not kernel filesystem isolation. npm offline
flags and JavaScript network interception/attempt receipts do not prove native
syscall or descendant-process network denial. Receipts state this limitation;
they never inherit the old claim of OS denial. No CSP, content, strict raw/parsed
output, byte-parity, fixture or mutation acceptance requirement is relaxed.

The admitted outer launcher is `interim-gate-run-v1`, SHA256
`8d28eed64f2e678313d52bda183c2da8572c2afac6b8a5a4ff08f939389435b2`.
It supplies a fresh job under `/srv/zeo-gates/work/<UTC>-<sha12>`, a deadline,
whole-session cleanup and a free-space refusal. Its checkout initially occupies
the job root. The committed `scripts/linux-prepare-and-verify.sh` wrapper uses
that exact checkout as a local clone source, creates a clean `job/source/` with
the identical head and no remote, and puts private configuration and build data
in `job/zeroemployee/`. This keeps scratch outside the qualified checkout without
a `/Volumes` shim. The wrapper is read and hashed as part of this source; cloning
with checkout hooks disabled is local gate staging, not a publishing-hook bypass.

Custody checks require uid999, canonical non-symlink owned0700 job/custody roots,
the same ext4 custody filesystem, and paths strictly below the actual job's
`zeroemployee/` namespace. Sibling jobs, retired volumes, source outputs,
overlapping paths and symlink ancestors still refuse. Media manifests retain
their approved original source paths, counts, provenance, bytes and SHA256s.
The Linux reader resolves only the already-validated rows to
`/srv/zeo-gates/inputs/<sha256>`; the custodian supplies those unchanged input
bytes, including all four sidecars. The four shared compiled archives are also
received by their original hashes. A relocation-only package receipt preserves
their source87537b1 identity; it does not claim a new pack or compilation.

From an already staged private job, the named operations are:

```sh
make linux-prepare NODE=/opt/zeo-gate-tools/node-24.19.0/bin/node NPM_CACHE=ABS_OWN_CACHE
make linux-verify NODE=/opt/zeo-gate-tools/node-24.19.0/bin/node NPM_CACHE=ABS_OWN_CACHE
```

Preparation separately stages the unchanged rich and Astro manifests/locks in
private graph directories, suppresses lifecycle scripts, checks registry origins,
and prepares the retained rollback cache. There is no root source installation.
Verification requires the same head, cache and frozen lock receipts, uses npm
offline, and runs the complete retained rich/rollback gate, original core
fixtures, filesystem/refusal tests, assertion-only mutants, slice tests, strict
TypeScript, and actual home/article HTML/local-resource checks. It never retries
an unsuccessful verify online. The explicit combined wrapper names preparation
and then verification once within one bounded job; it is not the ordinary verify
command and does not start a service.

The packet must identify the exact committed head, self-contained source bundle,
committed shell path and SHA256, unchanged media/four-archive custody inputs,
preparation network scope, deadline and expected receipts. The outer runner
records command/UTC/log hash/exit and actual parent/session cleanup. Linux child
processes remain in the outer session; application deadlines alone are not proof
of cleanup or enforced physical memory/disk limits. The archive SHASUMS signature
was not verified by the custodian; the receipt says so rather than claiming it.

The Mac mini performs no build, test suite or application gate. The repo-owned
`ZEO_GATE_VENUE=remote` source-review push switch runs only the whitespace check
and announces that exact-head remote qualification remains pending. Both source
readers and the replacement zeoconnect packet are still required. ProfRod actual
adoption, visual/interaction receiving, source integration and production
authority remain separate, with no positive verdict inferred.
