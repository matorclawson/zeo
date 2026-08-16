- date: 2026-08-16
  stream: quackverse-lint-ann-remainder
  sow-ref: quackverse-lint-ann-remainder-SOW-2-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A "whole repo, full stop, no directory carve-out" completion claim is not verified by
    a green `make lint` if `make lint`'s own hardcoded scope is narrower than the repo
    root. Grade the claim's stated scope against the check's actual scope, not against the
    check's exit code.
  ground: >
    SOW-1:16,226 claims repo-wide ANN001/201/202/401 zero; done_when (SOW-1:31-34) and every
    ledger check scope to quack-core/src+tests+examples/, identical to Makefile:34-35,214's
    SRC/TESTS. quack-runner/scripts/tests/quack-integrations (present at base 7937d38e)
    were never named; live ruff there this session: 147 ANN hits, same rule family.
