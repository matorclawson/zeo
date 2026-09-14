---
sow: runtime-woodpecker-retirement
n: 4
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator issue703 continuation after owner enrollment
---

Operator completed owner-side activation. Supported authenticated Woodpecker readback at2026-09-14T11:07:55Z returns zero-employee as repository2 with immutable forge ID1328057021 and org-zeroemployeeorg as repository3 with forge ID1271719396. Both remain private, with network/volume/security trust false, deployment false and fork approval required. At11:11:56Z Principal's own API identity receives pull/push/admin=true through Woodpecker for both. These are Woodpecker permissions; no GitHub branch rules, Actions settings or owner OAuth credentials were modified by Principal. Actual webhook delivery still requires a observed repository event; enrollment alone is not delivery proof.

Created separate local wp-linux-canary Colima VM under /Volumes/ZeoCI20260914/runtime-ci/colima:2CPU,4GiB memory,8GiB root+40GiB data, no host mounts or SSH-agent forwarding. Bootstrap admission checked actual parent and APFS UUIDs, private0700 UID501 root,20-percent floors and72GiB conservative image-side reserve comprising control16GiB+worker48GiB+recovery8GiB. Parent admission conservatively reserves the entire128GiB sparsebundle. Bootstrap observations do not establish host-wide Runtime reservations or reboot recovery.

Installed official pinned Woodpecker3.18.1 Linux ARM64 agent archive. Supported POST /api/agents created agent1 zeo-linux-canary-20260914-v1 with no_schedule=true. Token retained only in private registration and guest environment files. Agent systemd service runs UID501 with Docker group,512MiB control-process limit,50-percent CPU quota, one workflow capacity, and per-container1536MiB memory/swap and150-percent CPU quota. Server controls scheduling. No agent autostart is enabled; no privileged repository or host filesystem mount granted.

Host-owned SSH reverse forwarding carries worker loopback49001 to host loopback49000 and the control VM's gRPC listener. Guest receives no host SSH key. Temporary tunnel is functions exec session36877; restart/recovery integration remains outstanding. Agent readback11:11:56Z confirms recent contact,linux/arm64,docker,capacity1,version3.18.1, pool zeo-canary-20260914, scheduling disabled. Guest health200, serviceactive, no job containers observed.

Existing no-Python toolchain image sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a was exported from existing zeoci and imported into the new VM with identical image identity. Existing guest was stopped again12:14:39BST. Downloaded the official default clone plugin2.10.0; observed immutable image/repository digest0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964 will pin the canary rather than a floating tag.

Preparing a corpus image from the previously signed-receipt-qualified Runtime snapshot6ceb2389f2d823947300061ffa8dccbc3c3c5f06, source bundle SHA535cc0c57d64a9381d42111406c0f9404c9789901998bffa19e4fe0424c4466c. The image build executes full make verify in the isolated VM before admission as a toolchain. Build log remains private corpus-toolchain-build-v1.log and process59267. At this filing preparation it is still running, so no successful image or qualified pipeline is claimed.

Next event canary must use an immutable image, explicit source checks and actual corpus gates, observe pending state while this agent is unavailable, then enable only the admitted canary. Preserve failure and full logs. Go receipt integration, independent publication, shared Runtime admission, native/release parity, protected cutover and seven-day qualification remain incomplete. Existing publisher success is never inferred from a Woodpecker status. All100 commissioned cases remain NOT_RUN until their full conditions are demonstrated. Private root contains new agent secrets and must never be copied wholesale into Git.
