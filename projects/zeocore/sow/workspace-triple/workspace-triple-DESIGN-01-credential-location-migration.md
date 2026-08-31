---
design: workspace-triple
project: zeocore
genre: design
created: 2026-08-31
status: DECIDED
decided_into: projects/zeocore/ruling/RULING-408-workspace-designs-decided.md
---

QUESTION: when the credential default moves out of cwd, what happens to a user who already has a live token at `config/google_credentials.json` — and who computes the new path?

APPROACHES:
- name: A — platformdirs, silent adopt-in-place on first read
  evidence: "`platformdirs` is NOT currently a zeocore dependency (`grep platformdirs pyproject.toml` -> nothing). It would give `~/Library/Application Support/zeocore/` on macOS, `~/.config/zeocore/` on Linux, `%LOCALAPPDATA%` on Windows. RULING-407 reproduced the defect: from a fresh dir `GoogleConfigProvider('drive').get_default_config()` resolves `config/google_credentials.json` -> `<cwd>/config/google_credentials.json`, created silently by `makedirs(exist_ok=True)`."
  tradeoff: "Adds a dependency to a library whose own recon flagged dependency weight. 'Silent' is the same property that caused the defect — a user who backed up their repo folder loses the token with no message. Correct destination, but it repeats the silence."
- name: B — hand-rolled `~/.zeo/`, explicit one-time migration with a printed notice
  evidence: "`~/.zeo/config.yaml` is ALREADY a documented config location (RULING-357 s5 item 4 names `~/.zeo/config.yaml` and `/etc/zeo/config.yaml` as sitting outside any git tree). `.zeo/` is already gitignored (`git check-ignore .zeo` -> IGNORED). So the directory convention exists in this corpus already and costs no new dependency."
  tradeoff: "Hand-rolled paths are wrong on Windows, which `platformdirs` gets right for free. `~/.zeo/` is a dotfile-in-home convention that some platforms discourage."
- name: C — platformdirs destination, explicit migration, refuse-and-instruct on ambiguity
  evidence: "Combines A's correct destination with B's explicit notice. RULING-407 ruled the root defect is LOCATION and that the failure mode is SILENCE — 'a 403 announces itself; a credential written to the wrong directory does not.' Any approach that migrates silently reproduces the ruled defect in the fix."
  tradeoff: "Most work of the three. Requires deciding what 'ambiguity' means — e.g. a token in BOTH old and new locations with different contents — and that case must be specified, not left to an implementer."

NOT DECIDING HERE: whether the existing full `/auth/drive` grant is narrowed (open since RULING-405); the `.env` loader's own file-location question, which RULING-407 item 4 ruled must load but did not place; and whether migration is one-shot or a permanent read-both-locations fallback.
