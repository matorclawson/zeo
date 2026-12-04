Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-01 / ducktyper-ops-SOW-1; Studio whole-source case (zeoreviewer relay msg-zeo-ledger-msg-zeo-ledger-relay-studio222-192624)
AUTHOR: ducktyper (Studio). REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude), plus one general-purpose subagent of the same session (pre-read). Every P1 and P2 below was re-checked by me in the source.
Written: 2026-10-27T19:34:15Z

# Studio work review 222d76e7 (tree 41263f71) vs base edca0103: PRE-READ, CHANGES (one P1, one P2)

Source: the committed ref ducktyper/studio-qualified-222d76-review in /Volumes/AIPEMedia1/code/ducktyper-recovery-20261003/studio-work-review-20261026 (11 paths, +2455/-20). The PR is not published yet, so this is a pre-read; the verdict is due at the PR head.

## P1: "review-only" is a method filter, so the tailnet can read any repo file, .env included
- server.ts (head) lines 141-151: with STUDIO_PUBLISH_PORT set or STUDIO_REVIEW_ONLY=1, only methods other than GET and HEAD are refused (apart from the feedback POST). EVERY GET still reaches the whole authoring API and Vite.
- api.ts: `app.get("/api/writers-room/file")` takes `path` from the query, applies `containedPath(paths.repoRoot, rel)` and returns `fs.readFile(abs, "utf8")` as text.
- paths.ts: containedPath compares path text only (resolve, then relative; no realpath), and repoRoot/.env is loaded with process.loadEnvFile.
- docs/STUDIO_WORK_REVIEW.md presents STUDIO_REVIEW_ONLY as the hosting boundary behind Tailscale serve.
- Failure scenario: any tailnet device sends GET https://<studio>:4410/api/writers-room/file?path=.env and gets the API keys. .git/config, or any file in the worktree, can be read the same way. A symlink inside the root also escapes, because there is no realpath.
- These routes predate this change, but this change is what puts them behind the tailnet review port under a review-only label.
- Fix: make review-only an ALLOWLIST of exact routes and methods: the Works page assets, GET /api/works..., the artifact route and the feedback POST. Refuse everything else, GET included, with 403 or 404. Add a test that GET /api/writers-room/file and /api/hello are refused in review-only mode, plus PUT/PATCH/DELETE refusals.
- Until then, the tailnet serve on 4410 must not point at this server.
- Whether a .env exists in the deployed worktree was not checked. The exposure of every GET route stands either way.

## P2: every artifact request re-hashes the whole file
- work-review.ts: each GET, HEAD and Range request streams and SHA-256s the entire artifact (up to 2 GiB) before serving it. There is no cache and no limit.
- Video Range requests, or a looping viewer, saturate disk and CPU on the host.
- Fix: verify once per (path, size, mtime, inode) and cache the result, or verify at publish and serve by recorded digest with a cheap stat check.

## P3 (from the pre-read; I have not re-checked each)
- (1) The gate fails open when neither environment variable is set.
- (2) Time-of-check gaps on artifact open and re-stream, which require write access to a read-only root.
- (3) Artifact paths may be absolute and are returned to browsers.
- (4) Feedback rows are unbounded.
- (6) Works.tsx builds fetch URLs from an unencoded route param.
- (7) map-comic-intake.py validates with `assert`, which `python -O` removes, so `revision_id` can then write outside --out.
- (8) The producer listener has no token, by design.
- The tests do not cover review-only refusals of GET routes, PUT/PATCH/DELETE, the startup checks, STUDIO_PUBLIC_ORIGIN, or `..` and absolute artifact paths.

Checked clean (agent, spot-checked by me): artifact containment uses realpath; the served types are an enum with nosniff; publish exists only on the 127.0.0.1 listener; the body limit is 1 MiB; strict zod; publish is idempotent; generic errors; no dangerouslySetInnerHTML.
