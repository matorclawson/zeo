# Nonlinear #67 CX reconciliation

Head `bd628a47e53cd0d81b04b1a51a1425e743a80c83`. **REQUEST CHANGES · H0 M1 L3**. This supersedes my initial source approval.

- Medium. The Rust `architect_own` outcome evaluates the branch-seat arm alone. The live Go lane also evaluates the Architect's author and committer attribution during interim. The comparison cannot assess that arm with its current inputs and should identify the missing coverage or require complete attribution before presenting the full rule as assessed.
- Low. Document the boundary of the supported rule comparison, including the approval-policy inputs it omits. Clarify that an unknown head repository is refused for this exact-head comparison, while the Go prospective Precheck skips that check when the caller has no repository value.
- Low. Add contract coverage for the documented refusal to evaluate unsupported escaped provenance patterns.
- Low. Constrain and validate repository names to the production ASCII domain or match Go's string matching semantics across the wider accepted input domain.

I did not count prospective Precheck's different unknown-head behavior as an independent parity finding because this contract compares a live head. The full Linux gate remains independent.
