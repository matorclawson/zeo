**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

# Hold hook qualification for exact-input preflight

The inactive v6 wrapper and v2 instrument are committed at
`f2d256fdd8e622c354ec9432de67e94d4b9d2d88`. The original fifteen cases remain;
a sixteenth real replacement-ref case was added. The following immutable packet
was prepared, syntax inspected and command-bound checked, but not executed:

| Local artifact | SHA-256 |
| --- | --- |
| `/tmp/zeo-org-prepush-source-20260912-v2.tar.gz` | `d57962ca316307b4cb0f55b464c34c088ec4938cb41d2b84c9b991eb8f6aa5a6` |
| `/tmp/zeo-org-prepush-isolated-20260912-v2.sh` | `d6bf7fff33512546d38e1df7b7fb03b910956eefab4fe65f695019ecf3bae22c` |
| `/tmp/zeo-org-prepush-qualification-20260912-v2.json` | `9fe9ef33b9a8b16837ac1e0878eaabc257bf58324fb0bd436b00b82eb22e5791` |

The packet embeds only the exact v6/v2/REVIEW-v3 committed source files, uses
product8b9363f6 and the same approved ba9 image/controller route as REVIEW-v2.
Ten commands, maximum6063 bytes each; no workflow interpolation tokens. Its
completion marker requires sixteen complete cases. This packet is now held;
it must not be described as resolving the subsequent findings below.

Independent authoring review identified four further gaps in clean-status
admission. Assume-unchanged and skip-worktree index flags can hide changed
working bytes. Explicit selected governed symlinks are resolved by corpus CLI
and can select another canonical corpus. `corpus.Files` walks ignored regular
Markdown outside `.git`, although Git status omits it. Brief census separately
follows project/brief-directory symlinks and registry/disposition paths. Also,
effective local Git clean/process filters can run during status; disabling
global configuration, hooks and filesystem monitors does not disable filters.
These are ordinary quiescent repository states, not merely concurrent hostile
same-UID mutation. A clean status therefore cannot establish the claimed exact
committed-input boundary.

Observed org metadata contains4683 tracked Markdown paths and four tracked root
symlinks: `.cursorrules`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`. Corpus walking
skips these unconsumed symlink entries. Unconditionally rejecting all symlinks
would prevent legitimate current-org admission. No ignored Markdown paths or
local filter command keys were returned by the narrow read-only probes; these
observations do not waive the general boundary or prove absence of included
effective configuration.

Proposed shared-contract correction is a preflight in the existing Go
`orggovernance` helper, invoked by the wrapper only after its fixed artifact pin
is verified and before its first status/content-filter-capable action. It should
reject effective filter commands through safe config reads; compare original
committed tree/blob identities against raw consumed bytes; census all consumed
Markdown and brief/policy inputs; refuse symlink escape, ignored extra inputs,
hidden-index/sparse ambiguity and uncommitted policy state. Known unconsumed
root symlinks may remain. No duplicate governance algorithm, host source build,
automatic authority, private-org transfer or old-runtime fallback is proposed.

This requires a product source change, newly frozen build, extra counterexamples
and independent review before the isolated packet can be superseded and run.
Principal has been asked to assign that shared helper scope. Existing v3 remains
selected on the host; no candidate, hook, pin or service was activated. Real org
range proof remains a separately admitted wrapper-controlled host invocation
after qualified source and artifact receipt, as directed by Principal.
