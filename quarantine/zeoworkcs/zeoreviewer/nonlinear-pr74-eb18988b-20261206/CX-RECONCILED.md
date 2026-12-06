# Nonlinear #74 paired source APPROVE H0 M0 L3

At eb18988b040cf5799478a72b68f59ed9ac2ac76b, stack parent 83ad965d767515c4dd3c2a0fad2ed341576680c1, supersedes the CX L0 source disposition. The authenticated host remains responsible for copying GitHub facts. The following are low validation and coverage findings for that boundary.

1. The repository ID is the immutable pin. A collector that copies the wrong full_name into repo can still emit a row labelled with that name. Validate an expected name when consumers use names for routing, or document that consumers must key identity on the checked ID and ensure the name comes from base.repo.
2. An actor string containing invisible Unicode format characters passes the whitespace/Cc-only check. Constrain it to the supported GitHub account and bot login forms. Numeric actor identity belongs in the contract if a downstream caller uses this row for identity-sensitive decisions.
3. Case 018 presents both unmerged contradiction fields together, so changing the OR to AND would pass that fixture. Add separate merged_at-only and merged_by-only negatives and explicit negatives for invalid completed-merge time and actor. Full gate pending.
