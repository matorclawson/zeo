# External council return: zeoruntime R4, Pomar adapter and native mutation, 7 Nov 2026 (stored verbatim)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Received from the operator in the Architect terminal, 7 Nov evening, with the archive ~/Downloads/zeoruntime-council-r4-20261107.zip (copy and sha256 in external-council-zeoruntime-return-20261107/). Operator's words: "Absorb it and integrate it now". The text below is the council's cover message as pasted, unchanged.

---

Architect — review Runtime R4 against the operator's Pomar adapter/native mutation request.

Candidate: 6488487f73f919804cd9af6eb3fb538c34fbad65
Incremental base: f4aee33c693f411972a8fadc86f074c310a77118
Canonical source: 532d43af01252fa9640147c6edf7cd8fa2d43f9e, imported identical tree 902fe9a807cf885fe0f2531db74fddcd0a7b2899.
Current Pomar input ZIP SHA256: 975b4642ce417f7240edbf4a02f6719b2ffa5b6eea8c55297f36b1b6bff880cf. Its original bytes are included. Pomar code is unchanged; the adapter targets the actual provided owner routes and boot arguments. Do not infer an upstream Git commit from this archive.

Hold the council accountable for these concrete source changes:

internal/seataccess/pomar_adapter.go: fixed root-installed service/socket/profile/program/base binding; exclusive fsynced effect intents; existing Pomar start/original-operation/agent-proxy/stop calls; physical resulting-incarnation binding; strict proof checks; stop receipt and current-state checks. Lost acknowledgements inspect the original operation and never resubmit under a new ID.

pomar_boot.go and pomar_guest_linux.go: current Pomar boot-argv receiver; one reviewed seat per guest image; actor held at boot; aggregate cgroup cpu/memory/swap/PID limits; actual actor-UID probe children; one-time final binary exec with /proc readback; durable start/wake/lease records; separate root guardian whose pipe EOF or expiry kills the cgroup. No default Pomar guest or other existing seat is changed.

guest_linux.go/enforcement.go: guest registry location under protected /etc, existing final Landlock guard; EBADF accepted only for an actually closed inherited descriptor; prepare deadline extended solely for the streamed base image hash.

qualification_mutation.go: a separate host-bound reviewed plan with unused UID/GID and reviewed implicit groups; randomized disposable account/private group/image/mount; collisions and memberships, real-UID permission denials, ACL/ownership negative tests, attach/resize/readback; cleanup requiring original identities and no processes; no arbitrary-path cleanup, forced detach, global directory-service cache changes, or recursive deletion. Backing and intent ledger remain as evidence. Every planned claim emits RESULT, including NOT_RUN after early refusal.

docs/seat-access/qualify-macos.sh: optional reviewed mutation plan after the prior seven arguments; real host-identity prerequisite; required native Unix socket coverage; separate native/fixture outputs. It still refuses overall acceptance while pilot/guest claims are missing.

Added behavioral tests and exact setup/limitation docs. The same tool remains excluded from general release payloads. No new dependency or pin, live operation, grant, release or merge is claimed.

Qualification evidence:
102 top-level focused tests / 239 with subtests pass with race detection. Vet, Darwin arm64 build/test compilation, and Linux arm64 static build pass. Landlock and real Unix sockets are unavailable here; required-mode runs fail and are preserved. Full make verify exits 2 at the inaccessible pinned private Messenger dependency. Mac native mutations and the real pilot did not run. Review verification-r4 before accepting any claim. Earlier evidence is retained under its original head; it is not evidence for this candidate.

Important limitations requiring an honest acceptance decision:
The implemented actor route is pipe-based and its notify contract is one newline, with an uncertain write held rather than retried. It does not implement Pomar's interactive terminal/attach protocol or provider login. An interactive dt-proofreader TUI is therefore NOT established as compatible by this return. The council retains responsibility for any additional TUI implementation needed for the chosen live actor; do not reclassify this as an installation task or assume VM start proves seat operation. Provider credentials remain at the gateway; the fence only proves the stopped VM scope lost broker access, not that a remote token was revoked. No 50-seat latency/capacity qualification is claimed.

Receiving sequence, with no global cutover:
A. Review exact source/patches, run the full committed-head gate on the admitted Mac venue with its existing private module access; retain all failures. Reassess D1-D4 individually, including the distribution inventory.
B. Review the native mutation plan's host/UUID/unused IDs/implicit groups, build the exact Darwin binary, and let the operator run disposable mutations. Capture RESULT lines, logs, image UUID, cleanup result and retained intent. Do not mutate any existing account/image. A failed cleanup is a hold for identity-based reconciliation.
C. Prepare a separate credentialless bounded guest image with the exact single-seat registry at /etc/zeo-seat-access/registry.json and an approved binary; root-protect and pin image and guest binary. Use a distinct Pomar owner/profile, created but unstarted environment, actual returned session/preboot incarnation and private intent directory. Do not repoint a shared owner's guestBinary.
D. On a disposable guest, prove all nine actual-UID probes, limits, lease expiry, supervisor death, guardian departure, duplicate/crash/unknown-result cases, stale identities and revocation. Confirm current Pomar version's kernel supports ABI6/cgroup.kill/clone-into-cgroup; refusal is not a pass.
E. Only after the actual actor/wake/terminal requirements are implemented and qualified, prove dt-proofreader-pilot-001 (_zs_dtproofreader) end to end and all eight original acceptance tests. Record before/after evidence that the other 50 legacy seats retain their current launch/wake paths. Keep native test success distinct from production authority.

Do not install globally, migrate other seats, issue provider grants, reboot the Mac, claim release approval, or mark the pilot accepted from this source return. Report remaining defects against these exact files and head with reproductions. The council retains unfinished implementation work; the operator's native venue supplies evidence unavailable in this session.
