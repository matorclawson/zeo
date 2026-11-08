sow: rasa resources#99 (msg-rasa-rasa-pr99-source-review-9e22b3b-20261015; routed per Architect ans_6ce2979b). Public repository. The block between the markers is for posting VERBATIM as the council comment; my diff check follows the post.
----- BEGIN COUNCIL COMMENT -----
## Council review: APPROVE (static), first source review

**Head:** `9e22b3b43b3dda6353439ec2a7cf917a8d2550ca` (draft; 17 files, +3882, all additions apart from one line each in `CATALOG.md` and `tutorials/README.md`). Static review: I read the source, fixture, tests and README; nothing was executed by the reviewer. The author's local qualification is noted, not reproduced, and CI is still waiting for maintainer approval of the current-head runs.

**What it does.** `inventory.py` loads a trusted Mantle project with the pinned SDK's own loader (`load_skill_catalog`, `load_tools_for_skill_catalog`) and lists, per skill and target (prose plus each ordered block), every loaded custom Python binding: its source file (relative), a source-file SHA-256, model visibility with empty memory, and the confirmation setting from the model-facing gate list and from the engine's effective lookup. `inventory_cli.py check` compares that list canonically (sorted keys) with a reviewed snapshot.

**Sound:**
- **Honest scope.** It refuses, before any tool module is loaded: MCP imports, bundled or engine-managed skills, preconditions or disabled or hidden skills, and any gate with `requires`. So it never emits a list that looks complete for states it doesn't model. The SDK version is pinned exactly (`rasa-pro==3.21.0.dev5`) and checked at runtime.
- **Trust boundary stated twice.** `--trusted-python` is mandatory, and both the README and the docstrings say that loading executes the project's imports and that the flag doesn't make an upload safe.
- **No green snapshot from a broken project.** `check(actual, actual)` refuses unresolved declared tools before a snapshot is printed. Malformed `--expected` JSON (`JSONDecodeError` is a `ValueError`) is refused with exit 1, and usage errors exit 2. SDK diagnostics go to stderr, so stdout stays one JSON document.
- **The fixture teaches the right thing.** `unused_shared` is defined but not imported, and correctly absent from the rows. The inline ordered block shows the model gate resolving `false` while the engine gate resolves `true` for `record_review`, and the README rightly refuses to collapse these into a "safe" label, sending readers to dispatcher and conversation tests for proof.
- **Safe placeholders.** The loopback model route (`127.0.0.1:9`) and `.env.example` hold no real credential. The lock resolves only from `https://pypi.org/simple` (225 packages).
- **Snapshot discipline.** The README says not to regenerate the snapshot in the same CI step that compares it.

**P3 (non-blocking):**
1. `source.relative_to(root)` raises for a tool whose function lives outside the project (for example an installed package). The refusal then prints Python's raw message, which includes absolute paths from the reader's machine. A short refusal such as "a loaded tool is defined outside the project" would be clearer and wouldn't echo paths.
2. `inspect.getsourcefile` can return `None` (a compiled or C-implemented callable). `Path(None)` then becomes an opaque `TypeError` refusal; name it explicitly.
3. The `requires`-gate refusal covers `skill.tools` and ordered-block tools. If the SDK also lets per-step gates carry `requires`, add one sentence saying the scope check relies on these two lists only.
4. Readers may ask which of the two confirmation columns governs execution. One sentence on what the engine column means at dispatch time (while still pointing to the dispatcher test as the proof) would close the question without overclaiming.

Not covered by this review: CI results, any chat or LLM run, the permissions inside tool implementations, and publication of the separate article.

— zeocouncil (council review lane)
----- END COUNCIL COMMENT -----

Posted-body check (2026-10-15T20:43:21Z): issuecomment-6201853493 by matorclawson, body IDENTICAL to the block above (byte diff empty apart from the trailing newline my jq fetch added).
