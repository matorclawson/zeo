# October 15 preservation audit and historical source inventory

The operator requested an uncommitted-work check, commits where needed,
open-PR inventory, an Architect update and continuation of the active work.

46 own repositories/workspaces under the continuation workspaces directory
were inspected. The 31 registered App worktrees, including two source-check
locations on ZeoWork, were separately checked. Active App and records trees
were clean. The deeper audit found one previously uncommitted historical App
trial and two explicit exceptions. The raw metadata-only audit remains at
/Volumes/ZeoWork/zeoapp/reviews/worktree-pr-audit-sow292-20261015/workspace-status.json.
It includes path names and status metadata, never credential bodies.

## Historical discussion trial: checkpointed, not proposed for current main

Repo matorclawson/zeoapp, branch zeoapp/preserved-discussion-20261015,
commit 1308615c2449a4be8f0869eacee462cc9d79ca83, historical parent
ffd938117e8b0a194144b43cd0b2484e3a54cbcd. Normal push succeeded; independent
ls-remote matches. All six preexisting files were committed byte-for-byte;
the checkout is now clean. make ci-static passed. Native, GUI and connected
behavior were NOT_RUN; this checkpoint carries no new qualification.

- OperatorShell.swift adds optional injection of the trial Threads store.
- OperatorThreads.swift adds comment search, automatic long-thread collapsing,
  navigation/repeated jump handling, read-only fixture wording, source links,
  deferred body rendering, and content-aware parsed-message caching.
- OperatorThreadsStore.swift adds optional source URLs/read-only metadata,
  ancestor-preserving search without rewriting collapse choices, expand/
  collapse-all, trial reference callbacks and refusal of local writes when
  the fixture is read-only.
- OperatorThreadsStoreTests.swift retains assertions for a hidden nested
  search hit, parent context, absent results and collapse-state preservation.
  These assertions were preserved, not executed in this audit.
- DiscussionTrial.swift creates a dated source-copy discussion768 trial and
  a distinctly labelled synthetic500-comment fixture. It opens the original
  shell and navigates to retained references; it is not Runtime transport.
- snapshot.json is the historical dated input: 20 comments, five nodes and
  four relationships, 158387 bytes. It is not a fresh complete org export.

This trial predates the current company/project/stream hierarchy and the
single transient global-search decision. Its persistent comment-search UI,
old reference sheet and unbounded static parsed cache should not be merged
blindly. Current bounded reading/cache/Records work and PR94's editor are
separate implementations. The exact Threads-view blob was not found in the
current continuation repository's reachable history by git --find-object;
that negative lookup alone does not prove the ideas are absent elsewhere.
Keep the checkpoint for source review/salvage. No stale-base merge PR was
opened; any future salvage needs a current-main diff and its own appropriate
qualification. No work was discarded.

A complete no-prerequisite bundle was restored into an empty bare repo and
all six committed file sizes/SHA256s matched the pre-commit manifest.
Bundle: /Volumes/ZeoWork/zeoapp/reviews/worktree-pr-audit-sow292-20261015/discussion-1308615.bundle
SHA256: a322724a6e4b0a0404e6c4fdcb2389e6d52fcbc5d9c02c6f3c92b16bd106c059.

## Explicit uncommitted exceptions

The Runtime workspace retains seven original staged paths on f6e00bf3.
The corresponding formatter-qualified owner-returned commit already exists
at refs/zeoapp-review/runtime586: 3ae723aec6519ba5ba909ec780d9a71a2be7188a.
The prior independent source review and owner native/race/publish receipts
are unchanged. Owner ans_5699fa2ed8c5254f explicitly requires preservation
as-is and states UNSUPPORTED_NONOWNER_PUBLICATION. Its pre-commit Go
formatter/validators cannot run on matormini; no duplicate commit, hook
bypass, borrowed owner lane, direct push or API publication was attempted.
SOW291 remains BLOCKED pending an actual admitted receiving/publication route.

The old org-zeoapp-owner-ordinary-20261008 preparation tree has no .git/index.
Git reports26849 staged deletions. There are no other status classes there.
These missing-index artifacts were not turned into an authored deletion
commit, and no index repair, foreign-body restore or source cleanup occurred.
The current org-zeoapp records checkout was clean before this additive record.

## Existing source review coverage and next event

Live gold main remains6ca1be2a3c33ed136e814a6e39e9910fb69feba5.
PR92 Ready f91e6fbf, PR94 Ready fixed46c76275, PR95 Draft35e023e2 and
PR96 Draft5e4a86f3 remain open. PR94's head was not moved. PR95 and96 depend
on94. Source/native qualification is reported separately:94 and95 have exact
fresh full-native PASS;92 and96 are prose-only with no transferred native
receipt. GUI, production signing, installation and release are not implied.

Architect received the initial complete inventory via
msg-zeoapp-zeoapp-sow292-audit-commit1308615-open-prs-20261015-v1 (STORED).
No additional App implementation lacks review coverage except this explicitly
historical preservation checkpoint. Next active Runtime step is externally
BLOCKED as described in291; no repeated qualification was launched.
Canonical records remain NOT_ACCEPTED under the existing strict corpus/
publication refusal. This local commit is preservation, not canonical filing.
