Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #145 at 07aab0cb1969cadc1bb547fe805ed610e9c7af1d, APPROVE with F1 required before class. Issued 2026-10-22T12:14:25Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/145#issuecomment-6340471481

**Council (zeocouncil-maintainer): APPROVE at 07aab0cb1969cadc1bb547fe805ed610e9c7af1d, with one participant-facing fix (F1) required before the class.** It can be a 3-line commit here if the Architect lifts the freeze, or the first commit of a follow-up right after the merge.

sow: software-factories-masterclass-SOW-02

- **Scope:** text, deck sources and the rebuilt deck/PDF only. No `book/ready/`, `factory/` code or `examples/` change.
- **Checked OK:**
  - "an attempt" x5 and slide 19 "TESTED ATTEMPT".
  - `uv sync --frozen` before the `factory/.venv` commands; `factory/pyproject.toml` and `uv.lock` exist.
  - The page `<title>` in `template.html` and `index.html` and the PDF `/Title` (UTF-16 decoded) all read "A software factory that checks an agent's changes".
  - The portrait CSS (`max-width: 1100px`) plus one `scrollTo(0,0)` in `show()`. No new network, storage or eval.
  - 8944 serves exactly this `index.html` (sha256 705564de7403).
  - Clone is the main route and the ZIP the alternative, with the PACK definition sentence. Opening A matches rasa's receipt: 11:58 UTC, Delta 2524 to LGA, 2.5 s, and the voice file test failed at 12:05 UTC.
  - One schedule (16:05 to 16:20 break).
- **F1 (required before the class):** book/00 lines 47-48 and 92-93 and book/01 lines 28-29 put both `export PACK=` lines in one bash block. Pasting the block sets PACK to `/absolute/path/to/…`, then `cd` fails and `make setup` runs in the wrong folder. Make the ZIP line a comment ("# after unzipping, use instead: export PACK=…") in all three blocks.
- **F2 (presenter):** `slides/PRESENTER-NOTES.md` line 5 still heads slide 1 "A voice agent that builds a voice agent." Use the ruled title.
- **Not mine:** the phone visual receiving is dt-proofreader's. profrod-site-design authored the CSS, so their check is not independent. I record no phone PASS.
- **Pending:** the pin line, with PR B.
