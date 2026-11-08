---
design: headless-operator-auth-and-snapshot-scope-v1
project: zero-employee
genre: design
created: 2026-10-13
status: OPEN
---

QUESTION: How can attended guide v5 satisfy the unchanged 6.1 controller and its administrative snapshot without silently expanding the operator's chosen fine-grained credential?

APPROACHES:
- name: An explicitly chosen one-run classic operator credential
  evidence: Controller e5ace672 requires rodriveracom/101320 and runs snapshot-7a as the same rodadmin profile. That snapshot validates administrative access across 19 repositories under rodriveracom, zeroemployeeorg and profrodai. Council ans_eeb1570de0db631a recommends a bounded classic bridge, conditional on operator choice. Pinned gh2.101.0 auth login calls HeaderHasMinimumScopes, requiring repo and read:org when X-OAuth-Scopes is nonempty.
  tradeoff: Classic scope grants the operator's broad repository reach, not just a proof PR or veto path. The operator has instead chosen a narrow fine-grained token in msg-architect-20261013T162813Z-29fe33, so this is not authorized by that choice. A new explicit decision, terminal-only input, protected file custody, exact cleanup and revocation are required.
- name: Keep the elected narrow token and ingest a separately authenticated administrative snapshot
  evidence: The elected token is rodriveracom-owned, two selected repositories with Contents read/write. It cannot satisfy the three-owner administrative snapshot in controller lines550-555 and lib-ruleset-7a metadata at lines94-97. Ledger msg-zeo-ledger-20261013T162934Z-3ac83c proposes taking the snapshot where the real operator login exists, the iMac, and admitting its file by hash.
  tradeoff: Requires a new controller and exact source/native reviews, a typed full snapshot validation, owner/transport/hash/freshness binding and later drift checks. A file hash alone proves bytes, not current administrative facts. Do not fake a preexisting snapshot or remove its safety checks.
- name: A later routed fine-grained administrative-read design
  evidence: GitHub limits each fine-grained PAT to one resource owner and selected repositories. The actual manifest spans three owners; the veto write should remain separate from records and administrative-read profiles. The current controller and snapshot use one GH_CONFIG_DIR for all requests.
  tradeoff: Needs multiple independently admitted credentials and a closed endpoint router plus snapshot adapter changes. Repository permissions cannot restrict a particular PR or content file. This is a future recurring-read design, not a reason to widen the elected token or delay a decision on today's proof.

NOT DECIDING HERE: Any credential creation, scope expansion, stored token, root/PAM action, live controller run, dropping snapshot coverage or the authenticated operator's choice. The merger still uses its own App; unattended agents get no operator token.

## Verified failure and diagnostic limit

Owner-reported v4 outcome: UNDONE recovery=complete reason=operator-auth-unavailable merge_state=NOT_ATTEMPTED, before the line501 wrong-account comparison. Runtime reads the source; its UID501 cannot read rodadmin's native protected home metadata. That does not prove absence or Keychain storage. Invalid/expired auth, wrong configured login with unavailable auth, or transport failure are not excluded by line500 alone. The later operator report says rodriveracom exists only on the iMac; that is owner input, not an independently executed rodadmin API receipt.

Prepared a separate attended diagnostic and exact embedded paste in evidence/zeo-rt/sow413-20261013. It reports only closed storage classes and GET/user availability; it neither logs in nor logs out, never prints status captures or token content, uses a verified protected gh copy and an unchanged bounded helper from controller97e5. The diagnostic is UNQUALIFIED and has not been executed, including its native fixtures. The unexecuted first paste draft cleared SUDO attribution through env-i; v2 corrects that while preserving the original. These are review preparations, not an operator-ready install or a fix for the elected token's insufficient snapshot scope.

## Exact v5 review returned

Paste8a818ff2733f43152bdd1ed2fcb7e7e036f22ce5240a38cd576006fd734c2cbd was atomically captured/hash-matched, read in full and compared to controller97e5 and the actual snapshot packet. Runtime verdict ans_89fc5d2a787d7e20: REQUEST_CHANGES. R1 MEDIUM: its five GETs omit the mandatory 19-repository administrative snapshot. R2 MEDIUM: no EXIT cleanup after token storage, so unexpected errors or interruption can retain the new credential while the outer result claims nothing changed. R3 MEDIUM: the su-preserved environment can initialize or trace nested bash, and the caller-owned gh path is only checked earlier rather than privately captured and verified at execution. This is a static risk finding, not an observed real-token exposure.

Guide advertiseda5864ec318a666bbba498b962475f9cdaedb157a5c5df256978b03cf834a80a1 changed during review; atomic retained snapshot hashescbecf01552659c21754e52d3c209a78b7f0d0f07822fde0e8456179c5313dfe7 and does not embed exact8a paste. No exact advertised-guide approval is possible from changed bytes. Request a new immutable successor and full pins, then verify the embedded paste atomically.

A successful login paste intentionally leaves credentials for the next step. The complete guide must specify and verify attended cleanup after PROVED and UNDONE, preserve prior profile custody, report incomplete cleanup truthfully and direct actual token revocation. UID501 cannot delete protected rodadmin hosts.yml; that is an operator act, not a Runtime root-hop. Never delete a different credential or an unresolved controller's needed recovery authority based on elapsed time or assumed success.

## CLI and token scope evidence

Pinned CLI2.101.0 login.go lines187-197 calls HasMinimumScopes then the login writer. oauth_scopes.go lines67-70 returns nil for an empty scope header; lines72-90 otherwise require repo and read:org. This corrects the provisional inference that the classic minimum automatically rejects a fine-grained token. No actual token/header/login test occurred, and no validator bypass is proposed. [Pinned CLI scope validator](https://github.com/cli/cli/blob/v2.101.0/pkg/cmd/auth/shared/oauth_scopes.go), [pinned login](https://github.com/cli/cli/blob/v2.101.0/pkg/cmd/auth/login/login.go).

The CLI manual describes plaintext insecure-storage and stdin token input, with an advertised classic minimum that also names gist; the exact-version validator above does not test gist. A scope statement for a repair must name the actual chosen flow rather than silently copying either list. [CLI login manual](https://cli.github.com/manual/gh_auth_login).

Fine-grained tokens bind one resource owner and selected repositories; a public pull-request GET is not administrative rules/collaborator read authorization. Scope remains further bounded by the user's own access. [GitHub PAT documentation](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens).

## Resume after decision

Freeze a successor paste/guide and fix unconditional cleanup, protected binary custody and environment. Validate every prerequisite of the chosen controller, including the administrative snapshot, before veto/service effects. Native fixtures must cover failed import, changed identity, chmod/stat errors, interruption, cleanup failure, inherited initialization/tracing and scope refusal with no actual token/API/PAM. Then obtain exact Council and Architect voices before Ledger files the guide. Source/header/records approval never releases the Core freeze; only actual PROVED does.
