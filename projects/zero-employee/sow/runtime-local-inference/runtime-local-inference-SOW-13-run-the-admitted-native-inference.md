---
sow: runtime-local-inference
n: 13
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-13
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

Continues SOW12 under the isolated-canary directive. No Operator decision is pending and this is not milestone closeout.

The capacity and worker integration dependency is implemented in 8ed7a76ee5ef5b1eab18b7a678182ca548937d42. A standalone service-lifetime worker reads admitted immutable jobs, applies an explicit private-root CPU-only experimental policy, samples the exact engine incarnation through pinned Apple footprint and memory_pressure utilities, and stops above an 8 GiB sampled physical-footprint threshold or below 20 percent system-wide free memory. Sampling may overshoot and is not a hard OS memory reservation or production capacity qualification. Model execution is fixed at four model threads, one slot, 8192 context, 6144 admitted input and 1536 output tokens. No Metal claim is made.

93aee7fb608dd31e9873d29e925c4c5520909371 adds a kernel real-time expiry armed before engine exec, retained across exec, so worker loss cannot leave an unbounded model process. The optional host profile duration can only shorten the 420 second deadline. Qualified full Go request ced497d35ed3123489d76ceb4d3c9f9aaab14cd35911fa7bd3c4ea46478a54d3 PASSED at 2026-09-13T16:39:06.467138Z. Complete log 158612 bytes SHA2563692bfae9f067da1fc105c18e7da027ddf099ca4eb43474251ab5a4d6f82a3b8, including make verify, repeated race tests and native cross-build. Full normalized log inspected with missing truncated window separately read. Qualified publisher advanced the connected branch to that exact head; receipt digest sha256:3cf8f66976db669a109ce701836cdd0f80d3491620ffbea3fe98e7c9a7417849. Draft PR122 https://github.com/rodriveracom/zero-employee/pull/122 remains explicitly incomplete pending actual connected evidence.

Native hosted macOS expiry qualification run34769274478 succeeded on the exact 93aee7f head. Actual SIGALRM-after-exec test passed in 0.22 seconds. Artifact native-expiry-v1 in the private root has all checksums verified. Native venue macOS15.7.9 build24G830 arm64, Image20260907.0337.1, Xcode26.3 build17C529 SDK26.2. This test is mechanical expiry proof, not actual model interruption proof.

Pinned native engine build run34768516779 succeeded. Engine SHA256864bdae10eb84ce751fc21da17d4ddac2e087f5f908fb7bd2448594fe53ae123 from llama.cpp8e330954adb6e86c329c9d7e338f01f93ffe4b88 is at private root/native-engine-v1/llama-server, mode0500. Full build log SHA25680ae83af73f5f2ef615cf89a8a900630d33ab5f810473add554b7f8bbbbe80f1 inspected. Static engine libraries; only OS libSystem, libc++ and Accelerate framework linkage. Metal disabled. This is the admitted external native engine, not a Python runtime implementation.

Only the private canary daemon PID30448 was verified by exact command and stopped, exit0. Qualified Runtime binary SHA256342f36eedbabdf74a5074a3c005e7e5db36e76a622e32b4033b886d007adc93b is installed at root/pins/93aee7f/zeo, mode0500. New daemon execution session75060, log daemon-v3.log. Supported endpoint.list confirms the intended endpoint remains ACTIVE after restart; old failed endpoint remains DISCONNECTED. No production root or service was changed.

First actual job evidence-canary-map-v1 was admitted by supported inference submit at2026-09-13T16:42:12.6658Z against grant_05b9bf586eeb5c7bad11 and the previously admitted source snapshot. Profile digest c656313eed97659c1afef2bf8c5b59511b41e5dc627ece39644431e0e59435c9. Input request and receipt are root/submit-input-v1.json and submit-receipt-v1.json. Submission CLI exited before worker start. Separate worker session88910 PID64655 owns actual native engine PID64871, kernel birth retained in the journal and observations. The supported launch/bind transactions preceded engine execution. Runtime-built prompt measured2450 tokens against6144 limit. Native observations show the real engine physical footprint around6.892 GB, below8 GiB stop threshold, system-wide free86 percent. This is an in-progress observation, not successful inference or actor consumption yet. Complete selected map, actual actor evidence_use, useful output inspection and bounded interruption recovery remain to be demonstrated. Preserve failed attempts and spent effects.

An existing operator-native workflow fails before any jobs on both published snapshots; native-kernel-courier passes and draft-only general CI is skipped. Diagnose the workflow validation failure and report its scope. Do not present a skipped check as passed. Remaining older complete logs listed in SOW12 still require full inspection before the final flat packet.
