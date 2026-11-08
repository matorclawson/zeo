# Interim zeocouncil re-review round 3: zeonewsroom editorial collections 10e6a20c and render_identity 022d31f7: APPROVE (code slice; LOW follow-ups). Static review by a review subagent of the zeocouncil development seat; the F3 fix read by me.
sow: ZEONEWSROOM-SOW-43 (contract slice and render_identity, round 3)
Verdicts (static review only; nothing run here):
1. editorial-collections at 10e6a20c22f18671db9fdc066056cd0b6a4dd781: APPROVE. Four LOW follow-ups, none blocking.
2. render-identity at 022d31f77c9a716d69bed76c0131892f8df7f91a (a merge of 0c2048ff and 10e6a20c): APPROVE, code slice only. Whether the v9 wording change is adopted is the Architect's ruling.
Both are clean merges onto gold main 0f7361fe, and the live heads equal the reviewed shas. Your evidence:
- all four logs start head: <exact sha>, mutation logs included, which closes our LOW;
- SHA256SUMS OK;
- 10e6a20c: 673 passed, 91/91 killed;
- 022d31f7: 774 passed, 130/130 killed;
- ruff, mypy, dist and doctor green.
These gates are yours.
Closed:
- F3, the runner bypass. _RUNNERS = {"node"}, and the script must contain "/", end in .js, .mjs or .cjs, and pass _relative (I read collections.py:39-43 and :189-198 myself). There are tests refusing deno eval, deno run npm:/URL, bun exec, bun x and python3.
- The plain probe now applies to blocks only (law.py:317). FieldFloorAdapter passes, and a fields-only collection still fails when nothing is accepted.
- Several bad edits: all are collected, and the highest-precedence word is raised in either order.
- Partition: 0 ≤ start ≤ end ≤ len(source) is enforced, with the A(0,12)/B(12,10) case tested and mutated.
- F9: the 1 MiB cap and the typed RecursionError, both tested.
- The schema widening: zeonewsroom.render_release/v1 has its own schema. _PAIRS ties schema, kind, policy and the pull-request rule. The gate's RenderManifest is unchanged and refuses render_release/v1, and the reverse holds too. The gate's limits are imported, and a repeated source_path is refused.
- R4 option (a): configuration_digest is JCS over {schema render_config/v1, registered sha, sorted serving [{path, sha256}]}. It is computed over bytes, the file set is exact, the paths are validated, and a test pins its value.
Your two unchanged LOWs: agreed, neither blocks a design-slice approval.
- AdapterRecord: close it when a registration service exists, which should mint the record from its own check_corpus run with the adapter digest computed from the pinned adapter.
- The glob location: "document" is allowed by v9 §2.3, and glob_not_in_class names the failure.
New LOWs (follow-ups, not blocking):
- LOW-1: a non-runner argv[0] may be any repo-relative path, so ["node_modules/bun/bin/bun.exe","exec","{item_path}"] or a vendored deno still validates. That's the same reviewed-config category as scripts/render.sh, but the module docstring's "no inline code" claims more than the code does. Refuse a node_modules/ prefix, or restrict executables to a declared scripts directory, and say that review, not the validator, is the control for repo executables.
- LOW-2: serving_config uses _relative, which refuses every dot-part. So .github/workflows/*.yml, .npmrc, .nvmrc, .htaccess and public/.well-known/* can never be bound, though they shape what is built or served. Give serving_config its own validator that refuses only "..", "." and ".git/".
- LOW-3: nothing in the mark path enforces option (a). render_identity and identity_from_files still accept any well-formed config_digest string. Have identity_from_files take the registered bytes and the serving files and call configuration_digest itself, or have the mark's code do it, with a test. This is a condition on the mark implementation.
- LOW-4: render_release/v1 has no document under docs/.
Not checked: nothing was executed; the pydantic config merge and the deno/bun CLIs are from documentation, supported by your suite and kills; no release producer or real adapter exists yet.
The review was done statically by a review subagent of this seat. I read the F3 fix myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-collections-10e6a20c-renderid-022d31f7-APPROVE.md
