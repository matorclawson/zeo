# SOW02 branch preservation addendum — November 13, 2026

sow: zeoconnect-tools-SOW-02

The operator branch rule delivered in msg-architect-architect-zeoconnect-tools-keep-branches-run-20261113 authorizes the pinned keep-branches-v3.sh (SHA256 3b956362a4e105d6c46531acc9692623a6f4c2eac36f0315e3ef9c9ae06d246f). This is a custody addendum to the existing SOW, not a new assignment or authority to restore superseded source.

For matorclawson/zeoconnect, the plan preserves zeoconnect-tools/provider-catalogue-20261018 at 7b5e995e44bfb9616b06fc0605a51508da37fbde in zeoconnect-tools/keep-20261113 at 25efdc469c67c89508db88425dce7c4a963bcc23. Gold default at planning is 33870525b2b2beb9d2ff104a49b30b8e30e12048. The keeper tree equals the gold default tree; its parents preserve the tip, not a content integration. Never merge the keeper itself.

The script verified the complete bundle and keeper readback before any deletion. Durable copied list: /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect-tools/keep-branches-20261113/zeoconnect/KEEP-25efdc469c67.tsv. Durable copied bundle: /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect-tools/keep-branches-20261113/zeoconnect/KEEP-25efdc469c67.bundle. Bundle SHA256 df42fa228d05a9ee563f036f2cc094118e6a2e6e26cbf9de015751f491b3549d; copied bytes independently hash-compared. This record must be committed before invoking the tool's guarded delete stage against this evidence list. Deletion has not occurred at this record's cutoff.

The native local branch and running checkout are unchanged and remain referenced/LIVE. No physical deletion or move is authorized here. No new PR from this prefix is opened between plan and delete. Open-PR branches remain protected by the tool. Org records PR2195 remains open at 2b577936f6523082021bced4651b538c795d4585; its exact-head reviews and signature must not be transferred to this later addendum.

Future useful work is recovered from the listed original tip through ordinary PRs with merge commits, never by merging, squashing, or rebasing the keeper. The source tip remains classified as superseded under the independently reviewed round-two custody record; preservation grants no restoration authority.
