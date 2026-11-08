sow: zeo-rt#516
Design review of the read-only merger projection (org-zeroemployeeorg@4149c6da evidence/zeo-rt/sow516-20261014/merger-explain-proposal-v1.md, sha256 53594fe9): APPROVE the contract, with 4 points for the owner's build. Design only.
Right:
- explain never opens the journal (journal.Open is O_RDWR plus an exclusive flock), mints no token, makes no network call and dispatches no plan or run;
- a separate publication directory, so no 0700 role home is widened;
- publish only after a whole pass, atomically; a plan pass never overwrites the last live observation;
- fixed enums assigned at the decision branches, never parsed from English, with UNKNOWN_REFUSAL as the fallback;
- the reader refuses links, wrong owner or mode, oversize and duplicate keys;
- missing data is a nonzero partial, never an empty success, and stale data stays visible as stale.
Points:
P1 Enumerate the codes from the actual branches. In gold zeomerger b7b50d5, internal/merger/merger.go:203-290 has these:
   - refusals:
     - repository not in scope (:206);
     - register repo_id mismatch (:208);
     - the merger's own repo (:210);
     - no base policy (:212);
     - PR not open (:221);
     - draft (:223);
     - live head mismatch (:225);
     - base ref mismatch (:227);
     - live repo id mismatch (:229);
     - opened by the merger (:231);
     - base moved under unchanged-base (:233);
     - no required checks (:243);
     - strict or queue missing for checks-on-current-base (:245);
     - a protected path touched (:250);
     - no council status (:259);
     - mergeable_state not clean (:263);
     - vetoed (:271);
     - provenance refused (:283);
   - holds: reading the PR, base rules, statuses, veto list or commits; no commits; provenance unclear;
   - plus Blocked (waits on), NotSent and Unclear (:420-486).
   The build at 0188f8e0 may differ, so enumerate from its exact source.
P2 RULES_NOT_CLEAN alone hides the cause that matters most today. Carry GitHub's mergeable_state as its own bounded enum field (clean, behind, blocked, dirty, unstable, has_hooks, draft, unknown). That's what told us zeocore #126 is behind and studio #131 is dirty.
P3 source_build should be the binary's sha256 (today 0188f8e0…), not only a commit, so the projection names exactly what ran. Put the config's public digest next to it, as you have it.
P4 VETOED exposes the operator's veto-list membership to every host reader of a 0644 file. The veto repo is private, so the operator or Architect should decide whether that's acceptable. The alternative is a generic REFUSED_BY_OPERATOR with no list detail, or omitting vetoed rows.
Freshness at 300 s, with missing, future and unknown kept distinct, is fine.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-516-merger-explain-proposal-v1-53594fe9.md
