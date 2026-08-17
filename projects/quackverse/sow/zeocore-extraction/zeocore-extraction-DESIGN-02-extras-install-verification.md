---
design: zeocore-extras-install-verification
sow: zeocore-extraction
project: quackverse
genre: design
created: 2026-08-17
status: OPEN
decided_into: null
requested_by: "ruling: 286"
---

QUESTION: how should CI verify that every `pyproject.toml` extra (`github`, `drive`,
`gmail`, `google`, `notion`, `pandoc`, `llms`, `http`, `all`) actually installs and
imports cleanly on its own, given tonight's own CI run would NOT have caught the real
`zeocore[all]`-missing-`requests` bug that was found and fixed this session, for a
structural reason (transitive-dependency masking) that could just as easily hide the
next such gap?

APPROACHES:
- name: per-extra install-and-import matrix job in CI
  evidence: "Tonight's real bug, traced precisely: `github = [\"requests\"]` in
    `pyproject.toml`, but `all = [...]` (the extra meant to be a superset of every
    integration) did not include `requests` — invisible because every venv used this
    session (the repo's own dev `.venv`, and `.venv311`/`.venv313` created for
    cross-version testing) already had `requests` present as some OTHER package's
    transitive dependency (a plausible source: `black`, `hypothesis`, or `python-docx`,
    all present in the `dev` extra CI's own `make setup` installs alongside `all`).
    Confirmed the gap AND the fix by installing `zeocore[all]` into a genuinely fresh
    venv with none of that transitive baggage (`/tmp/zeocore-all-extra-test`) — the bug
    reproduced there, and the fix (adding `requests` to `all` explicitly) verified there
    too. A CI job that does `uv venv --python X && uv pip install zeocore[<single-extra>]`
    per extra, in isolation (NOT alongside `dev`/`lint`/`all` in the same environment the
    way `make setup` does today), then imports the corresponding integration module, would
    have caught this exact bug on its own first run, mechanically, without needing anyone
    to notice the gap by hand."
  tradeoff: "Multiplies CI's own job count by the number of extras (9 today) times the
    Python version matrix (4) = up to 36 additional jobs, a real cost in CI minutes and
    wall-clock time for every push, for a category of bug (a missing extras-table
    dependency) that is real but was found exactly once in this package's history so far.
    Some extras (`google`, `drive`, `gmail`) share heavy dependencies
    (`google-api-python-client` etc) — a naive per-extra matrix would redundantly resolve
    and download the same packages many times unless carefully deduplicated, adding real
    CI cost for limited additional signal beyond what a smaller, smarter check (see the
    other approach) could catch just as well."
- name: a single, lightweight `make check-extras` target run once in CI (not per-Python-version)
  evidence: "The actual bug this session found does not require a full test run or even a
    full Python-version matrix to catch — only `pip install <extra>` into a clean venv
    followed by a real `import` of that extra's own integration module. A single Makefile
    target that loops over every `[project.optional-dependencies]` key (parsed directly
    from `pyproject.toml`, not hand-maintained as a separate list that could itself drift),
    creates ONE fresh venv per extra (not per extra-times-Python-version), installs just
    that extra, and imports the matching `zeo_core.integrations.<name>` module (or skips
    cleanly for extras with no 1:1 integration module, like `dev`/`lint`/`http`) would
    catch the same class of bug at a fraction of the CI cost of a full matrix expansion,
    run as one additional CI job (or even a pre-publish step inside `publish.yml`'s own
    existing `verify` job, since that is exactly when this bug would matter most — right
    before something ships)."
  tradeoff: "Runs on only one Python version (whichever the check itself picks, likely the
    newest supported), so a hypothetical extras-dependency bug that only manifests on a
    SPECIFIC Python version (e.g. a package in one extra that only ships wheels for
    certain interpreter versions) would not be caught by this narrower check the way the
    full per-extra-per-version matrix would. This is a real, named gap in coverage, not a
    hidden one — but it is a plausible enough failure mode that it is worth stating
    honestly as this approach's own cost, not glossed over."

NOT DECIDING HERE: whether to also add per-extra checks to the LOCAL `make verify`
gate (making every contributor's own pre-commit run slower) versus keeping this
CI-only, which was not evidenced either way in this filing; whether a lighter mechanism
exists that neither approach names (e.g. a static cross-check between each integration
module's own real `import` statements and `pyproject.toml`'s declared dependencies,
without an actual install step at all) — genuinely not explored here, worth a future
seat's own look before committing to either of the two live approaches above; the exact
CI cost in real minutes/dollars of either approach, since this filing reasons from job
COUNT, not measured wall-clock time on this repo's actual CI runner class.

---

# zeocore-extraction-DESIGN-02 — extras/dependency-drift CI coverage

## 0 — why this filing exists

Filed per `authoring/design-authoring-SKILL.md` (RULING-286). The question is grounded in
a bug this session actually found and fixed (not a hypothetical): `zeocore[all]` was
missing a real, hard dependency (`requests`) that the `github` integration needs to even
import, and — critically — this session's own newly-built CI (which is otherwise fully
green across four Python versions, per `zeocore-extraction-SOW-01`) would NOT have caught
it, because CI's own current install path (`make setup` = install `all` + `dev` + `lint`
together, per `.github/workflows/ci.yml`) shares the exact transitive-dependency-masking
mechanism that hid the bug locally. Building CI without also asking "would this CI have
caught the bug I just found by hand" leaves the gap standing even after the gate exists.

## 1 — what this filing does not decide

Per `zeocore-extraction-SOW-01`'s own §5: one bounded fork, not a stand-in for the
broader "what's next for zeocore" priority list, which lives in that SOW's own §6 instead.

## 2 — how this closes

Per the design-authoring skill's own closure mechanic: when Master or a future stream
decides, the resulting `charter` or `ruling`'s `requested_by:` cites this file. This
filing's own `status:` then moves to `DECIDED` with `decided_into:` naming that successor.

— Master (AGENT, RULING-206), 2026-08-17
