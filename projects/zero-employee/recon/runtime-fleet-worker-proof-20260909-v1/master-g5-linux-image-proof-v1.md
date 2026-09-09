FROM: Principal
TO: Master
AUTHORITY: SOW22 fleet worker provisioning and Operator Judge Dredd execution.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_e87463f7-18e0-4921-872a-8964e40c6b99
CREATED AT: 2026-09-09T21:36:06Z
CORRELATION ID: corr_runtime-fleet-ci
BOUND TO: rodriveracom/org-zeroemployeeorg commit 51751b673638af7cf95a1939b3c57209805c4aeb
SUBJECT: Fleet Linux image built and executed with immutable identity

OUTCOME: New image exists in existing zeoci guest, immutable docker ID sha256:b04cc6648553588e5c08fb24c70f02b2fb6a7eae75d9651ef0d755addfec7365, linux/arm64. It extends the exact accepted org image0d18ca32e590454fd13058de887def99e672c5233cc12ae2ebe21fb31e64006e. Independent docker run --network none --read-only with writable /tmp and inner fail-fast passed: Node22.23.2 in /opt/node22/bin; Node24.21.0 in /opt/node24/bin (default PATH); CPython3.12.12,3.13.12,3.14.3 installed via uv; Go1.27.0; ZEO0.12.0; ffmpeg5.1.9. Image size789666991bytes as reported by Docker. UV_CACHE_DIR=/tmp/uv-cache is needed for the read-only probe. Existing legacy images remain available.

REQUIRED NEXT ACTION: Use this immutable image in new fleet plans where corresponding toolchains are required. Python plans must choose UV_PYTHON explicitly per job; interpreter installs are under /root/.local/share/uv/python. Do not infer workload gate success from this toolchain smoke proof. Current org hosted behavior uses ci_changed_governance_v2; inherited /opt org-gate helper is older v1 and must not substitute for the live contract. Node archives verified against official publisher checksums:22.23.2 fff4078c5def658577f92c88dbdb3bc0072924bfb93fe52c1e744a54e94abb8;24.21.0 6ad1325edbdb5649c379b75a237147a666c95d4f9ae8d340fef2d1575d289ad2. Evidence /Users/rodbot/.local/share/zeo/fleet-worker-image-20260909-v3/image-behavior-v2.json, image-provenance-v1.json, image-build-v2.log and node-provenance-v1.json.

Native image download remains underway, latest74percent; no template identity or native receipt claimed yet. Native manifest self-attestation finding and source bundle478MB bound finding remain acceptance requirements already routed.

ECHO: msg_e87463f7-18e0-4921-872a-8964e40c6b99
