# constructed-ambiguity-set — SYNTHETIC FIXTURES, NOT CORPUS RECORDS

**These files are not part of the DuckTyper archive corpus and are not subject to
RULING-098 migration, RULING-212's Class-A fleet write, or any `schema_rev:` bump.**
They are test fixtures for `genre-classifier.py`, built per RULING-213 s5 to give the
abstention floor (RULING-203 s2) a population to be measured against, because the real
corpus contains approximately none (RULING-213 s4).

Each file's body is written in the corpus's own register and vocabulary (moments,
render pipelines, materializer stages, voice/sfx ids, HUD formats) so the classifier
is tested in-distribution, but the CONTENT is invented for this fixture set — do not
read any claim in this directory as a report about real DuckTyper state.

**Construction rule (the thing that makes each one CANNOT-GRADE, not just vague):**
each body states a catalog/inventory in the same tenseless bare-list shape as the one
proven real corpus case (`platform/V1_COMPARISON.md` §5 — "living-background variants
used", no verb marking whether that is a measured-now fact or a specified-for-later
plan). No sentence in the scored section contains a completion marker (shipped, ran,
measured, confirmed, green, verified) or a future marker (will, TODO, planned, not yet,
pending) — removing both is what leaves the two readings tied rather than merely
under-specified. See `manifest.json`'s `why` field per case for the specific
construction.

Frozen by `sha256` in `manifest.json`, same discipline as SOW-30's set. Never edited in
place once frozen — a content change gets a new filename (CLAUDE.md s5).
