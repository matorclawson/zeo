# Ducktyper overnight delivery register — 2026-09-21

Snapshot 2026-09-21T06:59:25.717336+00:00. Operator-authorized overnight work; no self-approval or trust bypass. This is a handoff register, not a declaration that #721 is closed.

## Delivered

Approved PR 168 was merged and the merged main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606` passed trusted qualification. Seven subsequent PRs cover registry fetch resilience, walking contact, correct aspect labels, bounded single-pass observation frames, moving-support/accumulated-slip assessment, Studio findings/frame navigation, and complete CLI JSON. PRs 170 and 174 were closed as superseded by 175 and 173 respectively; all old heads and evidence remain retained. No subsequent PR is represented as merged or independently accepted.

The local combined code is `54b68003aa21dc157990b42dabed44bd3116cc33`. Full verification and actual fault/repair browser evidence are filed with PRs 173 and 176 below. The earlier clean combined movie at 72b retains its own pinned report; no new render is claimed for the later observer/UI-only extension.

## Exact current candidates

| PR | Head | Review | Checks at snapshot | Flat review |
|---|---|---|---|---|
| [169](https://github.com/rodriveracom/ducktyper/pull/169) | `9c20fda557343bb9946c9be7a5ca33a67d562e71` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/18081d2934b064c897651f1dfbc36c73c21bb55c/ducktyper-pr169-npm-fetch-review.md) |
| [171](https://github.com/rodriveracom/ducktyper/pull/171) | `5aadfd74b027b3be2346fd40464b5361b5204922` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/2a42192ea1a2ce9185badfe44c97e70e7c179dfa/ducktyper-pr171-walking-contact-review.md) |
| [172](https://github.com/rodriveracom/ducktyper/pull/172) | `de01b92d210c325c1d6322104ff3fbe4db068bf7` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/eea4749aee53453f6a21cd236cbc061db2fecd71/ducktyper-pr172-frame-ratio-review.md) |
| [173](https://github.com/rodriveracom/ducktyper/pull/173) | `6f564a7bb5dd3fedc13171fd8a10f344c0218589` | REVIEW_REQUIRED | ci/zeo/ducktyper: ACTION_REQUIRED; ci/woodpecker/pr/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/7c2d8ce9178f38e1f468f365bdd8dbb8cd5a2b04/ducktyper-pr173-failure-navigation-review.md) |
| [175](https://github.com/rodriveracom/ducktyper/pull/175) | `7f0ade73aaca525cff62f82e99411d7c8f936f43` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/5b569dd99f29b6472957fc730e374abfef124388/ducktyper-pr175-accumulated-slip-review.md) |
| [176](https://github.com/rodriveracom/ducktyper/pull/176) | `31f03e847c37355c38f1e6d40091c27e7ea4c9d9` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/0186875534f883ea57dae9e2aa8b0e737e4cceb1/ducktyper-pr176-failure-navigation-review.md) |
| [177](https://github.com/rodriveracom/ducktyper/pull/177) | `82bed8b6f44f1a5f62ef11c7ad43fc095edb370c` | REVIEW_REQUIRED | ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS | [Complete Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/blob/dda25dbcfa9160070e4738944946a6e5ae553b62/ducktyper-pr177-complete-json-review.md) |

Controller cycle started 2026-09-21T06:58:36.381749Z (its cycle timestamp can precede completion):

- PR173, pipeline63, head `6f564a7bb5dd3fedc13171fd8a10f344c0218589`: BLOCKED — ci.server_source_capacity_refused; request `not admitted`.

## Review map and retained experiments

- [PR168 postmerge qualification](https://github.com/rodriveracom/org-zeroemployeeorg/blob/b3c35f4ec7bd4620ab047be51131492bfa9de716/ducktyper-pr168-postmerge-closure.md)
- [Earlier clean combined render, exact360-frame parity, complete36-file patch](https://github.com/rodriveracom/org-zeroemployeeorg/blob/ad5b5c9733ec96ffc1c34cde74ec2ccb37584934/ducktyper-combined-72b-render-review.md)
- [Stopped-rider fault/repair, distinct run identities](https://github.com/rodriveracom/org-zeroemployeeorg/blob/4e3086e8ad233013e7a768e26731b72929442d6b/ducktyper-overnight-integration-fault-repair.md)
- [Compile/observe/viewer latency: all raw trials and scripts](https://github.com/rodriveracom/org-zeroemployeeorg/blob/6afaeabfc7111a50e171602d6c996e8a4f2049b2/ducktyper-compile-observe-viewer-latency.md)
- [CI disk-full incomplete-freeze recovery and permanent follow-up](https://github.com/rodriveracom/org-zeroemployeeorg/blob/417644759152bd1c966991054b09311b3b1fee7a/ducktyper-ci-incomplete-freeze-recovery.md)

## Explicit remaining work

1. Independent review of the exact current heads, followed by normal protected merges only when exact-head trusted checks permit. Source capacity is unchanged: 4 GiB with 1 GiB reserve admits seven roughly 483 MB records; current main plus seven PRs can exceed it. Do not archive active current-head evidence or weaken policy to turn pending into green. Completed superseded records have byte-preserving signed-receipt archives.
2. CI runtime follow-up: make a failed source freeze atomic, so ENOSPC cannot leave an empty published request directory that poisons enumeration. Require a disk-failure injection, no visible request until complete, and a subsequent healthy candidate accepted. The overnight recovery quarantined the empty directory and preserved evidence; it did not change the runtime implementation.
3. Continuous-time and painted-contact qualification remain open. Current drift/slip use render-captured displayed samples, not painted soles, friction, balance, or subframe motion. Next acceptance should deliberately separate mathematical anchor contact from painted support and bind the observation to the same production movie.
4. Natural walking/acting and listening remain open. The walking fixture demonstrates alternating contact and root travel, not natural gait. Speech has protected binding and measured timing; no listening/intelligibility verdict was manufactured.
5. Interactive Remotion seek readiness and host-cold latency remain unmeasured. The filed baseline covers compile/observe commands and historical decoded-image selection, on one warm host with 20 trials. It is not an SLO or tail-latency guarantee.
6. Preserve the isolated Postiz watcher timeout as a follow-up signal: one full local gate missed a ready event within 3000 ms; the isolated test and complete rerun passed unchanged. No timeout increase, skipped test, or hosted rerun was used to hide it.

## Reproduction and local state

Use the exact flat review for each head. Media, packet JSON, logs, screenshots and all negative results remain under `SA_Media/recon/overnight-20260921/` and the receipt-bound render directories. Generated PCM/media are not in git. Remote main remains `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. The shared primary repository is bare (its HEAD is not a checked-out main); it was not rewritten. The agent-eyes worktree holds the combined branch; individual branch commits remain available. Other completed worktrees retain source but had regenerable dependencies removed to recover disk. Provision them before running Node tasks.

A caught intermediate observer regression at 7bfc1a96 is explicitly superseded by the corrected observer head; the full packet regression now covers the missed ordering. Old CI results are never assigned to newer heads. Numeric PASS findings do not promote overall performance qualification from UNKNOWN.

## Final combined proof and complete code snapshot

The last combination resolved an append-only documentation conflict by retaining both paragraphs. The observer and frontend implementation files match their respective standalone candidates exactly. Sequential protected merges may still need conflict-resolution commits and fresh matching review/CI; this local combination is not a shortcut around those requirements. The positive 991 authored fixture was restored byte-for-byte (SHA-256 025799879630d804e2513c3cfbcf0c3bb93fc3266be0676474d62ac4bdaa124c), and the combined working tree was clean after observation/browser proof.

```json
{
  "combinedHead": "54b68003aa21dc157990b42dabed44bd3116cc33",
  "base": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
  "contributorHeads": {
    "177": "82bed8b6f44f1a5f62ef11c7ad43fc095edb370c",
    "176": "31f03e847c37355c38f1e6d40091c27e7ea4c9d9",
    "175": "7f0ade73aaca525cff62f82e99411d7c8f936f43",
    "173": "6f564a7bb5dd3fedc13171fd8a10f344c0218589",
    "172": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
    "171": "5aadfd74b027b3be2346fd40464b5361b5204922",
    "169": "9c20fda557343bb9946c9be7a5ca33a67d562e71"
  },
  "fileCount": 38,
  "singleContributorByteMatches": 36,
  "files": [
    {
      "file": ".gitignore",
      "contributingPRs": [
        171,
        175
      ],
      "combinedSha256": "afeca63c1909618a15e01d382cf9f08d054ddd17fbe3c8f40e715c5b42954d5e",
      "comparison": "combined change; complete patch and full integration gate are the evidence"
    },
    {
      "file": "apps/studio-web/src/app/components/EvidencePanel.tsx",
      "contributingPRs": [
        176
      ],
      "combinedSha256": "294ac48f6a47afbedbcc4c22a8a2b1faae9323ac1ea8aa89644887f8b6d95c2c",
      "identicalToSoleContributor": true
    },
    {
      "file": "apps/studio-web/src/app/components/EvidencePerformance.tsx",
      "contributingPRs": [
        176
      ],
      "combinedSha256": "d35581c606298f3e15244513ce52f57be7fc285d186cc04cddf9aa6c85f0b972",
      "identicalToSoleContributor": true
    },
    {
      "file": "apps/studio-web/src/app/lib/performance-checks.ts",
      "contributingPRs": [
        176
      ],
      "combinedSha256": "9ac199278a46deb887adf942716d886f97c6be65b39a5ee68ab7fd29c7e97608",
      "identicalToSoleContributor": true
    },
    {
      "file": "apps/studio-web/tests/performance-checks.test.ts",
      "contributingPRs": [
        176
      ],
      "combinedSha256": "106aa41c417459930391741c5d4a8bb545a4af6d76dce658f461e5f7290cc947",
      "identicalToSoleContributor": true
    },
    {
      "file": "ci/run.sh",
      "contributingPRs": [
        169
      ],
      "combinedSha256": "6b00e645028235b38715a2cfc863f7d1c04c0dedfdab00729bbdb1dad0b34711",
      "identicalToSoleContributor": true
    },
    {
      "file": "docs/CI_WOODPECKER.md",
      "contributingPRs": [
        169
      ],
      "combinedSha256": "483451683179ab90e0a5859adfd07d0b4c28df01c8df3ff2d43cd55702617727",
      "identicalToSoleContributor": true
    },
    {
      "file": "docs/CLI.md",
      "contributingPRs": [
        177
      ],
      "combinedSha256": "a17a7521a69fd1dfe5007b20394f0f964b322ab9dbba7f10df8e23aeadf74f0b",
      "identicalToSoleContributor": true
    },
    {
      "file": "docs/COORDINATED_PERFORMANCE.md",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "c618b4334cc781e4c637ab62a2bb619b4539faf6cb2b959db824e35c62768abe",
      "identicalToSoleContributor": true
    },
    {
      "file": "docs/EPISODE_OBSERVATION.md",
      "contributingPRs": [
        173,
        176
      ],
      "combinedSha256": "67d7c1ba936b0e90bc72a819e0d5fa1637e39fec02b39dca61d3872ed0fa6725",
      "comparison": "combined change; complete patch and full integration gate are the evidence"
    },
    {
      "file": "docs/WALKING_CONTACT_STUDY.md",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "1991e1dbbba22f72e507ed82b567a3b2910eb6a535bca02eb12dc0cfbd6f8e0d",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/src/commands/episode.ts",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "b0c0f70a1d090f6a6fd49b11895cb8db47d16962dd74587bcf6788571c81a0a7",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/src/main.ts",
      "contributingPRs": [
        177
      ],
      "combinedSha256": "04211cb45188545706c0f8b7b9ce85a422db22879f8dc9756085c23bd8f62428",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/src/run.ts",
      "contributingPRs": [
        177
      ],
      "combinedSha256": "25691ad617f3fbd4dcae868138298b0a823ea75744f354b0579531b261ce8133",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/tests/cli-output-pipe.test.ts",
      "contributingPRs": [
        177
      ],
      "combinedSha256": "eadd32953e91915a42de61576f951e493b2a8adcaa5f9eef85bb43cc7ab91476",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/tests/cli-subprocess-output.test.ts",
      "contributingPRs": [
        177
      ],
      "combinedSha256": "cf1a4ad2c1144e6bbb89e27cc76fc0b1f58288d189b80ffcfb5bde4a2f0ece4b",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/cli/tests/episode-midpoints.test.ts",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "bc07ef31eee9967abad2e17531c915c78d8a951f1d1a2bdeaa2dce9558bd99c2",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/comic-episodes/src/EpisodeComposition.tsx",
      "contributingPRs": [
        172
      ],
      "combinedSha256": "604e02ffc416f88433f8a807eed503e55c756d4ebc43de4a75e81d441f937e39",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx",
      "contributingPRs": [
        172
      ],
      "combinedSha256": "fe0de2f7547ecc936623eef0823cfb20b4b522827ef0178582eef576670d2ef7",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/comic-episodes/src/render/still-midpoints.mts",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "9b328316ed0aab81e407874109a8caf88366910ab6945d85cbfa4e2bb52d9288",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/episode-ir/src/articulated-performance.ts",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "8311d270d3dffddbcc0adaad2b117fad87bf24041ff85efaab795f4e5b6cd854",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/episode-materializer/scripts/moving-support-fixture.ts",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "0061697a9034f72e8943e0605d817a273079a609b5eafb5d8332b908300b337e",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/episode-materializer/scripts/walking-contact-fixture.ts",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "495899e25624ad2e8301d40597f7c441b4cf82f46447a95d65abd16be4f15838",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/episode-materializer/tests/support/moving-support-fixture.ts",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "3c8d1bfb5cfcf9e49368383c8e54bb2afcf49674e023350200804b4f76e0496f",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/episode-materializer/tests/support/walking-contact-fixture.ts",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "eb03d99e314931ca39a2cefdd06fad393d0864f543d293c99b58614d70cd9615",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/episode-observe.d.ts",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "af059be3bc4f98c5f26b4dc209f63e5aa07829cec9fba6e7ded31f5739634bef",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/episode-observe.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "e031871f92f2380261d1fe80c6024ce1f8904b2db9d1118853e26646c3cff91a",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/moving-support-fixture.test.mjs",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "f680db220be9e817b523a8dde3ac6c16ea7848d8e11edfb63628a3579305c5c9",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/moving-support.test.mjs",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "84c595d44cc2f433fc0f624d346a0f92448ea3a04dbd6b5af4b70a9d253fd4d5",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/observation-frames.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "69543aaa3d6f22396e6184990075599ce911745bc71e3614fc5365f6537a68e8",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/observation-frames.test.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "3fa34e27fd7330e57a020b50de9a7f01370dd5ca10c46f6689393c243febd2c1",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/observation-packet.test.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "55133a36cb431827cbdc5619e8c3d6447e99d6b507920474005672a4ae0bc4e9",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/performance-contracts.mjs",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "9a7dcd36ab89c0a6b7f63a0d2ecb136e5254da7794f4aba40b57b5249d0d5afe",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/performance-contracts.test.mjs",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "2443191f4c4344e51e86c36f7e1dc00ed816528d6045fbe2ccccfe40453ab5f5",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/performance-inspection.test.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "955bf8abe0490d9cc4d037b9e3f18db8e724e7d3facc14cc64db65fa93b41e38",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/performance-observation.mjs",
      "contributingPRs": [
        175
      ],
      "combinedSha256": "b6c4a4ec92bd22030aa7f9c61d80f456f4b4ed175e4028215f0901491720860f",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/performance-violation-frames.test.mjs",
      "contributingPRs": [
        173
      ],
      "combinedSha256": "df273dd117ba4318aa745ca17f93f2171d5a54b3d5348d8c8d96d29f757f42cf",
      "identicalToSoleContributor": true
    },
    {
      "file": "packages/render-cli/src/walking-contact.test.mjs",
      "contributingPRs": [
        171
      ],
      "combinedSha256": "83e7443ed26eddb6f355f0f46ff0f8bb8b7812d7453f8ca9ef40f33d3472a6a7",
      "identicalToSoleContributor": true
    }
  ]
}
```

```json
[
  {
    "case": "negative",
    "originalPacket": "df983777ad5f8277cef3b2ae8439c2bd95b0485ba27b69cc90d1699e7f654965",
    "currentPacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
    "oldPngCount": 32,
    "newPngCount": 35,
    "addedFrames": [
      1,
      3,
      4
    ],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  },
  {
    "case": "positive",
    "originalPacket": "77836218e2f019f5928a1b1c268a51e1e430ebcb1324679f0706fb5287b66513",
    "currentPacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
    "oldPngCount": 32,
    "newPngCount": 32,
    "addedFrames": [],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  }
]
```

```json
{
  "negativePacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
  "positivePacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
  "initialFrame": 59,
  "inspectedFrame": 1,
  "exactRunFrameUrl": "http://127.0.0.1:4298/episodes/991-fixture-moving-support#evidence=zero-employee%2F20260921063252%2Fc9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e%2F1",
  "extraPacketRequestsOnInspect": 0,
  "sourceRoundTrip": true,
  "repairedSummary": "Performance checks: 0 failed · 15 passed · 0 unknown · 0 not applicable",
  "noInspectionButtonsForPassingChecks": true,
  "pageErrors": [],
  "overflow": 0
}
```

```json
[
  {
    "file": "packages/render-cli/src/episode-observe.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "e031871f92f2380261d1fe80c6024ce1f8904b2db9d1118853e26646c3cff91a",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/episode-observe.d.ts",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "af059be3bc4f98c5f26b4dc209f63e5aa07829cec9fba6e7ded31f5739634bef",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-frames.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "69543aaa3d6f22396e6184990075599ce911745bc71e3614fc5365f6537a68e8",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-packet.test.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "55133a36cb431827cbdc5619e8c3d6447e99d6b507920474005672a4ae0bc4e9",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePanel.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "294ac48f6a47afbedbcc4c22a8a2b1faae9323ac1ea8aa89644887f8b6d95c2c",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePerformance.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "d35581c606298f3e15244513ce52f57be7fc285d186cc04cddf9aa6c85f0b972",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/lib/performance-checks.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "9ac199278a46deb887adf942716d886f97c6be65b39a5ee68ab7fd29c7e97608",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/tests/performance-checks.test.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "106aa41c417459930391741c5d4a8bb545a4af6d76dce658f461e5f7290cc947",
    "identicalToCombined": true
  }
]
```

```json
{
  "packet": "b39ffac4851ba2eda4ac7fabb1ddebac35f46de88eec3ad3507453ebd1a0e01c",
  "requestedMoment": "plant-turn-02",
  "clips": [
    {
      "momentId": "plant-turn-02",
      "file": "moment-plant-turn-02.mp4",
      "digest": "sha256:c6a30706502dd862124cfa15019e3eea80782621d194c868be027fb0cd8d7335",
      "startMs": 2000,
      "endMs": 4000,
      "plane": "decoded-output-transcoded-excerpt"
    }
  ],
  "frames": [
    {
      "frame": 0,
      "momentId": "travel-01"
    },
    {
      "frame": 1,
      "momentId": "travel-01"
    },
    {
      "frame": 2,
      "momentId": "travel-01"
    },
    {
      "frame": 3,
      "momentId": "travel-01"
    },
    {
      "frame": 4,
      "momentId": "travel-01"
    },
    {
      "frame": 58,
      "momentId": "travel-01"
    },
    {
      "frame": 59,
      "momentId": "travel-01"
    },
    {
      "frame": 60,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 61,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 89,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 90,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 104,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 119,
      "momentId": "plant-turn-02"
    },
    {
      "frame": 240,
      "momentId": null
    },
    {
      "frame": 247,
      "momentId": null
    },
    {
      "frame": 248,
      "momentId": null
    },
    {
      "frame": 359,
      "momentId": null
    }
  ],
  "sameAllPerformanceFindings": true,
  "sameAll360Hashes": true
}
```

Filtered-observation scope was also checked on the actual negative receipt: --moment=plant-turn-02 produces only that moment’s excerpt, but retains full-movie hashes/findings and globally measured failure frames 1/3/4 from travel-01. The docs’ moment-filter statement concerns declared-window selection; it must not be read as an exclusive filter on all packet evidence. This is an explicit scope limit, not a claim that frame1 belongs to plant-turn-02. Filtered packet b39ffac4851ba2eda4ac7fabb1ddebac35f46de88eec3ad3507453ebd1a0e01c preserves all 360 hashes and all 15 findings.

The source-union audit found exactly 38 files: 36 match their sole contributing PR byte-for-byte; only .gitignore and docs/EPISODE_OBSERVATION.md combine multiple PRs.

Source audit reproduction:

```python
import pathlib,subprocess,json,hashlib
r=pathlib.Path('/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes');e=pathlib.Path('/Users/rodbot/Documents/SA_Media/recon/overnight-20260921');base='6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606'
heads={p['number']:p['headRefOid'] for p in json.loads((e/'final-pr-status.json').read_text()) if p['number'] in [169,171,172,173,175,176,177]}
def git(*a):return subprocess.check_output(['git',*a],cwd=r)
files={}
for n,h in heads.items():
 for f in git('diff','--name-only',base,h).decode().splitlines():files.setdefault(f,[]).append(n)
actual=set(git('diff','--name-only',base,'HEAD').decode().splitlines());assert actual==set(files)
rows=[]
for f,owners in sorted(files.items()):
 b=git('show',f'HEAD:{f}');row={'file':f,'contributingPRs':sorted(owners),'combinedSha256':hashlib.sha256(b).hexdigest()}
 if len(owners)==1:
  assert b==git('show',f'{heads[owners[0]]}:{f}'),f
  row['identicalToSoleContributor']=True
 else:row['comparison']='combined change; complete patch and full integration gate are the evidence'
 rows.append(row)
x={'combinedHead':git('rev-parse','HEAD').decode().strip(),'base':base,'contributorHeads':heads,'fileCount':len(rows),'singleContributorByteMatches':sum(len(x['contributingPRs'])==1 for x in rows),'files':rows}
(e/'integration/final-source-audit.json').write_text(json.dumps(x,indent=2)+'\n');print(json.dumps({k:v for k,v in x.items() if k!='files'},indent=2));print('Overlapping files:',[x['file'] for x in rows if len(x['contributingPRs'])>1])
```

Packet parity reproduction:

```python
import pathlib,json,subprocess,hashlib
root=pathlib.Path('/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes'); e=pathlib.Path('/Users/rodbot/Documents/SA_Media/recon/overnight-20260921/failure-navigation');media=pathlib.Path('/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/991-fixture-moving-support')
oldneg=json.loads((e.parent/'stance-slip/negative-window-selection.json').read_text())['data']
oldpos=json.loads((media/'20260921063351/observations/77836218e2f019f5928a1b1c268a51e1e430ebcb1324679f0706fb5287b66513/packet.json').read_text())
results=[]
for label,old in [('negative',oldneg),('positive',oldpos)]:
 new=json.loads((e/f'{label}-observe.json').read_text())['data']; oldframes={x['frame']:x for x in old['frames']};newframes={x['frame']:x for x in new['frames']}
 assert old['hashes']==new['hashes'];assert old['performance']==new['performance'];assert all(newframes[k]==v for k,v in oldframes.items())
 added=sorted(set(newframes)-set(oldframes));assert added==([1,3,4] if label=='negative' else [])
 results.append({'case':label,'originalPacket':old['packetKey'],'currentPacket':new['packetKey'],'oldPngCount':len(oldframes),'newPngCount':len(newframes),'addedFrames':added,'allOriginalPngDigestsAndMetadataIdentical':True,'all360FrameHashesIdentical':True,'all15FindingsIdentical':True})
(e/'combined-parity.json').write_text(json.dumps(results,indent=2)+'\n')
files=[('codex/contract-inspection-frames',f'packages/render-cli/src/{name}') for name in ['episode-observe.mjs','episode-observe.d.ts','observation-frames.mjs','observation-packet.test.mjs']]+[('codex/studio-performance-findings',f'apps/studio-web/{name}') for name in ['src/app/components/EvidencePanel.tsx','src/app/components/EvidencePerformance.tsx','src/app/lib/performance-checks.ts','tests/performance-checks.test.ts']]
parity=[]
for branch,f in files:
 a=subprocess.check_output(['git','show',f'{branch}:{f}'],cwd=root);b=(root/f).read_bytes();assert a==b;parity.append({'file':f,'standaloneBranch':branch,'sha256':hashlib.sha256(a).hexdigest(),'identicalToCombined':True})
(e/'candidate-file-parity.json').write_text(json.dumps(parity,indent=2)+'\n');print(json.dumps(results,indent=2))
```

Complete combined patch against main 6022dda8 follows. No render binaries, generated PCM or media are included.

```diff
diff --git a/.gitignore b/.gitignore
index 69fe96ce..d3f4a87b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -247,3 +247,13 @@ packages/image/assets/fonts
 /.episode-cache/993-fixture-coordinated-performance.*.json
 /packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
 /.episode-cache/fixture-coordinated-performance.audio-report.json
+# Local walking-contact study uses the same vault-only speech transport.
+/content/episodes/992-fixture-walking-contact.md
+/.episode-cache/992-fixture-walking-contact.*.json
+/packages/assets/public/episodes/992-fixture-walking-contact.*.json
+/.episode-cache/fixture-walking-contact.audio-report.json
+
+# Locally generated moving-support study; generator and contracts are committed.
+content/episodes/991-fixture-moving-support.md
+.episode-cache/*moving-support*
+packages/assets/public/episodes/991-fixture-moving-support.*
diff --git a/apps/studio-web/src/app/components/EvidencePanel.tsx b/apps/studio-web/src/app/components/EvidencePanel.tsx
index 4e4072bb..aa529ce9 100644
--- a/apps/studio-web/src/app/components/EvidencePanel.tsx
+++ b/apps/studio-web/src/app/components/EvidencePanel.tsx
@@ -8,6 +8,7 @@ import {
   type EvidenceSelection,
 } from "../lib/evidence-selection.js";
 
+import { EvidencePerformance } from "./EvidencePerformance.js";
 import { EvidenceComparison } from "./EvidenceComparison.js";
 
 type Run = {
@@ -272,6 +273,13 @@ export function EvidencePanel({
               {packet.analysis.artisticQuality}.
             </p>
           </details>
+          <EvidencePerformance
+            performance={packet.performance ?? []}
+            availableFrames={packet.frames.map((item) => item.frame)}
+            onInspectFrame={selectFrame}
+            qualification={packet.analysis.performanceQualification}
+            onSource={onSource}
+          />
           {frame && run && (
             <>
               <label>
diff --git a/apps/studio-web/src/app/components/EvidencePerformance.tsx b/apps/studio-web/src/app/components/EvidencePerformance.tsx
new file mode 100644
index 00000000..c8d330ac
--- /dev/null
+++ b/apps/studio-web/src/app/components/EvidencePerformance.tsx
@@ -0,0 +1,111 @@
+import type { ObservationPacket } from "@sa/render-cli/episode-observe";
+import {
+  findingMeasurement,
+  findingInspectionFrame,
+  type Finding,
+} from "../lib/performance-checks.js";
+
+const labels = {
+  pass: "Passed",
+  fail: "Failed",
+  unknown: "Unknown",
+  "not-applicable": "Not applicable",
+};
+const colors = {
+  pass: "text-green-700 dark:text-green-300",
+  fail: "text-red-700 dark:text-red-300",
+  unknown: "text-amber-700 dark:text-amber-300",
+  "not-applicable": "text-sa-muted",
+};
+
+export function EvidencePerformance({
+  performance,
+  qualification,
+  onSource,
+  availableFrames = [],
+  onInspectFrame,
+}: {
+  performance: ObservationPacket["performance"];
+  qualification: string;
+  onSource: (line: number, momentId: string | null) => void;
+  availableFrames?: readonly number[];
+  onInspectFrame?: (frame: number) => void;
+}) {
+  const findings = performance.flatMap((group) =>
+    (group.contracts ?? []).map((finding) => ({
+      entity: group.entity,
+      finding,
+    })),
+  );
+  const priority = { fail: 0, unknown: 1, pass: 2, "not-applicable": 3 };
+  findings.sort(
+    (a, b) => priority[a.finding.status] - priority[b.finding.status],
+  );
+  if (!findings.length)
+    return (
+      <p className="text-xs text-sa-muted">
+        No authored performance checks recorded.
+      </p>
+    );
+  const count = (status: Finding["status"]) =>
+    findings.filter(({ finding }) => finding.status === status).length;
+  return (
+    <details
+      aria-label="Performance checks"
+      className="rounded border border-sa-border p-2 text-sm"
+    >
+      <summary className="cursor-pointer">
+        Performance checks:{" "}
+        <span className={count("fail") ? colors.fail : ""}>
+          {count("fail")} failed
+        </span>{" "}
+        · {count("pass")} passed · {count("unknown")} unknown ·{" "}
+        {count("not-applicable")} not applicable
+      </summary>
+      <p className="my-2 text-xs text-sa-muted">
+        Authored numeric checks for this render. Overall qualification:{" "}
+        {qualification}.
+      </p>
+      <ul className="max-h-80 space-y-3 overflow-y-auto">
+        {findings.map(({ entity, finding }) => {
+          const frame = findingInspectionFrame(finding, availableFrames);
+          return (
+            <li key={`${entity}/${finding.id}`} className="break-words">
+              <div className="flex flex-wrap items-center gap-x-2">
+                <strong className={colors[finding.status]}>
+                  {labels[finding.status]}
+                </strong>
+                <span>
+                  {finding.momentId} · {finding.id}
+                </span>
+                {frame !== null && onInspectFrame && (
+                  <button
+                    type="button"
+                    className="underline"
+                    onClick={() => onInspectFrame(frame)}
+                  >
+                    Inspect frame {frame}
+                  </button>
+                )}
+                {finding.sourceLine !== null &&
+                  Number.isSafeInteger(finding.sourceLine) &&
+                  finding.sourceLine > 0 && (
+                    <button
+                      type="button"
+                      className="underline"
+                      onClick={() =>
+                        onSource(finding.sourceLine!, finding.momentId)
+                      }
+                    >
+                      Current source
+                    </button>
+                  )}
+              </div>
+              <p className="text-xs">{findingMeasurement(finding)}</p>
+            </li>
+          );
+        })}
+      </ul>
+    </details>
+  );
+}
diff --git a/apps/studio-web/src/app/lib/performance-checks.ts b/apps/studio-web/src/app/lib/performance-checks.ts
new file mode 100644
index 00000000..9beb508e
--- /dev/null
+++ b/apps/studio-web/src/app/lib/performance-checks.ts
@@ -0,0 +1,114 @@
+import type { ObservationPacket } from "@sa/render-cli/episode-observe";
+
+export type Finding = NonNullable<
+  ObservationPacket["performance"][number]["contracts"]
+>[number];
+const value = (input: unknown, unit: string) =>
+  typeof input === "number" && Number.isFinite(input)
+    ? `${Number(input.toPrecision(4))} ${unit}`
+    : "not recorded";
+
+export function findingMeasurement(finding: Finding): string {
+  if (typeof finding.reason === "string") return finding.reason;
+  const contract =
+    finding.contract !== null &&
+    typeof finding.contract === "object" &&
+    !Array.isArray(finding.contract)
+      ? (finding.contract as Record<string, unknown>)
+      : {};
+  if (finding.kind === "stance") return stanceMeasurement(finding, contract);
+  if (finding.kind === "gaze")
+    return `Angle error: ${value(finding.maximumAngleDegrees, "°")} · limit ${value(finding.toleranceDegrees, "°")}`;
+  if (finding.kind === "gesture-stress")
+    return `Stress offset: ${value(finding.maximumOffsetFrames, "frames")} · limit ${value(contract.maxOffsetFrames, "frames")} · excursion ${value(finding.excursionPixels, "px")} · minimum ${value(contract.minExcursionPixels, "px")}`;
+  if (finding.kind === "carry" && Array.isArray(finding.measurements)) {
+    const values = finding.measurements as {
+      jumpPixels?: unknown;
+      velocityDeltaPixelsPerSecond?: unknown;
+    }[];
+    const maximum = (key: keyof (typeof values)[number]) => {
+      const numbers = values
+        .map((item) => item?.[key])
+        .filter(
+          (item): item is number =>
+            typeof item === "number" && Number.isFinite(item),
+        );
+      return numbers.length === values.length && numbers.length
+        ? Math.max(...numbers)
+        : null;
+    };
+    return `Boundary jump: ${value(maximum("jumpPixels"), "px")} · limit ${value(contract.maxJumpPixels, "px")} · velocity change ${value(maximum("velocityDeltaPixelsPerSecond"), "px/s")} · limit ${value(contract.maxVelocityDeltaPixelsPerSecond, "px/s")}`;
+  }
+  return "No numeric measurement recorded.";
+}
+
+function stanceMeasurement(
+  finding: Finding,
+  contract: Record<string, unknown>,
+) {
+  const label =
+    finding.mode === "placement"
+      ? "Placement error"
+      : finding.mode === "support-relative-drift"
+        ? "Support-relative drift"
+        : "Drift";
+  const displacement = `${label}: ${value(finding.maximumDistancePixels, "px")} · limit ${value(finding.tolerancePixels, "px")}`;
+  if (
+    contract.maxSlipPixels === undefined &&
+    finding.slipTolerancePixels === undefined
+  )
+    return displacement;
+  return `${displacement} · accumulated slip ${value(finding.integratedSlipPixels, "px")} · limit ${value(finding.slipTolerancePixels, "px")} · peak slip speed ${value(finding.maximumSlipPixelsPerSecond, "px/s")}`;
+}
+
+/** Navigate only to captured inspection frames explicitly named by a failed check. */
+export function findingInspectionFrame(
+  finding: Finding,
+  available: readonly number[],
+): number | null {
+  if (finding.status !== "fail") return null;
+  const frames = (value: unknown): unknown[] =>
+    Array.isArray(value) ? value : [];
+  let candidates: unknown[] = [];
+  if (finding.kind === "stance" || finding.kind === "gaze") {
+    const slipFailed =
+      typeof finding.integratedSlipPixels === "number" &&
+      typeof finding.slipTolerancePixels === "number" &&
+      finding.integratedSlipPixels > finding.slipTolerancePixels;
+    candidates = slipFailed
+      ? [...frames(finding.worstSlipFrames)].reverse()
+      : [finding.worstFrame];
+  } else if (finding.kind === "gesture-stress") {
+    candidates = stressApexFrames(finding);
+  } else if (finding.kind === "carry") {
+    const boundary = frames(finding.frames);
+    candidates = [...boundary.slice(2), ...boundary.slice(0, 2)];
+  }
+  return (
+    candidates.find(
+      (frame): frame is number =>
+        typeof frame === "number" &&
+        Number.isSafeInteger(frame) &&
+        frame >= 0 &&
+        available.includes(frame),
+    ) ?? null
+  );
+}
+function stressApexFrames(finding: Finding): number[] {
+  const apices = Array.isArray(finding.apexFrames)
+    ? finding.apexFrames.filter(
+        (frame): frame is number =>
+          typeof frame === "number" && Number.isSafeInteger(frame),
+      )
+    : [];
+  const window = finding.stressFrames;
+  if (
+    !Array.isArray(window) ||
+    window.length !== 2 ||
+    !window.every(Number.isSafeInteger)
+  )
+    return apices;
+  const offset = (frame: number) =>
+    Math.max(window[0] - frame, frame - window[1] + 1, 0);
+  return apices.sort((a, b) => offset(b) - offset(a));
+}
diff --git a/apps/studio-web/tests/performance-checks.test.ts b/apps/studio-web/tests/performance-checks.test.ts
new file mode 100644
index 00000000..5a61487e
--- /dev/null
+++ b/apps/studio-web/tests/performance-checks.test.ts
@@ -0,0 +1,194 @@
+import { expect, it } from "vitest";
+import { createElement } from "react";
+import { renderToStaticMarkup } from "react-dom/server";
+import {
+  findingMeasurement,
+  findingInspectionFrame,
+  type Finding,
+} from "../src/app/lib/performance-checks.js";
+import { EvidencePerformance } from "../src/app/components/EvidencePerformance.js";
+const finding = (values: Partial<Finding>): Finding => ({
+  id: "check",
+  kind: "stance",
+  momentId: "travel",
+  sourcePath: "episode.md",
+  sourceLine: 26,
+  status: "fail",
+  ...values,
+});
+it("keeps failed, unknown and intentional cuts distinct from passing checks", () => {
+  const contracts = [
+    finding({ id: "slip", maximumDistancePixels: 160, tolerancePixels: 0.5 }),
+    finding({
+      id: "held",
+      status: "pass",
+      maximumDistancePixels: 0,
+      tolerancePixels: 0.5,
+    }),
+    finding({ id: "missing", status: "unknown", reason: "Missing capture" }),
+    finding({
+      id: "cut",
+      kind: "cut",
+      status: "not-applicable",
+      reason: "Editorial cut",
+    }),
+  ];
+  const html = renderToStaticMarkup(
+    createElement(EvidencePerformance, {
+      performance: [
+        {
+          entity: "articulated:travel/performer",
+          rootDistancePixels: 160,
+          contracts,
+          status: "unknown",
+        },
+      ],
+      qualification: "UNKNOWN",
+      onSource: () => {},
+    }),
+  );
+  expect(html).toContain("1 failed");
+  expect(html).toContain("1 passed");
+  expect(html).toContain("1 unknown");
+  expect(html).toContain("1 not applicable");
+  expect(html).toContain("Overall qualification: UNKNOWN");
+  expect(html).toContain("160 px");
+  expect(html).toContain("limit 0.5 px");
+  expect(html).toContain("Missing capture");
+  expect(html).toContain("Editorial cut");
+});
+it("does not show an unmeasured render as passing", () => {
+  const html = renderToStaticMarkup(
+    createElement(EvidencePerformance, {
+      performance: [],
+      qualification: "UNKNOWN",
+      onSource: () => {},
+    }),
+  );
+  expect(html).toContain("No authored performance checks recorded");
+  expect(html).not.toContain("passed");
+});
+it("shows authored stress tolerances and excursion minimum from the bound contract", () => {
+  const text = findingMeasurement(
+    finding({
+      kind: "gesture-stress",
+      maximumOffsetFrames: 4,
+      excursionPixels: 20,
+      contract: { maxOffsetFrames: 2, minExcursionPixels: 50 },
+    }),
+  );
+  expect(text).toContain("4 frames");
+  expect(text).toContain("limit 2 frames");
+  expect(text).toContain("minimum 50 px");
+});
+it("summarizes the worst boundary measurements with delivery units and limits", () => {
+  const text = findingMeasurement(
+    finding({
+      kind: "carry",
+      measurements: [
+        { jumpPixels: 2, velocityDeltaPixelsPerSecond: 30 },
+        { jumpPixels: 160, velocityDeltaPixelsPerSecond: 0 },
+      ],
+      contract: { maxJumpPixels: 0.5, maxVelocityDeltaPixelsPerSecond: 1 },
+    }),
+  );
+  expect(text).toContain("160 px");
+  expect(text).toContain("30 px/s");
+  expect(text).toContain("limit 1 px/s");
+});
+it("does not invent missing or non-finite measurements", () => {
+  const text = findingMeasurement(finding({ maximumDistancePixels: NaN }));
+  expect(text).toContain("not recorded");
+  expect(text).not.toContain("NaN");
+  expect(
+    findingMeasurement(
+      finding({ status: "unknown", reason: "Singular support bone matrix" }),
+    ),
+  ).toBe("Singular support bone matrix");
+});
+
+it("shows accumulated slip independently of passing displacement and retains legacy text", () => {
+  const measurement = finding({
+    mode: "support-relative-drift",
+    maximumDistancePixels: 0.4,
+    tolerancePixels: 0.5,
+    integratedSlipPixels: 4,
+    slipTolerancePixels: 0.5,
+    maximumSlipPixelsPerSecond: 4,
+    contract: { maxSlipPixels: 0.5 },
+  });
+  expect(findingMeasurement(measurement)).toBe(
+    "Support-relative drift: 0.4 px · limit 0.5 px · accumulated slip 4 px · limit 0.5 px · peak slip speed 4 px/s",
+  );
+  expect(
+    findingMeasurement(
+      finding({ maximumDistancePixels: 0, tolerancePixels: 0.5 }),
+    ),
+  ).toBe("Drift: 0 px · limit 0.5 px");
+  expect(
+    findingMeasurement(finding({ contract: { maxSlipPixels: 0.5 } })),
+  ).toContain("accumulated slip not recorded");
+});
+
+it("selects a measured slip endpoint, not a passing displacement peak, only if available", () => {
+  const result = finding({
+    integratedSlipPixels: 4,
+    slipTolerancePixels: 0.5,
+    worstSlipFrames: [0, 1],
+    worstFrame: 3,
+  });
+  expect(findingInspectionFrame(result, [1, 3])).toBe(1);
+  expect(findingInspectionFrame(result, [3])).toBeNull();
+  expect(
+    findingInspectionFrame({ ...result, status: "unknown" }, [1, 3]),
+  ).toBeNull();
+  expect(
+    findingInspectionFrame({ ...result, status: "pass" }, [1, 3]),
+  ).toBeNull();
+  expect(findingInspectionFrame(finding({ worstFrame: "3" }), [3])).toBeNull();
+});
+it("selects the greatest stress offset and destination side of a carry without mutating evidence", () => {
+  const apices = [12, 5, 25];
+  expect(
+    findingInspectionFrame(
+      finding({
+        kind: "gesture-stress",
+        apexFrames: apices,
+        stressFrames: [10, 20],
+      }),
+      [5, 12, 25],
+    ),
+  ).toBe(25);
+  expect(apices).toEqual([12, 5, 25]);
+  expect(
+    findingInspectionFrame(
+      finding({ kind: "carry", frames: [58, 59, 60, 61] }),
+      [58, 59, 60, 61],
+    ),
+  ).toBe(60);
+});
+it("offers inspection only for a verified packet frame", () => {
+  const props = {
+    performance: [
+      {
+        entity: "articulated:travel/performer",
+        rootDistancePixels: 160,
+        contracts: [finding({ worstFrame: 3 })],
+        status: "unknown" as const,
+      },
+    ],
+    qualification: "UNKNOWN",
+    onSource: () => {},
+    onInspectFrame: () => {},
+  };
+  expect(
+    renderToStaticMarkup(
+      createElement(EvidencePerformance, { ...props, availableFrames: [3] }),
+    ),
+  ).toContain("Inspect frame 3");
+  expect(
+    renderToStaticMarkup(
+      createElement(EvidencePerformance, { ...props, availableFrames: [0] }),
+    ),
+  ).not.toContain("Inspect frame");
+});
diff --git a/ci/run.sh b/ci/run.sh
index 1a7a9fd1..1aefa725 100755
--- a/ci/run.sh
+++ b/ci/run.sh
@@ -22,6 +22,10 @@ git cat-file -e "$base^{commit}"
 job=$(mktemp -d "${TMPDIR:-/tmp}/ducktyper-${lane}.XXXXXXXX")
 export DT_CI_HEAD=$head DT_CI_BASE=$base
 export HOME="$job/home" npm_config_cache="$job/npm-cache"
+# Retry idempotent registry reads inside this execution, never test commands or
+# whole pipelines. Four retries wait 10/20/40/80 seconds; lane timeouts still bind.
+export npm_config_fetch_retries=4 npm_config_fetch_retry_factor=2
+export npm_config_fetch_retry_mintimeout=10000 npm_config_fetch_retry_maxtimeout=120000
 mkdir -p "$HOME" "$job/evidence"
 git clone --quiet --no-hardlinks --no-local "$source_root" "$job/source"
 cd "$job/source"
diff --git a/docs/CI_WOODPECKER.md b/docs/CI_WOODPECKER.md
index 82f35b96..a2081f13 100644
--- a/docs/CI_WOODPECKER.md
+++ b/docs/CI_WOODPECKER.md
@@ -49,6 +49,23 @@ credentials. The existing trusted controller independently observes every
 required leaf, configuration digest, worker identity and execution result.
 `ci/report.mjs` is an additional consistency check, not publication authority.
 
+Registry reads use npm's bounded transport retry policy: four retries, factor 2,
+10-second minimum delay and 120-second maximum delay (10/20/40/80 seconds between
+attempts). These settings cover idempotent registry reads on network failures or
+HTTP 5xx responses, as specified by [npm's fetch configuration](https://docs.npmjs.com/cli/v10/using-npm/config/#fetch-retries).
+They do not retry tests, lifecycle scripts or whole CI executions. Existing lane
+timeouts still bound total runtime; exhausted installation failures fail the lane.
+Caches remain isolated per job. Persistent caches and registry mirrors require a
+separate provisioning change.
+
+The trusted verifier rejects Woodpecker restarts with a nonzero `rerun_count`,
+even when all steps pass. After investigating a failed execution, use the
+installed controller's `zeo ci server request --runtime-root <root> --policy <id>
+--pull <number> --generation <attempt-name>` to request a fresh execution bound
+to the current head and base. Preserve the failed run's evidence. Do not use an
+empty commit or loosen the verifier to qualify a restart. The controller selects
+and binds source; the caller does not supply replacement source or policy bytes.
+
 A failed, cancelled, missing or skipped required leaf must remain unsuccessful.
 `ci/retain.mjs` emits render evidence and the release proof bundle into
 controller-retained logs without upload credentials. The normal artifact budget
diff --git a/docs/CLI.md b/docs/CLI.md
index 9f0af350..13b6e2f1 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -43,7 +43,7 @@ such as `sa-snapshot CMD=...` and `flatten-src` remain available.
 3. **Global flags** — `--json`, `--tips` / `--no-tips`, `--dry-run`, `--help`, `--version`, `--no-color`.
 4. **No prompts** — missing flags exit `2` with Fix / Did you mean.
 5. **Exit codes** — `0` ok, `1` check failure, `2` usage, `3` environment.
-6. **JSON** — `--json` → structured stdout only; tips/progress on stderr.
+6. **JSON** — `--json` → structured stdout only; tips/progress and inherited child-process output go to stderr. Pending writes drain before process exit, including large observation packets piped to agents.
 7. **Discovery** — `dt commands --json` is the machine catalog.
 
 ## Quick start
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index 0451c9df..d16a101d 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -64,6 +64,20 @@ qualification stays UNKNOWN even if every declared numeric check passes.
 The observation key includes the performance analyzer modules' file digests, so
 changing measurement code produces a new packet identity for the same movie.
 
+Contract lookup indexes each invocation's captured records by entity and frame.
+Every matching record is retained: duplicate captures still yield UNKNOWN, and
+missing frames or duplicate actors are not replaced or collapsed. The index is
+rebuilt for each analysis, so changed evidence cannot reuse a stale lookup. This
+removes a whole-trace scan per contract sample without changing measurements.
+
+A local synthetic probe on Node 24.19.0 (Apple M4 Pro) used six stance contracts,
+1,800 sampled frames and 18,000 trace records. Three calls before indexing took
+1,485/1,476/1,478 ms; indexed calls took 4.73/2.13/3.78 ms. These are analyzer-only
+measurements, not episode-render or full observation-packet latency guarantees.
+Replaying the retained 960-record production trace for the four-moment study
+produced identical results for all four groups and thirteen contracts. The new
+analyzer digest still produces a distinct packet identity.
+
 ## Reproduce through production
 
 The tracked builder uses `996-fixture-agent-observation.md` as its base and
@@ -116,3 +130,66 @@ moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
 listening/intelligibility, dynamic asset closure, painted support and natural
 acting remain unqualified. Rig-anchored captions are still a separate contract;
 legacy bubbles have not been restored.
+
+## Moving supports
+
+A stance may use `support: { kind: bone, actorRef: platform, boneRef: root }`.
+The named bone must belong to a different actor in the same production; missing
+actors/bones and self-support are rejected during admission. Existing point and
+`first-frame` supports retain their behavior.
+
+The observer takes the foot's first captured delivery point, maps it into the
+support bone's local coordinates with the inverse first-frame affine matrix, then
+carries that fixed offset through each captured support matrix. The maximum
+Euclidean difference from the actual foot is measured in **delivery pixels**, using
+the existing `maxDistancePixels` tolerance. This handles translated, rotated,
+scaled and reflected support frames; subtracting world-space translations alone
+would not handle rotating supports. All matrices and anchors come from the render
+trace; the observer does not resolve the rig again.
+
+Missing/duplicate support actors or captures, invalid matrices and matrices with
+absolute determinant below `1e-12` yield UNKNOWN. This is drift relative to an
+initial offset, not proof that the foot began on a painted surface. It does not
+establish contact area, friction, weight transfer, balance or continuous-time
+motion. Maximum drift is not integrated slip distance.
+
+The generated `991-fixture-moving-support` study carries the performer 160 pixels
+on a visible platform in its first two seconds, then retains the existing plant,
+turn, speech/gesture and continuity study. Both feet have support-relative stance
+contracts. The platform remains present in later moments. It is deliberately a
+carried pose, not walking. Removing the rider's root motion while retaining the
+platform's motion makes both support contracts fail by more than 150 pixels.
+
+```sh
+npx tsx packages/episode-materializer/scripts/moving-support-fixture.ts <two-second-right-here.wav> "$SA_MEDIA_ROOT"
+npx dt content-lint --path=content/episodes/991-fixture-moving-support.md
+npx dt episode-render --episode=991-fixture-moving-support --ratio=1x1 --quality=social --experimental-articulated
+npx dt episode-observe --episode=991-fixture-moving-support --receipt=<exact-run>/receipt.json --json
+```
+
+The generator refuses existing output files and embeds only supplied PCM; it does
+not invoke a speech provider. Generated source, IR and movie bytes remain local.
+
+### Accumulated stance slip
+
+A stance may additionally declare `maxSlipPixels` (finite, nonnegative). The
+observer then sums the length of every adjacent captured anchor step within the
+half-open stance interval. For a moving support, it first maps the previous
+anchor through the inverse previous support matrix and the current support
+matrix, then measures the remaining displacement in current delivery pixels.
+This subtracts captured support translation, rotation, scale and reflection;
+it does not re-run the rig solver. Repeated back-and-forth slip accumulates even
+when the anchor returns to its initial location.
+
+The result exposes `integratedSlipPixels`, mean/maximum slip speed in px/s,
+`slipDurationSeconds`, the worst adjacent frame pair, and the authored slip
+budget. Duration is `(sampleCount - 1) / fps`: a `[0, 3)` window covers two
+observed motion intervals, not three. At least two captured frames are required.
+Missing, duplicate, singular or non-finite evidence remains UNKNOWN. Both the
+existing displacement budget and the optional slip budget must pass. Omitting
+`maxSlipPixels` preserves the previous result and assessment exactly.
+
+These are discrete-frame path lengths (speed integrated over the sampled
+intervals), not continuous/subframe travel, painted sole contact, friction,
+physical world units or a natural-gait qualification. The moving-support study
+opts into a 0.5 px accumulated-slip budget for each sole.
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..f7631cc4 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -18,7 +18,23 @@ and explicit unknown/not-run checks. Frame candidates use downsampled 96×96
 luma and a median/MAD threshold; small local defects can escape that heuristic.
 Full-sequence reference comparison checks every frame. Neither comparison is
 an aesthetic verdict. Reveal-aware hold selection is shared with the existing
-midpoint command.
+midpoint command. Selected PNGs are extracted in one decoding pass with frame
+synchronization disabled, then mapped from extraction order to actual movie-frame
+filenames. Missing requested frames refuse the packet; partial temporary files are
+removed. The extractor's bytes participate in the analyzer digest.
+
+Declared performance windows also contribute decoded inspection frames: their
+first, middle and last displayed samples plus adjacent context inside the moment.
+Gesture contracts include the authored stress window; carry/cut boundaries include
+two displayed samples on each side where the movie permits. These are inspection
+candidates, not new measurements or acoustic/paint qualification. Contract samples
+are deduplicated and capped at 64 per packet, evenly distributed through their
+sorted timeline when over budget. Existing moment/hold and temporal-outlier frames
+remain additional samples; the cap does not limit total packet frames. A moment
+filter limits contract selection to those moments (carry context may include its
+predecessor). Invalid/off-grid intervals add no invented frames; contract assessment
+retains its independent UNKNOWN behavior. The full movie and per-moment excerpts
+remain necessary for motion review; sampled stills do not prove complete coverage.
 
 ## Binding and trace
 
@@ -61,6 +77,14 @@ preview requires explicit experimental opt-in and stays UNKNOWN. The Evidence
 tab displays decoded final-output frames, source navigation, interval playback
 and the state recorded during the render. It verifies served artifact digests.
 
+The evidence view summarizes authored performance checks separately from overall
+qualification: failed, passed, unknown and not-applicable counts. Expanding the
+summary lists failures and unknowns first, with recorded measurements, authored
+limits and links to the current source. An empty or unmeasured packet is never
+presented as passing. Results belong to the selected historical render; editing
+current source does not rewrite its findings. Opening the list uses the already
+loaded packet and makes no additional observation request.
+
 ## Coordinated-performance audit
 
 The reference is the org IR bible draft v4 §§14.4–14.5 and painted-bounds design
@@ -324,3 +348,19 @@ as source-linked numeric findings under `performance[].contracts`. See
 [Coordinated performance study](COORDINATED_PERFORMANCE.md) for the discrete-frame
 contract, reproduction and injected-violation evidence. Unasserted semantics and
 overall natural-acting/paint qualification remain UNKNOWN.
+
+Failed authored checks add their measured worst-displacement/slip frames,
+stress apex frames, or carry boundary frames plus one adjacent frame on each
+side to inspection selection. This separate budget is capped at64 frames,
+spread across the sorted timeline, in addition to declared-window and existing
+samples. No measurements are recomputed for selection; UNKNOWN reasons do not
+produce invented frame numbers. Large failure sets may exceed this inspection
+budget; the full numeric findings remain in the packet.
+
+Failed performance checks offer an **Inspect frame** action when a measured
+failure frame is included in the verified packet. It keeps the historical
+run/packet and changes only the selected frame. Accumulated-slip failures prefer
+the measured slip interval endpoint; stress failures prefer the apex furthest
+from the declared window; carries prefer the destination side. Older packets
+without that inspection frame, passing findings and UNKNOWN findings do not
+get an invented navigation target.
diff --git a/docs/WALKING_CONTACT_STUDY.md b/docs/WALKING_CONTACT_STUDY.md
new file mode 100644
index 00000000..94422461
--- /dev/null
+++ b/docs/WALKING_CONTACT_STUDY.md
@@ -0,0 +1,90 @@
+# Walking-contact study
+
+This experimental follow-up to [the coordinated study](COORDINATED_PERFORMANCE.md)
+authors stance during root travel, not only after arrival. It reuses the existing
+rig, source format, compiler/materializer, renderer and first-frame drift contract.
+It does not introduce an IK solver or qualify a natural gait.
+
+The root moves 160 delivery pixels in the first 45 frames, then holds. Foot-local
+translation counters that motion during each declared stance. The other foot
+swings up by 30 delivery pixels between contacts. The last foot lands at frame 55,
+leaving a stationary interval before the next moment's carry check. This is a
+stylized cutout step with piecewise-linear tracks and a level body.
+
+## Authored contact windows
+
+All windows below are local to the 60-frame travel moment at 30 fps and half-open.
+Landing frames belong to both adjoining support windows where appropriate.
+
+| Contract | Anchor | Frames | Maximum drift |
+| --- | --- | --- | --- |
+| left-first-step | left-sole | [0,16) | 0.5 px |
+| right-first-step | right-sole | [15,31) | 0.5 px |
+| left-second-step | left-sole | [30,46) | 0.5 px |
+| right-arrival | right-sole | [45,60) | 0.5 px |
+| left-arrival | left-sole | [55,60) | 0.5 px |
+
+Every displayed travel frame has at least one declared support foot. These are
+stationary nominal sole anchors, not certified contact with a painted ground or
+a moving support. Swing intervals do not acquire stance verdicts.
+
+All five use `support: first-frame`. The source builder explicitly authors the
+root and local-foot paths; measurements come from the captured world anchors.
+Removing the two authored foot counter-motion tracks while retaining root travel
+makes the first three contracts fail. This distinguishes a translated pose from
+the declared planted-foot step without inferring that either looks natural.
+Missing captured samples remain UNKNOWN.
+
+The subsequent plant/turn, speech/gesture and pose-carry moments are preserved
+from the coordinated study, including its independent gaze mark and tolerances.
+The scene has eighteen contracts in total.
+
+## Reproduction
+
+Supply the same two-second PCM WAVE saying “Right here.” described by the
+coordinated study. The recording and generated source stay outside git.
+
+```sh
+npx tsx packages/episode-materializer/scripts/walking-contact-fixture.ts /path/to/right-here.wav "$SA_MEDIA_ROOT"
+npx dt doctor
+npx dt content-lint --path=content/episodes/992-fixture-walking-contact.md
+npx dt episode-render --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+npx dt episode-observe --episode=992-fixture-walking-contact --receipt=<exact-run>/receipt.json --json
+npx dt episode-midpoints --episode=992-fixture-walking-contact --ratio=1x1 --experimental-articulated
+```
+
+The builder refuses existing source/audio destinations. The ordinary renderer
+performs compile, materialization and export; the observer consumes that exact
+movie's trace. `episode-midpoints` now forwards the same explicit articulated
+opt-in to the still renderer. Its default remains off. Experimental stills use
+`midpoints-articulated-experimental` and a distinct props filename; they are a
+separate render execution, not decoded proof of the movie. Hold/reveal selection
+is unchanged. Decoded movie frames and the movie's captured anchors remain the
+evidence for the movie.
+
+The focused gate is:
+
+```sh
+npm test -w @sa/render-cli -- src/walking-contact.test.mjs
+npm test -w @ducktyper/cli -- tests/episode-midpoints.test.ts
+```
+
+It checks source-contract preservation through compilation/materialization,
+support coverage and swing height, failure after removing authored foot motion,
+missing-capture refusal and explicit/default-off still opt-in forwarding. Tests
+use silent PCM; they make no audible-speech claim.
+
+## Qualification limits
+
+Natural gait, weight transfer, knees/hips, acceleration smoothness, friction,
+moving supports, painted contact and physical balance remain unqualified. Foot
+and body shapes can overlap; fixed eyes and the crude mouth are unchanged.
+The existing square render still carries the frame's 9×16 label. Neither a
+numeric pass nor a still image establishes convincing walking, intelligibility
+or overall artistic acceptance. The authored stress window remains a declaration,
+not an acoustic measurement.
+
+Review evidence is retained in `$SA_MEDIA_ROOT/recon/overnight-20260921/walking-contact/`
+and published as a flat Markdown review on org issue #721. The packet identifies
+the exact source, run, movie and analyzer, including whether the render's code
+revision was clean or dirty.
diff --git a/packages/cli/src/commands/episode.ts b/packages/cli/src/commands/episode.ts
index 1117d2d4..d5a8d68e 100644
--- a/packages/cli/src/commands/episode.ts
+++ b/packages/cli/src/commands/episode.ts
@@ -401,6 +401,13 @@ export const episodeCommands: CommandDefinition[] = [
         default: "9x16",
         description: "Aspect ratio",
       },
+      {
+        name: "experimental-articulated",
+        type: "boolean",
+        default: false,
+        description:
+          "Opt into articulated stills with UNKNOWN paint qualification.",
+      },
     ],
     examples: ["dt episode-midpoints --episode=foo"],
     related: ["episode-render"],
@@ -432,7 +439,13 @@ export const episodeCommands: CommandDefinition[] = [
             ctx,
             "episode-midpoints",
             "packages/comic-episodes/src/render/still-midpoints.mts",
-            [`--episode=${ep.value}`, `--ratio=${ratio}`],
+            [
+              `--episode=${ep.value}`,
+              `--ratio=${ratio}`,
+              ...(ctx.args["experimental-articulated"]
+                ? ["--experimental-articulated"]
+                : []),
+            ],
             { cwd: path.join(ctx.repoRoot, "packages/comic-episodes") },
           ),
       ]);
diff --git a/packages/cli/src/main.ts b/packages/cli/src/main.ts
index 6e117fdb..be1751c7 100644
--- a/packages/cli/src/main.ts
+++ b/packages/cli/src/main.ts
@@ -130,10 +130,13 @@ const isMain =
 
 if (isMain) {
   run(process.argv.slice(2)).then(
-    (code) => process.exit(code),
+    (code) => {
+      // Let pending stdout/stderr writes drain, including large piped JSON.
+      process.exitCode = code;
+    },
     (err) => {
       writeErr(err instanceof Error ? (err.stack ?? err.message) : String(err));
-      process.exit(3);
+      process.exitCode = 3;
     },
   );
 }
diff --git a/packages/cli/src/run.ts b/packages/cli/src/run.ts
index 3cd94b3c..84f16357 100644
--- a/packages/cli/src/run.ts
+++ b/packages/cli/src/run.ts
@@ -22,6 +22,8 @@ export type SpawnSpec = {
   env?: NodeJS.ProcessEnv;
   /** If true, inherit stdio; else pipe and capture (default inherit). */
   inherit?: boolean;
+  /** Keep child diagnostics off structured parent stdout. */
+  stdoutToStderr?: boolean;
 };
 
 export async function spawnExit(spec: SpawnSpec): Promise<number> {
@@ -30,7 +32,11 @@ export async function spawnExit(spec: SpawnSpec): Promise<number> {
     const child = spawn(spec.cmd, spec.args, {
       cwd: spec.cwd,
       env: spec.env ?? process.env,
-      stdio: inherit ? "inherit" : "pipe",
+      stdio: inherit
+        ? spec.stdoutToStderr
+          ? ["inherit", 2, 2]
+          : "inherit"
+        : "pipe",
       shell: false,
     });
     child.on("error", reject);
@@ -55,6 +61,7 @@ export async function runSpawn(
     const code = await spawnExit({
       ...spec,
       cwd: spec.cwd ?? ctx.repoRoot,
+      stdoutToStderr: ctx.global.json || spec.stdoutToStderr,
     });
     return fromExitCode(code, label);
   } catch (err) {
diff --git a/packages/cli/tests/cli-output-pipe.test.ts b/packages/cli/tests/cli-output-pipe.test.ts
new file mode 100644
index 00000000..cb7d8b0e
--- /dev/null
+++ b/packages/cli/tests/cli-output-pipe.test.ts
@@ -0,0 +1,41 @@
+import { spawnSync } from "node:child_process";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { describe, expect, it } from "vitest";
+
+import { getCatalog } from "../src/catalog.js";
+
+const cli = fileURLToPath(new URL("../bin/dt.mjs", import.meta.url));
+const repoRoot = path.resolve(path.dirname(cli), "../../..");
+
+function invoke(...args: string[]) {
+  return spawnSync(process.execPath, [cli, ...args], {
+    cwd: repoRoot,
+    encoding: "utf8",
+    maxBuffer: 4 * 1024 * 1024,
+    timeout: 20_000,
+  });
+}
+
+describe("CLI output through a pipe", () => {
+  it("drains a complete catalog larger than the pipe buffer before exiting", () => {
+    const expected = `${JSON.stringify(getCatalog(), null, 2)}\n`;
+    expect(Buffer.byteLength(expected)).toBeGreaterThan(65_536);
+    const result = invoke("commands", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(0);
+    expect(result.stdout).toBe(expected);
+    expect(JSON.parse(result.stdout)).toEqual(getCatalog());
+  });
+
+  it("preserves usage exit status and its JSON error payload", () => {
+    const result = invoke("not-a-ducktyper-command", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(2);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: false,
+      kind: "usage-error",
+    });
+    expect(result.stderr).toContain("Unknown command");
+  });
+});
diff --git a/packages/cli/tests/cli-subprocess-output.test.ts b/packages/cli/tests/cli-subprocess-output.test.ts
new file mode 100644
index 00000000..f06c1f42
--- /dev/null
+++ b/packages/cli/tests/cli-subprocess-output.test.ts
@@ -0,0 +1,60 @@
+import { spawnSync } from "node:child_process";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+function invoke(json: boolean, code: number) {
+  const runUrl = new URL("../src/run.ts", import.meta.url).href;
+  const formatUrl = new URL("../src/format.ts", import.meta.url).href;
+  const outcomeUrl = new URL("../src/outcome.ts", import.meta.url).href;
+  const childProgram = `process.stdout.write("child-out\\n".repeat(10000)); process.stderr.write("child-err\\n"); process.exitCode=${code};`;
+  const program = `
+    import {runSpawn} from ${JSON.stringify(runUrl)};
+    import {emitOutcome} from ${JSON.stringify(formatUrl)};
+    import {exitCodeFor} from ${JSON.stringify(outcomeUrl)};
+    const global = {json: ${json}, tips:false, dryRun:false, noColor:true, help:false, version:false};
+    const ctx = {repoRoot:process.cwd(),args:{},positionals:[],raw:[],global};
+    const outcome = await runSpawn(ctx, 'fixture-child', {
+      cmd:process.execPath,
+      args:['--eval', ${JSON.stringify(childProgram)}],
+    });
+    emitOutcome(outcome, global);
+    process.exitCode = exitCodeFor(outcome);
+  `;
+  return spawnSync(
+    process.execPath,
+    ["--import", "tsx", "--input-type=module", "--eval", program],
+    {
+      cwd: repoRoot,
+      encoding: "utf8",
+      maxBuffer: 1024 * 1024,
+      timeout: 20_000,
+    },
+  );
+}
+
+it.each([0, 1])(
+  "keeps child logs out of JSON stdout on child exit %s",
+  (code) => {
+    const result = invoke(true, code);
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(code);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: code === 0,
+      kind: code === 0 ? "ok" : "check-failure",
+    });
+    // The two child streams may interleave when they share the stderr pipe.
+    expect(result.stderr.replace("child-err\n", "")).toBe(
+      "child-out\n".repeat(10000),
+    );
+    expect(result.stderr).toContain("child-err\n");
+  },
+);
+
+it("preserves inherited child stdout and stderr for text-mode commands", () => {
+  const result = invoke(false, 0);
+  expect(result.error).toBeUndefined();
+  expect(result.status).toBe(0);
+  expect(result.stdout.match(/child-out\n/g)).toHaveLength(10000);
+  expect(result.stderr).toBe("child-err\n");
+});
diff --git a/packages/cli/tests/episode-midpoints.test.ts b/packages/cli/tests/episode-midpoints.test.ts
new file mode 100644
index 00000000..849389c0
--- /dev/null
+++ b/packages/cli/tests/episode-midpoints.test.ts
@@ -0,0 +1,46 @@
+import path from "node:path";
+import { afterEach, expect, it, vi } from "vitest";
+import { episodeCommands } from "../src/commands/episode";
+import * as run from "../src/run";
+import { ok } from "../src/outcome";
+import type { CommandContext } from "../src/types";
+
+afterEach(() => vi.restoreAllMocks());
+it.each([false, true])(
+  "forwards articulated still opt-in only when explicitly enabled (%s)",
+  async (enabled) => {
+    const materialize = episodeCommands.find(
+      (command) => command.name === "episode-materialize",
+    )!;
+    vi.spyOn(materialize, "handler").mockResolvedValue(ok());
+    const invoke = vi.spyOn(run, "runTsx").mockResolvedValue(ok());
+    const ctx: CommandContext = {
+      repoRoot: path.resolve("../.."),
+      positionals: [],
+      raw: [],
+      args: {
+        episode: "992-fixture-walking-contact",
+        ratio: "1x1",
+        "experimental-articulated": enabled,
+      },
+      global: {
+        json: true,
+        tips: false,
+        dryRun: true,
+        noColor: true,
+        help: false,
+        version: false,
+      },
+    };
+    const outcome = await episodeCommands
+      .find((command) => command.name === "episode-midpoints")!
+      .handler(ctx);
+    expect(outcome.kind).toBe("ok");
+    expect(invoke).toHaveBeenCalledOnce();
+    expect(invoke.mock.calls[0][3]).toEqual([
+      "--episode=992-fixture-walking-contact",
+      "--ratio=1x1",
+      ...(enabled ? ["--experimental-articulated"] : []),
+    ]);
+  },
+);
diff --git a/packages/comic-episodes/src/EpisodeComposition.tsx b/packages/comic-episodes/src/EpisodeComposition.tsx
index 2b894957..b32b288e 100644
--- a/packages/comic-episodes/src/EpisodeComposition.tsx
+++ b/packages/comic-episodes/src/EpisodeComposition.tsx
@@ -357,7 +357,11 @@ export const EpisodeComposition: React.FC<EpisodeProps> = ({
         {/* Frame chrome. */}
         {frame >= COVER_FRAMES &&
         frame < durationInFrames - OUTRO_DURATION_F ? (
-          <EpisodeBrandFrame width={width} height={height} />
+          <EpisodeBrandFrame
+            width={width}
+            height={height}
+            aspectRatio={ratio}
+          />
         ) : null}
         <EpisodeCover
           episode={episode}
diff --git a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
index e36dbd63..c9f4f8c7 100644
--- a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
+++ b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
@@ -1,22 +1,25 @@
 import React from "react";
 import { AbsoluteFill } from "remotion";
+import type { AspectRatio } from "@sa/comic-primitives";
 import { infoPropChrome } from "@sa/comic-primitives/brand/active";
 import { brandIdentity } from "./descriptor";
 
 export interface EpisodeBrandFrameProps {
   width: number;
   height: number;
+  aspectRatio: AspectRatio;
 }
 
 /** Persistent franchise grammar around authored episode content. */
 export const EpisodeBrandFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) =>
   infoPropChrome.treatment === "schematic" ? (
-    <SchematicFrame width={width} height={height} />
+    <SchematicFrame width={width} height={height} aspectRatio={aspectRatio} />
   ) : (
-    <InstrumentFrame width={width} height={height} />
+    <InstrumentFrame width={width} height={height} aspectRatio={aspectRatio} />
   );
 
 const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
@@ -77,6 +80,7 @@ const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
 const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) => {
   const inset = width * 0.026;
   return (
@@ -96,7 +100,7 @@ const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
         top={height * 0.018}
       />
       <FrameLabel
-        text="LIVE FIELD · 9×16"
+        text={`LIVE FIELD · ${aspectRatio.replace("x", "×")}`}
         left={width * 0.63}
         top={height * 0.955}
       />
diff --git a/packages/comic-episodes/src/render/still-midpoints.mts b/packages/comic-episodes/src/render/still-midpoints.mts
index b9a0f49d..d30c0b1b 100644
--- a/packages/comic-episodes/src/render/still-midpoints.mts
+++ b/packages/comic-episodes/src/render/still-midpoints.mts
@@ -47,6 +47,7 @@ import console from "node:console";
 import { fileURLToPath } from "node:url";
 import {
   arg,
+  flag,
   assertRenderOutput,
   ensureRemotionRuntimeReady,
   resolveMediaRootSoft,
@@ -68,12 +69,13 @@ const REPO_ROOT = path.resolve(COMIC_ROOT, "..", "..");
 
 const slug = arg("episode");
 const ratio = arg("ratio", "9x16");
+const experimentalArticulated = flag("experimental-articulated");
 const brand = arg("brand", null);
 if (brand) process.env.SA_ACTIVE_BRAND = brand;
 const { brandId: activeBrandId } = resolveActiveBrand();
 if (!slug) {
   console.error(
-    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5]",
+    "Usage: node still-midpoints.mts --episode=<slug> [--ratio=9x16|1x1|4x5] [--experimental-articulated]",
   );
   process.exit(1);
 }
@@ -248,7 +250,13 @@ const mirrorSafeByKey = resolveEpisodeMirrorSafeByKey(stagedAbs);
 // Props JSON — same shape render.mjs writes.
 const cacheDir = path.join(REPO_ROOT, ".episode-cache");
 fs.mkdirSync(cacheDir, { recursive: true });
-const propsFile = path.join(cacheDir, `${slug}.${ratio}.midpoints.props.json`);
+const experimentalSuffix = experimentalArticulated
+  ? "-articulated-experimental"
+  : "";
+const propsFile = path.join(
+  cacheDir,
+  `${slug}.${ratio}.midpoints${experimentalSuffix}.props.json`,
+);
 fs.writeFileSync(
   propsFile,
   JSON.stringify(
@@ -257,6 +265,7 @@ fs.writeFileSync(
       actionsPath: stagedRel.replace(".ir.json", ".actions.json"),
       aspectRatio: ratio,
       mirrorSafeByKey,
+      ...(experimentalArticulated ? { experimentalArticulated: true } : {}),
     },
     null,
     2,
@@ -274,7 +283,7 @@ const mediaRoot = resolveMediaRootSoft();
 const baseOut = mediaRoot
   ? nestedBrandRunOutDir(mediaRoot, activeBrandId, "episodes", slug, nowStamp())
   : path.join(REPO_ROOT, "renders", activeBrandId, "episodes", slug);
-const outDir = path.join(baseOut, "midpoints");
+const outDir = path.join(baseOut, `midpoints${experimentalSuffix}`);
 fs.mkdirSync(outDir, { recursive: true });
 
 console.log(
diff --git a/packages/episode-ir/src/articulated-performance.ts b/packages/episode-ir/src/articulated-performance.ts
index dd886d5b..258a9b54 100644
--- a/packages/episode-ir/src/articulated-performance.ts
+++ b/packages/episode-ir/src/articulated-performance.ts
@@ -18,8 +18,15 @@ export const PerformanceContractSchema = z.discriminatedUnion("kind", [
       kind: z.literal("stance"),
       frames: interval,
       anchorRef: id,
-      support: z.union([point, z.literal("first-frame")]),
+      support: z.union([
+        point,
+        z.literal("first-frame"),
+        z
+          .object({ kind: z.literal("bone"), actorRef: id, boneRef: id })
+          .strict(),
+      ]),
       maxDistancePixels: positive,
+      maxSlipPixels: positive.optional(),
     })
     .strict(),
   z
@@ -102,6 +109,7 @@ export function admitPerformanceContracts(
       refs.every((ref) => anchors.has(ref)),
       "anchor missing",
     );
+    admitSupport(contract, production, fail);
     if ("frames" in contract)
       fail(contract.frames[1] <= frameCount, "interval outside moment");
     if (contract.kind === "gesture-stress") {
@@ -117,3 +125,30 @@ export function admitPerformanceContracts(
     }
   }
 }
+
+function admitSupport(
+  contract: PerformanceContract,
+  production: AuthoredProduction,
+  fail: (condition: unknown, message: string) => void,
+) {
+  if (contract.kind !== "stance") return;
+  if (contract.maxSlipPixels !== undefined)
+    fail(
+      contract.frames[1] - contract.frames[0] >= 2,
+      "slip requires at least two captured frames",
+    );
+  const reference = contract.support;
+  if (typeof reference !== "object" || Array.isArray(reference)) return;
+  const support = production.actors.find(
+    (actor) => actor.id === reference.actorRef,
+  );
+  fail(
+    reference.actorRef !== contract.actorRef,
+    "support must belong to a distinct actor",
+  );
+  fail(support, "support actor missing");
+  fail(
+    support?.rig.bones.some((bone) => bone.id === reference.boneRef),
+    "support bone missing",
+  );
+}
diff --git a/packages/episode-materializer/scripts/moving-support-fixture.ts b/packages/episode-materializer/scripts/moving-support-fixture.ts
new file mode 100644
index 00000000..93734626
--- /dev/null
+++ b/packages/episode-materializer/scripts/moving-support-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { movingSupportSource } from "../tests/support/moving-support-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/moving-support-fixture.ts <two-second PCM WAVE saying Right here.> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = movingSupportSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/991-fixture-moving-support/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/991-fixture-moving-support.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/scripts/walking-contact-fixture.ts b/packages/episode-materializer/scripts/walking-contact-fixture.ts
new file mode 100644
index 00000000..8a51b3f5
--- /dev/null
+++ b/packages/episode-materializer/scripts/walking-contact-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { walkingContactSource } from "../tests/support/walking-contact-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/walking-contact-fixture.ts <two-second Right here PCM WAVE> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = walkingContactSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/992-fixture-walking-contact/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/992-fixture-walking-contact.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/tests/support/moving-support-fixture.ts b/packages/episode-materializer/tests/support/moving-support-fixture.ts
new file mode 100644
index 00000000..2ff0994b
--- /dev/null
+++ b/packages/episode-materializer/tests/support/moving-support-fixture.ts
@@ -0,0 +1,83 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+/** A carried stance, not walking or a physics simulation. Uses supplied two-second PCM. */
+export function movingSupportSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as {
+    id: string;
+    articulated: MomentArticulated;
+  }[];
+  for (const [index, moment] of moments.entries()) {
+    const actor = moment.articulated.production.actors[0];
+    const rootTrack = actor.performances[0].tracks.find(
+      (track) => track.id === "travel-root",
+    );
+    if (index === 0) plantFeet(actor);
+    const platform = structuredClone(actor);
+    platform.id = "platform";
+    delete platform.visuals;
+    platform.rig.id = "support-platform";
+    platform.rig.morphology = "platform";
+    platform.rig.bones = platform.rig.bones.filter(
+      (bone) => bone.id === "root",
+    );
+    platform.rig.rotationChannels = [];
+    platform.rig.anchors = [{ id: "deck", bone: "root", point: [0, 8] }];
+    platform.rig.parts = [
+      {
+        id: "deck",
+        role: "deck",
+        kind: "rigid-polygon",
+        bone: "root",
+        attachment: [1, 0, 0, 1, 0, 0],
+        visible: true,
+        fill: "#526b78",
+        drawOrder: 0,
+        vertices: [
+          [-90, 8],
+          [90, 8],
+          [90, 22],
+          [-90, 22],
+        ],
+      },
+    ];
+    platform.performances[0].tracks = rootTrack
+      ? [structuredClone(rootTrack)]
+      : [];
+    platform.performances[0].constraints = [];
+    moment.articulated.production.actors.unshift(platform);
+    if (index === 0)
+      moment.articulated.performance = ["left-sole", "right-sole"].map(
+        (anchorRef) => ({
+          id: `ride-${anchorRef}`,
+          kind: "stance",
+          actorRef: actor.id,
+          anchorRef,
+          frames: [0, 60],
+          support: { kind: "bone", actorRef: platform.id, boneRef: "root" },
+          maxDistancePixels: 0.5,
+          maxSlipPixels: 0.5,
+        }),
+      );
+  }
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "991"')
+    .replaceAll("fixture-coordinated-performance", "fixture-moving-support")
+    .replaceAll("993-fixture-moving-support/", "991-fixture-moving-support/")
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Moving support and carried stance study",
+    );
+}
+
+function plantFeet(actor: MomentArticulated["production"]["actors"][number]) {
+  for (const track of actor.performances[0].tracks)
+    if (track.id.startsWith("travel-") && track.id !== "travel-root")
+      for (const key of track.keys) key.value = [0, 0];
+}
diff --git a/packages/episode-materializer/tests/support/walking-contact-fixture.ts b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
new file mode 100644
index 00000000..ff9ef97f
--- /dev/null
+++ b/packages/episode-materializer/tests/support/walking-contact-fixture.ts
@@ -0,0 +1,83 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated, PerformanceContract } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+
+/** Alternating ground contacts during travel; not a natural-gait qualification. */
+export function walkingContactSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as Array<{
+    id: string;
+    articulated: MomentArticulated;
+  }>;
+  const travel = moments[0].articulated;
+  const actor = travel.production.actors[0];
+  const paths: Record<string, Array<[number, number, number]>> = {
+    // Frame, local x, local y. Root travel is -80/-55/-25/0 at 0/15/30/45.
+    // In stance, the foot's local counter-motion holds its world-space mark.
+    "travel-left-foot": [
+      [0, 0, 0],
+      [15, -25, 0],
+      [22.5, -12.5, -15],
+      [30, 0, 0],
+      [45, -25, 0],
+      [50, -12.5, -15],
+      [55, 0, 0],
+      [60, 0, 0],
+    ],
+    "travel-right-foot": [
+      [0, 0, 0],
+      [7.5, 10, -15],
+      [15, 20, 0],
+      [30, -10, 0],
+      [37.5, -5, -15],
+      [45, 0, 0],
+      [60, 0, 0],
+    ],
+  };
+  for (const track of actor.performances[0].tracks) {
+    const keys = paths[track.id];
+    if (!keys) continue;
+    track.keys = keys.map(([frame, x, y], i) => ({
+      id: `contact-key-${i}`,
+      tick: frame * 1600,
+      value: [x, y],
+    }));
+  }
+  const contacts: Array<[string, string, [number, number]]> = [
+    ["left-first-step", "left-sole", [0, 16]],
+    ["right-first-step", "right-sole", [15, 31]],
+    ["left-second-step", "left-sole", [30, 46]],
+    ["right-arrival", "right-sole", [45, 60]],
+    ["left-arrival", "left-sole", [55, 60]],
+  ];
+  travel.performance = contacts.map(
+    ([id, anchorRef, frames]): PerformanceContract => ({
+      id,
+      kind: "stance",
+      actorRef: actor.id,
+      frames,
+      anchorRef,
+      support: "first-frame",
+      maxDistancePixels: 0.5,
+    }),
+  );
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "992"')
+    .replace(
+      "slug: fixture-coordinated-performance",
+      "slug: fixture-walking-contact",
+    )
+    .replaceAll(
+      "993-fixture-coordinated-performance/",
+      "992-fixture-walking-contact/",
+    )
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Alternating walking contacts and spoken gesture study",
+    );
+}
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index c2f1851e..18815465 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -63,3 +63,27 @@ export function temporalCandidates(distances: number[]): {
   kind: string;
 }[];
 export function compareFrameHashes(before: string[], after: string[]): number[];
+
+export function performanceInspectionFrames(
+  moments: {
+    startMs: number;
+    durationMs: number;
+    articulated?: {
+      performance?: {
+        kind: string;
+        frames?: number[];
+        stressFrames?: number[];
+      }[];
+    };
+  }[],
+  fps: number,
+  frameCount: number,
+  limit?: number,
+): number[];
+
+/** Bounded measured-failure frames plus immediate movie-frame context. */
+export function performanceViolationFrames(
+  performance: ObservationPacket["performance"],
+  frameCount: number,
+  limit?: number,
+): number[];
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index a91eccff..174c1089 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -1,3 +1,4 @@
+import { extractObservationFrames } from "./observation-frames.mjs";
 import { observeFailedEpisode } from "./render-failure.mjs";
 import { fileURLToPath } from "node:url";
 import { measurePerformance } from "./performance-observation.mjs";
@@ -43,6 +44,112 @@ export function compareFrameHashes(before, after) {
     (_, frame) => frame,
   ).filter((frame) => before[frame] !== after[frame]);
 }
+/** Inspection samples, not qualification: authored intervals are half-open. */
+export function performanceInspectionFrames(
+  moments,
+  fps,
+  frameCount,
+  limit = 64,
+) {
+  if (
+    !Number.isFinite(fps) ||
+    fps <= 0 ||
+    !Number.isSafeInteger(frameCount) ||
+    frameCount < 1 ||
+    !Number.isSafeInteger(limit) ||
+    limit < 2
+  )
+    throw new Error("Invalid inspection frame grid or limit");
+  const selected = new Set();
+  const add = (frame) => {
+    if (Number.isSafeInteger(frame) && frame >= 0 && frame < frameCount)
+      selected.add(frame);
+  };
+  for (const moment of moments) {
+    const first = (moment.startMs * fps) / 1000;
+    const count = (moment.durationMs * fps) / 1000;
+    if (
+      !Number.isSafeInteger(first) ||
+      !Number.isSafeInteger(count) ||
+      count < 1
+    )
+      continue;
+    const interval = (window) => {
+      if (!Array.isArray(window) || window.length !== 2) return;
+      const [start, end] = window;
+      if (
+        !Number.isSafeInteger(start) ||
+        !Number.isSafeInteger(end) ||
+        start < 0 ||
+        end <= start ||
+        end > count
+      )
+        return;
+      for (const local of [
+        start - 1,
+        start,
+        Math.floor((start + end - 1) / 2),
+        end - 1,
+        end,
+      ])
+        if (local >= 0 && local < count) add(first + local);
+    };
+    for (const contract of moment.articulated?.performance ?? []) {
+      if (contract.kind === "carry" || contract.kind === "cut") {
+        // Adjacent displayed samples on both sides, including velocity context.
+        for (const frame of [first - 2, first - 1, first, first + 1])
+          add(frame);
+      } else {
+        interval(contract.frames);
+        if (contract.kind === "gesture-stress") interval(contract.stressFrames);
+      }
+    }
+  }
+  return boundedFrames(selected, limit);
+}
+function boundedFrames(selected, limit) {
+  const frames = [...selected].sort((a, b) => a - b);
+  // Spread a bounded extraction budget across the full timeline, preserving ends.
+  return frames.length <= limit
+    ? frames
+    : Array.from(
+        { length: limit },
+        (_, i) => frames[Math.round((i * (frames.length - 1)) / (limit - 1))],
+      );
+}
+/** Select measured numeric violations, with adjacent movie-frame context. */
+export function performanceViolationFrames(
+  performance,
+  frameCount,
+  limit = 64,
+) {
+  if (
+    !Number.isSafeInteger(frameCount) ||
+    frameCount < 1 ||
+    !Number.isSafeInteger(limit) ||
+    limit < 2
+  )
+    throw new Error("Invalid violation frame grid or limit");
+  const selected = new Set();
+  const array = (value) => (Array.isArray(value) ? value : []);
+  for (const finding of performance.flatMap((group) => group.contracts ?? [])) {
+    if (finding.status !== "fail") continue;
+    const frames = [
+      finding.worstFrame,
+      ...array(finding.worstSlipFrames),
+      ...array(finding.kind === "gesture-stress" ? finding.apexFrames : null),
+      ...array(finding.kind === "carry" ? finding.frames : null),
+    ];
+    for (const frame of frames)
+      addViolationContext(selected, frame, frameCount);
+  }
+  return boundedFrames(selected, limit);
+}
+function addViolationContext(selected, frame, frameCount) {
+  if (!Number.isSafeInteger(frame) || frame < 0 || frame >= frameCount) return;
+  for (const nearby of [frame - 1, frame, frame + 1])
+    if (nearby >= 0 && nearby < frameCount) selected.add(nearby);
+}
 async function buildObservation({
   receiptPath,
   episode,
@@ -173,6 +280,7 @@ async function buildObservation({
     JSON.stringify(
       [
         "episode-observe.mjs",
+        "observation-frames.mjs",
         "performance-observation.mjs",
         "performance-contracts.mjs",
       ].map((name) => [
@@ -286,6 +394,12 @@ async function buildObservation({
         };
       });
   }
+  const trace = fs
+    .readFileSync(path.join(receipt.directory, receipt.trace.file), "utf8")
+    .trim()
+    .split("\n")
+    .map((line) => JSON.parse(line));
+  const performance = measurePerformance(trace, fps, ir);
   const selected = new Set([0, frameCount - 1]);
   for (const moment of moments) {
     for (const time of [
@@ -304,26 +418,16 @@ async function buildObservation({
       selected.add(frame);
     }
   }
+  for (const frame of performanceInspectionFrames(moments, fps, frameCount))
+    selected.add(frame);
+  for (const frame of performanceViolationFrames(performance, frameCount))
+    selected.add(frame);
   for (const finding of candidates.slice(0, 24)) selected.add(finding.frame);
+  const selectedFrames = [...selected].sort((a, b) => a - b);
+  await extractObservationFrames(receipt.outputPath, directory, selectedFrames);
   const frames = [];
-  for (const frame of [...selected].sort((a, b) => a - b)) {
+  for (const frame of selectedFrames) {
     const name = `frame-${String(frame).padStart(6, "0")}.png`;
-    await exec(
-      "ffmpeg",
-      [
-        "-v",
-        "error",
-        "-y",
-        "-i",
-        receipt.outputPath,
-        "-vf",
-        `select=eq(n\\,${frame})`,
-        "-frames:v",
-        "1",
-        path.join(directory, name),
-      ],
-      options,
-    );
     frames.push({
       frame,
       file: name,
@@ -369,11 +473,6 @@ async function buildObservation({
       plane: "decoded-output-transcoded-excerpt",
     });
   }
-  const trace = fs
-    .readFileSync(path.join(receipt.directory, receipt.trace.file), "utf8")
-    .trim()
-    .split("\n")
-    .map((line) => JSON.parse(line));
   const packet = {
     schemaVersion: "ducktyper-episode-observation/1",
     analyzerDigest,
@@ -408,7 +507,7 @@ async function buildObservation({
         "audio stem attribution",
       ],
     },
-    performance: measurePerformance(trace, fps, ir),
+    performance,
     resolved: trace.filter((record) => selected.has(record.frame)),
   };
   // Re-verify after analysis so a concurrent output/trace replacement cannot produce a success packet.
diff --git a/packages/render-cli/src/moving-support-fixture.test.mjs b/packages/render-cli/src/moving-support-fixture.test.mjs
new file mode 100644
index 00000000..b7d35065
--- /dev/null
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -0,0 +1,132 @@
+import { afterAll, beforeAll, expect, it, vi } from "vitest";
+import { readFile, writeFile, mkdtemp, rm, mkdir } from "node:fs/promises";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { compile } from "@sa/episode-compiler";
+import {
+  CompiledEpisodeSchema,
+  createArticulatedPlayback,
+} from "@sa/episode-ir";
+import { materialize } from "@sa/episode-materializer";
+import { movingSupportSource } from "../../episode-materializer/tests/support/moving-support-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "moving-support-study-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "991-fixture-moving-support.md");
+  await writeFile(filePath, movingSupportSource(source, silentWave()));
+  const result = await compile({ filePath, now: "2026-09-21T00:00:00Z" });
+  expect(result.diagnostics.filter((d) => d.level === "error")).toEqual([]);
+  const compiled = CompiledEpisodeSchema.parse(result.episode);
+  const speech = compiled.moments[2].articulated.speech;
+  const file = path.join(root, speech.audioFile);
+  await mkdir(path.dirname(file), { recursive: true });
+  await writeFile(file, silentWave());
+  vi.stubEnv("SA_MEDIA_ROOT", root);
+  episode = CompiledEpisodeSchema.parse(
+    (await materialize(compiled, { skipMusicBed: true })).episode,
+  );
+  expect(episode.moments.map((m) => m.articulated.performance)).toEqual(
+    compiled.moments.map((m) => m.articulated.performance),
+  );
+  expect(
+    episode.moments[0].articulated.performance.map((c) => c.maxSlipPixels),
+  ).toEqual([0.5, 0.5]);
+  records = [];
+  for (const m of episode.moments) {
+    const player = await createArticulatedPlayback(m.articulated, m, {
+      width: 1080,
+      height: 1080,
+      fps: 30,
+      experimentalArticulated: true,
+    });
+    for (
+      let frame = (m.startMs * 30) / 1000;
+      frame < (m.endMs * 30) / 1000;
+      frame++
+    )
+      records.push({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      });
+  }
+}, 30000);
+afterAll(async () => {
+  vi.unstubAllEnvs();
+  if (root) await rm(root, { recursive: true, force: true });
+});
+const assess = (r = records, e = episode) =>
+  measurePerformance(r, 30, e).flatMap((m) => m.contracts);
+it("preserves external support intent through compile and materialize and passes the captured study", () => {
+  const findings = assess();
+  expect(findings).toHaveLength(15);
+  expect(findings.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(
+    findings.filter((c) => c.mode === "support-relative-drift"),
+  ).toHaveLength(2);
+});
+it.each(["missing-actor", "missing-bone", "self-support"])(
+  "rejects authored %s references",
+  (kind) => {
+    const e = structuredClone(episode);
+    const support = e.moments[0].articulated.performance[0].support;
+    if (kind === "missing-actor") support.actorRef = "missing";
+    if (kind === "missing-bone") support.boneRef = "missing";
+    if (kind === "self-support") support.actorRef = "performer";
+    expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+  },
+);
+it("detects authored rider slip when the platform still moves", async () => {
+  const e = structuredClone(episode),
+    m = e.moments[0];
+  const track = m.articulated.production.actors
+    .find((a) => a.id === "performer")
+    .performances[0].tracks.find((t) => t.id === "travel-root");
+  for (const key of track.keys) key.value = [-80, 0];
+  const player = await createArticulatedPlayback(m.articulated, m, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const changed = records.map((record) =>
+    record.entity === `articulated:${m.id}`
+      ? {
+          ...record,
+          data: { resolved: player.sample(record.frame).resolvedFrame },
+        }
+      : record,
+  );
+  const findings = assess(changed, e).filter(
+    (c) => c.mode === "support-relative-drift",
+  );
+  expect(findings).toHaveLength(2);
+  expect(
+    findings.every(
+      (c) =>
+        c.status === "fail" &&
+        c.maximumDistancePixels > 150 &&
+        c.integratedSlipPixels > 150,
+    ),
+  ).toBe(true);
+});
+
+it.each([-1, Infinity, NaN])("rejects invalid slip tolerance %s", (limit) => {
+  const e = structuredClone(episode);
+  e.moments[0].articulated.performance[0].maxSlipPixels = limit;
+  expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+});
+it("rejects a slip declaration with only one sampled frame", () => {
+  const e = structuredClone(episode);
+  e.moments[0].articulated.performance[0].frames = [0, 1];
+  expect(() => CompiledEpisodeSchema.parse(e)).toThrow(/slip requires/);
+});
diff --git a/packages/render-cli/src/moving-support.test.mjs b/packages/render-cli/src/moving-support.test.mjs
new file mode 100644
index 00000000..9236c80e
--- /dev/null
+++ b/packages/render-cli/src/moving-support.test.mjs
@@ -0,0 +1,171 @@
+import { expect, it } from "vitest";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
+const contract = {
+  id: "ride",
+  kind: "stance",
+  actorRef: "rider",
+  anchorRef: "sole",
+  frames: [0, 3],
+  support: { kind: "bone", actorRef: "platform", boneRef: "root" },
+  maxDistancePixels: 0.01,
+};
+const moment = {
+  id: "ride",
+  startMs: 0,
+  durationMs: 100,
+  articulated: { performance: [contract] },
+};
+const episode = { moments: [moment] };
+const matrices = [
+  [1, 0, 0, 1, 20, 30],
+  [0, 2, -3, 0, 50, 60],
+  [-2, 0, 0, 0.5, 80, 90],
+];
+const captures = () =>
+  matrices.map((m, frame) => ({
+    frame,
+    entity: "articulated:ride",
+    data: {
+      resolved: {
+        actors: [
+          {
+            id: "rider",
+            anchors: {
+              sole: [m[0] * 4 + m[2] * 5 + m[4], m[1] * 4 + m[3] * 5 + m[5]],
+            },
+          },
+          { id: "platform", boneMatrices: { root: m } },
+        ],
+      },
+    },
+  }));
+const assess = (records, m = moment) =>
+  assessPerformanceContracts(
+    indexPerformanceRecords(records),
+    30,
+    episode,
+    m,
+    "rider",
+  )[0];
+it("measures drift relative to translated, rotated, scaled and reflected support in delivery pixels", () => {
+  const result = assess(captures());
+  expect(result.status).toBe("pass");
+  expect(result.referenceLocalPoint).toEqual([4, 5]);
+  expect(result.maximumDistancePixels).toBe(0);
+  const world = structuredClone(moment);
+  world.articulated.performance[0].support = "first-frame";
+  expect(assess(captures(), world).status).toBe("fail");
+  const records = captures();
+  records[1].data.resolved.actors[0].anchors.sole[0] += 2;
+  expect(assess(records)).toMatchObject({
+    status: "fail",
+    maximumDistancePixels: 2,
+    worstFrame: 1,
+  });
+});
+it.each([
+  "missing-actor",
+  "duplicate-actor",
+  "missing-matrix",
+  "singular-first",
+  "singular-later",
+  "non-finite",
+  "duplicate-capture",
+  "missing-capture",
+])("keeps %s support evidence UNKNOWN", (kind) => {
+  const records = captures();
+  const actors = records[1].data.resolved.actors;
+  if (kind === "missing-actor") actors.pop();
+  if (kind === "duplicate-actor") actors.push(actors[1]);
+  if (kind === "missing-matrix") actors[1].boneMatrices = {};
+  if (kind === "singular-first")
+    records[0].data.resolved.actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "singular-later")
+    actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "non-finite") actors[1].boneMatrices.root = [NaN, 0, 0, 1, 0, 0];
+  if (kind === "duplicate-capture") records.push(records[1]);
+  if (kind === "missing-capture") records.splice(1, 1);
+  expect(assess(records).status).toBe("unknown");
+});
+
+const withSlip = (support = contract.support, limit = 0.01) => {
+  const m = structuredClone(moment);
+  Object.assign(m.articulated.performance[0], {
+    support,
+    maxDistancePixels: 1000,
+    maxSlipPixels: limit,
+  });
+  return m;
+};
+it("keeps a locked anchor slip-free through affine support motion", () => {
+  expect(assess(captures(), withSlip())).toMatchObject({
+    status: "pass",
+    integratedSlipPixels: 0,
+    maximumSlipPixelsPerSecond: 0,
+    slipDurationSeconds: 2 / 30,
+  });
+});
+it.each(["first-frame", [24, 35]])(
+  "detects back-and-forth slide with static support %j even inside displacement tolerance",
+  (support) => {
+    const records = captures();
+    for (const [i, record] of records.entries())
+      record.data.resolved.actors[0].anchors.sole = [i === 1 ? 25 : 24, 35];
+    const m = withSlip(support, 1.5);
+    m.articulated.performance[0].maxDistancePixels = 1;
+    expect(assess(records, m)).toMatchObject({
+      status: "fail",
+      maximumDistancePixels: 1,
+      integratedSlipPixels: 2,
+      meanSlipPixelsPerSecond: 30,
+      maximumSlipPixelsPerSecond: 30,
+      worstSlipFrames: [0, 1],
+    });
+    delete m.articulated.performance[0].maxSlipPixels;
+    const legacy = assess(records, m);
+    expect(legacy.status).toBe("pass");
+    expect(legacy).not.toHaveProperty("integratedSlipPixels");
+  },
+);
+it("sums moving-support slip in each destination frame's delivery pixels", () => {
+  const records = captures();
+  // Local X moves 4 -> 5 -> 4. Destination X scales are 2 and -2.
+  const m = matrices[1];
+  records[1].data.resolved.actors[0].anchors.sole = [
+    m[0] * 5 + m[2] * 5 + m[4],
+    m[1] * 5 + m[3] * 5 + m[5],
+  ];
+  expect(assess(records, withSlip(contract.support, 3))).toMatchObject({
+    status: "fail",
+    integratedSlipPixels: 4,
+    maximumSlipPixelsPerSecond: 60,
+    meanSlipPixelsPerSecond: 60,
+    maximumDistancePixels: 2,
+  });
+  expect(assess(records, withSlip(contract.support, 4)).status).toBe("pass");
+});
+it("does not let a passing slip budget hide a placement failure", () => {
+  const records = captures();
+  for (const record of records)
+    record.data.resolved.actors[0].anchors.sole = [24, 35];
+  const m = withSlip([0, 0], 0);
+  m.articulated.performance[0].maxDistancePixels = 1;
+  expect(assess(records, m)).toMatchObject({
+    status: "fail",
+    integratedSlipPixels: 0,
+  });
+});
+it("keeps missing intermediate samples and a one-frame slip window UNKNOWN", () => {
+  const records = captures();
+  records.splice(1, 1);
+  expect(assess(records, withSlip()).status).toBe("unknown");
+  const m = withSlip();
+  m.articulated.performance[0].frames = [0, 1];
+  expect(assess(captures(), m)).toMatchObject({
+    status: "unknown",
+    reason: "Slip needs two captured frames",
+  });
+});
diff --git a/packages/render-cli/src/observation-frames.mjs b/packages/render-cli/src/observation-frames.mjs
new file mode 100644
index 00000000..647671d8
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.mjs
@@ -0,0 +1,57 @@
+import fs from "node:fs";
+import path from "node:path";
+import { execFile } from "node:child_process";
+import { promisify } from "node:util";
+const exec = promisify(execFile);
+/** Decode selected movie frames once; publish only a complete numbered sequence. */
+export async function extractObservationFrames(movie, directory, frames) {
+  if (
+    frames.some(
+      (frame, i) =>
+        !Number.isSafeInteger(frame) ||
+        frame < 0 ||
+        (i > 0 && frame <= frames[i - 1]),
+    )
+  )
+    throw new Error(
+      "Inspection frames must be sorted unique nonnegative integers",
+    );
+  if (!frames.length) return;
+  const temporary = fs.mkdtempSync(path.join(directory, ".frames-"));
+  try {
+    await exec(
+      "ffmpeg",
+      [
+        "-v",
+        "error",
+        "-i",
+        movie,
+        "-vf",
+        `select=${frames.map((frame) => `eq(n\\,${frame})`).join("+")}`,
+        "-vsync",
+        "0",
+        "-start_number",
+        "0",
+        path.join(temporary, "frame-%06d.png"),
+      ],
+      { maxBuffer: 256 * 1024 * 1024, timeout: 180000 },
+    );
+    const names = fs.readdirSync(temporary).sort();
+    if (
+      names.length !== frames.length ||
+      names.some(
+        (name, i) => name !== `frame-${String(i).padStart(6, "0")}.png`,
+      )
+    )
+      throw new Error(
+        `Decoded inspection frame count ${names.length} differs from requested ${frames.length}`,
+      );
+    for (let i = 0; i < frames.length; i++)
+      fs.renameSync(
+        path.join(temporary, names[i]),
+        path.join(directory, `frame-${String(frames[i]).padStart(6, "0")}.png`),
+      );
+  } finally {
+    fs.rmSync(temporary, { recursive: true, force: true });
+  }
+}
diff --git a/packages/render-cli/src/observation-frames.test.mjs b/packages/render-cli/src/observation-frames.test.mjs
new file mode 100644
index 00000000..4d913ae7
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.test.mjs
@@ -0,0 +1,80 @@
+import { it, expect } from "vitest";
+import fs from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { execFileSync } from "node:child_process";
+import { extractObservationFrames } from "./observation-frames.mjs";
+
+it("preserves exact sparse decoded pixels and their movie-frame filenames without duplicate frames", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-"),
+  );
+  try {
+    const movie = path.join(directory, "movie.mkv");
+    execFileSync("ffmpeg", [
+      "-v",
+      "error",
+      "-f",
+      "lavfi",
+      "-i",
+      "testsrc=size=32x32:rate=30:duration=0.3",
+      "-c:v",
+      "ffv1",
+      movie,
+    ]);
+    const selected = [0, 2, 8];
+    await extractObservationFrames(movie, directory, selected);
+    for (const frame of selected) {
+      const expected = path.join(directory, "expected.png");
+      execFileSync("ffmpeg", [
+        "-v",
+        "error",
+        "-y",
+        "-i",
+        movie,
+        "-vf",
+        `select=eq(n\\,${frame})`,
+        "-frames:v",
+        "1",
+        expected,
+      ]);
+      expect(
+        fs.readFileSync(
+          path.join(directory, `frame-${String(frame).padStart(6, "0")}.png`),
+        ),
+      ).toEqual(fs.readFileSync(expected));
+    }
+    expect(
+      fs.readdirSync(directory).filter((name) => name.startsWith("frame-")),
+    ).toHaveLength(3);
+    expect(
+      fs.readdirSync(directory).some((name) => name.startsWith(".frames-")),
+    ).toBe(false);
+    const missing = path.join(directory, "missing");
+    fs.mkdirSync(missing);
+    await expect(
+      extractObservationFrames(movie, missing, [0, 99]),
+    ).rejects.toThrow("differs from requested");
+    expect(fs.readdirSync(missing)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+});
+it("refuses ambiguous frame order and cleans a failed decoder's temporary output", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-invalid-"),
+  );
+  try {
+    for (const frames of [[2, 0], [1, 1], [-1], [0.5]])
+      await expect(
+        extractObservationFrames("missing.mp4", directory, frames),
+      ).rejects.toThrow("sorted unique");
+    await expect(
+      extractObservationFrames("missing.mp4", directory, [0]),
+    ).rejects.toThrow();
+    await extractObservationFrames("missing.mp4", directory, []);
+    expect(fs.readdirSync(directory)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+});
diff --git a/packages/render-cli/src/observation-packet.test.mjs b/packages/render-cli/src/observation-packet.test.mjs
new file mode 100644
index 00000000..74ba9584
--- /dev/null
+++ b/packages/render-cli/src/observation-packet.test.mjs
@@ -0,0 +1,120 @@
+import { it, expect } from "vitest";
+import fs from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { execFileSync } from "node:child_process";
+import { observeEpisode } from "./episode-observe.mjs";
+import { fileDigest, writeRenderReceipt } from "./observation.mjs";
+
+it("builds a whole packet from bound media and trace before selecting measured failure frames", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-packet-"),
+  );
+  try {
+    const outputPath = path.join(directory, "fixture.mp4");
+    execFileSync("ffmpeg", [
+      "-v",
+      "error",
+      "-f",
+      "lavfi",
+      "-i",
+      "color=c=white:s=16x16:r=30:d=0.2",
+      "-c:v",
+      "libx264",
+      outputPath,
+    ]);
+    // Synthetic bound trace exercises the observer, not renderer/paint qualification.
+    const trace = Array.from({ length: 6 }, (_, frame) => ({
+      frame,
+      entity: "articulated:moment",
+      data: {
+        resolved: {
+          actors: [
+            {
+              id: "actor",
+              anchors: { sole: [frame === 1 ? 2 : 0, 0] },
+              boneMatrices: { root: [1, 0, 0, 1, 0, 0] },
+            },
+          ],
+        },
+      },
+    }));
+    fs.writeFileSync(
+      path.join(directory, "trace.ndjson"),
+      trace.map((row) => JSON.stringify(row)).join("\n") + "\n",
+    );
+    const ir = {
+      moments: [
+        {
+          id: "moment",
+          startMs: 0,
+          endMs: 200,
+          durationMs: 200,
+          sourceLine: 42,
+          articulated: {
+            production: {
+              actors: [
+                { id: "actor", rig: { bones: [{ id: "root", parent: null }] } },
+              ],
+            },
+            performance: [
+              {
+                id: "plant",
+                kind: "stance",
+                actorRef: "actor",
+                anchorRef: "sole",
+                support: "first-frame",
+                frames: [0, 6],
+                maxDistancePixels: 0.5,
+              },
+            ],
+          },
+        },
+      ],
+      stageTimeline: [],
+      audioTimeline: [],
+    };
+    fs.writeFileSync(
+      path.join(directory, "episode.ir.json"),
+      JSON.stringify(ir),
+    );
+    writeRenderReceipt(directory, {
+      exitStatus: 0,
+      runId: "synthetic",
+      episode: "fixture",
+      outputPath,
+      trace: {
+        file: "trace.ndjson",
+        digest: fileDigest(path.join(directory, "trace.ndjson")),
+        fps: 30,
+        frameCount: 6,
+      },
+      ir: {
+        file: "episode.ir.json",
+        digest: fileDigest(path.join(directory, "episode.ir.json")),
+      },
+    });
+    const packet = await observeEpisode({
+      episode: "fixture",
+      receiptPath: path.join(directory, "receipt.json"),
+    });
+    expect(packet.hashes).toHaveLength(6);
+    expect(packet.performance[0].contracts[0]).toMatchObject({
+      status: "fail",
+      worstFrame: 1,
+      maximumDistancePixels: 2,
+    });
+    const frame = packet.frames.find((frame) => frame.frame === 1);
+    expect(frame).toMatchObject({ momentId: "moment", sourceLine: 42 });
+    expect(frame.digest).toBe(
+      fileDigest(path.join(packet.directory, frame.file)),
+    );
+    expect(packet.analysis.performanceQualification).toBe("UNKNOWN");
+    expect(fs.existsSync(path.join(packet.directory, "packet.json"))).toBe(
+      true,
+    );
+    expect(fs.existsSync(path.join(directory, ".observe.lock"))).toBe(false);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+}, 30_000);
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index bb6f1e7a..b4907583 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -1,5 +1,18 @@
 /** Assess authored intentions using captured delivery anchors, never a second resolver. */
 const distance = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);
+/** Index this invocation's captures without resolving or deduplicating evidence. */
+export function indexPerformanceRecords(records) {
+  const entities = new Map();
+  for (const record of records) {
+    if (!record.entity.startsWith("articulated:")) continue;
+    let frames = entities.get(record.entity);
+    if (!frames) entities.set(record.entity, (frames = new Map()));
+    let captures = frames.get(record.frame);
+    if (!captures) frames.set(record.frame, (captures = []));
+    captures.push(record);
+  }
+  return entities;
+}
 const point = (actor, id) => {
   const p = actor?.anchors?.[id];
   if (!p || p.length !== 2 || !p.every(Number.isFinite))
@@ -7,9 +20,7 @@ const point = (actor, id) => {
   return p;
 };
 function sample(records, moment, actor, frame) {
-  const matches = records.filter(
-    (r) => r.entity === `articulated:${moment}` && r.frame === frame,
-  );
+  const matches = records.get(`articulated:${moment}`)?.get(frame) ?? [];
   if (matches.length !== 1)
     throw new Error(`Missing or duplicate capture at frame ${frame}`);
   const actors = matches[0].data.resolved.actors.filter((a) => a.id === actor);
@@ -33,22 +44,124 @@ function intervalSamples(records, moment, fps, c) {
     return { frame, actor: sample(records, moment.id, c.actorRef, frame) };
   });
 }
-function stance(samples, c) {
+function toLocal(p, m) {
+  const dx = p[0] - m[4],
+    dy = p[1] - m[5];
+  const determinant = m[0] * m[3] - m[1] * m[2];
+  return [
+    (m[3] * dx - m[2] * dy) / determinant,
+    (-m[1] * dx + m[0] * dy) / determinant,
+  ];
+}
+function toWorld(p, m) {
+  return [m[0] * p[0] + m[2] * p[1] + m[4], m[1] * p[0] + m[3] * p[1] + m[5]];
+}
+function withStanceSlip(result, samples, c, fps, matrices) {
+  if (c.maxSlipPixels === undefined) return result;
+  if (samples.length < 2) throw new Error("Slip needs two captured frames");
+  const steps = samples.slice(1).map((s, i) => {
+    const previous = point(samples[i].actor, c.anchorRef);
+    const expected = matrices
+      ? toWorld(toLocal(previous, matrices[i]), matrices[i + 1])
+      : previous;
+    const slip = distance(point(s.actor, c.anchorRef), expected);
+    if (!Number.isFinite(slip)) throw new Error("Non-finite stance slip");
+    return slip;
+  });
+  const integratedSlipPixels = steps.reduce((sum, step) => sum + step, 0);
+  if (!Number.isFinite(integratedSlipPixels))
+    throw new Error("Non-finite integrated stance slip");
+  const durationSeconds = (samples.length - 1) / fps;
+  const peak = Math.max(...steps);
+  const meanSpeed = integratedSlipPixels / durationSeconds;
+  const peakSpeed = peak * fps;
+  if (![durationSeconds, meanSpeed, peakSpeed].every(Number.isFinite))
+    throw new Error("Non-finite stance slip speed");
+  return {
+    ...result,
+    status:
+      result.status === "pass" && integratedSlipPixels <= c.maxSlipPixels
+        ? "pass"
+        : "fail",
+    integratedSlipPixels,
+    meanSlipPixelsPerSecond: meanSpeed,
+    maximumSlipPixelsPerSecond: peakSpeed,
+    slipDurationSeconds: durationSeconds,
+    slipTolerancePixels: c.maxSlipPixels,
+    worstSlipFrames: [
+      samples[steps.indexOf(peak)].frame,
+      samples[steps.indexOf(peak) + 1].frame,
+    ],
+    slipScope:
+      "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
+  };
+}
+function stance(samples, c, fps) {
   const relative = c.support === "first-frame";
   const support = relative ? point(samples[0].actor, c.anchorRef) : c.support;
   const errors = samples.map((s) =>
     distance(point(s.actor, c.anchorRef), support),
   );
   const maximum = Math.max(...errors);
-  return {
-    status: maximum <= c.maxDistancePixels ? "pass" : "fail",
-    mode: relative ? "drift" : "placement",
-    referencePoint: [...support],
-    referenceFrame: relative ? samples[0].frame : null,
-    maximumDistancePixels: maximum,
-    worstFrame: samples[errors.indexOf(maximum)].frame,
-    tolerancePixels: c.maxDistancePixels,
-  };
+  return withStanceSlip(
+    {
+      status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+      mode: relative ? "drift" : "placement",
+      referencePoint: [...support],
+      referenceFrame: relative ? samples[0].frame : null,
+      maximumDistancePixels: maximum,
+      worstFrame: samples[errors.indexOf(maximum)].frame,
+      tolerancePixels: c.maxDistancePixels,
+    },
+    samples,
+    c,
+    fps,
+  );
+}
+function movingStance(records, moment, samples, c, fps) {
+  const matrices = samples.map(({ frame }) => {
+    const matrix = sample(records, moment.id, c.support.actorRef, frame)
+      .boneMatrices?.[c.support.boneRef];
+    if (
+      !Array.isArray(matrix) ||
+      matrix.length !== 6 ||
+      !matrix.every(Number.isFinite)
+    )
+      throw new Error("Missing or invalid support bone matrix");
+    const determinant = matrix[0] * matrix[3] - matrix[1] * matrix[2];
+    if (!Number.isFinite(determinant) || Math.abs(determinant) < 1e-12)
+      throw new Error("Singular support bone matrix");
+    return matrix;
+  });
+  const initial = point(samples[0].actor, c.anchorRef),
+    m = matrices[0];
+  const local = toLocal(initial, m);
+  const errors = samples.map((s, i) => {
+    const expected = toWorld(local, matrices[i]);
+    const error = distance(point(s.actor, c.anchorRef), expected);
+    if (!Number.isFinite(error))
+      throw new Error("Non-finite support-relative distance");
+    return error;
+  });
+  const maximum = Math.max(...errors);
+  return withStanceSlip(
+    {
+      status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+      mode: "support-relative-drift",
+      referencePoint: [...initial],
+      referenceLocalPoint: local,
+      referenceFrame: samples[0].frame,
+      maximumDistancePixels: maximum,
+      worstFrame: samples[errors.indexOf(maximum)].frame,
+      tolerancePixels: c.maxDistancePixels,
+      scope:
+        "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
+    },
+    samples,
+    c,
+    fps,
+    matrices,
+  );
 }
 function gaze(samples, c) {
   const errors = samples.map((s) => {
@@ -182,7 +295,11 @@ export function assessPerformanceContracts(
       else {
         const samples = intervalSamples(records, moment, fps, c);
         if (!samples.length) throw new Error("No captured interval");
-        if (c.kind === "stance") result = stance(samples, c);
+        if (c.kind === "stance")
+          result =
+            typeof c.support === "object" && !Array.isArray(c.support)
+              ? movingStance(records, moment, samples, c, fps)
+              : stance(samples, c, fps);
         else if (c.kind === "gaze") result = gaze(samples, c);
         else if (c.kind === "gesture-stress")
           result = gesture(
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
index 50e69dcc..21780fdf 100644
--- a/packages/render-cli/src/performance-contracts.test.mjs
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -107,6 +107,38 @@ it("does not certify missing, duplicate or degenerate captures", () => {
     assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
   ).toBe(true);
 });
+it("keeps interleaved entities and shuffled capture order from changing contract findings", () => {
+  const interleaved = records
+    .flatMap((r) => [
+      { frame: r.frame, entity: "bubble:unrelated", data: {} },
+      { ...r, entity: "articulated:unrelated" },
+      r,
+    ])
+    .reverse();
+  const sorted = (findings) =>
+    findings.sort((a, b) =>
+      `${a.momentId}/${a.id}`.localeCompare(`${b.momentId}/${b.id}`),
+    );
+  expect(sorted(assess(interleaved))).toEqual(sorted(assess()));
+});
+it("keeps duplicate actors unknown and rebuilds capture lookup after input changes", () => {
+  const changed = structuredClone(records);
+  const record = changed.find((r) => r.frame === 95);
+  record.data.resolved.actors.push(record.data.resolved.actors[0]);
+  const gaze = (findings) =>
+    findings.find((c) => c.kind === "gaze" && c.momentId === "plant-turn-02");
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate actor at frame 95",
+  });
+  record.data.resolved.actors.pop();
+  expect(gaze(assess(changed)).status).toBe("pass");
+  changed.splice(changed.indexOf(record), 1);
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 95",
+  });
+});
 it("refuses a flat gesture even when a plateau overlaps the stress window", () => {
   const changed = structuredClone(records);
   for (const r of changed.filter((r) => r.entity === "articulated:gesture-03"))
diff --git a/packages/render-cli/src/performance-inspection.test.mjs b/packages/render-cli/src/performance-inspection.test.mjs
new file mode 100644
index 00000000..82ddbcef
--- /dev/null
+++ b/packages/render-cli/src/performance-inspection.test.mjs
@@ -0,0 +1,55 @@
+import { describe, expect, it } from "vitest";
+import { performanceInspectionFrames } from "./episode-observe.mjs";
+const moment = (performance, startMs = 2000) => ({
+  startMs,
+  durationMs: 2000,
+  articulated: { performance },
+});
+describe("performance inspection samples", () => {
+  it("samples narrow half-open stance and stress windows with surrounding context at the global offset", () => {
+    const frames = performanceInspectionFrames(
+      [
+        moment([
+          { kind: "stance", frames: [15, 31] },
+          { kind: "gesture-stress", frames: [0, 60], stressFrames: [27, 34] },
+        ]),
+      ],
+      30,
+      180,
+    );
+    expect(frames).toEqual([60, 74, 75, 82, 86, 87, 89, 90, 91, 93, 94, 119]);
+    expect(frames).not.toContain(120);
+  });
+  it("includes both displayed sides of a carry and clips at the movie boundary", () => {
+    expect(
+      performanceInspectionFrames([moment([{ kind: "carry" }])], 30, 61),
+    ).toEqual([58, 59, 60]);
+    expect(
+      performanceInspectionFrames([moment([{ kind: "cut" }], 0)], 30, 60),
+    ).toEqual([0, 1]);
+  });
+  it("deduplicates and spreads a bounded budget through late moments", () => {
+    const moments = Array.from({ length: 100 }, (_, i) =>
+      moment([{ kind: "stance", frames: [0, 60] }], i * 2000),
+    );
+    const frames = performanceInspectionFrames(moments, 30, 6000);
+    expect(frames).toHaveLength(64);
+    expect(new Set(frames).size).toBe(64);
+    expect(frames[0]).toBe(0);
+    expect(frames.at(-1)).toBe(5999);
+    expect(frames).toEqual([...frames].sort((a, b) => a - b));
+  });
+  it("does not manufacture frames for invalid intervals or off-grid moments", () => {
+    expect(
+      performanceInspectionFrames(
+        [
+          moment([{ kind: "stance", frames: [-1, 80] }]),
+          moment([{ kind: "stance", frames: [0, 10] }], 1),
+        ],
+        30,
+        180,
+      ),
+    ).toEqual([]);
+    expect(() => performanceInspectionFrames([], 0, 180)).toThrow();
+  });
+});
diff --git a/packages/render-cli/src/performance-observation.mjs b/packages/render-cli/src/performance-observation.mjs
index 4e328d04..14bbb6a7 100644
--- a/packages/render-cli/src/performance-observation.mjs
+++ b/packages/render-cli/src/performance-observation.mjs
@@ -1,6 +1,10 @@
-import { assessPerformanceContracts } from "./performance-contracts.mjs";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
 /** Measurements from render-emitted geometry only. No rig resolver is invoked here. */
 export function measurePerformance(records, fps, episode) {
+  const captures = indexPerformanceRecords(records);
   const groups = new Map();
   for (const record of records) {
     if (!record.entity.startsWith("articulated:")) continue;
@@ -61,7 +65,7 @@ export function measurePerformance(records, fps, episode) {
       anchorTravel: anchors,
       status: "unknown",
       contracts: assessPerformanceContracts(
-        records,
+        captures,
         fps,
         episode,
         episode.moments.find((m) => m.id === momentId),
diff --git a/packages/render-cli/src/performance-violation-frames.test.mjs b/packages/render-cli/src/performance-violation-frames.test.mjs
new file mode 100644
index 00000000..32ba360b
--- /dev/null
+++ b/packages/render-cli/src/performance-violation-frames.test.mjs
@@ -0,0 +1,59 @@
+import { expect, it } from "vitest";
+import { performanceViolationFrames } from "./episode-observe.mjs";
+const select = (contracts, count = 120, limit) =>
+  performanceViolationFrames([{ contracts }], count, limit);
+it("includes measured displacement and slip intervals absent from window midpoints", () => {
+  expect(
+    select([
+      {
+        kind: "stance",
+        status: "fail",
+        worstFrame: 3,
+        worstSlipFrames: [0, 1],
+      },
+    ]),
+  ).toEqual([0, 1, 2, 3, 4]);
+});
+it("uses global gaze, stress apex and carry frames with clipped context", () => {
+  expect(
+    select([
+      { kind: "gaze", status: "fail", worstFrame: 60 },
+      { kind: "gesture-stress", status: "fail", apexFrames: [65, 66] },
+      { kind: "carry", status: "fail", frames: [116, 117, 118, 119] },
+    ]),
+  ).toEqual([59, 60, 61, 64, 65, 66, 67, 115, 116, 117, 118, 119]);
+});
+it("does not invent failure locations from unknown, passing or malformed evidence", () => {
+  expect(
+    select([
+      { kind: "stance", status: "pass", worstFrame: 3 },
+      {
+        kind: "stance",
+        status: "unknown",
+        worstFrame: 5,
+        reason: "Missing capture at frame 5",
+      },
+      { kind: "cut", status: "not-applicable", frames: [0, 10] },
+      {
+        kind: "stance",
+        status: "fail",
+        worstFrame: NaN,
+        worstSlipFrames: [-1, 120, 0.5, "7"],
+      },
+    ]),
+  ).toEqual([]);
+});
+it("deduplicates and spreads a bounded budget without dropping the timeline ends", () => {
+  const contracts = Array.from({ length: 100 }, (_, i) => ({
+    kind: "gaze",
+    status: "fail",
+    worstFrame: i * 10,
+  }));
+  const frames = select([...contracts, ...contracts], 1000, 8);
+  expect(frames).toHaveLength(8);
+  expect(new Set(frames).size).toBe(8);
+  expect(frames[0]).toBe(0);
+  expect(frames.at(-1)).toBe(991);
+  expect(() => select([], 0)).toThrow();
+  expect(() => select([], 100, 1)).toThrow();
+});
diff --git a/packages/render-cli/src/walking-contact.test.mjs b/packages/render-cli/src/walking-contact.test.mjs
new file mode 100644
index 00000000..2ed2fcba
--- /dev/null
+++ b/packages/render-cli/src/walking-contact.test.mjs
@@ -0,0 +1,127 @@
+import { afterAll, beforeAll, expect, it, vi } from "vitest";
+import { readFile, writeFile, mkdtemp, rm, mkdir } from "node:fs/promises";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { compile } from "@sa/episode-compiler";
+import {
+  CompiledEpisodeSchema,
+  createArticulatedPlayback,
+} from "@sa/episode-ir";
+import { materialize } from "@sa/episode-materializer";
+import { walkingContactSource } from "../../episode-materializer/tests/support/walking-contact-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "walking-contact-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "992-fixture-walking-contact.md");
+  await writeFile(filePath, walkingContactSource(source, silentWave()));
+  const result = await compile({ filePath, now: "2026-09-21T00:00:00Z" });
+  expect(result.diagnostics.filter((d) => d.level === "error")).toEqual([]);
+  const compiled = CompiledEpisodeSchema.parse(result.episode);
+  const speech = compiled.moments[2].articulated.speech;
+  const file = path.join(root, speech.audioFile);
+  await mkdir(path.dirname(file), { recursive: true });
+  await writeFile(file, silentWave());
+  vi.stubEnv("SA_MEDIA_ROOT", root);
+  episode = CompiledEpisodeSchema.parse(
+    (await materialize(compiled, { skipMusicBed: true })).episode,
+  );
+  expect(episode.moments.map((m) => m.articulated.performance)).toEqual(
+    compiled.moments.map((m) => m.articulated.performance),
+  );
+  records = [];
+  for (const m of episode.moments) {
+    const player = await createArticulatedPlayback(m.articulated, m, {
+      width: 1080,
+      height: 1080,
+      fps: 30,
+      experimentalArticulated: true,
+    });
+    for (
+      let frame = (m.startMs * 30) / 1000;
+      frame < (m.endMs * 30) / 1000;
+      frame++
+    )
+      records.push({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      });
+  }
+}, 30000);
+afterAll(async () => {
+  vi.unstubAllEnvs();
+  if (root) await rm(root, { recursive: true, force: true });
+});
+const assess = (r = records, e = episode) => measurePerformance(r, 30, e);
+const travel = (result) =>
+  result.find((g) => g.entity === "articulated:travel-01/performer");
+it("preserves five travel contacts and all existing arrival, attention and gesture contracts", () => {
+  const groups = assess();
+  const contracts = groups.flatMap((g) => g.contracts);
+  expect(contracts).toHaveLength(18);
+  expect(contracts.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(travel(groups).contracts).toHaveLength(5);
+  expect(travel(groups).rootDistancePixels).toBeCloseTo(160);
+  expect(
+    travel(groups).contracts.every((c) => c.maximumDistancePixels < 1e-9),
+  ).toBe(true);
+});
+it("declares support every displayed travel frame while the other foot swings", () => {
+  const contracts = episode.moments[0].articulated.performance;
+  for (let frame = 0; frame < 60; frame++)
+    expect(
+      contracts.some((c) => c.frames[0] <= frame && frame < c.frames[1]),
+    ).toBe(true);
+  const anchor = (frame, id) =>
+    records.find((r) => r.frame === frame).data.resolved.actors[0].anchors[id];
+  for (const [frame, id] of [
+    [7, "right-sole"],
+    [22, "left-sole"],
+    [37, "right-sole"],
+    [50, "left-sole"],
+  ])
+    expect(anchor(frame, id)[1]).toBeLessThan(anchor(0, id)[1] - 20);
+});
+it("fails moving-root stance when authored foot counter-motion is removed", async () => {
+  const changed = structuredClone(episode);
+  const moment = changed.moments[0];
+  for (const track of moment.articulated.production.actors[0].performances[0]
+    .tracks)
+    if (["travel-left-foot", "travel-right-foot"].includes(track.id))
+      for (const key of track.keys) key.value = [0, 0];
+  CompiledEpisodeSchema.parse(changed);
+  const player = await createArticulatedPlayback(moment.articulated, moment, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const translated = records.map((r) =>
+    r.entity === "articulated:travel-01"
+      ? { ...r, data: { resolved: player.sample(r.frame).resolvedFrame } }
+      : r,
+  );
+  const finding = travel(assess(translated, changed));
+  expect(finding.rootDistancePixels).toBeCloseTo(160);
+  expect(
+    finding.contracts.filter((c) => c.status === "fail").map((c) => c.id),
+  ).toEqual(["left-first-step", "right-first-step", "left-second-step"]);
+});
+it("keeps an incomplete contact interval unknown", () => {
+  const result = travel(assess(records.filter((r) => r.frame !== 22)));
+  expect(
+    result.contracts.find((c) => c.id === "right-first-step"),
+  ).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 22",
+  });
+});

```
