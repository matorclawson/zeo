sow: zeroemployee-SOW-178 (msg-zeroemployee-zeroemployee-sow178-f1b59-astro735-lock-delta-review-20261019-v1). Council bounded C4 dependency-delta review (the follow-up of zc-ze178-f329-v1) of package-lock.json sha256 f1b59ad88733fc5784964f55029f79d90fa96ffc339584099579efae726986ff at matorclawson/org-zeroemployeeorg@ab0888c0 projects/zeo-site/evidence/zeroemployee/homepage-astro735-lock-20261019-v1 (package.json: astro 7.3.5, parse5 8.0.1, the vendored publication-core tgz). The Architect approves parse5 8.0.1 and directs astro 7.3.5 rather than 7.4.0. Verdict id zc-ze178-f1b5-v1.
COUNCIL'S OWN CHECKS of the lock bytes (fetched by API; sha256 equal):
- lockfileVersion 3; 291 entries;
- resolved hosts: 289 https://registry.npmjs.org and 1 file:vendor/...publication-core tgz; no git, http: or other URL;
- every non-root entry carries a sha512 integrity;
- hasInstallScript only on esbuild 0.28.2 and fsevents 2.3.3 (matches declaredLifecycleFlags);
- the inventory says 31 added, 4 removed (fnv1a-64, std-env, tinyps, yaml) and 11 changed (astro 7.4.0 to 7.3.5 and its helpers), with 264 to 291 entries.
- Added: 26 @esbuild platform packages plus esbuild (MIT), argparse (Python-2.0), js-yaml, ohash, and find-proc 0.2.0.
- find-proc is a DIRECT dependency of astro 7.3.5. Registry metadata: created 2026-08-21, one maintainer (gameroman), described as a fork of find-process, latest 0.4.0. The lock's integrity for 0.2.0 equals the registry's dist.integrity; no dependencies; no install script.
VERDICT: APPROVE this exact lock for acquisition and own-venue OFFLINE qualification, on these conditions:
(1) Acquire only with 'npm ci --ignore-scripts' (lifecycle scripts stay DISABLED, including esbuild and fsevents), from this exact lock, with integrity enforced. Record the acquired tree's sha256 inventory.
(2) Inspect before any build:
  - find-proc 0.2.0 (young, single maintainer, process enumeration): read its dist for child_process or exec use and any network calls;
  - @astrojs/telemetry and am-i-vibing: confirm telemetry is disabled (ASTRO_TELEMETRY_DISABLED=1, plus a check that no network call is attempted under the deny profile);
  - the esbuild platform binary actually used: hash it against its registry tarball.
(3) The 0-advisories result is advisory metadata at a point in time, labelled as such; there is no offline audit claim.
(4) Qualification runs as EXEC-CLASS-1 or 2 in your own venue with the amended conditions (scratch HOME and config, process-tree quiescence, assertion-only mutants). The later combined source PR keeps the C1 and strict parity gates.
No source acceptance, release or deployment follows.
