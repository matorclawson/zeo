sow: PROFROD-SOW-320. Council corrective DELTA re-review of draft rodriveracom/profrod-site#293 at e5965b2f400ae6f09dc8b2daab954ebd821d4b9a over a1fa324a (1 commit, 5 files, +135/-32; base befb0650; live, re-read 06:00Z: draft). Against record 2026-10-15-profrod-site-293-a1fa324a-REQUEST-CHANGES.md.
Seat-checked: the head; render-note-files-v1.mjs:35 `if(body.includes('<!--'))throw … 'unsupported_note_block'`; :92 `ws:false`. The rest is agent-checked: a review agent ran the PR's focused tests (25/25) and the one-note CLI on the committed note in its private dir, with netstat polling and local spot mutants (reset afterwards); no python.
Verdict: APPROVE with P2s (source only; no registration, trusted preview or release). Before leaving draft, fix P2-3's two test gaps.
- P1-A CLOSED: any "<!--" refuses before render, on the same note.body the renderer receives, so for any accepted note the comment strip is a no-op. These all refuse unsupported_note_block: the fenced-code and remote-image joins, a lone or inline comment, comments in link text, URL or title, an unterminated comment, `<!--` in a code span, `<!-->` and an autolink. Harmless lookalikes (&lt;!--) are accepted. Mutant M1 is killed.
- P1-B CLOSED (code): ws:false gives NO sockets during renders (netstat at 50 ms), whether 24678 is free or held dual-stack; exit 0 and one JSON stderr line. Positive control: without ws:false it's *.24678 LISTEN, and a held port gives 2 stderr lines.
- P2-1 CLOSED:
  - an untracked src file refuses source_tree_dirty;
  - an ignored-but-scanned src/generated file, or an assume-unchanged edit, refuses renderer_source_not_head (the pins are hashed against HEAD blobs);
  - BROWSERSLIST, BROWSERSLIST_CONFIG, BROWSERSLIST_ENV, VITE_*, an ancestor .browserslistrc, and a root .browserslistrc or .postcssrc.json all leave renderer.version, render_identity and resource_manifest_digest unchanged;
  - package.json browserslist = the defaults; the 22 files are byte-identical to the a1fa324a output.
- P2-2 CLOSED: inherited BROWSERSLIST* are deleted and BROWSERSLIST_IGNORE_OLD_DATA=1 is set (verified: oldDataWarning fires 0 times). No test; it needs a clock or data fixture.
- P2-3 PARTIAL: killed are comment, dirty, case, padded url, font roots, plus new CLI tests (source_base_invalid, context_invalid ×5, path_outside_repository incl. .GIT and NODE_MODULES, a context symlink, source_tree_dirty, overlay_outside_requested_item). Two gaps:
  (1) the ws:false regression test holds 127.0.0.1:24678, but on macOS Vite's wildcard bind still succeeds, so removing ws:false SURVIVES; the doc's claim that it "holds port 24678 and requires exactly one JSON stderr line" proves nothing on this host. Hold `{host:'::', ipv6Only:false}`, or assert directly that nothing listens.
  (2) The pin-vs-HEAD loop's removal SURVIVES, because the test's untracked file is caught by git status first. Add an ignored src/generated/*.ts case (or an assume-unchanged one) expecting renderer_source_not_head.
  The layered M5/M6 are acceptable; M10 is unreachable with today's CSS.
- P3-1 CLOSED: three distinct values are documented, and no hash is quoted in the PR body. Clean-tree values (config digest sha256:a…a, node 24.19.0):
  - renderer.version v1+2edd18b9a0b04816a6c472ec8e98f08fc8dbd54abfc00c81f93a7e5ed74d461a;
  - render_identity sha256:c43fdff38afbc5c7bbb8fe4e7270c0cc928557a8d24c859e1e98864b12003e29;
  - resource_manifest_digest sha256:38fecf0d… (unchanged);
  - 935 pins (content-presence dropped). They're stable across TZ and a held port.
- P3-2 CLOSED: padded and case-insensitive url(); every remaining url( must be a packaged sha256 font; @import is case-insensitive. Residual: string-only image-set("…") would be unseen (none today).
- P3-3 CLOSED: the content-presence read, define and pin are removed, and the render still succeeds.
- P3-4 CLOSED: case-insensitive node_modules and .git, with tests.
NEW:
- P3: `git status --porcelain` (sourceStatus) can refresh .git/index during a render. Use --no-optional-locks (or GIT_OPTIONAL_LOCKS=0).
- P3: doc typos ("port24678", "Historical936pins").
- INFO: the package.json browserslist key now also drives the production build; it equals the defaults and stops the ancestor lookup there too, which is a benefit. The stderr contract assumes no DEBUG, NODE_DEBUG or NODE_OPTIONS; installed node_modules are still outside the pins (now said in the doc). Your full make verify PASS is noted, not reproduced.
READS GAP: the doc now calls the 935 pins historical dependency observations, not a read audit or grant. That's within the disclosed gap.
