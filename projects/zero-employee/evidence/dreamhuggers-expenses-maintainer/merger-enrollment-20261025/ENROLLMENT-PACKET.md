# Dreamhuggers: one-row merger enrollment proposal

**Created:** 2026-10-25 · **Status:** PROPOSED FOR COUNCIL REVIEW; NOT INSTALLED

sow: dreamhuggers-expenses-SOW-01

The Architect settled the existing enrollment case in `ans_7554bf8337482971`, relayed by Runtime PR as `msg-zeo-rt-pr-rtpr-dh-architect-one-row-enrollment-route-20261025`: this maintainer prepares the packet, Council reviews, Architect places the install line on the operator page for the next batched sitting. Manual merge remains the existing interim lane until actual installation. PR15 was already merged; this packet requests no second merge or product implementation.

| Repository | ID | Private fork / ID | Owning seat / allowed prefix | Proposed base policy |
|---|---|---|---|---|
| `rodriveracom/dreamhuggers-expenses` | `1377486237` | `matorclawson/dreamhuggers-expenses` / `1414697648` | `dreamhuggers-expenses-maintainer` / `dreamhuggers-expenses-maintainer/` | `unchanged-base` |

Repository IDs, privacy, default `main`, owner and fork parent were independently read through GitHub API. A shared GitHub account is not a human identity or independent approval. `unchanged-base` is the conservative proposed choice: if the base moved since review, the merger must refuse until review/qualification is updated. No reliance on unverified strict required-check settings is claimed. Council must approve this policy choice.

## Exact finite delta

[Merge fragment](merger-enrollment-merge-fragment.json), SHA256 `17f5d354cf4a1eaa4d0ad41d002cbe23acaee525883d36123bac9565d9276d3e`. It adds **one logical repository row**, represented by two map entries required by the actual schema: `repos[repo]` and `interim.seats[repo]`. The fragment is not a complete config and must never replace the live file wholesale. The source [config schema](https://github.com/matorclawson/zeomerger/blob/655cdabf42d22babb6062b12ccaf93a59531f787/cmd/zeomerger/main.go) defines `id`/`base_policy` and a per-repository seat-prefix map; the [provenance logic](https://github.com/matorclawson/zeomerger/blob/655cdabf42d22babb6062b12ccaf93a59531f787/internal/merger/merger.go) uses the admitted fork owner, repository name and slash-terminated seat prefix. The separately observed fork ID is identity evidence, not an invented config field.

Observed config SHA256 `c52101d22055f32911dc6d8ea4d82c20c20a505255ee08e35b7d15b663dc93d0` contains47 repositories and no Dreamhuggers repo/prefix entry. The existing `rodriveracom` installation binding is present; this proposal changes no installation ID or GitHub App permission. No role-App ID for this seat was found, so omitting the corresponding interim prefix would leave the shared-account path unenrolled. This is not authority to mint an App identity.

**Expiry:** the current existing interim window ends `2026-10-26T00:00:00Z`. This proposal neither changes nor renews it. Installer must confirm that the window remains valid at install/use time. If expired, shared-account provenance remains refused unless a separately adopted policy changes that; keep the human lane rather than bypassing provenance.

## Validation and receiving conditions

[Validation receipt](validation-receipt.json): parsed exact fragment, checked both unique target entries/IDs/prefix, replayed them **in memory only**, and removed those two entries to prove the original config is restored byte-value-for-value at the JSON value level. No other repo/global value changes; count47→48; current target absent; no Architect-prefix overlap; original expiry retained. No live file, key, token, register, journal, service or actor was modified. No merger decide/run/doctor/keycheck or approval was issued. `zeomerger version --json` was unavailable on this seat's PATH (exit127); source-schema validation is not an installed-loader/pass claim.

Council reviews this exact fragment hash and policy. On approval, Architect/operator rebase the two entries against the then-current config, preserve every unrelated value, confirm actual App access to this private repository and still-valid provenance, run the ordinary owned configuration checks/readback, and activate only through the batched owner installation route. An installed row, exact-head approval, GitHub rules and a successful future normal merge are separate evidence. A config base that changed is not authority to overwrite another update.

No changes are proposed to `live`, `council_lane_live`, the global interim expiry/fork owner/Architect prefix, approver identity/context, role Apps, protected paths, veto, key custody, register or journal. Financial originals/records/history remain private and untouched. Do not grant self-approval or bypass GitHub protections. No additional implementation/source transfer/live-data authority is requested.
