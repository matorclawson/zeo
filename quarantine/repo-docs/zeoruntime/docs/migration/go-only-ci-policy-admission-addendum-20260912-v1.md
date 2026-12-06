**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# H1 transport configuration qualification addendum

This adds to `go-only-ci-policy-implementation-20260912-v1.md`, preserving that
consumed checkpoint. Independent review identified that a hash-pinned `gh`
configuration can still select an alternate API endpoint/socket or permit
keyring lookup. Pinning those bytes alone does not establish the claimed fixed
transport/credential profile. No actual credential files were inspected.

Official source checked on 2026-09-12:
[GitHub CLI configuration](https://github.com/cli/cli/blob/trunk/internal/config/config.go)
defines `api_host` and `http_unix_socket`, and its `ActiveToken` method consults
keyring storage when environment/configuration supplies no token. This current
source is evidence for the configuration hazard, not qualification of a specific
installed binary. Bootstrap must qualify the actual admitted executable digest.

`ci_policy_credentials.go` now validates configuration semantics after file
ownership and SHA256 verification on every admission guard:

- `config.yml` is a single YAML mapping permitting only optional `version: 1`,
  `git_protocol: https`, and `prompt: disabled`. An empty mapping is valid.
- `hosts.yml` contains exactly one `github.com` mapping with a nonempty scalar
  file token. Optional scalar `user` and `git_protocol: https` are allowed.
- Other keys, host redirects, sockets, account maps, missing tokens, duplicate
  keys, aliases, anchors, merge keys and multiple YAML documents refuse.
- Errors disclose no YAML parse contents or credential value.

The parser is the already-locked `gopkg.in/yaml.v3 v3.0.1`; no package was
installed or added. Source-written tests use inert noncredential strings for
positive controls and the prohibited configuration cases. They do not perform
an authentication or network probe. Existing keyring-only personal CLI profiles
are deliberately unsuitable for this trusted publisher admission; the admitted
credential files must meet the explicit restricted profile.

Independent review also found an undeclared local error in the extracted offline
signing helper. Commit `2c827d4` changes that assignment to a local declaration.
No build/test result is inferred from that static correction. Parent-owned
isolated package execution and actual scoped-provider qualification remain the
acceptance venue and boundary described by the preceding checkpoint.
