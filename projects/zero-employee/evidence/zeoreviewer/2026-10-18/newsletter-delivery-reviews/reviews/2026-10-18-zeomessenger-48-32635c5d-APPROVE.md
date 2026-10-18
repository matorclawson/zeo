sow: zeoreviewer-SOW-01
Target coverage: zeomessenger-SOW-27

APPROVE — ordinary tier2 product behavior, exact32635c5d98ada6258c2e30ec6baf92264854fbc0. Council sole-owner route ans_487670d6a6931bb0; Runtime amended reviewer scope already adopted/published throughPR912. No blocking findings.

Problem and change: old flush rule delivered p0 alone and could hold every p1 indefinitely behind it. New flush set hands over every p0 and p1 immediately, including a running turn and declared focus. Only p2 uses bounded deferral, capped focus extension, breakpoint queue-depth and settle rules. Unknown priority remains safely p1; told marks consume only delivered entries. Backlog fixture reset makes wake face the same backlog already handed over by notify.

Review coverage: all three changed files read in full at6b67dcf (bin/zmsg2917lines, attention287, backlog65), then entire follow-up32635c5d delta independently read/checked. Unchanged sections preserved by Git delta; new feedback/status/help/spec and six assertion additions explicitly reviewed. AGENTS, CONTRIBUTING, Makefile and hermetic harness read. Public focus paths now state p0+p1 immediate; additive breakthrough_classes array is explicit with legacy scalar retained. This is advisory attention data, not a security/identity grant; no other in-repo consumers of breakthrough were found. No new dependency, CI/gate definition, identity/custody, production/install/signing or live-store writer change.

Independent verification at exact CURRENT head: make verify exit0, started2026-10-18T17:50:53.907136+00:00,1393.438seconds; shell lint/gofmt/vet, Go race packages, all24shell suites and hermetic110passed/0failed, standing fixture floor7145 unchanged. Head/time header retained. Log SHA256 4a48a1a2654696c0f499efeff02a170f31b10ca3999a970af3b4331844763f85. Reviewer's own isolated temporary paths and existing Go cache used; no stage/install/release or provider call. Old6b67 run was terminated after24suite checkpoint and NEVER completed full hermeticity; it is not used as current full-gate evidence.

Additional independent deterministic fixtures:14cases PASS over exact extracted JQ_ATTN/flush_set with only time/breakpoint/focus inputs stubbed and no store/network. Three real semantic mutants killed by located assertions: p0-only urgent selection (4failures), p1-only-at-breakpoint (4), and ignored p2 bound during focus (1). These are new reviewer receipts at32635c5d, not reconstructed author logs. The author's original three mutant logs were not saved, openly disclosed; unrelated floor-mutant logs are not substituted.

SOW and historical exception: actual minted zeomessenger-SOW-27 is carried at rodriveracom/org-zeroemployeeorg@e31dd8f722d8a5ea57766b79ae80a803bf336834:projects/zeomessenger/sow/zeomessenger/zeomessenger-SOW-27-cover-hermetic-floor-digest-waker.md. PR body line1 carries it and the new32635c5d commit has the standalone27 line. Architect ans_12bc0a967554e875 explicitly accepts the FOUR historical707 commit messages below as a precisely disclosed exception (no rewrite or fresh branch); this is not inferred from46. All NEW commits must use27.
- b2ac116a03321fe2eb227090566999242cd216d3
- 30d4b61f15866e580527d1fb7af075b9f21457ed
- 4e684fffb9a889524f96abeafdf705fa04c68905
- 6b67dcf7c8040b4c084a4e4dc521ced67a32e33b

Final bindings: ready OPEN, main da193cac1d961999b5d0848fb71e912387cebf4f is ancestor,5ahead0behind. Live head/main re-read unchanged, diff checkPASS, clean scratch; fresh lane precheck installed/main policiesPASS. Unsigned verdict/v1 for Architect precheck/signing, reviewer does not sign/submit/merge. Installation remains a separate post-merge release/admitted owner action.

Nonblocking wording follow-ups (do not mutate this approved frozen head for nits): README79 and CONTRIBUTING25 still describe p1 breakpoint batching. bin/zmsg953 says p2 waits at most its bound, but active focus extends that bound by FOCUSMAX;635 labels every digest as at a breakpoint even when p0/p1 arrive mid-turn. Correct these in the next normal owner follow-up; core handover/bounded-focus behavior and its executable tests are correct.
