---
sow: runtime-principal-definition
n: 2
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 0
binds: [operator-runtime-restoration]
supersedes: runtime-principal-definition-SOW-1-principal-agent-definition-authored.md
requested_by: "Master zeoruntime-master-g5, self-correction directive: .claude/agents/zeo-principal.md does not parse as YAML, prepared-package acceptance held on a one-field repair"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: b17349f79e01854eed2a2f34590ef84f4fcb26fe
last_head_work_repo: b17349f79e01854eed2a2f34590ef84f4fcb26fe
issue_first: true
ledger:
  - claim: sow-1-structural-validity-claim-was-false-and-is-corrected-here-not-there
    state: FINDING
    commit: self
    check: "grep -n 'grep -c ..---..$' projects/zero-employee/sow/runtime-principal-definition/runtime-principal-definition-SOW-1-principal-agent-definition-authored.md → hit, unedited (append-don't-revert: SOW-1's false claim is left exactly as filed, not rewritten); this file's own §1 states the correction instead"
    gate: "none — recon finding about this stream's own prior claim; SOW-1 is a landed SOW and is never edited after the fact"
  - claim: zeo-principal-description-field-yaml-quoted-and-verified-by-real-parse
    state: SHIPPED
    commit: b17349f79e01854eed2a2f34590ef84f4fcb26fe
    check: "/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -c \"import yaml; c=open('.claude/agents/zeo-principal.md').read(); e=c.index(chr(10)+'---'+chr(10),4); d=yaml.safe_load(c[4:e]); print(sorted(d.keys()))\" → PARSED OK, ['description', 'disallowedTools', 'model', 'name', 'tools'] (previously: ScannerError: mapping values are not allowed here, line 3 column 253, on the unquoted description's embedded colon)"
    gate: "none — this IS the gate; a real parser run replaces the fence-count proxy SOW-1 wrongly treated as sufficient"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-2 — fence counting was not parsing; one-field YAML fix, claim corrected

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 2`,
`supersedes: runtime-principal-definition-SOW-1-...md` · **DoD:**
`.claude/agents/zeo-principal.md`'s frontmatter actually parses under a real
YAML parser (not merely "has two `---` lines"), and SOW-1's false structural
claim is corrected in a new revision rather than silently rewritten in place.

## 1 — The failure, named plainly: SOW-1 counted fences and called that parsing

SOW-1's ledger claimed `zeo-principal-house-form-definition-authored` as
`SHIPPED` with a check that ran `grep -c '^---$' .claude/agents/zeo-principal.md
→ 2` and read that count as **"valid frontmatter fence."** It is not. A
fence-count of 2 proves two delimiter lines exist; it says nothing about
whether the bytes between them parse as YAML. They did not:

```
ScannerError: mapping values are not allowed here, line 3 column 253
```

at the unquoted `description:` scalar's own embedded colon — *"Inert until
seated: **authority** comes only from..."* — which a YAML scanner reads as a
second mapping key starting mid-line, because a bare (unquoted, unfolded)
plain scalar cannot contain a colon-space sequence without YAML treating it
as `key: value` again. The file was unparseable **from the moment it was
first written**, through both correction rounds recorded in SOW-1, through
the commit at `org@d3ba9010`, and through the push confirmed durable at
`org@1f3ae35f` — none of which exercised a real parser, because none of the
three sessions (mine, twice) that touched the file ever ran one. Master's own
first environment attempt hit a missing `yaml` module on bare `python3` and
that absence was, correctly, treated as an environment gap to route around —
but the underlying requirement ("parse the frontmatter for real") was never
substituted back in once a working interpreter existed.

**This is the exact shape CLAUDE.md §6 names**: presence-versus-behavior, at
the syntax layer instead of the usual test-suite layer. "Two fences exist" is
presence. "The bytes between them are valid YAML" is behavior. The ledger's
own hard rule — *a `check:` that runs `import x` / `ls` / `test -f` and calls
it proof of behavior is BANNED* — applies here precisely: `grep -c` counting
delimiters is the same class of proxy as `python -c 'import quack_core.fs'`
proving a module imports while asserting the service never raises. I wrote
the check, and it passed the letter of "SHIPPED needs a check" while proving
nothing about parseability. **Not fixed quietly**: SOW-1 is left exactly as
filed (append-don't-revert, CLAUDE.md §5) — the false claim stays visible in
the record as filed, and this correction lives here, in a new revision, as
its own `lifecycle: SELF-CORRECTION` entry.

## 2 — The fix (one field, no redesign, per Master's explicit instruction)

`.claude/agents/zeo-principal.md` line 3's `description:` value was an
unquoted plain YAML scalar containing `Inert until seated: authority comes
only from...` — the colon after "seated" is the defect. Quoted the entire
value as a YAML double-quoted scalar (`description: "..."`); the value
contains no embedded double quotes or backslashes, so plain wrapping is
sufficient and no character-level escaping was needed. No other field, no
other line of the frontmatter, and no line of the body changed by this fix.
The file's dated revision-header comment (§5's fixed-name-index exception —
this file is revised in place, not renamed) gained a `rev 3` entry recording
exactly this, including that `rev 2` (the prior correction round) DOES have
real git history now (`org@d3ba9010`, `org@1f3ae35f`, both confirmed on
`origin/master/zeoruntime-repo1`) — only `rev 1` was ever unparseable-and-
uncommitted at once.

**Verified by an actual parse, not a fence count**, using the environment
Master named (`/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3`,
which carries `yaml`; this is not a new dependency, the file already existed
in that environment — the earlier missing-module error was bare-system
`python3`, an environment gap already distinguished from a real parser
failure per Master's own note):

```
$ /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -c "
import yaml
with open('.claude/agents/zeo-principal.md') as f:
    content = f.read()
end = content.index('\n---\n', 4)
fm = yaml.safe_load(content[4:end])
print('PARSED OK:', sorted(fm.keys()))
"
PARSED OK: ['description', 'disallowedTools', 'model', 'name', 'tools']
```

**Required fields and import targets checked once it parsed, per Master's
step 3** (parsing clean is necessary, not sufficient): the five frontmatter
keys match `zeo-sparring.md`'s field set exactly (`name`, `description`,
`model`, `tools`, `disallowedTools`, all strings — confirmed by parsing all
three of `zeo-principal.md`, `zeo-sparring.md`, `zeo-master.md` with the same
interpreter and comparing key/type sets); and all three `@`-import targets
named in the body (`claude-md/CLAUDE.md`, `roles/BOOT-PRINCIPAL.md`,
`roles/PRINCIPAL-SEATING-KIT.md`) resolve to real, non-empty files at their
stated paths (53,948 / 6,329 / 4,273 bytes respectively). The SOW's own
frontmatter and the two `roles/` seating-note files were spot-checked with
the same real parser as a hygiene pass, not because Master's finding named
them: the SOW parses (22 fields); the two `roles/` notes correctly carry no
YAML frontmatter at all (plain markdown, as designed) and so are not subject
to this class of defect.

## 3 — The standing lesson, stated for the next stream that writes a `check:`

**A fence count is not a parse.** Any `check:` whose command counts, greps
for, or otherwise infers the presence of a structural marker (a delimiter, an
opening brace, a shebang) and reports that as proof the enclosed content is
well-formed is the same defect this ledger's own hard rule already bans for
*behavior* claims — it just hadn't been named yet at the *syntax* layer for
this stream. **The gate for "is this YAML" is a YAML parser, run, on the
actual bytes, with the actual keys inspected** — never a delimiter count.
This stream will not use `grep -c '^---$'` as a parsing check again, in this
chain or any other it touches.

## 4 — What was not touched, per standing orders

No launch, no seating, no authority transfer attempted — the artifact stays
inert until an Operator seats it. `roles/BOOT-PRINCIPAL.md` and
`roles/PRINCIPAL-SEATING-KIT.md` were read again to re-confirm their byte
sizes (unchanged, still read-only) and not edited. The four runtime gaps
named in SOW-1 / the definition file were not touched, closed, or worked on —
naming them was the deliverable, per standing orders repeated in this
correction round. `git diff --cached --name-only` was read before every
commit in this revision; only this stream's own paths were staged.

## 5 — Done_when

`.claude/agents/zeo-principal.md` parses under a real YAML parser with the
five expected keys, all three `@`-import targets resolve, this SOW passes
`sow-lint`, and both are committed by explicit pathspec with
`git diff --cached --name-only` showing only this stream's own files — all
true as of the commit this SOW's ledger cites.
