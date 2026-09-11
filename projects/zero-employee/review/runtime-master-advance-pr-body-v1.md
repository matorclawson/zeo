Managed Master sessions can propose work but cannot incorporate an updated main branch into their continuing workspace. The next proposal then fails the runtime's base-freshness requirement.

Add a narrow `advance` grant for exact-SHA additive local merges and conflict abort. New Master projects receive `propose,advance`; existing projects require an explicit `project rotate --master-advance` after both previous consoles retire cleanly. Generation lineage binds that one grant change while preserving identity, allocations and Sparring's review-only rights. Protected delivery remains with the GitHub App.

Validation: full `make verify` under umask022 passed, including1165 Python tests and Go vet/race suites, with one existing documented Python skip. Real Git fixtures cover clean merges, conflict abort/resolution, non-force assigned-branch push and refusal of protected-branch pushes, GitHub merge/review, rebase and cherry-pick under `advance`. Rotation tests exercise live/dirty refusal, ownership reuse and three tampering cases. Master and Sparring independently reviewed candidate4bacf1a95acc52967dcedd02d7e52a7ae2c64df4 and found no blockers.

The accepted scope permits integrating any locally available full commit ID; the resulting candidate remains subject to independent exact-head review, path scope, required checks and App certification.
