# SOW field `worktrees:` (12 Nov 2026)

Operator ruling, 12 Nov 2026 about 07:43Z, recorded by the Architect in threads/DIRECTION-operator-sow-worktree-mapping-2026-11-12.md: worktrees are per active line of work, and the SOW is the single source of truth for which worktrees exist. This page defines the frontmatter field and what `sow-lint` and `zeo doctor` check. The field is additive and optional; it does not change `schema_rev`.

## Shape

```yaml
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoruntime/worktrees/zeo-ledger/zeo-ledger-SOW-209
    branch: zeo-ledger/zeo-ledger-SOW-209
    purpose: single line of work for this SOW
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoruntime/worktrees/zeo-ledger/zeo-ledger-SOW-209-optB
    branch: zeo-ledger/zeo-ledger-SOW-209-optB
    purpose: second option tried
    status: abandoned
    bundle: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/bundles/optB.bundle
worktrees_cap_approval: Architect ans_xxxxxxxx   # only when more than 3 are active
```

- `path`: absolute. Ends in `<sow-id>[-<variant>]` under `<org>/<repo>/worktrees/<seat>/`, or under `<drive>/seats/<seat>/` on a work drive.
- `branch`: `<seat>/<sow-id>[-<variant>]`, the same last element as the path.
- `sow-id`: this SOW's own `<stream>-SOW-<n>` from its filename (stream compared without regard to case, number as an integer).
- Variant: `-optA`, `-optB` (and any `-opt<Capital letter>`) for options tried, `-s1`, `-s2` (and any `-s<N>`) for parallel slices. A SOW with one line of work has no variant.
- `purpose`: one line.
- `status`: `active`, `won` (an option that was chosen), `abandoned` or `merged`.
- `commit` or `bundle`: required for `merged` and `abandoned`; names the merge commit or the verified bundle.

## Lifecycle

Options end `won` or `abandoned` (abandoned: verified bundle first, then branch and worktree deleted). A `won` or single line ends `merged` (PR merged, then branch and worktree deleted). Slices merge or go as separate PRs.

## What the lint checks

| code | severity | meaning |
|---|---|---|
| `worktrees-shape` | ERROR | not a list, an entry that is not a mapping, or a missing path, branch or purpose |
| `worktrees-status` | ERROR | status is not active, won, abandoned or merged |
| `worktrees-duplicate` | ERROR | the same path listed twice |
| `worktrees-name` | ERROR | path not absolute or not under `worktrees/<seat>/` or `seats/<seat>/`, last element not this SOW's id plus an allowed variant, or branch not `<seat>/<last element>` |
| `worktrees-missing` | ERROR at commit time, WARN otherwise | an `active` or `won` path does not exist on this machine |
| `worktrees-closeout` | ERROR | `merged` or `abandoned` without `commit` or `bundle` |
| `worktrees-not-reaped` | WARN | a `merged` or `abandoned` worktree still exists on disk |
| `worktrees-cap` | ERROR | more than 3 `active` entries without `worktrees_cap_approval` |

Missing paths are only an error at commit time because the path lives on the author's machine; a lint run on another host (CI, a gate host) only warns. The disk side of the rule, deleting unlisted, merged or abandoned worktrees, is the reaper's job, not the lint's.
