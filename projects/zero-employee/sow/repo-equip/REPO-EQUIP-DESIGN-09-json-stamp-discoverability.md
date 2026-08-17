---
design: repo-equip-json-stamp
sow: repo-equip
project: zero-employee
genre: design
created: 2026-08-17
updated: 2026-08-17
status: OPEN
decided_into: null
requested_by: "ruling: 286"
---

QUESTION: how should `.claude/settings.json`'s `UPSTREAM-SHA` stamp become discoverable by
`_UPSTREAM_SHA_RE`/`resync_check()`, so step 4 (`.claude/` visibility to `--resync-check`)
can actually grade JSON files the same way it grades `.sh`/`.md` — a real, named,
unresolved gap from `REPO-EQUIP-SOW-8` (independently verified this session: the stamp is
real, correctly hashed against the pre-stamp content, human-greppable via `"_upstreamSha"`,
but `_UPSTREAM_SHA_RE.search()` genuinely cannot match it, because JSON has no line-start
comment syntax and the marker text can never itself begin a physical line while staying
valid JSON).

APPROACHES:
- name: widen the regex
  evidence: "`_UPSTREAM_SHA_RE` (core.py:781) is `^(?:#|//|/\\*|\\*|<!--)?\\s*UPSTREAM-SHA:\\s*([0-9a-f]{64})`
    with `re.M` — line-start anchored. A JSON-aware alternative branch (e.g. also matching
    `\"_upstreamSha\":\\s*\"UPSTREAM-SHA:\\s*([0-9a-f]{64})\"` without the line-start anchor
    for that specific shape) would let ONE shared regex serve both syntaxes."
  tradeoff: "Every OTHER caller of `_UPSTREAM_SHA_RE` (resync_check, resync_apply, any future
    caller) inherits the widened match surface even where it is never relevant — a `.md`/`.sh`
    file that happens to contain the literal string `\"_upstreamSha\": \"UPSTREAM-SHA: ...\"`
    inside a code block or docstring (this very design doc, for instance, or any future doc
    ABOUT this gap) would falsely match. The regex becomes coupled to two unrelated file
    grammars at once, and a bug in the JSON branch can break `.md`/`.sh` grading too."
- name: a settings.json-specific reader
  evidence: "`resync_check()` (core.py:820) already dispatches per-file today only insofar as
    it reads raw text and regexes it — no per-extension branching exists yet, but the function
    already has a natural per-file loop (`for f in sorted(target_root.rglob('*'))`) where an
    extension check (`f.suffix == '.json'`) could route to `json.loads()` + a direct
    `data.get('_upstreamSha')` lookup instead of a regex, before falling through to the
    regex path for every other extension."
  tradeoff: "Two independent code paths for the same conceptual check (`is this file current
    against upstream') means two places to keep in sync, and a new JSON-shaped doctrine file
    (a second `.json` template, if `zeo equip` ever ships one) must remember to also carry the
    `_upstreamSha` key in the SAME shape this reader expects, with no shared regex enforcing
    the contract between writer (`_stamp_content` in scaffold.py) and reader."
- name: do not widen the regex; store the JSON hash in a SIBLING file instead
  evidence: "Precedent already exists elsewhere in this corpus for out-of-band metadata
    (lockfiles, `.gitignore`-style sidecar files) — a `.claude/settings.json.upstream-sha`
    plain-text sidecar file, written by `_stamp_content` alongside settings.json, would need
    zero regex change and zero JSON-specific reader: `resync_check()`'s existing text-file
    path already handles it once such a sidecar exists."
  tradeoff: "A sidecar file is one more file `zeo equip` installs and one more thing a user
    could delete/edit independently of the file it describes, silently desyncing stamp from
    content in a way the other two approaches structurally cannot (the stamp lives INSIDE the
    file it describes in both other approaches). Also a genuinely new convention this corpus
    has not used for THIS purpose before — worth naming as unprecedented, not merely as a cost."

NOT DECIDING HERE: whether `.claude/` visibility to `--resync-check` should be built at all
this session, what else the dotted-path guard (`_is_shared_machinery`/`_DOCTRINE_DIRS`)
protects that must be investigated first (`REPO-EQUIP-SOW-1` §s2's own stated prerequisite,
still unaddressed), or the `--gates`/`--all` steps of the same charter.

---

# REPO-EQUIP-DESIGN-09 — a real first `design`-genre filing (RULING-286)

## 0 — why this filing exists

Filed to satisfy `RULING-286`'s own `conformance:` bar (a grader, a skill doc, and **at
least one NEW `design`-genre filing citing this ruling as `requested_by`**) with a real
comparison, not a manufactured one. The question above is genuine — measured, not
invented: `REPO-EQUIP-SOW-8` (this session, `zero-employee@f23ae82`) independently
verified the gap is real by reading `_UPSTREAM_SHA_RE` and `_stamp_content` directly and
confirming the JSON stamp cannot be regex-matched today. It was correctly left unfixed
there (explicitly out of scope for that SOW) and named as `repo-equip` step 4's own
territory.

This filing does not decide which approach wins — that is exactly what `NOT DECIDING
HERE` says, and deciding it now would defeat the genre's own purpose. It exists so
whoever picks up `repo-equip` step 4 next reads a real comparison instead of
re-deriving one, or re-discovering the same gap `REPO-EQUIP-SOW-8` already found.

## 1 — how this closes

Per `authoring/design-authoring-SKILL.md`'s own closure mechanic: when `repo-equip` step
4 is actually chartered, whoever writes that charter reads this design filing, picks one
approach (or a fourth this filing did not name), and the resulting `charter` or `ruling`'s
`requested_by:` cites this file. This filing's own `status:` then moves to `DECIDED` with
`decided_into:` naming that successor.

— Master (AGENT, RULING-206), 2026-08-17
