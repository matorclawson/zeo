# Questions for Chad — `quack_core.fs` refactor (intent extraction, fs-only)

**Why we're asking.** We're handing the *completion* of your `core/fs` refactor to an engineer who will finish it forward (never revert the boundary you drew). The architecture is right and we're keeping it. What we can't recover from the code or from running it is your **intent** — how far the migration was meant to reach, what's deliberate vs. unfinished, and where the design has opinions the current bytes don't yet express. These questions ask only those things. Where we already know something from execution, we've said so and asked only the intent around it. Answer in whatever depth is useful; "didn't get to it / no strong opinion" is a perfectly good answer and tells us it's ours to decide.

---

## A. Scope of the result-shape migration (the biggest guess-risk)

We found the new result contract uses `ok` as the canonical success field with payload **inline** (e.g. `FileInfoResult.exists/is_file/is_dir/size`), not a `.data` wrapper and not `.success`. Some callers still read the old `.success`/`.data`.

1. **Was the `ok` + inline-fields shape meant to apply to ALL `*Result` types, or just some?** We see `FileInfoResult` inline; is the target that `ReadResult`, `WriteResult`, `FindResult`, `DataResult`, `PathResult`, `BoolResult`, `OperationResult` **all** converge on the same `ok`-canonical, inline-payload shape — or do some legitimately keep a `.data`/`.value` payload (e.g. `ReadResult` holding file contents)?
2. **`ok` vs `success` — is `success` meant to be fully retired, or kept as a deprecated alias?** The completion Claude will delete `.success` readers on the caller side either way; we want to know if `.success` should vanish from the result classes entirely or survive as a back-compat property for a deprecation window.
3. **The `_normalize_fs_result` shim in `tools/mixins/env_init.py`** (`.data`→`.value` fallback, marked "DEADLINE v3.0"): was that a temporary bridge you always intended to delete once callers moved, or a permanent tolerance? We plan to delete it as part of finishing forward — is that what you intended, and does "v3.0" reference a real milestone we should know about?

## B. The `_internal` / `_ops` / `service` boundary — how "done" is each layer?

4. **Which layers are finished and which are mid-cut?** Is `_internal` complete and stable (safe to treat as the settled foundation), with the unfinished work all in `_ops` + `service` + the callers — or are there `_internal` functions you hadn't converted yet?
5. **Is anything in `_ops` still doing presentation work** (catching exceptions / returning results) that you intended to push down to raising-only, but hadn't yet? We want to finish that cleanup in your direction, not mistake a half-moved function for a deliberate exception.
6. **`_internal` return conventions:** should every `_internal` function return a **bare value and raise on failure** (no result objects at all below the service layer), or are there deliberate exceptions to that rule we should preserve?

## C. The sandbox (we'll get a ruling, but want your reasoning)

We know the sandbox is currently binary: single `base_dir`, or `allow_absolute=True` which disables it entirely; and that `.resolve()` follows symlinks before the base-dir check (so a repo-side symlink to external storage is rejected). Our requirement is "allow exactly one designated external root plus the repo, nothing else."

7. **Was the symlink-resolution-before-check deliberate** (i.e. you specifically wanted to defeat symlink escapes), or a side effect of using `.resolve()`? This tells us whether an allowed-roots model must also resolve-then-check against each root (preserving your intent) or whether symlink handling was incidental.
8. **Did you envision multiple allowed roots eventually**, or was single-`base_dir` the intended permanent model with `allow_absolute` as the only escape? If you already had a shape in mind for "trusted external location," we'd rather build that than invent a parallel one.
9. **Is `base_dir` settable at service construction**, and was per-instance `base_dir` (different tools anchored at different roots) part of the design, or is base_dir meant to be process-global? (We can read the constructor — what we want is whether per-instance anchoring is *intended* and safe, or an accident we'd be leaning on.)

## D. The public contract as a standard (this is meant to become the default fs layer for agents)

10. **Is the current service-layer surface the intended PUBLIC API**, or a work-in-progress surface you expected to prune/rename before calling it stable? If there are method names or signatures you already knew you wanted to change, tell us now — before we document this as *the* contract and other QuackTools start depending on it.
11. **What's the intended `__all__` / import story for consumers?** You narrowed the `service` facade's `__all__` to `FileSystemService/create_service/get_service` and made `__getattr__` raise for the rest (which is what stranded the `coerce_path` callers). Was that narrowing the *intended final* public surface (callers must go through `FileSystemService`, never free functions) — or an in-progress state? This directly determines how we fix `integrations/core/base.py`.
12. **Where should normalization live for callers who need it?** Given `coerce_path`/`coerce_path_str` moved to `normalize.py` and off the facade: for a caller that legitimately needs to normalize a path, is the sanctioned route "go through a `FileSystemService` method," or is there a public normalization entry point you intend to expose? (We won't re-widen the facade — we want to know the forward-correct path you designed.)

## E. Landmines — what looks removable but isn't

13. **Is there anything in `core/fs` that looks like dead code, a stub, or an inconsistency but is actually deliberate / load-bearing?** Examples we're wary of: the `fs/utils/` deprecation re-export, `_is_file_locked` returning a `False` placeholder, `paths/_internal/context.py` as a re-export stub, the `expand_user_vars` deprecated alias. For each you recall: keep, or safe to remove during cleanup?
14. **Any invariant that isn't obvious from the code** — something that will look wrong to a fresh reader and that they'll "fix," breaking it? (e.g. a specific ordering, a deliberate non-caching, a platform-specific branch, a reason a given function raises rather than returns.) These are the things that cost us most if guessed.

## F. Testing intent

15. **What was the intended testing doctrine for the new layers** — unit-test `_internal` directly (real filesystem, tmp dirs), and separately contract-test the service layer ("never raises / maps every exception")? `fs/ARCHITECTURE.md` prescribes tests like `test_contract_never_raises.py` — are those the intended acceptance tests for "done," and did they pass at any point, or are they aspirational?
16. **Was there any deliberate test-vs-production separation** we should preserve — or is the goal (which we're enforcing) that production code NEVER detects tests, full stop? (We've banned `inspect.stack()`/`"pytest" in sys.modules` in shipped paths; confirming this matches your intent.)

---

**One meta-ask:** if there's a design note, a diagram, a PR description, or even a scratch doc from when you did this refactor, that's worth more than answers to any single question above — it captures the intent in your own framing. If it exists, send it.
