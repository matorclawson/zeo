# Governance CLI

The governance CLI accepts and emits JSON only. Successful commands write one
canonical JSON value to stdout. A provider or governance refusal writes one
receipt JSON value to stdout and exits with status 2. Invalid input, I/O, or
internal failures write no stdout and exit with status 1.

`evaluate` is read-only and obtains fresh GitHub and local Git evidence:

```text
zeo evaluate --policy POLICY.json --session SESSION.json --repository-path REPO --pull-request NUMBER --review ID
```

Its authorized output is the authorization record consumed by the next verbs.

```text
zeo persist-authorization --authorization AUTHORIZATION.json --store ABSOLUTE_STORE
zeo prepare-merge --authorization AUTHORIZATION.json --store ABSOLUTE_STORE
zeo certify-post-merge --authorization AUTHORIZATION.json --prepare PREPARE.json --store ABSOLUTE_STORE --repository-path REPO
```

`persist-authorization` performs only the authorization install.
`prepare-merge` performs the fresh settings observation and persists the
single-use prepare record. `certify-post-merge` performs structural
post-merge verification and persists the one certificate consumed by that
prepare receipt. The commands never invoke a provider merge API.
