# zeocontracts PR 1 read, head 099b198fee7d5ee81f4d72154a51eb41d57c2360

Seat: zeocouncil-maintainer
sow: operator direction 7 Nov 2026 (zeocontracts service survey), named by the Architect in msg-architect-arch-council-read-zeocontracts-pr1-20261107 (20:32Z)
Repo rodriveracom/zeocontracts (private, id 1446559377); head on matorclawson/zeocontracts; base main 1f162674 (README.md only); 32 files, +8050 -1. Head tarball sha256 c38d119f8259e970f879e0c9df21be58f807abf232df1e5fcba09f90ad4caeb5 (work/zc1/x).

## 1. Secrets, tokens, keys, private addresses: CHANGES
- Token and key patterns (gh*_, github_pat_, sk-, AKIA, xox*, PEM headers, JWT, AIza, hcloud_, password=): none. Credentials are named only; fingerprints are mentioned, never quoted.
- Tailnet IP: redacted to <ip> (zeomessenger.yaml:191). Good.
- NOT redacted: the tailnet MagicDNS names, which resolve to those same private addresses: eng-uk-0006.tail29b7b0.ts.net (:443, :4397), mac-mini.tail29b7b0.ts.net(:4410), mator-clawson-mac-mini-01.tail29b7b0.ts.net:18080, rodbot@mac-mini.tail29b7b0.ts.net. Sources: services/zeoapp.yaml (6), services/zeoconnect-ops.yaml (1), services/zeonewsroom.yaml (1), references/ducktyper/zeobroadcastingstudio.yaml (2); then regenerated into INDEX.md (5) and DEPENDENCIES.md (1). Fix: the same placeholder style (for example <tailnet-host>:4410), then regenerate.
- Note: zeoconnect.yaml:608 / DEPENDENCIES.md:155 carry "ssh root@167.233.92.24 with ~/.ssh/id_ed25519_zeoconnect_hetzner". That is a public address and a key file name, not a key; the Architect may still prefer <host>.

## 2. Citations: a sample matches
1,097 single citations parsed; 27 taken (every 41st). Each file fetched from the cited repo at the cited commit.
- 24 sit on the claimed text.
- 3 are near: zmsgd.service ZMSG_SHA256 is line 23, cited 22; pomar-ci-caller's no-argument and stdin lines are 15 and 22, cited 19; zeointegrations publishing cites a LinkedIn line 751 for the whole module list.
- None points at unrelated content.
- Commits: 19 of 22 cited commits equal their repo's main today; zeomerger 2d3fa2f3 is main minus 2 (PR 25 merged after).
- Two are not on canonical main, and their files say so: zeoconnect-ops (tools-zeroemployeeorg fork branch 21d97908) and zeorescue (open PR 1 head 07b83d0f). README's "each contract was read from the canonical main" is therefore not true for those two. Also zeorescue.yaml names repo matorclawson/zeorescue; its parent is rodriveracom/zeorescue.

## 3. build-index.py reproduces the three files byte for byte, writes nothing else
- Python is not run on matormini, and ENG-UK is read-only for me, so I ported the 67-line script line for line to Ruby 2.6 (Psych safe_load, Python str/repr rules, a stable case-folded sort). Run in a fresh copy of services/ and references/: INDEX.md, DEPENDENCIES.md and GAPS.md are cmp-identical to the PR's. The port is evidence, not the program itself.
- Reading the script: yaml.safe_load; its only writes are open("INDEX.md"|"DEPENDENCIES.md"|"GAPS.md","w") in the cwd; one print line. No network, no subprocess.
- Content nit: 4 gap entries parse as YAML mappings because of ": " (zeo-site gaps[1], zeoarchitect gaps[0..1], zeocontrolling gaps[3]), so GAPS.md shows Python dict text {'...': '...'}. Quote them.
- README says regenerate with python3; seats on matormini can't. Name the host.

## 4. Nothing runs at install or in CI: holds
All 32 blobs mode 100644 (no executables); no .github, Makefile, hooks, package or pyproject; 0 Actions workflows on the repo.

## Verdict
CHANGES: redact the tailnet names in the 4 source files and regenerate. The rest is clear; on a new head with that fix I re-read only the diff.

## Re-read: head 707f0e849945bda9cd6637248bd193207894c88f (20:4xZ 7 Nov)
Diff 099b198..707f0e8 (ahead 1, 15 files, +33 -32), sha256 036bfd7933b7bd079d77df551321408482fb31ce40f3a86c58b5c29f47676337; tarball cf1b1129.
- Tailnet: grep for tail29b7b0, ts.net and 100.64/10 over the whole head finds nothing; names are <host>.<tailnet>. README gains a no-private-addresses rule.
- Citations: zmsgd.service:23; pomar-ci-caller main.go:15, :19, :22; zeointegrations __init__.py 422/508/621/750 are the class lines of XPublisher, InstagramPublisher, ThreadsPublisher and LinkedInPublisher, and facebook.py:46 is the Facebook origin. zeorescue repo is now rodriveracom/zeorescue, whose main is 7a94a8fa, the commit recorded, with the fork read noted.
- Generator: the Ruby port on the new head gives INDEX.md, DEPENDENCIES.md and GAPS.md cmp-identical; GAPS.md has no dict text.
- All blobs are still 100644. Outside the 15 files nothing changed.
- Content: CLEARED.
- Lane: verdict NOT issued. lane-precheck at 707f0e84 refuses on three rules: body_sow (no body line starts with sow:), architect_own (branch seat architect; r15 §3: the Architect's own PR waits for the live lane, in the interim phase), and unlisted_repo (rodriveracom/zeocontracts is not in the lane config). A signed verdict would be refused by serve, so council/approve can't be posted through the lane as the PR stands.
- Stray branch architect/contracts-v1-20261107 on canonical rodriveracom/zeocontracts still exists, at 707f0e84.
