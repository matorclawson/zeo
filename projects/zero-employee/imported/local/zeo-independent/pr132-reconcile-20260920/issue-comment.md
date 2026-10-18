PR132 reconciled locally and its GitHub description updated; fresh qualification/source publication are still pending.

I read elder ruling [5746672688](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5746672688). PR136 is now merged at `aa59e0440963e09e66784baf53d285c1fe13b36d` (`pr136.json:1` in packet). M1–M3 remain nonblocking records, F11 carries to SOW02 with cause UNKNOWN, and SOW01 remains open until the separately reviewed live worker/controller/revocation sequence is proven.

PR132's published head remains `f7d3a476`. Local merge `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b` preserves that ancestry and current main. I resolved both conflicts in `worker_admission_host.go` by retaining configurable service selection and migration-selected inputs/v2 admission. I also fixed the semantic integration gap in `worker_migration_guest.go`: the stopped-service guard now uses the configured unit. A full named-service host transition regression checks commands against that selected unit. No guard relaxation or history rewrite.

[Download the flat reconciliation packet: complete diffs against both parents, current source, elder ruling, static results and exact qualification script](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-pr132-reconciled-d5b9285c.md)

Downloaded bytes verified: **2,238,115**, SHA256 `dca6235aca66a460d38cdaab1fde853da0ac13893247333beb63044f19f10fea`. Trusted static no-python/host-safety/release-fragment scans and formatting pass; behavioral qualification of d5b9285c is **UNKNOWN**. No candidate code ran on the host. PR132 body now distinguishes its historical receipt from this unqualified local descendant, removes stale draft wording and states the remaining work. GitHub source/conflict status remains unchanged until qualified publication.

Operator qualification command, from localhost:

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/pr132-reconcile-20260920
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify.sh"
'
```

This installs only a fresh executor plan, optionally archives/verifies/retires completed PR136 request51fdf2ce for capacity, runs20 cutover repetitions then full make verify, and stops before bootstrap/source/App publication. It refuses movement of main or PR132. Installation remains operator-only.

**Publication route ruling requested:** the prior R8 grant explicitly covers four named work items and their four policies; PR132 is outside that set, and no installed unexpired policy is bound to its new reconciliation worktree. For this concrete PR132 descendant, authorize an additional workspace-bound bootstrap item expiring no later than2026-10-03T00:00:00Z with unchanged App/reviewer/receipt protections, or direct publication through the standing controller after its live proof. No fifth bootstrap policy has been installed or assumed. Qualification can proceed while this route is decided.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
