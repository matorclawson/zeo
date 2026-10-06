---
sow: pomar-cc
n: 9
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # the Claude controller bridge is built and qualified on the host (#62); a macOS guest spike is under way; ZBS's migration needs others' decisions (section 5)
last_head_sow_repo: "records/pomar-cc @ 94a250d9 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 447cc54c; PR #62 (pc-cc-controller-bridge @ 834c7cd) open"
title: "POMAR-CC: ZBS as a Pomar environment, controlled by ZEO-RT and the architect; macOS guests"
authority: "Rod, 2026-10-06: 'we must now make all possible such that zeobroacastingstudio or zbs runs as a pomar instead of a naked claude'; 'this should be something that is controlled through zeort and the architect, not through the human ... you should not build interfaces for humans'; 'we must make possible that pomar is not only linux, but it must be macos for zbs, zeoapp, etc'"
charter: "POMAR-CC SOW 01-08"
requested_by: "Rod, 2026-10-06"
done_when: "ZBS's work runs in a Pomar environment on its host, driven by ZEO-RT through pomar.controller/v1, after the decisions in section 5"
restaufwand: "the Codex owner's review of #62 and of a macOS guest backend; ZEO-RT's binding for a Claude Code endpoint; the decisions in section 5"
ledger:
  - claim: "Claude Code speaks pomar.controller/v1 (the controller request tool through the bridge)"
    state: BUILT
    commit: "834c7cd (PR #62, awaiting the Codex owner's review)"
    check: "section 3; evidence live-controller-2.1.280.txt"
  - claim: "this host can run macOS guests with vsock"
    state: PROBED
    commit: none
    check: "section 4; evidence macos-probe/"
---

# POMAR-CC SOW 09: ZBS as a Pomar environment

## 1. Rod's direction

**ZBS should run as a Pomar environment instead of a bare Claude Code session.**
- **It's controlled through ZEO-RT and the architect, not a person.** Human control today is temporary, so POMAR-CC builds no interface for humans.
- **Pomar must offer macOS guests as well as Linux,** for ZBS, ZEOAPP and others.

## 2. What ZBS and ZEO-RT are today (read-only surveys of #735, #757, #763, #769 and the org records)

**ZBS:**
- **Where it runs:** matormini, a Mac mini M4 Pro, not this MacBook. It runs as `rodbot`, launched by `/Volumes/ZeoWork/bin/zclaude` until R-35c's `zeo stream up` replaces it (ZBS charter §2). On 10-03 it was a plain SSH-terminal Claude session (#763 body).
- **Its work:** an Astro/React studio site and a local Node controller, YouTube metadata, ffmpeg post-production, thumbnails through image APIs, and a live studio served on the tailnet (port 4397).
- **Its tools:**
  - Node 24, npm, ffmpeg, Chrome through playwright-core;
  - the language runtime for course files, and Pillow;
  - Apple's on-device speech recognition;
  - Developer ID signing through the GUI keychain;
  - Ecamm on the iMac, reached over the LAN.
- **Its credentials** (names only): `YOUTUBE_API_KEY`, `GEMINI_API_KEY`, `RECRAFT_API_TOKEN`, `RASA_LICENSE`, an OpenAI key, and a Mantle `.env`.
- **Its data** is on two external volumes. The operator's checkout and controller are off-limits to ZBS (charter §3.2).

**ZEO-RT:**
- **What it is:** the `zeo` runtime (`rodriveracom/zero-employee`) and the seat that keeps it. `zeo daemon run` owns persistent Claude Code and Codex sessions, fenced by seat, binding, lease epoch and generation.
- **Its Pomar binding exists:**
  - `zeo actor pomar bind`;
  - a Pomar driver that submits a durable post reference;
  - a controller caller speaking `pomar.controller/v1`, which is **pinned to Codex app-server 0.160.0** (`docs/pomar-controller-caller.md`).
- **The guest agent's inbox, ack and answer** go through `pomar_controller_request`, and RT's gateway performs them (#763 6009046853, 6016456554 §3).
- **#769 6024177989:** "move project work into runtime-managed Pomar environments." Codex and Claude use the same interface.
- **"The architect" for seat control** is the runtime Architect, with `zeo architect …` and `architect.message.*` (#749). R-36's architect is the `matorclawson` identity.

## 3. Built: Claude Code speaks pomar.controller/v1 (PR #62)

**What was missing:** RT can't drive a Claude Code environment while Claude Code has no controller tool. The broker refused controller capabilities for Claude (P2: `ControllerQualified: false`).

**What #62 does:**
- **The tool:** Pomar's MCP server lists `pomar_controller_request`, with the schema the broker gives Codex. The launch allows it with `--allowedTools`, so it bypasses the permission tool.
- **A call** becomes the broker's native `item/tool/call`. It's bound by content to a `tool_use` Claude Code emitted in the turn, once, and that `tool_use` ID is the call ID.
- **The reply** through the broker's existing reply route becomes the tool result.
- **Fail closed:** at the turn's end and the actor's end, a request gets an error result.
- **Gated by version:** controller capabilities are accepted only for qualified versions.
- **It also fixes SOW 06 finding 2:** request IDs carry a per-actor nonce.

**Qualified live on 2.1.280** (`live-controller-2.1.280.txt`):
- the `tool_use` line arrived 3 ms before the MCP call, with the exact input;
- a reply held for 150 s reached the model (`ORCHARD-41`);
- an error reply arrived as `is_error`;
- the permission tool was never called.

**Checks:** `make verify` is GREEN, two mutants were caught, and `-race -count=5` is clean.

**Not yet qualified:** the guest run. It needs a new environment with controller capabilities, because a retained thread's tools are immutable.

**For RT:** its controller caller's Codex pin must admit `anthropic/claude-code/2.1.280`, now that the session report and `/v1/controller/requests` (`native_method: item/tool/call`) describe it.

## 4. macOS guests: the spike

**The probe** (`macos-probe/probe.swift`, read-only):
- **This host supports macOS guests.** The latest restore image is macOS 27.0.1 (26A434, 26.6 GB), with a minimum of 2 CPUs and 4 GiB, and the hardware model is supported.
- **The macOS SDK defines `AF_VSOCK` (40) and `VMADDR_CID_HOST`,** so a macOS guest can keep Pomar's model with no network interface: the broker over vsock, and HTTPS through the same allowlisted CONNECT proxy.

**The spike tools** (`macos-probe/`, not shipped code):
- `macvm`, which installs a VM bundle from the restore image and boots it headless with a vsock device;
- `pomar-macos-hello`, a static arm64 daemon that greets the host over vsock with raw syscalls.

**The open problem: first boot without a person.**
- **Setup Assistant stops a fresh install,** and Rod ruled out a human there. POMAR-CC has no root on the host.
- **The plan:** provision the guest's Data volume offline, mounted without ownership, before first boot:
  - mark setup done;
  - rename an existing root-owned file into place as the LaunchDaemon plist, keeping its owner;
  - add the hello daemon.
- **This is to be proved on the installed image.**

**The restore image is downloading** to `~/zeo/pomar-cc-data/macos/`.

**Limits to design for:**
- **Apple's licence allows at most two macOS guests per host.**
- **Some ZBS needs may not work in a VM at all,** and are each to be probed:
  - Apple's on-device speech recognition, which may need the Neural Engine;
  - the GUI keychain;
  - Developer ID signing, whose credential placement is a decision.
- **Ecamm stays on the iMac,** whatever the guest.

**A macOS guest backend changes the Swift VM owner,** which is a shared contract. It goes to the Codex owner as **proposal P6**, built in POMAR-CC's own clone.

## 5. Decisions that are others'

**1. Authorising ZBS's move (Rod, the council).**
- R-38: only an Operator-approved request creates an actor, and seats migrate one at a time at a committed pause.
- #763 5976213667 records that RT's milestone does not "expand into migrating existing seats."

**2. Where (Rod).** Either Pomar is installed on matormini, ZBS's host (binaries, venue, its own data root), or ZBS's work moves to ENG-UK-0006.

**3. ZBS's network allowlist and API keys in a guest (Rod).**
- The allowlist would cover the npm registry, the image APIs, YouTube and GitHub.
- A key placed in a guest is exported if the agent copies it into the workspace (#55's stated limit).

**4. The split (council).** Linux or macOS guest work covers code, builds, tests, ffmpeg and npm. The host keeps the live studio, the tailnet serve, Ecamm and deploys, as host acts the controller requests.

**5. ZEO-RT (its seat).** Admit Claude Code 2.1.280 in the controller caller, and bind a Claude Code endpoint whose transport is Pomar.
