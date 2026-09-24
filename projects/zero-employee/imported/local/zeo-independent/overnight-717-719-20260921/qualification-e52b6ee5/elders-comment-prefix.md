#717/#719 checkpoint: diagnostic journal contention and process-death recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

Six independent writers now qualify both duplicate observation replay and distinct ordered observations. Owned child processes are killed immediately before publication and after durable publication while holding the journal lock. Fresh-process recovery must retain the exact chain and timestamps, avoid duplicate observations and leave epoch-1 ownership unchanged. These fixtures do not cover interrupted temporary-file/link substeps, full daemon restart or power loss.

The source audit also identified a remaining production integration gap: review attempt creation and assignment admission currently have test callers but no production source bridge. Exact admission primitives are not a completed autonomous review scheduler. This remains implementation work alongside all other #717/#719 requirements.

This checkpoint uses the operator's explicit delegation of qualification on existing zeoci and receipt-bound publication. It does not consume reserved production activation, controller retry, live ownership, credential/ruleset or act9 authority.
