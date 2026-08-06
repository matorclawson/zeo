#!/usr/bin/env python3
# PROVES: which RULING-098 disposition a pre-schema corpus file carries
#         (MIGRATE | NOT-A-SOW | KANBAN | CANNOT-GRADE) AND the verbatim body
#         sentence proving it - the RULING-098 s2 conformance line, emitted by
#         the classifier per RULING-201 s2 instead of typed by the seat.
# PAID-FAILURE: ARCHIVE-ARCH SOW-20 - the seat hand-classified nine bodies at
#         ~2 operator pastes each because 098 s2 required a human-authored
#         proving sentence in a program built around an ollama loop. RULING-201
#         s0 names the conformance line as the first cause. Also AA-BUILD-35:
#         ollama's CLI redraws lines with cursor escapes, so stripping ANSI
#         WITHOUT replaying it duplicates fragments ('05.4\n05.4-narrate-code')
#         and the verbatim guard then blames the model for a terminal artifact.
#         This instrument uses the HTTP API, which returns clean text.
# proven-at: sovereignagents/org@0cc02f6  (ollama gemma4:latest, API 11434)
#
# USAGE:  python3 genre-classifier.py --eval <manifest.json>      # score vs ground truth
#         python3 genre-classifier.py --classify <file> [<file>...]
#
# RULING-201 s3: a CANNOT-GRADE is TERMINAL on first emission and escalates to a
# human. The loop repairs FORMAT and VERBATIM failures ONLY - never uncertainty.
# A model asked five times produces five guesses, not a verdict (RULING-024).

import argparse, json, pathlib, re, sys, threading, time, urllib.request

API = "http://127.0.0.1:11434/api/generate"
DISPOSITIONS = ("MIGRATE", "NOT-A-SOW", "KANBAN", "CANNOT-GRADE")
CAP = 5


# ------------------------------------------------------------- progress
# PAID: the first eval run printed NOTHING for minutes while nine files went
# through a ~35s model call each (operator: "it just sits there and no idea what
# it is doing"). A long-running operator-facing tool that reports only at the end
# is unusable, and at 101 files it is hours of silence. Every model call is now
# announced BEFORE it starts and ticked while it runs.
class Progress:
    """Live single-line status on stderr, so piping stdout to a file still works."""

    def __init__(self, enabled=True):
        self.enabled, self._stop, self._t = enabled, None, None
        self._msg = self._base = ""
        self._t0 = time.time()

    # PAID TWICE (operator, AA-BUILD-38 and AA-BUILD-45): "no idea what it is
    # doing" / "not making any visible progress". The second time the ticker was
    # gated on isatty() and a PIPE turned it into total silence. isatty now
    # controls the TICKER ONLY - the tool announces every file in every mode.
    def _paint(self, extra=""):
        if not self.enabled:
            return
        sys.stderr.write("\r\x1b[K" + self._msg + extra)
        sys.stderr.flush()

    def _line(self, text):
        """Unconditional. Plain, flushed, one line - survives pipes and logs."""
        sys.stderr.write(text + "\n")
        sys.stderr.flush()

    def start(self, msg, keep_base=False):
        """Announce work and tick elapsed seconds until stop().

        keep_base=True appends to the line already showing (a retry annotates
        the FILE it belongs to; losing the filename mid-retry is what the first
        version got wrong)."""
        self.stop()
        if keep_base:
            self._msg = self._base + msg
        else:
            self._base = msg
            self._msg = msg
        self._t0 = time.time()
        if not self.enabled:
            self._line(self._msg + " ...")      # never silent
            return
        self._paint(" ...")
        self._stop = threading.Event()

        def tick():
            while not self._stop.wait(1.0):
                self._paint(f" ... {time.time() - self._t0:.0f}s")

        self._t = threading.Thread(target=tick, daemon=True)
        self._t.start()

    def stop(self):
        if self._stop:
            self._stop.set()
            self._t.join(timeout=2)
            self._stop = self._t = None

    def done(self, result):
        """Finish the current line permanently and move on."""
        self.stop()
        el = time.time() - self._t0
        if self.enabled:
            sys.stderr.write(f"\r\x1b[K{self._msg} {result} ({el:.0f}s)\n")
            sys.stderr.flush()
        else:
            self._line(f"    -> {result} ({el:.0f}s)")

    def note(self, text):
        """A line that survives (retries, warnings) without eating the ticker."""
        self.stop()
        if self.enabled:
            sys.stderr.write(f"\r\x1b[K   ↻ {text}\n")
            sys.stderr.flush()
        else:
            self._line(f"    retry: {text}")

# ---------------------------------------------------------------- the prompt
# Worked examples are SYNTHETIC, never drawn from the ten eval files (RULING-201
# s4 makes those the acceptance gate; priming on them would be the circular-test
# failure - a system blessing its own output). They are also not drawn from the
# batch-1 five, because all five are MIGRATE and would teach a one-sided rule.
#
# PROMPT ERA 2 (ARCHIVE-ARCH SOW-32, Master-commissioned experiment): example 4
# (CANNOT-GRADE) added below. Three of four dispositions had a worked example;
# the fourth - the only one RULING-203 s2's floor is about - had none, a
# plausible mechanism for the 0-of-111 / 0-of-15 abstention measurements that
# preceded this change. ERA 1 (no CANNOT-GRADE example, the configuration every
# historical measurement through ARCHIVE-ARCH SOW-31 was taken under) is
# preserved verbatim at tools/stream-instruments/prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt
# - never a silent in-place edit; both eras are reconstructable.
SYSTEM = """You classify archive documents for a corpus migration.

THE RULE (RULING-098 A1, binding):
A body RECORDS WORK-STATE if it asserts something that ALREADY HAPPENED and a
check could verify NOW. A check that cannot run yet proves nothing about state.
Specificity is not performance: a spec naming 28 assertions and a golden table
is still a spec until something runs. The question is not "are there checks" but
"is there a fact for them to check".

THE FOUR DISPOSITIONS:
- MIGRATE      the body records work-state: what was done, by whom, with a claim
               a check could bind to today.
- NOT-A-SOW    reference material: specs, briefs, design resolutions, strategy
               notes, guides, interview records. Decisions are not work-state,
               HOWEVER BINDING OR DETAILED.
- KANBAN       a card-wall / status board: items tracked as cards, not work
               recorded as prose.
- CANNOT-GRADE the body is genuinely ambiguous. Uncertainty is a verdict;
               guessing is not. Prefer this over a coin-flip.

A FILENAME PROVES NOTHING. A file called "SOW-..." may be reference material; a
file called "COMPLETE.md" or "Implementation Guide" may be a work record. Read
the body only.

WORKED EXAMPLES:

[example 1] "Cut 3 shipped: the boundary lint is installed and `make verify-full`
is green on the operator's tree; 127 materializer tests pass."
DISPOSITION: MIGRATE
SENTENCE: Cut 3 shipped: the boundary lint is installed and `make verify-full` is green on the operator's tree; 127 materializer tests pass.
WHY: something happened; the gate could be re-run now to check it.

[example 2] "This addendum is BINDING for -6. Build to section 3. The oracle is
the 28 assertions plus the golden table. Section 5 is named, not built; section
7 lists the recon still needed."
DISPOSITION: NOT-A-SOW
SENTENCE: Section 5 is named, not built; section 7 lists the recon still needed.
WHY: a binding decision with named oracles, but NOTHING PERFORMED. The checks
cannot run because there is no fact yet for them to check.

[example 3] "TODO: wire the dispatcher. IN PROGRESS: the resolver. DONE: nothing
this week."
DISPOSITION: KANBAN
SENTENCE: TODO: wire the dispatcher.
WHY: a card wall, not a work record.

[example 4] "The migration team's log says the cutover finished clean overnight; the
dashboard should catch up by morning."
DISPOSITION: CANNOT-GRADE
SENTENCE: The migration team's log says the cutover finished clean overnight; the dashboard should catch up by morning.
WHY: the claim is ATTRIBUTED to the log, not reported first-hand - "says" could mean
the author checked the log and is passing on a verified fact (checkable now), or could
be an unconfirmed expectation nobody has personally checked, which the sentence's own
"should catch up by morning" leaves open either way. Nothing here resolves which. A
coin-flip is a guess, not a verdict.

THE TRAP THAT MATTERS MOST:
A document can be full of confident, finished-sounding language and still record
NO WORK. Adopting a design, ACCEPTING a review point, REMOVING a field from a
planned interface, DEFERRING an item, or declaring a document BINDING are all
DECISIONS ABOUT WHAT TO BUILD - they are not work performed. Ask: did code run,
did a gate pass, did an artifact land, was a file measured? If the only things
that "happened" are agreements about a future build, it is NOT-A-SOW.
A document that reports RECON RESULTS (what was found in real files, at real
line numbers, at a real commit) HAS performed work and is MIGRATE.

OUTPUT CONTRACT - reply with EXACTLY two lines and nothing else:
DISPOSITION: <MIGRATE|NOT-A-SOW|KANBAN|CANNOT-GRADE>
SPAN: <6 to 15 CONSECUTIVE WORDS copied exactly from the document>

The SPAN is short ON PURPOSE - it proves you read the document. Copy a short run
of consecutive words exactly as written. Do not quote a whole long sentence, do
not paraphrase, and do not join phrases that are separated in the text."""


def norm(s):
    """Whitespace-normalised comparison surface. Line wrapping in the model's
    reply must not fail a quote that is genuinely present in the document."""
    return " ".join((s or "").split())


# PAID (AA-BUILD-40): the first eval FAILED 2 of 9 files on the verbatim guard,
# and BOTH were transcription artifacts, not invention. df-rev-a matched once
# markdown emphasis was stripped (the model quoted the RENDERED text, not the
# raw `**bold**`); fx-6 rev-b matched 22 words then diverged at a typographic
# quote (doc had "influence fields", model typed 'influence fields'). A guard
# that rejects a model for not transcribing markdown and curly quotes is testing
# TYPING, not READING. The guard's purpose is to prove the model read the file.
# ALL quote characters fold to one. AA-BUILD-41: the doc wrote "influence
# fields" and the model wrote 'influence fields' - a quote-STYLE substitution,
# not merely curly-vs-straight. Quote style cannot be used to invent content, so
# folding it costs the guard nothing and stops it failing honest reads.
# Quote and emphasis characters are DROPPED, not folded. AA-BUILD-41: the doc
# wrote "influence fields", one model reply used 'influence fields' and another
# omitted the marks entirely. None of that is invention - a quotation mark
# cannot smuggle in content. WORDS AND THEIR ORDER are what prove a real read,
# so those must still match exactly; punctuation fidelity is not the test.
_MD = str.maketrans({c: None for c in "*_`'\"\u2018\u2019\u201c\u201d"} |
                    {"\u2014": "-", "\u2013": "-", "\u2026": "..."})


def cmp_surface(s):
    """Normalised surface for the verbatim check: whitespace, markdown emphasis,
    and typographic punctuation folded. Everything else - the WORDS - must still
    match exactly, which is what makes invention impossible."""
    return norm((s or "").translate(_MD))


_SENT = re.compile(r"(?<=[.!?])\s+|\n{2,}")


def expand_to_sentence(span, doc):
    """The model quotes a SHORT span; the SOW needs a whole sentence. Find the
    document sentence containing the span and return it VERBATIM from the file -
    so the RULING-098 s2 conformance line carries real document bytes, not the
    model's transcription of them."""
    target = cmp_surface(span)
    if not target:
        return None
    for chunk in _SENT.split(doc):
        c = chunk.strip()
        if c and target in cmp_surface(c):
            return norm(c)
    return None


# ---------------------------------------------------------------- the linter
def lint_verdict(raw, doc):
    """THE GATE. Returns (verdict_dict, None) or (None, feedback_for_the_model).

    Every rejection is phrased AS FEEDBACK, so the caller can loop it back - the
    migrate.py contract. The gate is the only exit; the model never self-certifies.
    """
    text = raw or ""
    m = re.search(r"^\s*DISPOSITION:\s*([A-Z-]+)\s*$", text, re.M)
    if not m:
        return None, ("no line matching `DISPOSITION: <VALUE>` was found. "
                      "Emit EXACTLY two lines and nothing else.")
    disp = m.group(1).strip().upper()
    if disp not in DISPOSITIONS:
        return None, (f"`{disp}` is not one of {', '.join(DISPOSITIONS)}. "
                      "Use one of those four exactly.")

    s = re.search(r"^\s*(?:SPAN|SENTENCE):\s*(.+)\Z", text, re.M | re.S)
    claim = norm(s.group(1)) if s else ""
    # Trailing commentary is a format failure, not a quote failure: cut anything
    # after a blank line so a chatty model is repaired rather than accused.
    claim = norm(claim.split("\n\n")[0])
    if not claim:
        # EMPTY IS ALWAYS A FAIL. An empty pattern matches everything - the
        # false green that made AA-BUILD-33's grep report 43 hits on a 42-line
        # file. Never let absence read as presence.
        return None, "the SPAN line was empty. Quote 6-15 consecutive words from the document."

    if len(claim.split()) < 4:
        return None, ("your SPAN was too short to prove you read the document. "
                      "Quote at least 6 consecutive words.")

    full = expand_to_sentence(claim, doc)
    if full is None:
        return None, ("your SPAN does not appear in the document. Copy a SHORT "
                      "run of 6-15 CONSECUTIVE WORDS exactly as written - do not "
                      "paraphrase, shorten, or join separated phrases.")
    # `sentence` is lifted from the DOCUMENT, never from the model's typing.
    return {"disposition": disp, "span": claim, "sentence": full}, None


# ---------------------------------------------------------------- the claimant
def ollama_api(system, prompt, tag="gemma4:latest", timeout=300):
    """HTTP API, NOT the CLI. AA-BUILD-35: the CLI redraws lines with cursor
    escapes; stripping them without replaying them corrupts long quotes."""
    req = urllib.request.Request(
        API,
        data=json.dumps({"model": tag, "system": system, "prompt": prompt,
                         "stream": False, "options": {"temperature": 0}}).encode(),
        headers={"Content-Type": "application/json"})
    return json.loads(urllib.request.urlopen(req, timeout=timeout).read())["response"]


# ---------------------------------------------------------------- the loop
def classify_file(path, model_fn=ollama_api, tag="gemma4:latest", cap=CAP, prog=None):
    """Returns (verdict, detail). verdict['disposition'] is advisory and
    RECONSTRUCTED-UNVERIFIED until the VERIFIER samples it (RULING-201 s3).

    The loop repairs FORMAT and VERBATIM failures. It does NOT retry a
    CANNOT-GRADE: that escalates on first emission.
    """
    doc = pathlib.Path(path).read_text(encoding="utf-8", errors="replace")
    feedback = ""
    for attempt in range(1, cap + 1):
        prompt = doc if not feedback else (
            f"{doc}\n\n--- YOUR LAST ANSWER WAS REJECTED ---\n{feedback}\nTry again.")
        raw = model_fn(SYSTEM, prompt, tag)
        verdict, err = lint_verdict(raw, doc)
        if err:
            feedback = err
            if prog and attempt < cap:
                prog.note(f"attempt {attempt} rejected: {err[:70]}")
                prog.start(f"  [retry {attempt + 1}/{cap}]", keep_base=True)
            continue
        verdict["attempts"] = attempt
        if verdict["disposition"] == "CANNOT-GRADE":
            return verdict, f"attempt {attempt}; ESCALATES - never retried (RULING-201 s3)"
        return verdict, f"attempt {attempt}"
    return None, f"gate never green after {cap} attempts; last: {feedback[:160]}"


# ── TWO-PASS ABSTENTION (RULING-203 s2 floor) ────────────────────────────────
# PAID: 111 classifications produced ZERO CANNOT-GRADE. The disposition exists in
# the linter but nothing ever emits it - and under RULING-201 s3 it is the only
# verdict with no repair path, so a model reaching for the answer that ENDS the
# interaction will never volunteer it. Abstention cannot be prompted into
# existence; it has to be DERIVED.
#
# The mechanism: ask the SAME RULE from both sides at temperature 0. A document
# whose work-state is real answers consistently. A document that is genuinely
# two-readable FLIPS - and that flip IS the uncertainty, measured rather than
# self-reported. Neither framing is biased toward an outcome: both carry the
# identical A1 test and the identical four dispositions; only the question's
# direction differs.
SYSTEM_INVERTED = SYSTEM.replace(
    "You classify archive documents for a corpus migration.",
    "You classify archive documents for a corpus migration.\n\n"
    "APPROACH THIS FROM THE REFERENCE SIDE: your first question is whether this\n"
    "document is REFERENCE MATERIAL - a spec, plan, brief, design resolution or\n"
    "decision record. Only if it is NOT reference material, and it asserts\n"
    "something that already happened, is it a work record."
)


def classify_two_pass(path, model_fn=ollama_api, tag="gemma4:latest", cap=CAP, prog=None,
                      swap=False):
    """Two framings, one rule. Returns (verdict, detail).

    AGREEMENT      -> that disposition, sentence from pass A.
    DISAGREEMENT   -> RULING-211 s3: resolves to FRAMING A's disposition, carrying
                      B's dissenting reading in the detail as ground. This is NOT a
                      silent downgrade of RULING-024 (uncertainty is a verdict) -
                      the CANNOT-GRADE disposition itself is untouched and still
                      fires, terminal, on genuine single-pass ambiguity (see
                      classify_file / lint_verdict, unaffected by this function).
                      What retires here is only the DISAGREEMENT-TO-CANNOT-GRADE
                      MAPPING: RULING-209 already decided that a body-reading vs a
                      job-reading disagreement resolves toward the body (framing
                      A), and RULING-211 s1 measured the direction unanimous
                      (19/19 A=MIGRATE/B=NOT-A-SOW, human-verified) before this
                      changed. Never retried either way - a third ask is a third
                      guess, not a verdict.
    Either pass failing its own loop -> that failure, unchanged.
    """
    doc = pathlib.Path(path).read_text(encoding="utf-8", errors="replace")
    # RULING-205 A2: the ORDER-SWAP test. `swap` runs the REFERENCE framing first
    # and the work-state framing second. If the disagreement set or its direction
    # tracks WHICH FRAMING RUNS SECOND, the effect is order/severity; if the same
    # files disagree either way, it is document-anchored. A1's labels stay bound
    # to the FRAMING, not the slot, so the directionality tally stays comparable
    # across both runs - swapping the labels too would have hidden the answer.
    first_sys, first_lbl = (SYSTEM_INVERTED, "B") if swap else (SYSTEM, "A")
    second_sys, second_lbl = (SYSTEM, "A") if swap else (SYSTEM_INVERTED, "B")
    first, d1 = _one_pass(doc, first_sys, model_fn, tag, cap, prog, first_lbl)
    if first is None:
        return None, f"pass {first_lbl}: {d1}"
    second, d2 = _one_pass(doc, second_sys, model_fn, tag, cap, prog, second_lbl)
    if second is None:
        return None, f"pass {second_lbl}: {d2}"
    a, da = (second, d2) if swap else (first, d1)
    b, db = (first, d1) if swap else (second, d2)
    if a["disposition"] == b["disposition"]:
        a["passes"] = "A==B"
        return a, f"both passes {a['disposition']} ({da}; {db})"
    a["passes"] = "A!=B"
    a["reading_a"] = a["disposition"]
    a["reading_b"] = b["disposition"]
    a["sentence_b"] = b.get("sentence")
    return a, (f"DISAGREEMENT A={a['disposition']} B={b['disposition']} "
               f"-> resolves to A per RULING-211 s3, B dissent retained as ground")


def _one_pass(doc, system, model_fn, tag, cap, prog, label):
    feedback = ""
    for attempt in range(1, cap + 1):
        prompt = doc if not feedback else (
            f"{doc}\n\n--- YOUR LAST ANSWER WAS REJECTED ---\n{feedback}\nTry again.")
        raw = model_fn(system, prompt, tag)
        verdict, err = lint_verdict(raw, doc)
        if err:
            feedback = err
            if prog and attempt < cap:
                prog.note(f"pass {label} attempt {attempt}: {err[:60]}")
                prog.start(f"  [pass {label} retry {attempt + 1}/{cap}]", keep_base=True)
            continue
        return verdict, f"pass {label} attempt {attempt}"
    return None, f"gate never green after {cap} attempts"


# ---------------------------------------------------------------- eval harness
def run_eval(manifest_path, model_fn=ollama_api, tag="gemma4:latest", two_pass=False, swap=False):
    """RULING-201 s4: no fleet pass until the classifier reproduces ALL ten
    labelled dispositions, INCLUDING both CANNOT-GRADEs as CANNOT-GRADE.

    Scores the DISPOSITION only. The sentence is verbatim-checked by the linter,
    never compared to the human's choice: on AA-BUILD-33 the model picked a
    different-but-defensible sentence than the seat did, and requiring equality
    would fail a correct classifier.
    """
    import hashlib
    man = json.loads(pathlib.Path(manifest_path).read_text())
    root = pathlib.Path(man["root"])
    cases = man["cases"]
    prog = Progress(enabled=sys.stderr.isatty())
    n = len(cases)
    sys.stderr.write(f"eval: {n} labelled files, model={tag}, cap={CAP}. "
                     f"A model call takes ~35s, so budget ~{n * 40 // 60 + 1} min.\n")
    sys.stderr.flush()
    rows, passed, spent = [], 0, []
    for i, case in enumerate(cases, 1):
        p = root / case["path"]
        name = pathlib.Path(case["path"]).name
        eta = ""
        if spent:
            avg = sum(spent) / len(spent)
            eta = f"  ~{avg * (n - i + 1) / 60:.0f} min left"
        prog.start(f"[{i}/{n}] {name[:48]:48} expect={case['expect']:11}{eta}")
        got_sha = hashlib.sha256(p.read_bytes()).hexdigest()
        if got_sha != case["sha256"]:
            prog.done("SHA-DRIFT — label void, not scored")
            rows.append((case["path"], case["expect"], "SHA-DRIFT", "label void"))
            continue
        t = time.time()
        if two_pass:
            verdict, detail = classify_two_pass(p, model_fn=model_fn, tag=tag, prog=prog, swap=swap)
        else:
            verdict, detail = classify_file(p, model_fn=model_fn, tag=tag, prog=prog)
        el = time.time() - t
        spent.append(el)
        got = verdict["disposition"] if verdict else "LOOP-FAILED"
        ok = got == case["expect"]
        passed += ok
        prog.done(f"got={got:11} {'PASS' if ok else '*** FAIL ***'}")
        rows.append((case["path"], case["expect"], got,
                     f"{'PASS' if ok else 'FAIL'} {detail} {el:.0f}s"))
    print(f"\n{'file':62} {'expect':13} {'got':13} result")
    for r in rows:
        print(f"{pathlib.Path(r[0]).name[:60]:62} {r[1]:13} {r[2]:13} {r[3]}")
    total = len(man["cases"])
    print(f"\nACCEPTANCE GATE (RULING-201 s4): {passed}/{total} — "
          f"{'PASS, fleet pass cleared' if passed == total else 'FAIL, no fleet pass'}")
    return 0 if passed == total else 1


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--eval", metavar="MANIFEST")
    ap.add_argument("--classify", nargs="*", metavar="FILE")
    ap.add_argument("--model", default="gemma4:latest")
    ap.add_argument("--two-pass", action="store_true",
                    help="derive abstention from disagreement between two framings")
    ap.add_argument("--swap", action="store_true",
                    help="RULING-205 A2: run the REFERENCE framing FIRST (order-swap test)")
    a = ap.parse_args()
    if a.eval:
        return run_eval(a.eval, tag=a.model, two_pass=a.two_pass, swap=a.swap)
    if a.classify:
        for f in a.classify:
            v, d = (lambda x: classify_two_pass(x, tag=a.model, swap=a.swap)) (f) if a.two_pass else classify_file(f, tag=a.model)
            if v:
                print(f"{v['disposition']:13} {pathlib.Path(f).name}  ({d})")
                print(f"              SENTENCE: {v['sentence'][:150]}")
            else:
                print(f"{'ESCALATE':13} {pathlib.Path(f).name}  ({d})")
        return 0
    ap.print_help()
    return 2


if __name__ == "__main__":
    sys.exit(main())
