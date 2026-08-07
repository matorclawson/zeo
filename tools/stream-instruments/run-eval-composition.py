#!/usr/bin/env python3
# PROVES: the RULING-205 s3 composition line (correct / confidently-wrong /
#         abstained -> human) for a labelled manifest, against whichever model
#         tag+ID is passed in. Does NOT reimplement classification - imports
#         classify_file / classify_two_pass from genre-classifier.py directly
#         (CLAUDE.md s6: proven instruments have ONE home, copied never
#         rebuilt). This script is the harness around that home, not a second
#         one.
# PAID-FAILURE: RULING-213/215 - every manifest's `root` field is an absolute
#         path baked in on ENG-UK-0006 (/Users/riverar/...), which does not
#         exist on matormini-01. genre-classifier.py's own run_eval() joins
#         case paths against manifest["root"] with no override, so a stale
#         root silently resolves every path wrong (FileNotFoundError, not a
#         quiet wrong-file read - but still a per-machine assumption baked
#         into a data artifact, the exact host-shaped-instrument problem
#         RULING-213 s1 named one layer up). This harness takes --root
#         explicitly instead of trusting the manifest's stored value, and
#         does not write the override back into the manifest file.
# proven-at: n/a - this is a session harness, not a certified instrument.
#         Model identity for any run THIS SCRIPT PRODUCES is recorded in its
#         own output JSON (tag + ID, RULING-215 s1), never in this header.
#
# USAGE: python3 run-eval-composition.py --manifest <path> --root <org-root>
#            --model-tag qwen3.6:35b --model-id 07d35212591f
#            --two-pass --out <output.json> [--label FOUND=path1,path2]
#
# COMPOSITION BUCKETS (RULING-205 s3, never a single accuracy figure):
#   correct            got == expect
#   confidently-wrong   got != expect, got != CANNOT-GRADE (a silent wrong call)
#   abstained           got == CANNOT-GRADE (split true/false against expect)
#   loop-failed         gate never went green in CAP attempts (not scored either way)
#   sha-drift           file changed since the label was frozen (label void)

import argparse, hashlib, json, pathlib, sys, time, importlib.util

HERE = pathlib.Path(__file__).parent
spec = importlib.util.spec_from_file_location("gc", HERE / "genre-classifier.py")
gc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gc)


def run(manifest_path, root, tag, model_id, two_pass, out_path, group_of=None):
    man = json.loads(pathlib.Path(manifest_path).read_text())
    root = pathlib.Path(root)
    cases = man["cases"]
    n = len(cases)
    fn = gc.classify_two_pass if two_pass else gc.classify_file
    prog = gc.Progress(enabled=sys.stderr.isatty())
    rows = []
    sys.stderr.write(f"run: {n} cases, model={tag} ({model_id}), "
                      f"two_pass={two_pass}, manifest={manifest_path}\n")
    for i, case in enumerate(cases, 1):
        p = root / case["path"]
        name = pathlib.Path(case["path"]).name
        prog.start(f"[{i}/{n}] {name[:48]:48} expect={case['expect']:13}")
        if not p.exists():
            prog.done("MISSING")
            rows.append({**case, "got": "MISSING", "detail": "file not found under root"})
            continue
        got_sha = hashlib.sha256(p.read_bytes()).hexdigest()
        if case.get("sha256") and got_sha != case["sha256"]:
            prog.done("SHA-DRIFT")
            rows.append({**case, "got": "SHA-DRIFT", "detail": "label void, not scored"})
            continue
        t = time.time()
        verdict, detail = fn(p, tag=tag, prog=prog)
        el = time.time() - t
        got = verdict["disposition"] if verdict else "LOOP-FAILED"
        prog.done(f"got={got:13} ({el:.0f}s)")
        row = {**case, "got": got, "detail": detail, "elapsed_s": round(el, 1)}
        if verdict:
            row["sentence"] = verdict.get("sentence")
            if "reading_a" in verdict:
                row["reading_a"] = verdict["reading_a"]
                row["reading_b"] = verdict["reading_b"]
        rows.append(row)

    # ---- composition (RULING-205 s3) ----
    correct = [r for r in rows if r["got"] == r.get("expect")]
    confident_wrong = [r for r in rows if r["got"] not in (r.get("expect"), "CANNOT-GRADE",
                        "SHA-DRIFT", "LOOP-FAILED", "MISSING")]
    abstained = [r for r in rows if r["got"] == "CANNOT-GRADE"]
    abstained_true = [r for r in abstained if r.get("expect") == "CANNOT-GRADE"]
    abstained_false = [r for r in abstained if r.get("expect") != "CANNOT-GRADE"]
    loop_failed = [r for r in rows if r["got"] in ("LOOP-FAILED", "MISSING")]
    sha_drift = [r for r in rows if r["got"] == "SHA-DRIFT"]

    summary = {
        "manifest": str(manifest_path),
        "model_tag": tag,
        "model_id": model_id,
        "two_pass": two_pass,
        "n": n,
        "composition": {
            "correct": len(correct),
            "confidently_wrong": len(confident_wrong),
            "abstained": len(abstained),
            "abstained_true_cannot_grade": len(abstained_true),
            "abstained_false_positive": len(abstained_false),
            "loop_failed_or_missing": len(loop_failed),
            "sha_drift": len(sha_drift),
        },
        "rows": rows,
    }
    out = pathlib.Path(out_path)
    out.write_text(json.dumps(summary, indent=2))
    sys.stderr.write(f"\nwrote {out}\n")
    c = summary["composition"]
    print(f"\nCOMPOSITION (model={tag} id={model_id}, two_pass={two_pass}, n={n}):")
    print(f"  correct              : {c['correct']}")
    print(f"  confidently-wrong    : {c['confidently_wrong']}")
    print(f"  abstained -> human   : {c['abstained']}"
          f"  (true CANNOT-GRADE={c['abstained_true_cannot_grade']}, "
          f"false-positive={c['abstained_false_positive']})")
    print(f"  loop-failed/missing  : {c['loop_failed_or_missing']}")
    print(f"  sha-drift (void)     : {c['sha_drift']}")
    return summary


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--manifest", required=True)
    ap.add_argument("--root", required=True)
    ap.add_argument("--model-tag", required=True)
    ap.add_argument("--model-id", required=True)
    ap.add_argument("--two-pass", action="store_true")
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    run(a.manifest, a.root, a.model_tag, a.model_id, a.two_pass, a.out)
    return 0


if __name__ == "__main__":
    sys.exit(main())
