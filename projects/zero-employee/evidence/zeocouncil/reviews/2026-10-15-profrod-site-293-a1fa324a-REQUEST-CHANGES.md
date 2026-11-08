sow: PROFROD-SOW-320. Council independent engine SOURCE review of draft rodriveracom/profrod-site#293 at a1fa324aa7314fb960b72f41767f878cd7c33c3c (base befb0650; 3 commits, 8 files, +438/-16; live, re-read 05:07Z: draft, open).
Seat-checked: the head and the P1-A and P1-B lines. The rest is agent-checked: a review agent ran only the PR's focused tests and the one-note CLI on a committed note in its private dir, plus library probes, no python. Your full make verify PASS is noted, but I haven't reproduced it.
Ran:
- npm ci --ignore-scripts; vitest render-one-note.test.mjs 14/14.
- render-one-note-v1.mjs on content/notes/record-the-model-alongside-the-prompt.md (empty overlay, synthetic context) under TZ=UTC and TZ=Asia/Kolkata: 22 files plus manifest, byte-identical apart from created_at; 936 pins (926 src/) equal to the HEAD blobs; no /Volumes, /Users or node_modules strings; CSS url()s are relative content-addressed fonts.
Verdict: REQUEST CHANGES. 2 P1, 3 P2, 4 P3. Each P1 is a one- or two-line fix plus a test. The closed artifact, the identity function, the tar format and TZ-determinism are sound.
P1-A (seat-checked): the plain-note boundary checks DIFFERENT text from what's rendered. scripts/cms/render-note-files-v1.mjs:70 runs `checkPlainNote(note.body)` on the RAW body, but MarkdownRenderer.tsx:50 renders `stripHtmlComments(content)` (strips <!--…-->). Comment markers inside code spans pass the check, and stripping joins them into new syntax. Probe (library level):
- ``<!--`` `-->`js\nrun() passes the check and renders <pre><code class="language-js">.
- ``!<!--`` `-->[x](https://tracker.example/p.png)` passes and renders <img src="https://tracker.example/p.png">. It's refused only by accident (React 19 hoists a preload <link>, so fragment_not_exactly_once fires).
That falsifies docs/cms-one-note-renderer-v1.md:47 ("fenced code … refused", "never flattened"). Fix: check `stripHtmlComments(body)`, the exact string ReactMarkdown receives, or refuse any "<!--". Add both inputs as tests.
P1-B (seat-checked: no ws:false at :61): each render opens a WebSocket listener on ALL interfaces. In Vite 6.4.3, middlewareMode plus hmr:false still creates the ws server and listens on 24678 with no host (netstat during a render: tcp46 *.24678 LISTEN, the render pid). With 24678 already held, runs exit 0 but stderr starts "WebSocket server error: Port 24678 is already in use" before the JSON receipt, breaking the bounded single-JSON stderr contract under any concurrent render. Fix: server.ws:false (Vite 6 supports it), plus a test that holds 24678 and asserts stderr is exactly one JSON line.
P2-1: inputs outside the pins change the output while the receipt still reads clean HEAD.
- An untracked src/zz-*.ts is picked up by the Tailwind scan: the CSS and renderer.version change, yet source_head a1fa324a / HEAD_BLOB is still reported (the only check is rev-parse HEAD, render-one-note-v1.mjs:46).
- A .browserslistrc ABOVE the repo, or a BROWSERSLIST env var, changes the CSS and render_identity while renderer.version stays the same (there's no browserslist key in package.json, so the lookup walks past the repo root).
- VITE_* env vars reach import.meta.env.
- The identity stays honest because the CSS bytes are hashed, but "no reads outside", "deterministic" and "renderer version binds the pins" overstate.
Fix: refuse a dirty tree (or compare every pin to HEAD and label it); add a browserslist key or pin BROWSERSLIST_CONFIG; clear BROWSERSLIST* and VITE_*; set BROWSERSLIST_IGNORE_OLD_DATA=1.
P2-2: around 2027-01-02, browserslist starts warning on stderr about caniuse-lite data older than 6 months (the data's latest release is 2026-07-02), which breaks JSON.parse(stderr) in the receipt and its test. The P2-1 fix covers it. Better still, use a dedicated receipt channel rather than sharing stderr.
P2-3: most CLI refusals have no test that fails without the guard: source_base_invalid; the context canonical-bytes and field checks; path_outside_repository (absolute, .., node_modules, .git) and symlinks in item or context paths; overlay_outside_requested_item; source_slug_mismatch; unsupported_note_media_or_math; the // link refusal; input_changed_during_read; css_resource_outside_font_roots; unsupported_css_resource. The a1fa324a /node_modules/@fontsource-variable/ URI fix has no dedicated test (traced by hand: containment holds, including .. and %2e%2e).
P3:
1. The claimed renderer identity 54201b9f… isn't reproduced: a clean install gives renderer.version v1+2335dea1d10445e150bd412bdd7a4933e191f6a9c967ab17bb7fb31cfc7c0629. Say which field and context 54201b9f refers to; P2-1 working-tree inputs are the likely cause.
2. The CSS closure post-check matches patterns (it misses `url( x )` with padding). Assert that every url( names a packaged <sha256>.(woff2|ttf) asset.
3. readSiteSections reads content/{videos,workflows,stack}/*.md (symlink-following) for an unused define.
4. pathFor's node_modules and .git refusal is case-sensitive (zeonewsroom's 6c76378 is case-insensitive).
INFO:
- The effects are enumerated: the git calls (no -w), Vite plus an esbuild child, writes only to stdout, stderr and the TMPDIR cacheDir (removed), no outbound fetches.
- The tar holds regular files only, 0644, uid/gid 0, mtime 0, sorted, no PAX headers.
- The Note.tsx refactor is markup-equivalent.
- JS canonicalJSON equals JCS for this schema (all keys fixed ASCII). In general, integer-like keys and lone surrogates diverge, and neither occurs here.
- The OFL font licence texts aren't packaged.
READS GAP: the code stays within the disclosed 64-vs-936 gap and grants nothing (registered, trusted_builder, operator_acceptance and published are all false). But the real read closure is LARGER than the 936 pins (node_modules, the browserslist search above the repo, env, content/, untracked src). So a reads list built from the pins alone is a LOWER bound, which matters for zeonewsroom's v1 read-set: A3 (refuse untracked and dotfile inputs) and A4 (the installed-tree binding) apply.
