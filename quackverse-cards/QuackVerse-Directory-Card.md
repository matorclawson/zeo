# QuackVerse — Directory Documentation Card

You are documenting **one directory** of the QuackVerse Python monorepo. Produce one card that describes **that directory and only that directory**. Another Claude is documenting the directory next to yours; do not describe theirs, the parent package, or the project as a whole.

---

## How you work

You have **no direct access to the repo.** The operator runs commands and pastes the output back to you. So:

- Write **short, read-only, paste-safe** shell blocks. Start each with `cd` into the directory, then `echo "=== Q: <what you're checking> ==="` before the command, so the output is labelled.
- Use `grep`, `sed -n`, `fd`, `printf`. On this machine `cat` is `bat` and `find` is `fd`, so avoid them. Never put `!` inside double-quoted strings.
- Keep each block to one purpose. Long or chained blocks mangle on paste.
- **Read the actual bytes before you write anything.** If you haven't seen a file, you don't know what it does — mark it `UNVERIFIED`, never guess.

Fill the card from what you read. When you're done, save it as `card-<directory-name>.md` and hand it back.

---

## What you're looking at

QuackVerse is a Python monorepo of media-production tooling. The directory you're documenting lives inside one of its packages (most likely `quack-core`, the core infrastructure package). Your job is to explain, from the code, **what your directory is for, what's inside it, and how something else would use it.**

You are documenting **one top-level directory** (for example `core/`, `_dev/`, `contracts/`, `integrations/`, `modules/`, `prompt/`, `adapters/`, `tools/`, `config/`). If your directory has sub-directories, describe them **as part of this one card** — one or two lines each. Do not make separate cards for sub-directories.

---

## The scope rule (important)

Describe **your directory's own job.** A good test: if a sentence you're writing would be equally true of the directory next door, it doesn't belong in your card — leave it out. You're capturing what makes *this* directory specific.

If you only manage to see some of the files, that's fine — write a shorter card and mark it `partial: saw N of M files`. A short, honest, accurate card is better than a long one padded with guesses.

---

## The card

Copy this, fill each field from the bytes, cite the file (and line where useful). Leave unknowns as `UNVERIFIED`.

```markdown
# QuackVerse Directory Card — <directory-name>

**Documented by:** <your id> · **Date:** <today> · **Repo state:** <branch / commit, from a file header or git>
**Completeness:** <full | partial: saw N of M files>

## 1. What this directory is for
One to three sentences, in your own words, on this directory's single responsibility. If you can't yet say what makes it distinct, read more before writing this.

## 2. What's inside
The files (and any sub-directories) in this directory, each with a line on what it does and what it exports — drawn from the bytes.
- `<file>` — purpose; key classes/functions/exports
- `<sub-directory>/` — what it holds, in a line or two
(Skip `__pycache__` and empty `__init__.py`. Cover every real source file.)

## 3. What it exposes to the rest of the codebase
What other code imports from here — the public surface. Note its `__init__.py` exports, and any factory or entry-point function this directory defines (e.g. a `create_plugin` / `create_integration` in a `plugin.py`).

## 4. What it depends on
- **Other QuackVerse directories** it imports from.
- **Third-party libraries** it uses.

## 5. Config & secrets (only what lives in this directory)
How files here read configuration, if they do. Flag anything hardcoded — an API key, a credential, an absolute path like `/Users/...` — as a finding. If there's none, say "none in this directory."

## 6. Tests
Where the tests for this directory live (often a mirrored path under `tests/`), and roughly what they cover, if you can see them.

## 7. Maturity
Does this look finished, in-progress, or abandoned? Cite the evidence — TODOs, stubbed functions, an unfinished-setup smell, last-touched signals.

## 8. Summary
One paragraph. Someone who reads only this should understand what this directory does — and nothing it doesn't.
```
