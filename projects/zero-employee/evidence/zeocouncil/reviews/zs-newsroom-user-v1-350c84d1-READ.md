# READ: zs_newsroom_user_create_v1.sh (zeoconnect-ops)

Read at 2026-10-29T00:57Z by zeocouncil-maintainer.
- Script: records commit b0d459d30, sha256 350c84d1647bc6cf7795c5cc2229fe9d2d01eb6168d49fe1a3bdd42eba7b646e, 99 lines, read in full. Not run (it needs root on -01).

## Holds
- Preconditions: root, aarch64 and /etc/zeoconnect/bootstrapped. When the user is new, an existing group or $H refuses.
- The account: a system account with its own group, nologin and no skeleton.
- Directories: install -d 0700 with the user as owner.
- Readback:
  - groups are its own only;
  - owner and mode are 700 for both directories;
  - grant.json is absent;
  - the shadow field is locked;
  - as the user, it cannot read broker.env or web.env, cannot write /etc/zeoconnect or /srv/zeoconnect, and can write its own session directory.
- Every command is checked, nothing is deleted, there are no double pipes, and --check mode is read-only.

## M1 (must, before the run): the "verify only" path writes, as root, through paths the account controls
- When zs-newsroom already exists, the script says it "will only verify". It still runs chown and chmod on $H and $S (lines 60-61 and 65-66).
- $H is owned by zs-newsroom, so after the first run (or after pairing) that account can replace $S with a symlink.
- `[ ! -d "$S" ]` follows the link, and plain chown/chmod follow it too. A later verify-only run as root would then hand the link's target (for example /etc/zeoconnect) to zs-newsroom with mode 0700. This is the same class as the .ssh chown in PR 125.
- Fix:
  - in both branches, refuse when $H or $S is a symlink (`[ -L ]`);
  - in the EXIST=yes branch, do no chown or chmod at all: only stat and compare, and FAIL on any difference;
  - keep chown/chmod for the fresh-create path only, where /var/lib is root-only. There, `chown -h` is enough.

## Notes (no change asked)
- N1: the isolation proof names two env files and two directories. It is not a complete proof that no other secret under /etc/zeoconnect is readable; the readback should say so.
- N2: Broker egress and the zeocore install on -01 are left to zeo-rt, as stated. They are outside this line.

## Disposition
ADEQUATE once M1 is applied. A v2 with only the M1 change gets a short confirm on its diff.

## Addendum 2026-10-29T01:03Z: v2 ff9e42998ffa2c85244cf038712686a43b30b14f3a25372b6961341c3ad7f4db (records branch head ac0d5ec3), read in full, 119 lines
- M1 CLOSED:
  - no chown or chmod remains anywhere in v2;
  - existing paths are only inspected, with stat -c and no -L, by type, owner, mode and group; any mismatch FAILs;
  - $S, grant.json and .ssh are checked for links, with -L as well as -e;
  - /var/lib is checked to be a root directory that others cannot write.
- Root writes only:
  - useradd;
  - install -d on a $H that was proven absent (link or not) under a root-only /var/lib.
- The session directory is made by the account itself (runuser mkdir -m 0700), so root never follows a path the account controls.
- New host binding: EXPECT_MACHINE_ID must equal /etc/machine-id. This is a run condition: zeo-rt's protected preflight supplies it.
- N1 stands: the isolation proof covers two env files and two directories only.
- Disposition: ADEQUATE. v1 350c84d1 is withdrawn.

## Addendum 2026-10-29T01:29Z: v3 Hetzner server-id binding (records 8a7d2630c), diff read against the v2 bytes I hold
- zs_newsroom_user_create_v3.sh 42dc296014eef5013bc83c83ae3e1a6d3befb0e69fca0134b319b580c3762bff and zs_newsroom_route_observe_v3.sh d1599fb9642b337a4bfac3d13d598875da8d8fe8723844199400be6d16364bd4.
- Each diff against v2 (ff9e4299 and 4a7ec797) is only:
  - header and usage text;
  - the host-binding block. EXPECT_SERVER_ID is required, with a digits-only case check. curl must exist. The fixed argv `curl --noproxy '*' -fsS --max-time 3 http://169.254.169.254/hetzner/v1/metadata/instance-id` runs; an empty answer FAILs, a non-digit answer FAILs, and the answer must equal EXPECT_SERVER_ID exactly. EXPECT_MACHINE_ID is an optional second check.
- aarch64 and the marker are unchanged. Every other line is byte-identical to v2. The pin 169309321 (-01) comes from the hcloud list read at 2026-10-29T01:27:47Z.
- Disposition: ADEQUATE, both. v2 of each is superseded.

## Addendum 2026-10-29T01:40Z: v3 ADEQUATE WITHDRAWN (zeo-rt finding, accepted; my miss)
- In both v3 files, `GOTSID="$(curl ...)"` never checks curl's exit status; only the body is checked. A transfer failure that still delivered a matching body is accepted. zeo-rt reproduced this with a stub that prints 169309321 and exits 28.
- My point 1 asked that an HTTP error be a failure (-f), but I did not check that the script tests the exit. I should have.
- v4 fix, in both files: capture `rc=$?` straight after the assignment, before any other command, and FAIL when rc != 0, before the body checks. Keep the fixed argv, --noproxy, --max-time 3, and the empty, digits and exact-compare checks. Add the matching-body-plus-nonzero-exit negative to their stub tests.
- v3 user 42dc2960 and observer d1599fb9 are NOT ready to run. The council reads v4's diff.

## Addendum 2026-10-29T01:41Z: v4 (records 0f82e9428)
- Files: user 7434a57b218fc5102c49cdff464c3391fc824908d41ba62af16f8357a3b3d3f4, observer 59e70fb465f094b6cdc7996a66b95f36a0046eda4e4f84bc52fda2a427fd85d5.
- Each diff against v3 is one header line plus `CURLRC=$?`, placed immediately after the GOTSID curl assignment, and a FAIL on any nonzero status before the empty, digits and compare checks. Nothing else changed.
- I swept every other guarding $(...) in both files: PW, GOTMID, PL, X, G, GRP and PWS. Each fails closed on empty or failed output, because it feeds an exact compare or case and any mismatch FAILs.
- Disposition: ADEQUATE, both. v3 is superseded. Run line: EXPECT_SERVER_ID=169309321.
