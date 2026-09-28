# Ducktyper CI incomplete-freeze incident and recovery

Observed2026-09-21, operator-authorized overnight work. This is operational incident evidence, not approval of any new Ducktyper candidate.

## Failure chain

At05:38:49UTC a source freeze for superseded PR177headcfa3a88f/pipeline58 failed writing a temporary `.ci-blob-*` with `no space left on device`. It left request directory78747e3517e2b2c90e7dac9febffd26e4b7895264c91e412b9e7082d97cb6ed4 empty. There was no request.json, source.bundle, run lock or receipt. Subsequent controller snapshots reported `seatprofile.document_unavailable` for every candidate, including already-qualified main. This was an admission/enumeration failure, not regression in all those source heads.

The physical disk had roughly1.3GiB free after temporary clone/write cleanup. Logical retained-source capacity was separately bounded; freeing logical slots by retaining superseded records outside the active directory did not reclaim physical disk.

## Recovery performed

After all walking-contact worktree renders, gates and push completed, removed44 reproducible node_modules/cache directories there (including920MiB webpack cache). All worktree source/commits, rendered media, receipts and reports remained. The active integration worktree retains its dependencies. Physical free space rose to about3.7GiB.

Verified the incomplete request directory had zero entries, matched the specific logged ENOSPC failure, and had remained unused across repeated blocked snapshots. Renamed that empty directory into a retained incident archive with the same inode and a manifest containing the failure and blocked snapshots. Archive: `server-history-incomplete-freeze-20260921/`, retention through2026-12-22. Zero bytes of source/evidence existed there; no receipt was fabricated and no valid request was removed.

Normal controller acquisition then resumed. The first completed post-recovery cycle admitted the current PR17782bed8b6 and PR17663a22683 requests, published trusted success for PR1736a464, and retained qualified current main/169/171/172. PR1757f0ade73 remains honestly blocked by the unchanged4GiB active-source limit with1GiB reservation. Seven current valid records now consume about3.38GB; no obsolete valid record remains eligible to archive.

No source quota, trust rule, branch protection, credential, installed executable, test result or receipt signature was altered. Existing provider pipelines were not restarted to evade rerun checks.

## Exact recovered controller snapshot

The `at` timestamp is the reconciliation cycle's start; source acquisition takes time before that cycle emits its snapshot.

```json
{
  "policy_id": "ducktyper-production-20260919-v2",
  "at": "2026-09-21T05:52:07.655701Z",
  "candidates": [
    {
      "pull_request": 177,
      "head": "82bed8b6f44f1a5f62ef11c7ad43fc095edb370c",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 61,
      "request_id": "9168370334768eb8bf2d99be61da7935fcb72e34ef60f1cef27eaa4672965849",
      "state": "WAITING",
      "reason": "ci.server_execution_pending"
    },
    {
      "pull_request": 176,
      "head": "63a22683d6ff49950da75be04687ebbd868e8e1f",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 60,
      "request_id": "d672377f69e97210e419da8fa20e2081f01e67147c34efb19e4ab12b08ca0d62",
      "state": "WAITING",
      "reason": "ci.server_execution_pending"
    },
    {
      "pull_request": 175,
      "head": "7f0ade73aaca525cff62f82e99411d7c8f936f43",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 59,
      "state": "BLOCKED",
      "reason": "ci.server_source_capacity_refused"
    },
    {
      "pull_request": 173,
      "head": "6a4641ab91529655102211fde8dad1be9d01cc86",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 57,
      "request_id": "f6f8645c3ce4c8aac16dcca8384616b63f680e83cf13f91d7651a5e2a3ec8747",
      "state": "PASSED"
    },
    {
      "pull_request": 172,
      "head": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 52,
      "request_id": "abdfd0b5203452867bf8a32bcf181f68d6892c322b247574ea3397ea384b84d5",
      "state": "PASSED"
    },
    {
      "pull_request": 171,
      "head": "5aadfd74b027b3be2346fd40464b5361b5204922",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 51,
      "request_id": "497110e97106f598b88e6042f22b97a0e5728c3bfffdab23073542e6647cccd6",
      "state": "PASSED"
    },
    {
      "pull_request": 169,
      "head": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
      "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 49,
      "request_id": "b126c518930b2415e22e8bd008a32594c51e1db88acd3eb0f2c74762b039d032",
      "state": "PASSED"
    },
    {
      "pull_request": 0,
      "head": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "base": "66a81b894a796d28aab45489941876c0719dcdbb",
      "pipeline": 48,
      "request_id": "48a3ce6f68b927c8b09c6eaad737ab9b6fe83aa516232353389a4d4b5db8d683",
      "state": "PASSED"
    }
  ]
}
```

## Retained incident manifest

```json
{
  "at": "2026-09-21T05:51:18.027252+00:00",
  "reason": "Quarantine unprepared empty request directory left by failed source write; no request.json, source bundle or receipt ever published. This is not a qualified request or terminal receipt archive.",
  "id": "78747e3517e2b2c90e7dac9febffd26e4b7895264c91e412b9e7082d97cb6ed4",
  "files": [],
  "bytes": 0,
  "inode_preserved": true,
  "mtime_before": 1789969269.914779,
  "retain_until": "2026-12-22",
  "source_write_failure": [
    {
      "policy_id": "ducktyper-production-20260919-v2",
      "at": "2026-09-21T05:38:49.911953Z",
      "candidates": [
        {
          "pull_request": 177,
          "head": "cfa3a88f71bd6b29c8f55bf2e4cc8bdbbc049df0",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "pipeline": 58,
          "state": "BLOCKED",
          "reason": "write /Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/server-runtime/local-ci/requests/78747e3517e2b2c90e7dac9febffd26e4b7895264c91e412b9e7082d97cb6ed4/.ci-blob-2458110184: no space left on device"
        },
        {
          "pull_request": 176,
          "head": "da8c456bfe8dc5b3cdc16fb594f046329bfa0024",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable\nci.github_source_superseded"
        },
        {
          "pull_request": 175,
          "head": "7f0ade73aaca525cff62f82e99411d7c8f936f43",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        },
        {
          "pull_request": 173,
          "head": "6a4641ab91529655102211fde8dad1be9d01cc86",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        },
        {
          "pull_request": 172,
          "head": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        },
        {
          "pull_request": 171,
          "head": "5aadfd74b027b3be2346fd40464b5361b5204922",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        },
        {
          "pull_request": 169,
          "head": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
          "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        },
        {
          "pull_request": 0,
          "head": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
          "base": "66a81b894a796d28aab45489941876c0719dcdbb",
          "state": "BLOCKED",
          "reason": "seatprofile.document_unavailable"
        }
      ]
    }
  ],
  "latest_blocked_snapshot": {
    "policy_id": "ducktyper-production-20260919-v2",
    "at": "2026-09-21T05:50:43.906567Z",
    "candidates": [
      {
        "pull_request": 177,
        "head": "82bed8b6f44f1a5f62ef11c7ad43fc095edb370c",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 176,
        "head": "63a22683d6ff49950da75be04687ebbd868e8e1f",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 175,
        "head": "7f0ade73aaca525cff62f82e99411d7c8f936f43",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 173,
        "head": "6a4641ab91529655102211fde8dad1be9d01cc86",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 172,
        "head": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 171,
        "head": "5aadfd74b027b3be2346fd40464b5361b5204922",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 169,
        "head": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
        "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      },
      {
        "pull_request": 0,
        "head": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
        "base": "66a81b894a796d28aab45489941876c0719dcdbb",
        "state": "BLOCKED",
        "reason": "seatprofile.document_unavailable"
      }
    ]
  }
}
```

## Permanent follow-up

Source preparation should not leave an invalid request-directory entry after a failed write, and one incomplete unprepared entry should not permanently prevent inspection of unrelated valid records. Recovery here removes the immediate obstruction but does not patch the installed CI runtime. Any permanent fix needs injected write-failure tests, atomic publication/cleanup semantics and preservation of fail-closed handling for genuine damaged published records.

A related local source checkout contains a request enumerator that fails the whole list on an unreadable request and a source-preparation path that creates the directory before writing. That source has not been attested to the installed qualified binary in this incident, so it is a diagnostic lead, not a byte-qualified implementation audit. The empirical log/directory/recovery sequence above is the actual evidence.

Full local evidence: `SA_Media/recon/overnight-20260921/ci-recovery/`. Main remains6022dda8; all new PRs require independent review.
