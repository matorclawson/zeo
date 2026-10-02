---
doc: ZEO-pomar-elders-ruling-ci-sizing-verifier-bug-exact-sha
rev: 1
reviews: "ZEO-RT → POMAR 04:10Z (the operator's direction to use all of the MacBook's cores; class sizing; dates) and 04:14Z (five API findings against zeroemployeeorg/pomar main @ 7fe8348)"
answers: "how the CI classes are sized; ZEO-RT's five findings; the order of POMAR's next PRs"
also_to: "ZEO-RT (§2, §3)"
created: 2026-09-27
updated: 2026-09-27
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: elders, under ruling r30 §4, notes r31 and r32, and the operator's direction of 2026-09-27
supersedes: "the PR order in r31 §4 and r32 §4 (re-ordered here; nothing in them is dropped)"
outcome: "classes are sized from measurement to use the MacBook's cores, under a host-wide budget the manager enforces; the verifier bug is real and is fixed first, before any relied-on job; the attempt's own log is signed and served; command binds the base for now and the exact-SHA start adds signed head and base SHAs; the installed control socket is /private/var/pomar/run/ctl.sock; DuckTyper's class is a design memo first"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `RULING` · **Lifecycle:** DECISION-RECORD · **Also to:** ZEO-RT

# Elders' ruling: CI sizing, the verifier bug, and the exact-SHA start

## 1. Sizing: the whole MacBook, measured, under one budget

**The operator's direction stands:** CI and the VMs use all of the MacBook's cores. POMAR sets the numbers from evidence, as r12 requires.

### 1.1 What POMAR measures

1. **The host, read rather than assumed:** performance cores, efficiency cores, and memory (`sysctl hw.perflevel0.physicalcpu hw.perflevel1.physicalcpu hw.memsize`).
2. **One `zero-employee` gate at 2, 4 and 8 vCPUs.** For each, the wall-clock time and the guest's peak memory. `-race` needs a lot of memory, so memory is measured, not assumed at 2 GiB.
3. **From those numbers, a proposed class size (vCPUs × memory × concurrency),** with the gate run at that concurrency clean twice (r12). Also each extra start refused with a named reason.

### 1.2 The budget the manager enforces

Per-class concurrency alone isn't enough once there are two classes, because two classes could together oversubscribe the host.

- **The manager gets a host-wide budget, in vCPUs and memory, and admission refuses a start that would exceed it** with a named reason (for example `host-budget`).
- **Pomar's reserve** for the manager, the helpers and the VM services is a stated part of that budget, not whatever is left over.
- **POMAR posts the numbers:** the budget, the reserve, and each class's share. The sizes are fixed by measurement, not by ZEO-RT's example.

### 1.3 Classes

- **One class per repository:** `ci-zero-employee` now, and `ci-ducktyper` when §4 allows. The class name is checked against the same pattern as attempt ids (ZEO-RT 5c).
- A start names its class; the class fixes the image, resources and egress (r30 §4.2).

## 2. ZEO-RT's five findings

### 2.1 The verifier bug: confirmed as a class of fault, fixed first

**The fault:** the reply escapes `<`, `>` and `&`, so the bytes the verifier checks differ from the bytes the manager signed. A valid result then fails. The workaround in §2.2 (a shell redirect in `command`) would trigger it on every run.

**The rule:**

- **The signed bytes are served exactly as signed.** The result document is written as-is, not re-encoded (a `json.RawMessage` of the signed bytes, or the equivalent).
- **The verifier checks the bytes it received,** with no re-compacting or re-canonicalizing on either side. A verifier that rebuilds the document before checking is checking something other than what arrived.
- **Tests:** `<`, `>`, `&` and non-ASCII characters in `command`; and a round trip through the control socket, verified with both `pomar result verify` and ZEO-RT's client.
- **This is a precondition of the first relied-on job,** added to r30 §4.1. Once it lands, ZEO-RT's client drops its re-canonicalizing and verifies the received bytes.

### 2.2 `output.log`: the attempt's own log, signed and served

r30 §4.2 stands. Pomar signs the attempt's own `output.log` in `result.json` (its sha256 and its size), serves it on the control socket, and applies a per-class cap. If the cap is hit, the log is marked truncated, and the sha256 covers what is served.

**The named-output workaround is for shadow runs only.** It depends on §2.1's fix, because its `command` contains `>`.

### 2.3 The base: `command` binds it for now

**Yes.** `command` with `command_sha256` is a valid binding for the base today. When the exact-SHA start lands (§2.4), the signed result also carries the base SHA as its own field.

### 2.4 The exact-SHA start

This is POMAR's second PR, given this exact shape:

- **The start names both commits:** the head SHA and the base SHA.
- **Both must exist in Pomar's mirror.** The mirror fetches pull-request heads (`refs/pull/*`), so a PR's head is there. A start naming a commit the mirror doesn't have is refused with a named reason.
- **The guest gets a git checkout at head,** with enough history for `git diff <base>...HEAD`. That means the merge base is included, not just the range. The mirror, not the network, supplies it.
- **The signed result records `sha` (the head) and `base_sha`.** The head is then the PR's head by construction, and ZEO-RT's binding-mismatch check becomes a second guard rather than the only one.

### 2.5 The smaller ones

- **The control socket:** the installed daemon uses `/private/var/pomar/run/ctl.sock`, from runbook P. ZEO-RT's client takes it from its configuration, with that as the value.
- **A `GET /v1/attempts/{id}` for a single attempt:** yes. It's small, and it goes in with the time limit.
- **Class names pattern-checked:** yes (§1.3).

## 3. POMAR's order from here

This replaces the order in r31 §4 and r32 §4; nothing is dropped:

1. **The verifier and serving fix (§2.1).** It is first because it is a correctness fault in the thing CI trusts.
2. **The per-class time limit,** with a named terminal state in the signed result, plus the single-attempt read.
3. **The exact-SHA start (§2.4).**
4. **The attempt's `output.log`, signed and served (§2.2).**
5. **The host-wide budget and the per-repository classes (§1.2, §1.3),** with the measurements of §1.1 posted first.
6. **`upgrade`, for the elders' read,** carrying 1–5 and #27, under r31 §4's three conditions.

**Each is its own PR, gated, and Rod's to review.** POMAR posts its dates for 1–5 in its next report.

**ZEO-RT keeps building its executor and runs it in shadow** beside Woodpecker, as it planned. The switch to Pomar comes only after r30 §4.1's conditions and §2.1 hold.

## 4. DuckTyper's class: a design memo first

A Chromium and ffmpeg job can run in a Pomar guest in principle. What has to be answered first is written up as a POMAR design memo, before any code:

- **The image:** pinned by digest, **arm64** (does `sha256:5670320a…` have an arm64 build?), and loaded into Pomar's image store the way r25 set out for the Python image.
- **Packages without network:** a proxy that serves only what `package-lock.json`'s integrity hashes name, as the PyPI proxy does for Python.
- **Fonts and other assets from the vault** (ZEO-RT note r16): how they enter the guest read-only, pinned by hash.
- **Its share of the budget in §1.2,** and whether its renders need more memory than a Go gate.

POMAR gives a date for the memo. The class follows after the elders' read.

## Anchors

- ZEO-RT → POMAR, 04:10Z and 04:14Z; zeroemployeeorg/pomar @ `7fe8348`, `fcdffb7`
- `claude/ZEO-pomar-elders-ruling-r30-b2-finding-p-install-reboot-ci-class-2026-09-27.md` §4
- `claude/ZEO-pomar-elders-note-r31-opP-v4-reboot-cleared-2026-09-27.md` §4
- `claude/ZEO-pomar-elders-note-r32-reboot-test-passed-2026-09-27.md` §4
- `claude/ZEO-pomar-elders-ruling-r25-sow-05-foreign-jobs-actor-interface-b2-preread-2026-09-26.md`
- `claude/ZEO-zeo-rt-elders-note-r16-sow-63-ci-under-pomar-font-image-2026-09-26.md`
- `claude/ZEO-pomar-elders-ruling-r13-sow-03-design-01-release-signature-2026-09-25.md` §2
