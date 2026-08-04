#!/usr/bin/env python3
# PROVES: the disposition and migration state of EVERY file in a scoped
#         migration worklist, as a resumable batch with a checkpoint, an
#         escalation queue, and a per-batch summary - the RULING-201 s5(1)
#         batch driver.
# PAID-FAILURE: ARCHIVE-ARCH SOW-20 (the seat hand-ran the per-file engine for a
#         session) and AA-CENSUS-44, where a hand-rolled `xargs -d` pipeline
#         failed instantly on BSD xargs, sent its error to a redirected stderr,
#         and rendered as SILENCE - and its glob swept 274 files when the
#         chartered RUN is 106 (RULING-098 s3). A driver owns scope and
#         reporting so neither is re-improvised per invocation.
# proven-at: sovereignagents/org@0cc02f6
#
# USAGE:
#   python3 migration-driver.py --root <org> --census        # classify only, writes NOTHING
#   python3 migration-driver.py --root <org> --limit 5       # classify + migrate the easy ones
#   python3 migration-driver.py --root <org> --resume        # continue from the checkpoint
#
# ROUTING (the divide-and-conquer ladder):
#   MIGRATE                -> ollama writes frontmatter via sow-lint --migrate
#   NOT-A-SOW | KANBAN     -> ESCALATION QUEUE (human picks lifecycle/status)
#   CANNOT-GRADE           -> ESCALATION QUEUE, never retried (RULING-201 s3)
#   LOOP-FAILED at cap 5   -> ESCALATION QUEUE
# Nothing is written to a file the classifier did not call MIGRATE.

import argparse, collections, importlib.util, json, pathlib, subprocess, sys, time

HERE = pathlib.Path(__file__).resolve().parent
_spec = importlib.util.spec_from_file_location("gc", HERE / "genre-classifier.py")
gc = importlib.util.module_from_spec(_spec); _spec.loader.exec_module(gc)

CHECKPOINT = "migration-checkpoint.json"
QUEUE = "migration-escalations.json"

# RULING-098 s3: the RUN is the 106 pre-schema files in 16 named ducktyper stream
# dirs. The 173 Class-A files in MIXED dirs are a FINDING (SOW-18 s4), not this
# charter's work, and the 29 flat files belong to another program. Scope is a
# DECLARED LIST, never a glob - AA-CENSUS-44 swept 274 files with a glob.
RUN_DIRS = ["hud", "platform", "spokenform", "seam", "phase-dg", "T-10", "d1",
            "d2", "T-6", "notation-text", "materializer-split",
            "directional facing", "fx-6", "LS-00", "T-5", "render-quality"]


def is_class_a(p):
    try:
        first = p.read_text(encoding="utf-8", errors="replace").split("\n", 1)[0]
    except Exception:
        return False
    return first.strip() != "---"


def worklist(root):
    base = pathlib.Path(root) / "projects/ducktyper/sow"
    out = []
    for d in RUN_DIRS:
        for f in sorted((base / d).glob("*.md")):
            if is_class_a(f):
                out.append(f)
    return out


def load(root, name, default):
    p = pathlib.Path(root) / "tools/stream-instruments" / name
    return json.loads(p.read_text()) if p.exists() else default


def save(root, name, obj):
    p = pathlib.Path(root) / "tools/stream-instruments" / name
    p.write_text(json.dumps(obj, indent=2))


def do_migrate(path, root):
    """Delegates to the SHIPPED engine (RULING-049: copy/reference, never
    rebuild). Its own loop, cap, parse-verify and gate apply unchanged."""
    r = subprocess.run(["sow-lint", "--migrate", str(path)],
                       capture_output=True, text=True, cwd=root, timeout=900)
    head = (r.stdout or r.stderr).strip().splitlines()
    return head[0] if head else f"no output (rc={r.returncode})"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", required=True)
    ap.add_argument("--census", action="store_true", help="classify only, write nothing")
    ap.add_argument("--scope", action="store_true",
                    help="print the worklist and EXIT - no model calls at all")
    ap.add_argument("--limit", type=int, default=0, help="stop after N files")
    ap.add_argument("--resume", action="store_true")
    ap.add_argument("--model", default="gemma4:latest")
    a = ap.parse_args()
    root = pathlib.Path(a.root).resolve()

    files = worklist(root)
    if a.scope:
        # PAID (AA-BUILD-45): `--limit 0` reads as "a limit of zero" but means
        # "no limit", so a scope check launched the full 101-file run. A dry
        # scope check is its own flag that prints and EXITS.
        print(f"worklist: {len(files)} Class-A files in {len(RUN_DIRS)} chartered dirs")
        for d_ in RUN_DIRS:
            n = sum(1 for f in files if f.parent.name == d_)
            print(f"   {n:>3}  {d_}")
        return 0
    ck = load(root, CHECKPOINT, {}) if a.resume else {}
    todo = [f for f in files if str(f.relative_to(root)) not in ck]
    if a.limit:
        todo = todo[:a.limit]

    mode = "CENSUS (writes nothing)" if a.census else "MIGRATE"
    print(f"worklist: {len(files)} Class-A in {len(RUN_DIRS)} chartered dirs "
          f"| done already: {len(ck)} | this run: {len(todo)} | mode: {mode}",
          file=sys.stderr, flush=True)

    prog = gc.Progress(enabled=sys.stderr.isatty())
    spent, tally = [], collections.Counter()
    for i, f in enumerate(todo, 1):
        rel = str(f.relative_to(root))
        eta = f"  ~{sum(spent)/len(spent)*(len(todo)-i+1)/60:.0f}m left" if spent else ""
        prog.start(f"[{i}/{len(todo)}] {f.name[:46]:46}{eta}")
        t = time.time()
        verdict, detail = gc.classify_file(f, tag=a.model, prog=prog)
        disp = verdict["disposition"] if verdict else "LOOP-FAILED"
        rec = {"disposition": disp, "detail": detail,
               "sentence": verdict.get("sentence") if verdict else None,
               "span": verdict.get("span") if verdict else None}
        if disp == "MIGRATE" and not a.census:
            rec["migrate"] = do_migrate(f, root)
        ck[rel] = rec
        tally[disp] += 1
        spent.append(time.time() - t)
        prog.done(f"{disp:12} {rec.get('migrate','')}")
        save(root, CHECKPOINT, ck)              # checkpoint EVERY file: a 90-min
                                                # run must survive a Ctrl-C.
    queue = {k: v for k, v in ck.items() if v["disposition"] != "MIGRATE"}
    save(root, QUEUE, queue)

    print(f"\n{'disposition':16} count")
    for k, v in tally.most_common():
        print(f"{k:16} {v}")
    auto = tally['MIGRATE']; hard = sum(tally.values()) - auto
    print(f"\nSPLIT this run: {auto} automatable / {hard} to the human queue")
    print(f"escalation queue: {len(queue)} files -> tools/stream-instruments/{QUEUE}")
    print(f"checkpoint:       {len(ck)}/{len(files)} -> tools/stream-instruments/{CHECKPOINT}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
