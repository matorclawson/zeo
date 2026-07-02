# findings-lane-3-pandoc.md

**Lane:** 3 — Pandoc integration (the "reduce" step: newsletter HTML → markdown).
**Worktree:** `.../quackverse/quackverse-lane3`, detached at `c445ee0f` (the `feat/9-make-setup-work` fork point; branch was busy in lane5's worktree, so detached-HEAD was used).
**Method:** grep-first recon + one run-to-observe, per SOW PART 0. Read-only except the single conversion attempt. No repo code edited.

---

## Environment (setup, verified)

- Base install GREEN: `quack_core` imports clean from the worktree venv.
- `.[pandoc]` extra **resolves as declared** — pulled `pypandoc==1.17` and `beautifulsoup4==4.15.0` (the latter is required by `validate_html_structure`).
- **The `pandoc` binary is NOT pulled by the extra.** It had to be installed separately (`brew install pandoc` → `pandoc 3.10`). `pypandoc` is only a wrapper; without the binary, `verify_pandoc()` raises `QuackIntegrationError` and the reduce step cannot run. **Finding (packaging):** the `pandoc` extra installs the Python wrapper but not the underlying binary, and nothing in the install chain surfaces that gap — it only bites at conversion time. Act 2 must ensure the binary is present on any machine that runs QuackResearch.

---

## Lane questions, answered

### Q1 — Does `html_to_md` produce correct markdown when called from NON-test code, and is the output real (not canned)?

**Static:** The conversion path is clean. `_attempt_conversion` (`operations/html_to_md.py:134`) imports pypandoc and calls `pypandoc.convert_file(html_path, "markdown", format="html", extra_args=...)` — a real shell-out to the pandoc binary — then runs the output through `post_process_markdown()` (real regex cleanup). **There is no `inspect.stack()` and no test-branch anywhere in `_attempt_conversion` or on the HTML→MD path.**

**Behavioral (run-to-observe):** Attempted a real conversion from a plain script (no pytest, no test frame) on newsletter-shaped HTML. The conversion **could not be completed** — but for an environmental reason unrelated to canned output (see the sandbox finding below), NOT because the code fakes results. The blocker is a filesystem-sandbox policy, not conversion instrumentation. Status of "produces correct markdown end-to-end": **UNKNOWN pending re-run once the artifact-path question is resolved** — but the static path is genuine and there is no mechanism by which it could return canned markdown.

### Q2 — Exact call signature for HTML→markdown.

`operations/html_to_md.py:237`:
```python
convert_html_to_markdown(
    html_path: str,
    output_path: str,
    config: PandocConfig,
    metrics: ConversionMetrics | None = None,
) -> IntegrationResult[tuple[str, ConversionDetails]]
```
Takes **file paths** (not an HTML string), writes markdown to `output_path` on disk, and returns `(output_path, ConversionDetails)` inside a successful `IntegrationResult`. (Note: the SOW's proposed starter `from ...html_to_md import html_to_md` was wrong — there is no `html_to_md` symbol; the real entry point is the above.)

The service-level wrapper is `PandocIntegration.html_to_markdown(input_path, output_path=None)` in `service.py`, which resolves paths via `PathService` then delegates to `converter.convert_file(...)`.

### Q3 — Is the `inspect.stack()` coupling a blocker or a smell? Where does it actually live?

**The SOW misattributed it.** The `inspect.stack()` test-detection is entirely in `operations/md_to_docx.py` (five sites: lines 87, 163, 273, 440, 528) — the **markdown→docx** path, which QuackResearch's reduce step never calls. `operations/html_to_md.py` has **zero** `inspect.stack()` calls. Its only test-awareness is an `is_test_environment` heuristic (lines 384/396/430) inside `validate_conversion`, which merely relaxes validation strictness under test — it cannot manufacture conversion output. **Verdict on this item: a smell on a sibling path, not a blocker for Lane 3.** Recorded, not repaired (out of scope; also would need Lane owner's deliberate cleanup).

---

## The blocking finding: fs sandbox vs. "no artifacts in the repo" policy

**What happened:** the run-to-observe failed with `Input file not found` for a file that demonstrably existed (`ls` confirmed 200 bytes). Isolating `fs.get_file_info` directly showed the real cause:

- Absolute path `/tmp/nl.html` → rejected: *"Path '/tmp/nl.html' is outside base directory '.../quackverse-lane3' (allow_absolute=False)."*
- Repo-internal symlink `_artifacts -> $HOME/quackverse-artifacts-lane3`, then `fs.get_file_info("_artifacts/probe.html")` → rejected: *"Path '_artifacts/probe.html' attempts to escape base directory '.../quackverse-lane3'."*

**Root cause (byte evidence — `core/fs/normalize.py:66-112`):** `coerce_path(obj, base_dir, allow_absolute=False)` enforces a sandbox. It calls `path.resolve()` (which follows symlinks to the real target) **before** the `resolved.relative_to(base_dir)` check. So:
- absolute paths outside base_dir raise `QuackPathOutsideBaseDirError` (line 103), and
- symlinks are resolved to their real target and then rejected via `QuackPathEscapeError` (line 112).

**The collision:** the project policy is "no generated artifacts in the monorepo — write to external storage, e.g. via a symlink to a NAS." But the fs sandbox resolves symlinks and denies anything whose *real* path is outside the single base_dir. **These are structurally incompatible as the code stands.** A repo-side symlink to external storage does not thread the needle — the sandbox sees through it.

**An escape hatch already exists but is too broad:** `normalize.py:74` documents `allow_absolute=True` (permits absolute paths outside base_dir), but that disables sandboxing entirely — it does not give "one designated external tree and nothing else."

**UNKNOWN (flag for Lane 5):** whether the fs *service* exposes a way to set `base_dir` (or pass `allow_absolute`) at construction. The expected `core/fs/service.py` was not a flat file at that path (likely a `service/` package); I did not chase it into a sibling's submodule during read-only recon. If the service already accepts a constructor `base_dir`, the cleanest fix needs no core change — QuackResearch simply anchors its fs base_dir at the external artifact root, and the sandbox relocates there intact. If base_dir is hard-wired to cwd/repo root, a core change is required.

---

## Escalation to Sparring Claude / Lane 5 (deliberate change — NOT done here)

**Requirement (captured verbatim from the operator):** keep the sandbox's safety, but allow saving/storing under one *designated external directory and its subdirectories, and nowhere else*.

**Proposed shape (spec, not a patch):** replace the single-`base_dir` check in `core/fs/normalize.py` with an **allowed-roots** model — a list of permitted roots (repo base_dir *plus* the designated external artifact root). After `.resolve()`, accept the path if it is `relative_to` **any** allowed root; otherwise deny. This preserves "deny everything else" while permitting exactly the one external subtree. Thread the allowed-external-root through the fs service constructor / config so it is set once (per the config precedence Lane 5 proved: defaults → YAML → `QUACK_` env).

**Why not fix it in Lane 3:** (a) Act 1 is read-only reconnaissance — record, don't repair; (b) `core/fs/` is Lane 5's submodule, not Pandoc's; (c) editing shared `normalize.py` mid-Act-1 would change behavior under Lanes 1/2/4 running the same branch, defeating worktree isolation. This is a deliberate, cross-cutting change and belongs to a later, owned task.

---

## Verdict

The pandoc reduce step's **logic is sound and its conversion is genuine** — real pypandoc/pandoc shell-out, correct signature (`convert_html_to_markdown`, paths-in/paths-out), and the SOW's feared `inspect.stack()` canned-output risk is **misattributed** (it's on the docx path, not HTML→MD). The extra installs cleanly. **Two things stand between "sound" and "ready for QuackResearch to lean on":** (1) the `pandoc` binary must be provisioned separately from the extra; and (2) the fs sandbox currently cannot read inputs or write outputs outside the repo base_dir — which directly conflicts with the "no artifacts in the monorepo" policy — so a designated-external-root sandbox change (spec above, owned by Lane 5) is the **minimal thing needed** before the reduce step can operate under the project's storage policy. Until (2) lands, the run-to-observe cannot be completed with artifacts kept out of the repo, so end-to-end correctness of the markdown output remains **UNKNOWN** (blocked on the sandbox, not on any defect in the conversion code).
