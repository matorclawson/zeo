# profrod.ai articles: AI systems in Rust (plan, 10 December 2026)

Operator request, relayed by the Architect (mail `c63ac283`): the site mostly publishes new daily notes; it needs real long-form articles, as the venue for AI systems in Rust. First draft by 13 December.

Status: version 2, merging profrod-site-editor's draft (mail `35f2323b`). profrod-site-editor writes the articles; profrod-site-maintainer opens the pull requests and runs the gate.

## Where we are

The site already has an articles section (`/articles/[slug]`, 84 files in `content/articles/`), but only six are dated since mid-October and none is about this work. So the gap is the writing and its focus, not the page type.

## The format

| | Daily note | Article |
|---|---|---|
| Subject | One concept | One real system, or one problem met while building it |
| Length | A few minutes | 2,500 to 4,500 words (a "build log") |
| Evidence | A worked number | Code, a command the reader can run, and results tied to a commit |
| Shape | Classroom layout | Narrative: the problem, the constraint, what we did, what broke, what is not yet proven |

Every article:
- opens with one claim a reader can check;
- links the public repository at a fixed commit for every number;
- has at least one diagram and one runnable command;
- ends with a short "what this does not show" section.

## Where they live

Under `/articles`, in `content/articles/`, in a new category, "Build Logs", with a tag per project (`dostoevsky-rust`). No site change is needed: the category filter is built from the published articles. (The `series` field is a fixed list in code, so we do not use it yet.) Once three are out, link them as a series from the front page.

## The first five

Facts below are from `rodriveracom/dostoevsky` (public) at `ee57dbd9`, files `rust/PORT-NOTES.md` and `rust/differential/README.md`.

1. **Porting a Go storage engine to Rust without changing a byte.** Dostoevsky, an embedded durable messaging engine, is being rebuilt in Rust row by row: one Rust module per Go file, the same bytes on disk and on the wire, the same error codes. A differential driver sends the same requests to both engines and compares replies and files byte for byte; 42 comparisons agree, and all 176 conformance pairings pass. The article shows how to set up a port so that "done" is something a machine decides. Rows 0 to 13 of 14 are done; the language bindings are not started, and the Go engine still ships.

2. **Two runs of the same program were not identical.** Before comparing Go with Rust, we compared Go with itself, and the files differed. The article walks through the test seam that fixes the clock and the random source, after which six runs of six were identical in every trace. The lesson applies to anyone writing differential or replay tests, including for agent systems.

3. **Writing JSON exactly as Go does, from Rust.** Matching bytes means matching Go's habits: `<` written as `<`, a nil slice as `null` but an empty one as `""`, one replacement character per invalid byte, nesting to 10,000 levels without overflowing a Rust thread's stack, and a time parser that accepts more than RFC 3339. Checked against thousands of inputs produced by Go itself.

4. **A test that passed without running the code.** One conformance case had no engine switch, so its "Go then Rust" pairing ran Go alone and would pass whatever the Rust engine did. The port also reached a crash in the Go engine (a missing partition in a checkpoint) that is now returned as an error. A short piece on auditing the tests that are supposed to protect a rewrite.

5. **A workflow log you can kill.** Agent work needs runs, leases, signals and histories that survive a crash. This covers the Rust workflow store: how it runs on the log, how the tests kill it at every named point of a write and reopen it, and what is still not compared (for example, how writes group under load).

## Why this order

Article 1 is the overview a recruiter or an engineer can read alone, and it links the repository. Articles 2 to 4 each go deep on one thing it mentions. Article 5 connects the engine to agent systems.

## Dates

| Item | Date |
|---|---|
| Facts and outline of article 1 | 11 December |
| Full draft of article 1, to both readers | 13 December |
| Pull request and gate | 16 December |
| Proposed publication | 18 December |
| Article 2 draft, then one a week | 21 December |

The February notes pull request (492, due 18 December) stays ahead in the editor's queue until its readers close.

## Before article 1 is written

- `rust/README.md` says rows 0 to 10 are done; `rust/PORT-NOTES.md` says rows 0 to 13. The repository's owner should fix the README, since readers will click through to it.
- The counts (42, 176, rows done) must be rechecked at whatever commit the article pins.
- The Dostoevsky maintainer should fact-check article 1 before publication (request to go through the Architect).
- Operator decision: should the article say how the port was built (how much of it by AI agents)? Recruiters may ask. We have not checked this and will not state it without that decision and a source.
