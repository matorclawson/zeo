## Self-contained implementation packet — Host evidence and interpretation

Snapshot under review: `aae7fb06ce0f774e843da521619ed60a3a16caf0`.

### What the host tests were configured to expect

The following is an allowlisted projection of the three private host profiles, not
the profiles themselves. It supplies actual expected GitHub subjects and Git
attribution so the canary assertions can be assessed. No token, key, key path,
credential-store content, or full host manifest is included. The full source of
the verifier and its synthetic fixtures is embedded in the numbered source parts.
These projections are configuration, not independent authentication evidence.

```json
[
  {
    "profile_sha256": "6bc1be70ab614ad94ec122dcc84ee9f9336704fcba561f60ab70a99868af048e",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-master-20260907",
      "seat": "master",
      "enabled": true,
      "account": "matorclawson",
      "account_id": 261499607,
      "author_name": "matorclawson",
      "author_email": "261499607+matorclawson@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  },
  {
    "profile_sha256": "2411ea8bf8482b707ad0b6d884b6b7dcf158a15c286ab1cd1da66a21e2972974",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-sparring-20260907",
      "seat": "sparring",
      "enabled": true,
      "account": "profrod-sparring",
      "account_id": 210677307,
      "author_name": "profrod-sparring",
      "author_email": "210677307+profrod-sparring@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  },
  {
    "profile_sha256": "c183c2ebd6813d5a1cb5fd32741260f662ffe2dad7f7340336db2df6dcd941b0",
    "nonsecret_policy": {
      "schema": "zeo.seat-profile/v1",
      "id": "zeoruntime-principal-20260907",
      "seat": "principal",
      "enabled": true,
      "account": "profrod-principal",
      "account_id": 325801611,
      "author_name": "profrod-principal",
      "author_email": "325801611+profrod-principal@users.noreply.github.com",
      "maximum_age_seconds": 60
    }
  }
]
```

The exact-build live canary ran separately with the Master and Sparring profiles.
It built a disposable Go console probe, not Claude or Codex. The verifier made real
GitHub API and SSH authentication requests through those profiles. The probe ran
real `git var GIT_AUTHOR_IDENT` and an empty commit through the generated Git entry
point, then attempted a command-scope identity override. The test source and complete
console-test log are embedded in the numbered parts. The Principal profile was
previously checked for API/SSH identity; it was not used as the provider profile in
these two final canary runs.

### Exact reproduction parameters, with private paths represented by placeholders

These commands describe the recorded test invocation. Private profiles and the host
are intentionally not required for reading the issue, and this is not a claim that
an outside reviewer can independently replay host effects from an issue alone.

```sh
# In a checkout of the reviewed source, with the complete existing runtime and dependencies:
go build -o /absolute/private/path/zeo-reviewed ./cmd/zeo
ZEO_RUN_CONSOLE_TEST=1 \
ZEO_TEST_BINARY=/absolute/private/path/zeo-reviewed \
ZEO_TEST_TMUX=/absolute/private/path/pinned-tmux \
ZEO_TEST_PROFILE=/absolute/private/path/master-profile.json \
ZEO_TEST_PRESERVE_SOCKET=/absolute/path/to/existing-tmux-socket \
ZEO_TEST_PRESERVE_PANE=%58 \
go test -count=1 -v ./internal/service -run '^TestLiveConsoleLaunchAndCoordinatorCrash$'
# Repeat using the Sparring profile. The test creates and removes its own repository/socket.
```

The operator-run full gate used process-local umask `022`. With an ambient umask of
`077`, an existing launchd permission test's intended unsafe `0755` fixture becomes
`0700`; that baseline behavior was established before these changes. Production
roots were not chmodded to make verification pass. No dependencies were newly
installed for this review-packet task.

### Distinguish the observations

| Observation | What it establishes | What it does not establish |
| --- | --- | --- |
| API login plus numeric ID | Subject accepted for that API request | HTTPS Git transport or permission on a particular repository |
| Successful SSH greeting with expected exit 1 | Subject accepted by that SSH connection | A fetch or push to a target repository |
| `git var` plus an actual local commit through the entry point | The configured author's ordinary local commit path works | Provider-side commit attribution, signing, or all commit option forms |
| Recorded PID, UID, parent, birth and provider image | Current observed process identity | An agent is ready, working, finished, accepted, or admitted to a seat |
| tmux client attach confirmation and exit | That client can detach without ending the probe | Survival of tmux server or machine loss |
| Provider survives coordinator SIGKILL and restart | Continuity of the already running tested process | All external crash windows or a lost activation acknowledgement |
| Existing Principal pane identity equals before/after | That pane's root process identity was preserved in these tests | A complete before/after comparison of organizational bindings or all descendants |
| Four successful enabled CI checks | The reported check suite passed for this exact head | Independent implementation review or acceptance of full restoration |

### Known limits and unproved work

The canary compares the Principal pane's process identity; it does not claim a
complete organizational-binding audit. The API/process/socket checks and private
files are not hostile same-UID containment. Executable validation and later exec
remain separate filesystem operations. Direct absolute-path tools can bypass the
cooperative Git/gh entry points. Store error injection is not a real daemon kill at
every mutation boundary. Reservations have no implemented release/reassignment path.
The tool allowlist does not yet provide all Master commands or multiple assigned
workspaces. Full transport, signing, provider startup, launchd credential context,
rollback and bridge transfer remain open. No real Master or Sparring was restored.

The earlier Claude `auth status` invocation reported `loggedIn: false`,
`authMethod: none`, `apiProvider: firstParty`, exit 1 in that execution context.
That result is historical; authentication was not retried in this documentation-only
turn. It does not establish the credential state of an already-running process.
