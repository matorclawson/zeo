# Writing mapping entries into a SOW (`zeo sow add|remove --entry`)

**Created:** 2026-11-12 · **Status:** ACTIVE

Some SOW frontmatter fields are lists of mappings: `ledger` (claim, state, commit, check), `worktrees` (path, branch, purpose, status) and `open_questions` (id, status). `zeo sow add FILE KEY VALUE` appends plain text, which these lists do not accept, and the charter forbids hand-editing the YAML. `--entry` writes one mapping safely.

```
zeo sow add FILE ledger --entry '{"claim":"bundle custody","state":"SHIPPED","commit":"<sha>","check":"gh api compare returned behind"}'
zeo sow add FILE worktrees --entry '{"path":"/abs/.../worktrees/<seat>/<sow-id>","branch":"<seat>/<sow-id>","purpose":"...","status":"active"}'
zeo sow remove FILE ledger --entry '<the same object>'
```

Rules:
- KEY must be `ledger`, `worktrees` or `open_questions`; every other key keeps the scalar `add`.
- The entry is one flat JSON object: string, number and boolean values only. Nested values, null, a repeated key, an empty object, an empty key or text after the object are refused.
- `add` appends the entry once; adding the same entry again changes nothing. New entries go at the end of the list, existing entries keep their order.
- `remove` deletes the entry that equals the object exactly and fails when there is none.
- Field requirements are not repeated in the writer. The whole file is validated before it is replaced (schema, lint, and the `worktrees:` rules), so a SHIPPED claim with an empty check or a worktree named for another SOW is refused, with the lint message, and the file stays as it was.
- `--json` selects the output format, so the object has its own flag.
- The write takes the same lock and atomic replace as `zeo sow set`; `updated:` is set to today.
- Numbers are compared as the file stores them. `1`, `1.0`, `1e0` and `100.0` / `1e2` are the same number and the same entry: the entry is rendered and re-read through the frontmatter code before it is compared or written, so a repeated `add` is a no-op and `remove` finds the entry however the number was spelled. A string that looks like a number, a date or a boolean (`"1.0"`, `"2026-11-12"`, `"true"`) stays a string.
- Removing the last entry of a list leaves the field empty (`null`), as removing the last scalar item does.
