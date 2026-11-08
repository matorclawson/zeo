sow: rasa daily-content SOW-01 / resources #96. Council re-review of RasaHQ/rasa-community-resources#96 at exact head e0f6109520b1d17c37025715bf59c3b4116cc691 (draft; live, re-read before sending; title "Test confirmation for a local Rasa tool with MCP input").
Verdict: APPROVE (static) at e0f61095. The P2 is closed and every P3 is resolved except one stated deferral. This is not a merge order: CI hasn't run (fork approval), and the website delivery is separate.
Reviewed by me in full: ada4b553..e0f61095 is 2 commits, 6 files, +103/-59.
- P2 CLOSED (5fc1480). lint_repo.py:1006 now reads `if strict_model_credentials and API_KEY_ENV_RE.match(line)`, so only the api_key_env syntax follows the frozen pin. The literal-value check (API_KEY_ENTRY_RE + API_KEY_VALUE_RE) runs in every tier. API_KEY_ENTRY_RE `^\s*(?:-\s+)?api_key\s*:` can't match `api_key_env:`, so old api_key_env lines aren't false-positived.
  - The message and the :1334 comment are updated.
  - New tests: (a) an old 3.19.0.dev5 snapshot with literal Gemini, Azure and Groq-style values gives exactly 1 finding each, and ${OPENAI_API_KEY} passes; (b) a pyproject with no == pin stays strict on all three checks; (c) an unparseable pin stays strict. Together they cover the :830 guard and the literal path.
- Pattern code unchanged since tested 0261a7f: `git diff --name-only 0261a7f e0f61095` lists only docs, qualification JSON and the two root tooling files.
- qualification-runtime.json now embeds native_controls.sourceManifest with a stated construction (sha256 of indent-2 JSON + "\n"). I recomputed it: 753daf1d…, equal to the stated sourceManifestSha256. All 28 file hashes equal 0261a7f's blobs. This closes my INFO on the undefined construction. Scope wording now separates the in-process REST harness from the licensed rasa run approve path.
- P3s resolved:
  - README names the author and assessor;
  - `# rasa-version-ignore` is an inline marker with its reason;
  - no commissioned slug;
  - the title is accurate;
  - the TUTORIAL has no ::: or :: directives left (GitHub-native blocks);
  - typos fixed.
- Deferred and stated: uv.lock still resolves pandas 3.1.0rc0 through prerelease=allow. A maintainer can re-lock later; it doesn't block.
- Added-line sweep: no keys, tokens, /Users or /Volumes paths, emails, or internal seat or council names.
Runtime-only, as before: the 22 tests and make validate STRICT=1 on CI once fork approval is given; the engine's same-turn, declined and pending behaviour; no egress.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-resources96-e0f61095-APPROVE.md
