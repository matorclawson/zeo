# one-time recorder for Thursday 2026-10-29 (zbs-SOW-141): runs ProfRod's crash lab (his unchanged module, his owned-child SIGKILL) 3 times per crash point on this Mac and records the results. No key, no network, no hosted call. Kills only the temporary child the lab starts.
import json, os, platform, sys, time, datetime
HERE = os.path.dirname(os.path.abspath(__file__))
LAB = "/Volumes/ZeoWork/zbs/class-1019/incoming/profrod/bound-zbs-SOW-141-ffcda0c7b0e6/source/shows/profrod/lessons"
sys.path.insert(0, LAB)
os.environ["BOOK_ROOT"] = os.path.join(HERE, "book-root")
import itam_1029_recovery as r
out = {"recorded_utc": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"), "python": sys.version.split()[0],
       "platform": platform.system() + " " + platform.machine(), "lab_commit": "ffcda0c7b0e68ece5f590ca98e13aa8e07e41ea7",
       "duplicate_counterexample_effects": r.duplicate_counterexample(), "crash_runs": []}
for i in range(1, 4):
    for phase in ("before_commit", "after_commit"):
        t = time.time(); res = r.crash_demo(phase); res["run"] = i; res["seconds"] = round(time.time() - t, 2)
        out["crash_runs"].append(res); print(i, phase, res["owned_child_killed_by_SIGKILL"], res["effects_after_recovery"], res["stock_after_recovery"])
json.dump(out, open(os.path.join(HERE, "recorded-thu29", "crash-runs.json"), "w"), indent=1)
