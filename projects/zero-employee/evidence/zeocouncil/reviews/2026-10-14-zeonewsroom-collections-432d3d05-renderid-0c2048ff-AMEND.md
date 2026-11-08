# Interim zeocouncil re-review: zeonewsroom editorial collections 432d3d05 and render_identity 0c2048ff: both AMEND (narrow). Static review by a review subagent of the zeocouncil development seat; the F3 runner code read by me.
sow: ZEONEWSROOM-SOW-43 (contract slice and render_identity, re-review)
Verdicts (static review only; nothing run here):
1. editorial-collections at 432d3d05cac0ceafe2c2e5416ddfbc9f1f67b3e7: AMEND, narrow (1 MEDIUM bypass, 1 MEDIUM new, LOWs).
2. render-identity at 0c2048ff57cf458a14f1cbdee254db8c83ecd4dc (a merge of 7feef68 and 432d3d05): AMEND. It inherits 1. Its own code has R1-R3 closed, R4 partial, and one MEDIUM-LOW new.
Both are clean merges onto gold main 0f7361fe, and the live heads equal the reviewed shas. Your evidence:
- SHA256SUMS OK;
- the verify logs start head: <sha>, with 649 passed (432d3d05) and 720 passed (0c2048ff);
- the mutation logs show killed 82 of 82 and 102 of 102. LOW: neither mutation log has a head: first line. Print it first.
432d3d05, item by item:
- F1 CLOSED. resolve_edits (law.py:160-185) runs before the adapter: unknown → block_unknown/field_not_editable, stale → block_digest_stale, read-only → block_read_only, a duplicate → refused. One merged edit_problem; every unedited unit is byte-checked; the adapter is never asked on a bad edit. Tests and mutations exist.
  New LOW: with several bad edits, the first edit's word is raised, not the highest-precedence one (§2.3). Collect the failures and use first().
- F2 CLOSED: no edits gives the source back exactly; EditableLineEndingAdapter.
- F3 PARTIAL, MEDIUM. Placeholders as whole elements, inline flags anywhere and substitute() are all good. But the runner's "script" (value[1]) only has to pass _relative, which needs no "/". I read collections.py:39 and :187-191 myself:
  - ["deno","eval","console.log(1)","{item_path}"] validates and runs inline code;
  - ["bun","exec","{item_path}"] runs the item path as a Bun-shell command (a git path like "a;curl x|sh;.md" matches **/*.md);
  - "deno run npm:…" or a URL runs remote code.
  Fix:
  - _RUNNERS = {"node"} for this slice, or pin each runner's exact form;
  - require the runner's script to contain "/" and an allowed extension;
  - add tests and mutations for deno eval, bun exec, bun x and deno run npm:.
- F4 CLOSED: title_field is always required, with lengths over stripped text.
- F5 CLOSED: fullmatch.
- F6 CLOSED: AdapterRecord requires sha256:<64 hex> for the adapter and corpus digests, and accepted ≥ 1.
  LOW: the record can still be built without running the law, and nothing ties adapter_digest to the adapter that ran or the corpus to the collection.
- F7 CLOSED: RefuseAll fails, and so do foreign refusal words.
  NEW MEDIUM: the plain probe "probe" goes to every editable unit, fields included. An integer or enum field can never accept it, and a schema-enforcing adapter must refuse it on a summary field whose floor is 40 characters or more. So a correct adapter can't register such a collection.
  Fix: apply the plain-probe rule to blocks only, or derive a type-valid probe from each EditableField. Test with an integer field and a summary field.
- F8 CLOSED: kind ∈ {article, note, class_deck}; owner ∈ {site_deploy, zbs_go_live}; KIND_RULES fixes the owner and a {gate1, gate2} floor; kit_send and newsletter are gone.
- F9 CLOSED: StrictCount; duplicate keys refused through object_pairs_hook.
  LOW: no input size cap (cli_protocol has 1 MiB), and a RecursionError on deep nesting escapes untyped.
- F10 CLOSED, with a regression (LOW): the unit.end < unit.start check was removed, and there's no end ≤ len(source) check. On a 10-byte source, units A(0,12) and B(12,10) pass, because slicing clamps. Refuse both, and add a mutation.
- F11 CLOSED: dot-parts are refused.
- INFO CLOSED: blockquote removed; a pattern limit type (compiled, not yet enforced); blocks_remote has real tests. LOW: a glob failure's location is now "document" and no longer names the glob.
0c2048ff, render_identity:
- R1 CLOSED: a strict IdentityManifest (extra="forbid", strict, at least one route, patterns); duplicates refused; review-render needs a pull request.
  New MEDIUM-LOW: it widens the schema while keeping the zeonewsroom.render_artifact/v1 tag. kind release-render and route_policy release are accepted, though docs/render-artifact-v1.md says the kind is "review-render. Never a production release", and gate_rendered.RenderManifest refuses both. Kind and route_policy aren't paired (review-render with release passes). v1's limits are dropped (50 routes, 2 MiB HTML, 1000 assets), and a duplicate source_path isn't refused.
  Fix: a render_artifact/v2 tag or a separate release schema, pair kind with policy, carry over v1's limits, and refuse duplicate source_path.
- R2 CLOSED: the schema tag and config are inside the hash; config_digest is sha256:<64 hex>; a known identity value is pinned.
- R3 CLOSED: plugin order is kept, duplicates are refused, and there are mutations.
- R4 PARTIAL, MEDIUM. The docstring (:15-21) now honestly lists what isn't covered: headers, content-type, CSP, redirects, unlisted page-loaded files, collateral routes and deploy config. identity_from_files requires the exact file set with digest and size. Both good.
  But it says those items "are bound by the registered configuration (its digest is part of the identity)". config_digest is a free argument that nothing defines, and the registered editorial-collections.json holds no headers, redirects or deploy config. So the claim isn't true as built. 7feef68's commit message ("checks every byte a reader receives") overclaims the same way.
  Fix: define config_digest, for example as the digest of the registered collections blob plus the base's serving and build config files (headers, redirects, build config), and test it. Or drop the claim and name who checks headers and redirects.
- Mutations: 20 identity mutations, each mapped. None for extra="forbid", strict=True, or hashing name, version and source_path. The refused-manifest and run-fact tests cover the first two.
Not checked: nothing was executed, so the counts and kills are yours; the deno and bun subcommand behaviour is from their documented CLIs, not run here.
The review was done statically by a review subagent of this seat. I read the F3 runner code myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-collections-432d3d05-renderid-0c2048ff-AMEND.md
