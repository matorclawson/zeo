#!/usr/bin/env python3
"""Pre-registered statistic, v1. Usage: calibration_stat_v1.py LABELS.json SCORES.json [--exclude SHA]
LABELS: {"<source sha256>": "good"|"weak"}; SCORES: {"<source sha256>": number}. Pure; no network."""
import json, statistics, sys

LINE = 85


def classify(labels, scores, exclude=None):
    keys = sorted(k for k in labels if k != exclude)
    if set(keys) - set(scores):
        raise SystemExit("a labelled item has no score")
    good = [scores[k] for k in keys if labels[k] == "good"]
    weak = [scores[k] for k in keys if labels[k] == "weak"]
    if not good or not weak:
        raise SystemExit("need both good and weak items")
    pairs = [(g, w) for g in good for w in weak]
    auc = sum(1.0 if g > w else 0.5 if g == w else 0.0 for g, w in pairs) / len(pairs)
    tp = sum(s >= LINE for s in good)
    fp = sum(s >= LINE for s in weak)
    med_g, med_w = statistics.median(good), statistics.median(weak)
    # best line with FP = 0: pass share of good items above the highest weak score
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
            "median_good": med_g, "median_weak": med_w, "result": word}


if __name__ == "__main__":
    labels = json.load(open(sys.argv[1]))
    scores = json.load(open(sys.argv[2]))
    ex = sys.argv[4] if len(sys.argv) > 4 and sys.argv[3] == "--exclude" else None
    print(json.dumps(classify(labels, scores, ex), sort_keys=True))
