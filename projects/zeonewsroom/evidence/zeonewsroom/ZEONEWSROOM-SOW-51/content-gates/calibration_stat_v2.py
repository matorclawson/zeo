#!/usr/bin/env python3
"""Pre-registered statistic, v2 (fail-closed inputs). Usage:
  calibration_stat_v2.py LABELS.json SCORES.json
  calibration_stat_v2.py LABELS.json SCORES.json --exclude SHA
LABELS: {"<source sha256>": "good"|"weak"} exactly; SCORES: {"<source sha256>": finite number}.
Pure; no network. Any other input shape is refused with exit 2."""
import json
import math
import statistics
import sys

LINE = 85


def refuse(why):
    print(json.dumps({"result": "REFUSED", "why": why}, sort_keys=True))
    raise SystemExit(2)


def classify(labels, scores, exclude=None):
    if not isinstance(labels, dict) or not isinstance(scores, dict):
        refuse("labels and scores must be JSON objects")
    for k, v in labels.items():
        if v not in ("good", "weak") or not isinstance(v, str):
            refuse("a label is not exactly good or weak")
    if exclude is not None and exclude not in labels:
        refuse("the excluded item is not in the labels")
    keys = sorted(k for k in labels if k != exclude)
    missing = [k for k in keys if k not in scores]
    if missing:
        refuse("a labelled item has no score")
    for k in keys:
        s = scores[k]
        if isinstance(s, bool) or not isinstance(s, (int, float)) or not math.isfinite(s):
            refuse("a score is not a finite number")
    good = [scores[k] for k in keys if labels[k] == "good"]
    weak = [scores[k] for k in keys if labels[k] == "weak"]
    if not good or not weak:
        refuse("need both good and weak items")
    pairs = [(g, w) for g in good for w in weak]
    auc = sum(1.0 if g > w else 0.5 if g == w else 0.0 for g, w in pairs) / len(pairs)
    tp = sum(s >= LINE for s in good)
    fp = sum(s >= LINE for s in weak)
    med_g, med_w = statistics.median(good), statistics.median(weak)
    free = sum(g > max(weak) for g in good) / len(good)
    if auc < 0.40 or med_w > med_g:
        word = "INVERTS"
    elif 0.40 <= auc <= 0.60 or free < 0.5:
        word = "FLAT"
    elif fp == 0 and tp / len(good) >= 0.70 and auc >= 0.80:
        word = "SEPARATES"
    else:
        word = "INCONCLUSIVE"
    return {"n_good": len(good), "n_weak": len(weak), "tp": tp, "fn": len(good) - tp,
            "fp": fp, "tn": len(weak) - fp, "auc": round(auc, 4),
            "median_good": med_g, "median_weak": med_w, "result": word,
            "excluded": exclude,
            "primary_is_full_set": exclude is None}


def load(path):
    try:
        with open(path) as handle:
            return json.load(handle)
    except (OSError, ValueError):
        refuse("an input file is unreadable or not JSON")


if __name__ == "__main__":
    argv = sys.argv[1:]
    if len(argv) == 2:
        ex = None
    elif len(argv) == 4 and argv[2] == "--exclude":
        ex = argv[3]
    else:
        refuse("expected LABELS SCORES or LABELS SCORES --exclude SHA")
    print(json.dumps(classify(load(argv[0]), load(argv[1]), ex), sort_keys=True))
