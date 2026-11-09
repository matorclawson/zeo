# Event authentication for public gold by GitHub attestation (M2): proposal

sow: zeocore-SOW-44 rev 2 (change b); council disposition of 2026-10-24, item 4.
Author: zeocore maintainer. Status: PROPOSAL. Nothing here is implemented, no workflow is changed, no signing identity is used, and no key is touched. The council approved M2 as the preferred direction only; this file asks for approval of the exact mechanism below.

Replaces the option list in `design-event-authentication-20261024.md` (sha256 `7ffd33d0...`) for public gold. That file's M1 (detached CMS) is not proposed here and is not introduced for private gold (section 8).

## 1. Three checks, kept apart

| Check | Question it answers | Where it is decided |
|---|---|---|
| Event authenticity (this proposal) | Did `publish.yml` at `zeroemployeeorg/zeocore` main produce exactly these event bytes for this commit? | Attestation verification |
| Release authorization | Was this commit reviewed and approved for release? | The existing review chain: merged to the default branch, `council/approve` success by the adopted approver on the approved head (`check_review` in `release/signing/inventory.py` is the pattern) |
| Installed-kit signing | Is the installed kit's code signature the expected one? | Pomar's signed build and the platform's installed-manifest reader |

Rule: a successful authenticity check never makes a build eligible. `authenticate_event` can return `authenticated`, and that value means only "these bytes came from that workflow run". Eligibility needs the second check to pass as well.

## 2. What bytes are authenticated

The subject is the file `release-event.json` exactly as uploaded to the GitHub release (its sha256 is the attestation subject digest). The event already binds the rest:

- `commit`, `tree`, `tag`, `tag_object` and `repository` bind the source revision;
- `artifacts[].sha256` binds the sdist and wheel, and `notes_sha256` binds the notes;
- `event_sha256` is the digest of the canonical payload.

So one attestation over the event covers the artifacts through the event's digests; it does not replace the PyPI attestations on the packages, which stay as they are. A verifier recomputes `event_sha256` (the existing `read_event` does this) and compares every artifact digest to the bytes it holds. Both the event file and the artifacts are therefore bound: the event by the attestation, the artifacts by the digests inside the attested event.

## 3. Which repository, workflow identity and revision the verifier accepts

The verifier accepts only an attestation whose signing certificate says:

- repository `zeroemployeeorg/zeocore`;
- workflow identity `zeroemployeeorg/zeocore/.github/workflows/publish.yml` (the caller; the attest step is a top-level job in `publish.yml`, not inside the reusable `release-on-merge.yml`, so the identity is not the reusable file's);
- source ref `refs/heads/main`;
- source digest equal to the event's `commit`;
- trigger `push`.

These five values are constants of the verifier, not read from the event or the bundle. Any other repository, fork, workflow file, branch, or trigger is refused. The exact option names of `gh attestation verify` (`--repo`, `--signer-workflow`, `--source-ref`, `--source-digest`) and the certificate extension fields are NOT yet checked by me against the installed `gh`; checking them is the first step of implementation and the proposal changes if a field is unavailable.

## 4. Rejecting substitution, replay and unauthorized publication

- Substitution of the event: its sha256 must equal the attestation's subject digest; a changed byte fails.
- Substitution of an artifact: its sha256 must equal the entry in the attested event; a changed wheel fails even if the event is genuine.
- Substitution of the event for another repository or commit: sections 3 constants and `commit` equality fail it.
- Replay of an old genuine event: it will verify for its own commit, which is correct. A consumer that wants a particular release supplies its own expected `tag` or `commit`, and the verifier refuses a mismatch; a consumer that wants "newer than installed" supplies the installed version and the verifier refuses an equal or lower one. Freshness is not claimed for an event on its own.
- Unauthorized publication: authenticity alone does NOT reject a run of `publish.yml` on a commit nobody approved. That is the release-authorization check's job, and it depends on the main ruleset and the merger. Today ruleset 25755705 ("only merger updates main") is disabled (see the ruleset report sent to the Architect, 2026-10-24); until that is resolved I do not claim the full chain is enforced.
- Forged attestation: needs Sigstore's trust root, not a key held by zeocore; the verifier uses the current trusted root and refuses a bundle it cannot chain to it.

## 5. Where verification runs and what happens when it cannot complete

Verification runs in the consumer: Core provides the verifier behind the existing `authenticate_event` port; the first caller is a `zeocore release verify-event` verb. It needs network access to GitHub (attestation lookup) or a saved bundle plus the trust root.

Outcomes, all explicit:
- `authenticated`: all checks in sections 2 and 3 passed;
- `refused` with reason `event_authentication_failed`: a check ran and failed (wrong identity, digest, commit, repository);
- `held` with reason `event_authentication_unavailable`: the verification could not complete (no network, API error, expired or missing trust root, no attestation found). Nothing is treated as authenticated; the consumer stops and does not fall back to an unauthenticated event.

`event_authentication_unadopted` stays the answer until the mechanism is approved and implemented.

## 6. Source changes if approved (none made now)

- `.github/workflows/publish.yml`: a top-level job with `id-token: write` and `attestations: write` that attests the `release-event.json` it just produced (using GitHub's attestation action pinned by 40-hex sha, a version at least two weeks old, which I will choose and cite). This job uses GitHub's workflow identity; it uses no key owned by us. Because it adds a new use of the workflow's OIDC identity, I ask for explicit authorization before I add it (section 9).
- `src/zeo_core/release/signing/event_auth.py`: a verifier port and the outcome above, replacing the unconditional hold once an adapter is configured.
- `cli/release.py`: the `verify-event` verb. `tests/test_release/test_event_auth.py`: vectors for each refusal in section 4 with an injected fake verifier (tests use no network). `docs/how-to/release-signing.md`: the three checks and the consumer steps.
- Plan within 2 hours of approval, implementation PR within one working day under a covering SOW line, as I said before.

## 7. Which consumer demonstrates acceptance

Proposed: the first demonstration is zeocore's own `verify-event` run against the event of a real release (including one refused case: the same event with one byte changed), receipts under the PR. Consumer acceptance, however, needs a named consumer that actually relies on the result: Pomar's executor seam or the platform's installed-manifest reader. I do not know which will take it; I ask the Architect to name one. Schema publication and consumer acceptance are separate outcomes.

## 8. Private gold

I do not propose M1 for private gold. What I do not know: which private-gold repositories need event authentication, and whether GitHub attestations are available for them under the current plan. Both need the owners' answer. If attestations are unavailable there and an event must still be authenticated, the supported options go to the Architect with the concrete requirement; any new key purpose needs explicit authorization first.

## 9. Decisions requested

| Decision | Owner | Recommendation |
|---|---|---|
| Approve the mechanism in sections 2 to 5 | Council, Architect | Approve, after I check the `gh attestation verify` fields. |
| Authorize `publish.yml` to attest with the workflow's OIDC identity | Operator through the Architect | Authorize for the event file only. |
| Name the demonstrating consumer | Architect | Pomar's executor seam if it is scheduled, else platform's reader. |
| Private-gold requirement | Architect | Collect the requirement before any option. |

## 10. Council conditions M2-1 to M2-7 (zeocouncil, 2026-10-25, ADEQUATE WITH CONDITIONS, design direction only) and how the implementation PR will meet them

Nothing below is implemented; the Architect's decision is still awaited, and the `publish.yml` change needs the operator's authorization.

| Condition | Change to the proposal |
|---|---|
| M2-1 | Verification pins exactly: `--cert-identity` read back from a real bundle (not guessed), `--cert-oidc-issuer`, `--source-ref refs/heads/main`, `--source-digest <event commit>`, `--signer-digest`, `--deny-self-hosted-runners` and `--predicate-type`. Not `--signer-workflow` (a prefix match in gh 2.101.0) and not `--repo` alone (accepts any workflow in the repository). One hand-made mutant per flag. Section 3's use of `--signer-workflow` is withdrawn. |
| M2-2 | The trigger claim in section 3 is either checked from the certificate (its trigger extension) or dropped. I will read it from a real bundle first; if it is not there, it is dropped. |
| M2-3 | `verify-event` refuses unless the caller gives an expected tag or commit, because the event has no freshness of its own. Section 4's replay paragraph is made a hard requirement. |
| M2-4 | The attestation covers the bytes actually uploaded: the step downloads the uploaded `release-event.json`, compares it with the generated file, then attests it, including the re-run path. The job's permissions are listed exactly in the PR. |
| M2-5 | The trust-root source and its refresh are stated in the PR; every failure maps to `held` (cannot complete) or `refused` (checked and failed), each tested. |
| M2-6 | Before `check_review`, the release commit (a merge commit made by the merger) is mapped to the approved PR head, since the approval is on the head and never on the merge commit. |
| M2-7 | `publish.yml` goes as a workflow PR (council plus an operator merge), the attest action pinned by full SHA. |
| P3 | On the free plan, attestations cover only public repositories, so M2 cannot cover private gold today. The change of trust model for private gold (a pinned key in place of the Sigstore root) is an amendment for the Architect; I propose no key or key purpose. |
| E10 | No blocking findings (council). |
