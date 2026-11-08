# Org tools: shared gate controls

`gates/` is Runtime's maintained seat-gate launcher home, designated by Architect
`ans_bdb30f36dfbad55d`. Preserve the imported baseline commit and reviewed changes.
Run `make verify` on the committed head before a PR. It parses every Python file
and runs hermetic filesystem/retention and real watchdog/launcher fixture controls.
Keep complete logs and HEAD/dirty/exit hashes. Never replace a deployed helper or
modify an active attempt as part of source development. Both independent readers
review a normal PR before merge; installation/adoption is a separate host action.
See `gates/README.md` for custody, retention eligibility and known limits.
