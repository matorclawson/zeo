# S1a environment conformance amendment v2

sow: zeointegrations-SOW-02

Data-only amendment to the artifact/conformance packet18406417c, responding to
Runtime owner partition. No image/gate implementation or receiver test executed.
The initial wheel hash inspection remains integrity evidence, not environment
qualification. No-sync skips environment synchronization; it does not validate
that an existing executable matches the lock. Wrong-version and same-version
wrong-binary cases therefore need owner environment qualification/refusal before
workload admission, not an assertion that uv magically refuses them.

Require actual pinned Ruff/Python/tool/lock/platform resolution, controlled
caches and offline behavior, and real Git source identity at the unchanged gate.
The existing v5 image documents a fixed /work/.venv wrapper environment; do not
assume this survives a source mount or satisfies disjoint writable maps. Pomar
must review actual successor layout and effective environment. Do not override
an adopted wrapper, invent paths, fabricate .git or weaken whitespace checks.

All test expectations are proposed NOT_RUN. No new receipt format, environment
probe, supervisor or independent executor is introduced. Shared runner retains
observations, custody, limits, job identity and result verification.

Runtime reports no competing Root image/source implementer; Pomar's actual
writer/exclusive paths and selected maintained gold/base/tree remain unknown.
Neither Runtime comparison f3fffcc nor our read snapshot d1c552d is a selected
contribution base. Adopted v5 remains immutable; successor image needs independent
pin, owner scope, separately numbered Pomar SOW, Architect pin and Council review.
Original a62/1a identities, requested resources and higher priorities remain.
