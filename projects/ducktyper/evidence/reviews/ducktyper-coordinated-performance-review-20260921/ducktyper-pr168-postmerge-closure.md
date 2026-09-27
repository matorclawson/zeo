# PR #168 — merged-commit qualification

Under the operator's overnight continuation authorization, independently approved and trusted-green PR #168 merged as `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. Its accepted source head remains `288a54ef372d5f9ec8ff917afa357cebe7c5c929`.

Automatic main-push pipeline **48 passed all nine steps**, and the installed receipt verifier returned **PASSED / exit 0** on the merged commit. GitHub's trusted check is success. This closes the accepted implementation's merge and post-merge CI obligations. #721 remains open for broader production qualification.

## Verified receipt

```json
{
  "schema": "zeo.ci-receipt/v1",
  "request": {
    "schema": "zeo.ci-request/v1",
    "id": "48a3ce6f68b927c8b09c6eaad737ab9b6fe83aa516232353389a4d4b5db8d683",
    "plan_id": "server-a93531972d77d8f04d299afa7ea533be5d027600",
    "plan_digest": "612c0ff82898f7add4b43d7e4d06d2d4592d4ddaaa0070e9f8e37e73df22f282",
    "repository": "rodriveracom/ducktyper",
    "head_sha": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
    "base_sha": "66a81b894a796d28aab45489941876c0719dcdbb",
    "source_digest": "05c8617e7e074bf93ee1e96d53e6e267dd6820daaff6133bb65a57e293dd4713",
    "generation": "server",
    "created_at": "2026-09-21T03:32:22.556846Z"
  },
  "plan_digest": "612c0ff82898f7add4b43d7e4d06d2d4592d4ddaaa0070e9f8e37e73df22f282",
  "executor": "woodpecker-server-f06f71fb636317104f5355995f2c053054be439393f213c5cac7e2e2233301db",
  "image": "sha256:ee5e17c893b6d6082101d1d15aceffa716eeb79d932800f6c2dfeb8bc2c1276f",
  "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
  "state": "PASSED",
  "exit_code": 0,
  "started_at": "2026-09-21T03:44:23.820368Z",
  "completed_at": "2026-09-21T03:44:23.824364Z",
  "log_digest": "90683e7444366d60ea2cb831e0565ee5ac11dbd3b3e60cadda5aad6a211dcfc0",
  "log_bytes": 1016425,
  "signature": "S72dqa0gHdr8q90vE39ilUPItlh1LFbNjqRtgPaSObAjA+/dxYr5KMTunvdLgxLDVt+LeITdLACvL1Id//EpBQ=="
}
```

## GitHub check

```json
[
  {
    "name": "ci/zeo/ducktyper",
    "conclusion": "success",
    "completed_at": "2026-09-21T03:44:25Z",
    "head_sha": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606"
  }
]
```

## Pipeline steps

- git: success
- rigging-22: success
- rigging-24: success
- scene-cli: success
- verify-ci: success
- zeo: success
- release-proof: success
- retain-evidence: success
- all-required-lanes: success
