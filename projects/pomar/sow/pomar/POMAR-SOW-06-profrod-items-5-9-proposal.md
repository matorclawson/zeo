---
sow: pomar
n: 6
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
resting: HELD   # ruled, building (§9): #24 read-only source, #25 pins, #26 self-test, stacked, each GREEN, await Rod; §4.5 waits on item 1
title: "POMAR: profrod-site's backlog items 5-9 (pins in the guest, read-only code, boundary self-test, bubblewrap, the workshop receipt): guest measurements and proposals"
authority: "the elders' ruling on profrod-site's jobs (issuecomment-5843279196); POMAR-SOW-05 §9 (items 5-9 go to the elders); the operator's direction of 2026-09-26 to continue"
charter: "POMAR-SOW-01 rev 3 as posted on #728 (issuecomment-5807472116), with addendum 4 (§3b)"
requested_by: "rodriveracom/org-zeroemployeeorg#744 (PROFROD's backlog, items 5-9)"
last_head_sow_repo: "records/pomar @ 02b08e12 (on origin); base of this commit"
last_head_work_repo: "main @ 3b7a09aa379806b5edfce4f4ba1dd8009e02562e (merge of #23, on origin; make verify GREEN)"
done_when: "the elders have ruled on each proposal in §4; any build that follows is its own PR, gated by make verify on its committed tree"
restaufwand: "the elders' ruling; then one PR per ruled item, in the ruled order; item 9 also needs item 1 (POMAR-SOW-05 §7 PR 2)"
ledger:
  - claim: "#744 items 5-8 measured in a real guest as the job (uid 1000) on main 3b7a09aa"
    state: MEASURED
    commit: none
    check: "§3; evidence POMAR-SOW-06/boundary-probe-guest.log (the probe script beside it; the copied-out probe.txt's sha256 in the log)"
  - claim: "proposals for items 5-9, for the elders' ruling"
    state: RULED
    commit: none
    check: "r26 §4 (issuecomment-5847469684), §8; §9: 4.2 #24 (e6f985a6), 4.1 #25 (cf122d75, on #24), 4.3 #26 (c0d61ce0, on #25), each GREEN on its committed tree and run in a real guest; await Rod; 4.5 waits on item 1 and the proxy wiring"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Resting:** `HELD` (ruled, building: §8)

# POMAR-SOW-06 — profrod-site's items 5–9: guest measurements and proposals

## 1. Why this SOW

PROFROD's backlog (#744) has nine items:

- **Items 2, 3 and 4 have merged** as #21, #22 and #23 (POMAR-SOW-05 §9).
- **Item 1**, the Python base, waits on profrod-site's job list.
- **Items 5–9 were never ruled for Pomar.** POMAR-SOW-05 §9 said they would go to the elders.

This SOW sends them now, with measurements, so a ruling doesn't have to wait for item 1. **Nothing here is built.**

**The request to profrod-site on org-profrodai#135 is still blocked.** `zgh` refuses that repository, and adding it to the allow-list is Rod's act (#728, issuecomment-5846967564).

## 2. How it was measured

- **Where:** one attempt on the stream's development manager, built from `main` at `3b7a09aa`.
- **What ran:** the source is zero-employee `main` (pinned), and the command runs as the job user (uid 1000).
- **The probe:** a read-only shell script, `boundary-probe.sh`, sent as an input. It writes one test file in `/work` and removes it, and copies its report out through #23's copy-out.
- **Evidence:** `evidence/pomar/POMAR-SOW-06/boundary-probe-guest.log`.

## 3. What the guest is today (measured)

| What #744 checks | Measured |
|---|---|
| public network | **none.** The only interface is `lo`, with no route. A TCP connect to `1.1.1.1:443` gives `Network is unreachable`, and a DNS lookup of a public name fails (`getent` exit 2). `/etc/resolv.conf` still names public resolvers, which is inert but misleading. |
| host home and host paths | **absent.** `/Users`, `/Volumes` and `/private` do not exist. `/home` and `/root` are the guest's own. |
| secrets in the environment | **none.** The environment names are `GOLANG_VERSION GOPATH GOPROXY GOTOOLCHAIN HOME OLDPWD PATH PWD`, and none looks like a token, secret, key, password or auth. |
| code read-only | **no.** `/work` is owned by `pomar` (uid 1000) and writable: the source step chowns it (`host/Sources/PomarHostCore/Helper.swift:214`). A job with no source runs as root (`:378-381`). |
| privileges | `CapEff` 0 and `NoNewPrivs` 0. There is no seccomp filter. |
| user namespaces | **available.** `CONFIG_USER_NS=y`, `CONFIG_PID_NS=y`, `CONFIG_NET_NS=y`, `max_user_namespaces` 8509. `unshare --user --map-root-user` exits 0, and so does adding `--net`. |
| a new `/proc` in a new PID namespace | **refused.** `unshare --user --map-root-user --pid --fork --mount-proc` fails with `mount /proc failed: Operation not permitted`. **So `bwrap --proc /proc`, #744 item 8's acceptance test, would fail today.** |
| bubblewrap, uv | none |
| Python | **`/usr/bin/python3` exists.** It is Debian's, from the pinned Go image. #744 says there is no Python; there is one, but not a pinned 3.13 or 3.14. |

**Why `/proc` is refused.** The container runtime overmounts parts of `/proc` in the guest: `/proc/keys` and `/proc/timer_list` are masked, and `/proc/sys`, `/proc/bus`, `/proc/fs` and `/proc/irq` are read-only (the mount table in the evidence). Linux refuses a fresh `proc` mount in a user namespace when the existing one has locked overmounts that hide parts of it. This is the likely cause, and **it is unproven until §4.4's test runs.**

Containerization sets these lists per container: `LinuxContainer.Configuration.maskedPaths` and `readonlyPaths`, with defaults `defaultMaskedPaths()` and `defaultReadonlyPaths()`.

## 4. Proposals, one PR each, for the elders' ruling

### 4.1 Item 5: the pins, readable inside the guest

- **What goes in:** the helper copies the attempt's pins into the guest at `/pomar/pins.json`, owned by root, mode 0444, before the command is released. That is the entry's `pins`, `source` and `class`, in the result document's canonical JSON.
- **Where they come from:** the manager writes them once into the record at admission.
- **The check:** `pomar attempt pins -id ID` prints the same bytes, which is #744's "byte for byte".
- **`rootfs_sha256` is proposed as the base's hash, computed once when the base is built** and verified when it is used, not hashed at every start (the base is gigabytes). An attempt that unpacks the image instead of cloning a base records none.

### 4.2 Item 6: read-only code, per start

- **The flag:** a start can ask for `-readonly-source`.
- **What it does:** the source step leaves `/work` root-owned and not writable (`chown -R 0:0`, `chmod -R a-w`), instead of chowning it to the job. The job's writable places stay: its home, `/tmp` and `/pomar/outputs`.
- **Scope:** it is per start, not per class. CI's `make verify` writes in its tree, and would break.
- **With it:** `touch /work/x` fails and a write to `/pomar/outputs` succeeds, which is #744's acceptance.
- **Also proposed:** a class may require the job user even with no source, so a class never runs a job as root.

### 4.3 Item 7: a boundary self-test

- **The command:** `pomar smoke boundaries` runs §2's probe as a real attempt, and checks its report in Go on the host.
- **The four checks,** with #744's names:

| Check | Passes when |
|---|---|
| `candidate_cannot_reach_public_network` | no interface but `lo`, and a public TCP connect and a DNS lookup both fail |
| `candidate_cannot_read_home` | none of `/Users`, `/Volumes` or `/private` exists |
| `candidate_code_is_readonly` | with `-readonly-source`, a write to `/work` fails |
| `candidate_has_no_admin_token` | no environment name matches a secret pattern, and no file under `/pomar` is readable except the inputs and the pins |

- **The result:** it exits 0 only if all four pass, and records its report as the attempt's output.
- **Measured today:** the first, second and fourth would pass, and the third would fail until §4.2.
- **Also proposed:** point `/etc/resolv.conf` at nothing in such a guest, so the file no longer names public resolvers.

### 4.4 Item 8: bubblewrap, and `/proc` in nested namespaces

- **Two parts:**
  - **(a)** pinned `bubblewrap` debs in the Python class's base, the same way the CI base pins its packages;
  - **(b)** a class setting that runs with no masked and no read-only `/proc` paths (`maskedPaths = []`, `readonlyPaths = []`), so an unprivileged user namespace may mount its own `/proc`.
- **Why (b) is safe to ask:** the VM is the boundary; the guest holds one attempt and no secrets, and has no network.
- **What (b) gives up:** the masking is defence in depth *inside* that one guest. Without it, the job reads `/proc/keys`, `/proc/timer_list` and writable `/proc/sys` entries, all about its own guest kernel.
- **Scope:** it would be the Python class's setting only; CI keeps the defaults.
- **Acceptance:** as uid 1000, `bwrap --unshare-all --ro-bind /usr /usr --proc /proc --dev /dev true` exits 0.
- **The first step is a measurement, not a change:** one attempt with the lists empty, to prove the cause in §3.
- **The elders may prefer to rule that bubblewrap is not needed in a Pomar guest.** The VM already gives what `bwrap --unshare-all` gives on a laptop, so the workshop's receipt could record `sandbox: pomar-vm` instead.

### 4.5 Item 9: the workshop's receipt, end to end

**Acceptance:** `uv run scripts/receipts/dark-software-factory-workshop-v1.py` exits 0 in Pomar. Its receipt, which carries the digests, comes out through #23's copy-out.

**It needs:**
- item 1 (the Python base, waiting on profrod-site's job list);
- the PyPI proxy wired into attempts (after item 1);
- the lock form profrod-site chooses (the question drafted for #135);
- §4.4, unless the elders choose `sandbox: pomar-vm`.

It is an acceptance run, not a mechanism: POMAR runs it and files the result.

## 5. The order proposed

1. **§4.2, read-only code:** small, and useful to CI's future too.
2. **§4.1, the pins in the guest.**
3. **§4.3, the self-test:** it checks the first two.
4. **§4.4's measurement, then its change** if ruled.
5. **§4.5,** once item 1 and the proxy's wiring have landed.

Each is its own PR, gated by `make verify` on its committed tree.

## 6. Questions for the elders

1. Rule §4.1–§4.5, each one in or out, and the order in §5.
2. §4.4: bubblewrap in the guest with `/proc` unmasked for the Python class, or `sandbox: pomar-vm` and no bubblewrap?
3. §4.2: per start, as proposed, or on by default for the Python class?

## 7. Evidence

`evidence/pomar/POMAR-SOW-06/`:
- `boundary-probe.sh`: the probe;
- `boundary-probe-guest.log`: the attempt's status and the copied-out report, with its sha256;
- the lint log for this SOW.

## 8. The ruling (r26 §4, issuecomment-5847469684)

- **§4.1, pins in the guest: in.** `/pomar/pins.json` is root-owned, mode 0444, and the same bytes `pomar attempt pins` prints. `rootfs_sha256` is the base's hash, computed once when the base is built and never rehashed per start. A re-verify, if wanted, runs only when the host is idle.
- **§4.2, read-only source: in, per start.** It is not the Python class's default. Also in: a class may require the job user even when there is no source.
- **§4.3, the boundary self-test: in**, together with `/etc/resolv.conf` pointed at nothing.
- **§4.4, bubblewrap: out.** The receipt records `sandbox: pomar-vm`, with the self-test as its evidence. The masked and read-only `/proc` defaults stay for every class, and the measurement is not needed.
- **§4.5, the workshop receipt: in, as the acceptance run.** It needs item 1, the proxy's wiring, and PROFROD's lock form. It runs with `-readonly-source` and `sandbox: pomar-vm`.
- **The order:** 4.2, then 4.1, then 4.3, then 4.5. Each is its own PR, gated by `make verify` on its committed tree.

## 9. §4.2, §4.1 and §4.3 built: #24, #25 and #26 (2026-09-26)

Each PR is GREEN under `make verify` with the deny-list on its committed head, and each was run in a real guest on the stream's development manager. They are stacked in the ruled order, and await Rod's approval.

| § | PR | Head | Base | What was seen in a guest |
|---|---|---|---|---|
| 4.2 read-only source | #24 | `e6f985a6` | `main` | with `-readonly-source`, `/work` is `dr-xr-xr-x root root`, and `touch` and `mkdir` there are refused, while outputs, home and `/tmp` take writes; without it, unchanged; with `-class-job-user`, a start with no source ran as uid 1000 with `HOME=/tmp` |
| 4.1 pins | #25 | `cf122d75` | #24 | `/pomar/pins.json` is `-r--r--r-- root root`, and the job's append and `rm` are refused; the guest's copy equals `pomar attempt pins` byte for byte (sha256 `35bd97c8…`), with the base's recorded `rootfs_sha256` |
| 4.3 self-test | #26 | `c0d61ce0` | #25 | `pomar smoke boundaries` passed all four checks and exited 0; the report reads `routes=0`, `tcp=unreachable`, `dns=failed`, `nameservers=0` and `work=readonly` |

**Found and fixed while building:**
- **#24: git refuses the root-owned `/work`** ("dubious ownership"). A read-only repository source is now marked safe in the guest's system git config, since that ownership is Pomar's choice. A second guest run confirmed it.
- **#26: the first probe connected to a public resolver's address,** which the repository's hygiene refuses as an IPv4 literal. `make verify` was red on that commit (`4881a9e2`, never pushed). The probe now connects to an RFC 5737 documentation address and requires ENETUNREACH, which means no route covers it. It also requires no route on any interface but `lo`. The PR was opened only on the green head.
- **`resolv.conf`:** every guest now gets an empty DNS configuration, so it names no resolver (r26 §4.3).

**For the elders, one point from #25:**
- r26 §4.1 says a base re-verify runs only when the host is idle, "never on an attempt's path".
- The existing `base.Verify` (unchanged) rehashes a base on its **first use after each machine boot**, and that first use is an attempt's start.
- Should that first-use-after-boot hash move to an idle-time check, or stay as it is?

**Still waiting:** §4.5, the workshop receipt, waits on item 1 (the Python base, on profrod-site's job list, which now goes by the inbox; POMAR-SOW-05 §10) and on the proxy's wiring.
