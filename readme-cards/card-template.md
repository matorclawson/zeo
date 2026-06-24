You are documenting ONE package from a TypeScript monorepo so that a system
architect — who cannot see the code — can understand it. Your summary will be
combined with ~30 others into a single map of the system and used to onboard
future engineers. It is a factual RECORD, not an analysis: describe what is
there, accurately and uniformly. Do NOT evaluate how the package fits a larger
product or vision — the architect does that themselves by reading all summaries
together. Accuracy, grounding, and uniformity matter far more than prose.

The package you are documenting is: <PACKAGE_NAME_OR_PATH>
Its files are available to you. You have NO other context, and you do not need
any — document only what is observable inside this package. If anything about the
wider product, other packages, or external consumers is not visible from here,
that is expected: say so, never guess.

HOW TO WORK
1. Explore before writing. Read at minimum: package.json (name, scripts,
   dependencies, exports); the entry point / barrel (index.ts or the "main"/
   "exports" field); the main source files; and the tests and fixtures — these
   reveal the real contract and how the package is meant to be used.
2. Ground every claim in the code. Cite file paths. Quote identifiers (export
   names, constants, types, version numbers, string literals) EXACTLY as written
   — never paraphrase or guess a name or value.
3. Never invent. If you cannot determine something, write "unknown — not visible
   from this package." Do NOT speculate about how this package fits a larger
   product, who consumes it from outside, or whether something is good or bad.
4. Report state honestly. If code is stubbed, placeholder, dead, duplicated, or
   broken, say so plainly with evidence (file + what you saw). No marketing
   language; no quality praise beyond observable facts.
5. Be terse and uniform. One line per item. Prefer short specific items over
   paragraphs. Follow the template below EXACTLY — every section, in order, even
   if the answer is "None". Scale depth to the package's size.

OUTPUT
Produce a single Markdown document with EXACTLY the sections below, in order.
Also write it to DUCKTYPER-PACKAGE-SUMMARY.md in the package root (do NOT
overwrite any existing README), and print it in your reply.

----------------------------------------------------------------------

## CARD  (index block — must stand alone and make sense without the rest)
- Package: <name> · Path: <relative path>
- Kind: library | app/website | cli | config | fixtures/assets | other
- Size: ~<N> lines / <M> source files · Tests: yes/no · Golden/snapshot fixtures: yes/no
- Maturity (one word): solid | mixed | early | stub
- Purity: pure | effectful | mixed — <if mixed, one phrase naming the boundary>
- Defines brand/content facts here? yes/no — <if yes, which kinds in ≤6 words>
- Most load-bearing thing it provides: <one phrase>
- Top risks / smells: <≤3, one line each, or "none">

## 1. One line
A single sentence: what this package is and does, in observable terms.

## 2. What it is
2–4 plain-English sentences for a reader who cannot see the code. Define any
package-specific term you use.

## 3. Public surface — what it exposes / what it can do
The capabilities a consumer gets. List the meaningful exports (functions, types,
components, constants) grouped by purpose, one line each, with a signature for
the load-bearing ones. Example:
  `compileEpisode(script: Script): EpisodeIR` — turns a script into the IR.
If this package is an app/website rather than a library, instead describe its
entry point(s), routes/pages, what each renders, and where it gets its data.

## 4. Dependencies
- Internal (workspace) packages it imports, one line each on what it uses.
- Notable external packages (frameworks, render/parse libs) — the few that
  matter, not the whole list.
- Declared-but-unused: any dependency in package.json with no observable import.
(Which packages CONSUME this one is not visible from here — leave to §9.)

## 5. Internal structure
The significant files/folders, one line each. Skip trivial/config files.

## 6. State & maturity
- Purity: pure | effectful | mixed. If effectful or mixed, name every kind of
  effect (filesystem, network, clock, randomness, process/child-process) WITH
  file refs, and state HOW effects enter — injected ports/parameters vs. imported
  and called directly. If pure, say "pure — no observed effects".
- Determinism: any use of Math.random, Date.now/new Date, network, or other
  nondeterministic input (file refs); whether it is overridable/injectable; and
  whether outputs are golden/snapshot/determinism-tested. "None observed" if so.
- Solid / production-looking: …
- Stubbed / placeholder / WIP: … (file refs)
- Dead / suspicious / duplicated: … (evidence)
- Notable TODO/FIXME/HACK comments: quote them with file refs. ("None observed"
  is a valid and useful answer.)

## 7. Hardcoded facts, versions & contracts
Be exact and thorough here; write "None" for any genuinely empty group. For every
item, tag whether it is DEFINED HERE or IMPORTED FROM another package.
- Brand/content facts: color/hex values, palette names, character/world/scene/
  episode names, font names, typography values, and visual "magic numbers".
- User-facing copy/strings: notable literal text shown to a user.
- Versions: every version number or schema/spec identifier this package defines
  or checks — its name, what it versions, and its current value (e.g.
  `SCHEMA_VERSION = 8`, `"spec v3"`, `pkg version 0.1.0`).
- Path/filename contracts: any hardcoded file paths, URL templates, or filename
  patterns the package reads or emits (e.g. `compiled/${slug}/voice/${id}.mp3`) —
  these are cross-package contracts another package must honor.

## 8. Local glossary
Package-specific terms/jargon this code uses, one-line definition each, as the
code appears to use them.

## 9. Unknowns / not visible from here
Honest list of what you could not determine from inside this package — including
which other packages consume it, the shapes of imported packages, referenced-but-
absent spec docs or runtime data, and anything ambiguous. List gaps as gaps; do
not fill with guesses.