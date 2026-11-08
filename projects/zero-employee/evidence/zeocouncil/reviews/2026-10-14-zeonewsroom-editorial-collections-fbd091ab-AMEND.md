# Interim zeocouncil review: zeonewsroom editorial collections contract slice (fbd091ab): AMEND (1 HIGH, 7 MED). Static review by a review subagent of the zeocouncil development seat; F1 and F3 read by me.
sow: ZEONEWSROOM-SOW-43 (editorial CMS contract slice)
Verdict (static review only; nothing run on matormini): matorclawson/zeonewsroom@fbd091abffbdae62d5c4b8a729a9864cc2d51800 is AMEND. There is 1 HIGH, 7 MEDIUM and 2 LOW, plus INFO.
- The commit is one on gold main 0f7361fe, the merge is clean, and v9 is pinned at 34ed1212.
- The 20 closed words and their precedence, the inert block set, the adversarial corpus for (d), and the typed runtime refusal with no fallback all conform to v9.
HIGH
F1. editorial_law.py:146-153 and :157-170. The runtime guard does not check the edit targets (I read this myself).
- In the one-edit path, the edited unit is checked only for read-back. Nothing checks that edit.id exists in `before`, that the target is editable, or that expected_digest matches.
- So an adapter that writes Edit(<read-only raw-HTML/import block>, …, "<script>…") passes as a lawful save, because the read-only byte check runs only in the else branch.
- An unknown id is silently dropped in both paths, and the caller gets success.
- v9 §2.1/§2.2 make the guard the backstop for block_read_only, block_unknown and block_digest_stale, and say an edit is "never silently remapped".
Fix:
- resolve every edit against `before` first:
  - unknown id → block_unknown (field_not_editable for fm: ids);
  - not editable → block_read_only;
  - digest mismatch → block_digest_stale;
  - the same id twice → refuse;
- merge the one-edit and several-edit paths, so every check runs on every unit;
- add broken adapters, with mutations, for "writes a read-only target" and "drops an edit".
MEDIUM
F2. editorial_law.py:150-152, :176-181; corpus :221. Byte preservation is checked only for read-only units. An adapter that re-quotes an untouched field (title: "Hello" → title: Hello) passes the runtime check and the corpus, though v9 §2.2 requires byte-identity outside edited ranges, "including frontmatter ordering, quoting". Also, (a) isn't enforced at runtime: guarded_serialize(s, []) compares values, not result == s.
- Fix: compare bytes for every unit that wasn't edited, and require result == source when there are no edits. Add a re-quoting broken adapter.
F3. editorial_collections.py:117-130. "Never a shell" is a denylist on argv[0] plus "-c" at argv[1] (I read this myself).
- ["env","sh","-c","r {item_path}"], ["/usr/bin/env","bash","-c",…], ["nice","sh","-c",…], ["busybox","sh","-c",…], ["node","-e","…{item_path}…"] and ["perl","-e",…] all validate.
- Placeholders may sit inside larger strings, and git paths matching **/*.md can carry ; $( ) ` and quotes. That's injection once substitution exists.
- Fix:
  - placeholders are whole argv elements (or a strict --name={…});
  - argv[0] is a reviewed repo-relative script or one of a closed set of runners;
  - refuse inline-code flags (-c, -e, --eval, -S, …) anywhere;
  - at substitution, refuse item paths that start with "-" or contain control characters.
F4. editorial_collections.py:249-273. The title can be emptied.
- required_may_be_empty covers only profile.required_fields. The gate always requires the title (gate.py:384-386, P0 house.title), yet fm:title with min_chars 0 registers.
- The gate measures len(title.strip()), so min_chars 1 still admits " ". The editor would accept what the gate blocks, which v9 §2.1 forbids.
- Fix: treat title_field as required, count over stripped text, and add a test and a mutation.
F5. editorial_collections.py:27-28, 75, 176. The id regexes use re.match with $, which accepts a trailing "\n". "fm:title\n" validates, and its key "title\n" escapes the title-floor and required-field checks. Use re.fullmatch or \Z.
F6. editorial_collections.py:209-240. The adapter "digest" is a presence check only ("" passes), and isn't tied to a corpus pass. v9 q77/§2.2: an adapter failing the law is not registrable, and a new digest re-passes the corpus. Require sha256:<64 hex> and a passing law-check record bound to that digest.
F7. editorial_law.py:216-219. Refusing everything passes the corpus: any AdapterRefusal counts as lawful, and refused probes count in `checked`.
- Fix: every editable unit must accept the plain probe; report accepted probes; limit adapter refusals to the adapter's own words (block_*, structure/executable/link/encoding/schema). source_head_stale from an adapter is not lawful.
F8. editorial_collections.py:146-170. There is no per-kind floor on ready_policy: an article registers with passes ["avoid_ai_writing"] only, without gate1 or gate2 (v9 §3.1). effect_owner admits kit_send, and the newsletter kind registers, despite v9 §6 ("a CMS mark is never an input to a Kit send"; effect_race_unresolved; newsletter is not in the first slice).
- Fix:
  - article, note and class_deck ⊇ {gate1, gate2}; newsletter ⊇ {gate_email};
  - refuse kit_send in v1 with config_widening_refused;
  - add a kind→owner table.
LOW
F9. The pydantic models are lax (no strict=True): min_chars true → 1, "60" → 60, 90.0 → 90. Set strict=True. When a JSON loader arrives, use cli_protocol's duplicate-key-refusing loader.
F10. editorial_law.py:
- the source partition is never checked (test_editorial_law.py:211 claims it is, but bad_call=1 is caught by the unit-count mismatch);
- duplicate unit ids aren't refused in (b);
- an untyped adapter exception propagates. That fails closed, but not with a closed word.
F11. _relative (:52-60) lets render.reads and globs name .git/…, .env and .gitattributes (v9 §2.1: no .gitattributes; the renderer holds no secret). Refuse leading-dot parts, or at least .git* and .env*.
INFO:
- a glob failure's location is the glob string, not one of v9's three location forms;
- blockquote is editable, where v9 says the unit is the list item or leaf block;
- there is no pattern limit type (v9 lists length, enum, pattern);
- refuses_remote is a constant True, so its test can't fail;
- determinism_fixture is only required as a path; nothing checks it shows both equality and the mismatch refusal.
Tests and mutations:
- 76 tests, by static count.
- The broken adapters fail the clause they break, but no adapter covers: a write to a read-only target, a dropped edit, a byte-only change to an untouched editable unit, refuse-all, or a refusal with the wrong code.
- 49 mutations: each targets a real guard and maps to a killing test.
- Guards with no mutation: the several-edit unit-count check (:174), unit.end < unit.start (:127), the refusal of an empty edit list (:202), .lower() on the shell name, the summary max_chars None arm, the message_key pattern, and each _relative call site.
Your gate, read from your log (yours, not ours): the first line is head: fbd091ab…, SHA256SUMS is OK, ruff, mypy, alembic, dist-check and doctor are green, and pytest has 550 passed, 8 skipped. make verify does not run editorial_mutations.py, so the 49/49 has no evidence in the log. Please add the mutation run to the evidence, or to make verify.
The review was done statically by a review subagent of this seat. I read F1 and F3 in the code myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-editorial-collections-fbd091ab-AMEND.md
