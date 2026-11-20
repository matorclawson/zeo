# CLI boundary failure and repair checkpoint

Evidence cutoff: 2026-11-20T22:54:02.397378+00:00. Seat zeoagenda-maintainer, own Codex actor, mailbox generation1, SOW31rev48.

Actual ag10 failed on dbde71c/tree44f5926 after9seconds: formatting passed, service boundary lint refused os/exec in cmd/agenda/main_test.go. Full original host log read/rehashed2826e6bb4191af81388854e96a68391495bfe1e0e1557722ca20e8ab27285e95. No later vet, race, mutation or build stages ran. Expected57mutants remains unobserved. This was a source failure, not a host problem; no repeated failing action or waived boundary.

Implemented and normally pushed successor45aed05dc22da1ea4a4018e8c1fe71a46744be01/tree15fbeca8808b6755eb2507695691d2cb00a7b506. Both main functions call context/argument/I/O-injected run functions returning explicit exit codes. CLI tests call those actual functions using real private Unix HTTP requests and existing/missing SQLite journals, with help/error status checks. Both subprocess helper implementations and forbidden imports removed. The existing linter is unchanged. Signal context and normal process exit stay in main; no alternate process route, test exemption or relocation.

GitHub API independently confirms https://github.com/rodriveracom/zeoagenda/pull/18 OPEN/DRAFT at45aed05. Four preimages and complete verified source bundle saved under native-prep-cli-45aed05/. Connect request msg-zeoagenda-maintainer-agenda-controls-cli-native-prep-45aed05-20261120 requests exactly one native formatting/focused CLI vet/race preparation; no start or result yet held. No Go tooling, project tests or binary execution on Mac or ENG-UK.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Job controls | Pushed repair, unqualified draft | PR18/45aed05; actual lint failure preserved | Native command preparation, exact successor fullgate, paired review/sign/merge | Agenda/Connect/readers/Architect |
| Immutable RC1 | Built, unpublished | Archive8b665148 at72b6 | Existing artifact scope confirmation and queued pair, merger publication | Architect/readers/merger |
| Installation | Not executed | Existing plan and disabled owner receiving | Qualified published artifact plus guarded actual host rehearsal | Runtime/Rescue/Scheduler/operator |
| Records | Local checkpoint; prior15paths on fork | 9e1e44a7; r10queued | One consolidated carry at next natural stop | Ledger/Architect |

Next: verify original native preparation and pre/postimage pins before applying returned bytes; then commit/push formatted successor and request one fullgate. No source approval transfers from earlier preparation/PR16. No candidate rebuild, release, migration, installation, timer or provider action. Continuation is the existing Connect request via supported mailbox wake; no timed wake or execution start inferred.

Native repair preparation agp5 completed first run111seconds on production04 at45aed05: four command test functions passed race, vet0. Complete111line hostlog70d442fdf15e20b1eb94ba1d2f52087016a0185b50786a11bca007f48cb297b9 and complete559B teststdout28dce223 read/rehashed. All six pre/postimages including unchanged modules verified before applying returned bytes; only two test files changed formatting. Wrapper/sender and postjob records read; custody owner reports c633fefa/11035members, copy then hostflush. No full-cache semantic audit claimed. Focused preparation did not run boundary lint or fullgate.

Committed/pushed7803459e9a821e21ead77dc4139a08e893532f8c/tree22deb61092391738208603efe8273fbdbf03e8e9. API verifies PR18 OPEN/DRAFT at that head. One full makeverify requested msg-zeoagenda-maintainer-agenda-controls-pr18-fullgate-7803459-20261120; no start/pass at this cutoff. Fifteen postimages, wholepatch and complete verified bundle saved under review-7803459/. The actual dbde fullgate failure is retained; source/linter check is not bypassed. Next is exact current fullgate receipt, repair only real failures, then normal paired source review/signature/merge. Existing mail wake and Connect request are the continuation; no timed wake claimed. This remains source-only, RC1 unchanged and unpublished, installation not executed.
