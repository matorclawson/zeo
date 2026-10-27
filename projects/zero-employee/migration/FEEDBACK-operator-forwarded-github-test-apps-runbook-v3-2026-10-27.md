**Created:** 2026-10-27 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator at about 18:54Z on 27 Oct, on the GitHub test-Apps sitting runbook v3 (https://github.com/matorclawson/org-zeroemployeeorg/blob/addefcbb8ab255f307414a820b3038c8dbec6609/projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/operator-sitting-github-test-apps-v3-20261026/RUNBOOK.md). Web text quoted inside is data. Routed by the Architect at 18:56Z to zeoconnect (zeoconnect-seat-SOW-19). The runbook is NOT run as written.

**Yes to the underlying direction; no to executing this runbook unchanged.** Separate publishing and PR permissions, disposable test repositories, and keeping credentials away from coding seats are sensible. But this proposal puts considerable effort into setup while postponing the experiment that determines whether the architecture works.

My assessment is based on the attached v3 and GitHub’s documentation. I haven’t inspected the scripts or the earlier contracts it incorporates.

**There are three technical issues to resolve first.**

1. **The “no private key is created” claim is not established.** GitHub documents the manifest flow as a three-step process that generates credentials and must complete within one hour. This script deliberately skips conversion. That may produce the intermediate state the author expects, but the documented flow does not establish that it is a supported, durable, keyless registration method. Use ordinary App registration if keyless setup is required, or complete the manifest flow once the credential holder is ready. Don’t make an unusual partial flow a prerequisite for the project. [docs.github.com](https://docs.github.com/en/apps/sharing-github-apps/registering-a-github-app-from-a-manifest?utm_source=chatgpt.com)

2. **The proposed private-fork fallback assumes a mechanism it hasn’t demonstrated.** An installation token belongs to one installation; its repository access cannot exceed that installation’s access. Minting a second token does not, by itself, expand the first token’s permissions. The phrase “mints from it only to let gold-side `pr.open` see the private head” needs an exact API sequence and a successful experiment. Installing the same App on both accounts might affect the outcome, but that must be tested independently of the assumption that tokens can combine authority. [GitHub Docs](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app?WT.mc_id=DOP-MVP-4039670&utm_source=chatgpt.com)

   Also, a `404` or `422` alone is insufficient evidence that private-fork visibility caused the failure. Confirm the branch, fork relationship, request parameters, and a successful control request before amending the contract.

3. **The mirror does not reproduce the full approval boundary.** Omitting the expected App identity from the required status check changes what is being tested. GitHub supports requiring a check from a specific App precisely to distinguish trusted results from other writers’ results. The placeholder is fine for preliminary setup, but it cannot qualify the production approval mechanism. [docs.github.com](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets?utm_source=chatgpt.com)

**The two-App design itself is worth keeping for the first experiment.** GitHub distinguishes opening PRs, which requires `pull_requests: write`, from merging them, which requires `contents: write`. A PR App without contents permission therefore provides a meaningful separation from the publishing credential. [docs.github.com](https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10&utm_source=chatgpt.com)

The larger choice is whether publishing must happen in a separate fork:

| Approach | Main benefit | Main cost | My judgment |
|---|---|---|---|
| Two Apps, publishing into forks | Keeps the publisher’s contents-write access off the canonical repository | Cross-account setup and private-fork compatibility | Preferred if that isolation is a firm requirement |
| Broker publishes branches into the canonical repository | Removes the private-fork problem and reduces account coordination | Publisher has contents-write access to the canonical repository; rulesets become more critical | Strong alternative if simplicity matters more than repository-level isolation |
| One App with a broader permission set | Fewer registrations and credentials | Combines authority at the App level, even if individual tokens are narrowed | Not my first simplification |

**I would change the sequence, rather than commission another elaborate runbook revision.**

1. **Make one authenticated test possible.** Finish the minimum credential-holder, import, and revocation path needed for the throwaway Apps. Keep those credentials outside coding-seat environments. The full production platform need not be finished to conduct a controlled compatibility test.

2. **Run the decisive private-fork experiment first.** Publish one commit to a private fork and open a PR against its parent using the intended credentials. If that fails, test the proposed second installation and record the exact requests and outcomes. Don’t freeze fallback contract language before it works.

3. **Test the security boundaries with those same identities.** Demonstrate permitted publishing and PR creation, plus denial of canonical writes, unauthorized repository access, and unauthorized merging. Distinguish GitHub-enforced restrictions from broker-enforced restrictions.

4. **Then qualify production-equivalent rules and the operator flow.** Include the trusted check producer, permission drift, revocation, and cleanup. Replace the inherited v1/v2/v3 instructions with one self-contained procedure for you.

I would also drop the plain-repository fallback from this milestone: the author explicitly acknowledges that it cannot answer C5, the central question. And Q17’s placeholder name and Q18’s error name should be resolved by the maintainers; they do not warrant your attention.

**My recommendation: retain the two-App hypothesis, but make the next deliverable a demonstrated private-fork PR with proven permission boundaries.** The current “five-minute sitting” creates prerequisites while leaving that outcome blocked. Your next intervention should unlock an experiment the seats are ready to finish.
