"""Calibration and the spend rule for the 10-19 class (Ch 11). Pure Python, no key, no network.
A prediction is (p, outcome): p is the stated probability of "yes", outcome is 1 if yes was right."""

def brier(preds):
    """Mean squared gap between p and the outcome. 0 is perfect; always saying 0.5 scores 0.25."""
    return sum((p - y) ** 2 for p, y in preds) / len(preds)

def reliability(preds, bins=5):
    """One row per probability bin: how many, the mean stated p, the share that was actually yes."""
    rows = []
    for b in range(bins):
        lo, hi = b / bins, (b + 1) / bins
        got = [(p, y) for p, y in preds if lo <= p < hi or (b == bins - 1 and p == 1.0)]
        if got:
            rows.append({"bin": f"{lo:.1f}-{hi:.1f}", "n": len(got),
                         "said": round(sum(p for p, _ in got) / len(got), 3),
                         "was": round(sum(y for _, y in got) / len(got), 3)})
    return rows

def may_act_alone(p, cents, base=0.80, per_dollar=0.01, ceiling=0.99):
    """The agent acts alone only if p clears a bar that rises with the amount. Else it asks."""
    bar = min(ceiling, base + per_dollar * (cents / 100) / 10)
    return p >= bar
