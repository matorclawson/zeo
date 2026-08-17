---
design: zeocore-dogfooding-secrets-config
sow: quackverse-dogfooding
project: quackverse
genre: design
created: 2026-08-17
status: OPEN
decided_into: null
requested_by: "ruling: 279"
---

QUESTION: what concrete mechanism should `zeocore-examples` use so the operator's real
API keys/credentials (for live-testing against real services, e.g. a real Supabase
instance for the data-cleaning app's storage layer) work locally via `.env`, while the
public repo itself never contains a real secret and defaults to dummy/offline behavior
for anyone else who clones it?

APPROACHES:
- name: use zeocore's own `zeo_core.config` module as the pattern, demonstrated end-to-end
  evidence: "zeocore already ships a real, working YAML + environment-variable config
    loader (`zeo_core.config.load_config`, `ZeoConfig` model in
    `src/zeo_core/config/models.py`, env-var override via `ZEO_CONFIG` confirmed live in
    `src/zeo_core/config/loader.py:207`). Using THIS as the dogfood repo's own config
    mechanism is doubly valuable: it is genuinely the right tool for the job (a typed,
    validated config object is exactly zeocore's own pitch), AND it dogfoods a part of
    zeocore this session's own extraction work never exercised end-to-end in a real
    application (the extraction/rename/release work touched `zeo_core.config` only
    through its own internal test suite, never through a real downstream consumer's
    actual usage) — directly serving RULING-279's own stated purpose of finding real
    gaps in zeocore's own API by using it for real."
  tradeoff: "Couples the dogfood repo's own config story tightly to zeocore's config
    module specifically, which means any rough edge THAT module has (untested from a
    real consumer's vantage point, per this session's own zeocore-extraction-DESIGN
    items naming exactly this kind of untested-from-outside gap) becomes THIS repo's own
    blocker to work around, rather than a simpler config approach that would let the
    dogfood work proceed independently of whether `zeo_core.config` itself needs a fix
    first. Genuinely a chicken-and-egg risk: dogfooding might surface that the config
    module needs work before the dogfood repo can cleanly use it."
- name: a simple `.env` + `.env.example` + `python-dotenv`, independent of zeocore's own config module
  evidence: "The most common, lowest-friction pattern across the Python ecosystem for
    exactly this need (local secrets via `.env`, a committed `.env.example` documenting
    the shape, `python-dotenv` or equivalent loading it at process start) — zero
    dependency on zeocore's own config module working correctly first, and a pattern any
    contributor (including a future little Claude extending this repo) already recognizes
    on sight without reading zeocore's own docs first. Each tool's own `ToolContext`
    (already zeocore's real, required construction pattern per this session's own
    verified README quick-start) can still receive whatever config values this simpler
    loader produces — nothing about this approach conflicts with zeocore's own tool
    contract, it only sidesteps zeocore's OWN config-loading module specifically."
  tradeoff: "Misses a real dogfooding opportunity RULING-279 itself names as a purpose —
    if the dogfood repo never actually exercises `zeo_core.config` from outside zeocore's
    own test suite, that module's own real-world ergonomics stay unverified by this
    initiative, the same 'textual vs behavioral' gap this whole session's work has
    repeatedly caught elsewhere. A simpler independent pattern proves the APPS work; it
    does not prove zeocore's OWN config story works for a real consumer."

NOT DECIDING HERE: the exact shape of `.env.example`'s own contents (which real keys
each app would need for live testing, e.g. a real Supabase connection string) — that
depends on which storage backend each rebuilt app actually targets, itself downstream of
`zeocore-dogfooding-DESIGN-01`'s own resolution; whether to build a THIRD, hybrid option
(zeocore's config module wrapping a `.env`-sourced set of values) not evidenced here;
the operator's own specific real credentials or what services they cover — genuinely
none of this filing's business, per RULING-279 §1.3's own absolute prohibition on this
filing (or any filing) containing anything resembling a real secret.

---

# zeocore-dogfooding-DESIGN-02 — secrets and config pattern for zeocore-examples

## 0 — why this filing exists

Filed per `authoring/design-authoring-SKILL.md` (RULING-286). RULING-279 §1.3 sets a
hard, non-negotiable constraint (dummy data only, real keys never committed) but does not
decide the MECHANISM by which that constraint is honored day to day — this filing lays
out the real fork the executing stream would otherwise have to decide ad hoc.
`quackverse-dogfooding-CHARTER-01` explicitly does not block on this resolving.

## 1 — how this closes

Per the design-authoring skill's own closure mechanic: when Master or a future stream
decides, the resulting `charter` or `ruling`'s `requested_by:` cites this file. This
filing's own `status:` then moves to `DECIDED` with `decided_into:` naming that
successor.

— Master (AGENT, RULING-206), 2026-08-17
