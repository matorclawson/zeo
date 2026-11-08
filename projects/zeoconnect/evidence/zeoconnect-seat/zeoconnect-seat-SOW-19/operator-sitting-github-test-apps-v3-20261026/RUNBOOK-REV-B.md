# RUNBOOK v3 rev-b: Architect ruling on Q10, council Record 321 on s2.1

sow: zeoconnect-seat-SOW-19. 2026-10-26. Add-only: RUNBOOK.md at addefcbb is unchanged; this file corrects it where it conflicts with the rulings below.

## 1. Q10 (Architect, ans_7f1cd2968dde0cd0)

If the operator holds no `matorclawson` browser session, the Apps and the test gold are finished and the publish-App Install is re-sat when the session exists. There is NO plain-repo fallback. Therefore RUNBOOK.md section 4 and the `zk_owner_gold.py fallback-repo` and `fallback-rulesets` subcommands are WITHDRAWN: they are not to be run and not to be linked from his page. Nothing else in v3 changes.

## 2. Corrected PROPOSED s2.1 SENTENCE (replaces section 3 of RUNBOOK.md; council Record 321, R1 and Q18)

Conditional: inserted into 1.4.1 s2.1 only if check C5 fails. Council's non-binding reading: every installation of the same App reports the App's permissions (to be verified in C5), so the read-only guarantee comes from the token, not the installation.

> "Check C5 of the throwaway test-App stage showed that GitHub refuses `pr.open` (HTTP <exact status recorded by C5>) when the head is a private fork and the token is minted for gold alone; the fallback is therefore part of this contract: each role whose fork is private pins a second `mator-pr` installation on the fork's account as `pr_app.fork_installation_id`. Before the claim the Broker reads that installation by id and refuses with `ruleset_unverified` (403, nothing sent, as 1.4.0 s2.3) unless its App id and account id equal the pin, its repository selection is `selected` and includes that role's fork, and its permissions equal the set s3 requires of `mator-pr` (`pull_requests: write`, `metadata: read`). It mints from that installation only with `repository_ids` = [that role's fork id] and `permissions` = {`metadata: read`}, and refuses unless the minted token's response reports exactly that repository and exactly {`metadata: read`}; the token is used only to let gold-side `pr.open` see the private head, never to write. A mismatch found only at the mint, after the claim is dispatched, is `failed_safe` / `not_published` (Record 307 Q1), never a 403. If C5 shows that GitHub cannot down-scope the token to `metadata: read` alone, this fallback cannot meet 'never any write' and is not adopted without the Architect's decision."

If C5 passes, s2.1 says "the throwaway test confirmed no fallback is needed" in its place (wording the Architect's or the council's).
