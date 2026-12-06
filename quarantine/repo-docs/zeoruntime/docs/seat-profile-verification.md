# Host credential profile verification

`zeo terminal profile-check --profile /canonical/private/profile.json` loads a
host-owned manifest and checks its pinned files, GitHub API numeric/login identity
and SSH greeting. Optional `--workspace /canonical/worktree --branch branch/name
--head <commit>` also verifies a clean checkout and Git author/committer identities.
This operation never launches a provider or grants organizational authority.

The manifest schema is `zeo.seat-profile/v1`. Its fields are `id`, `seat`,
`enabled`, `account`, `account_id`, `home`, `gh_directory`, `gh_files`, `gh`, `git`,
`ssh`, `ssh_key`, `known_hosts`, `ssh_remote_host`, `author_name`, `author_email`
and `maximum_age_seconds` (1–300). File references contain `path` and `sha256`.
`gh_files` pins both `hosts.yml` and `config.yml` in the provider-owned directory.
The host manifest includes private reference paths: keep it outside the corpus.
Do not paste it into an issue, prompt or receipt. Product constants contain no
operator account or private paths. A disabled profile fails before credentials
are used. No enabled Steward profile is provisioned by this feature.

Paths must be absolute, canonical and nonsymlinked through every ancestor.
Owners must be the current UID or root; group/other-writable ancestors are refused
except root-owned sticky temporary directories. The manifest, credential files
and provider directory additionally require private modes and the current UID.
Executables require execute bits and matching SHA-256 bytes. Homebrew installations
under a group-writable prefix therefore require a separately accepted installation
path; a matching executable digest alone does not waive the ancestor policy.
SSH key/known-host paths containing whitespace, expansion tokens or quoting syntax
are refused because OpenSSH interprets these paths after command argument parsing.

The fresh child environment omits ambient tokens, SSH-agent sockets, proxy values,
dynamic-loader controls, shell startup overrides and Git configuration variables.
It explicitly selects the provider-owned gh directory, fixed GitHub host, SSH key,
strict host-key checking and noninteractive behavior. System/global Git config is
excluded. Local and worktree configuration is inspected before status can invoke
fsmonitor; credential overrides, includes, URL rewrites, HTTP overrides and unsafe
remotes are refused. The checkout's expected branch and optional commit are checked.
No global account selection or repository configuration is modified.

Git's environment configuration still yields to explicit `git -c` arguments, and
an arbitrary program running as the same OS user can read that user's files. This
package is a launch/configuration verification boundary, not OS sandboxing or a
complete action authorization system. Wiring per-action enforcement, managed
admission, child activation, process fencing and revocation remains required before
the complete restoration charter can pass. Provider credentials stay in the existing
provider-owned store; verification does not establish Keychain custody.

The output contains only profile identity/digest, account identity, timestamps and
separate checks. API and SSH success leave HTTPS `UNVERIFIED`; Git identity checks
do not prove provider-side commit attribution or repository push permission. Every
receipt keeps authority `NONE`. Failed subprocess output is suppressed and a failed
authentication is not retried. Credential/configuration/executable drift fails closed.

Reference semantics: [Git configuration](https://git-scm.com/docs/git-config) and
[OpenSSH client configuration](https://man.openbsd.org/ssh_config).
