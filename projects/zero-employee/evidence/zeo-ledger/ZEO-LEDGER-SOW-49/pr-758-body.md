**R-41 merge bridge: the gate on this exact head.** The branch was built from `main` `319588fb`.

```
head: 90835727d96f79b6c89cebd7502cdb01cb912121
command: gmake verify (GNU Make 4.4.1; in a clean checkout; ZEO=<pin 54800dd4>, ZEO_RUNTIME_SOURCE=<clean zero-employee at 6f26535b>)
exit: 0
duration: 123 s
host: Mac-mini, native, no VM
last 20 lines:
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
{
  "message": "doctor: no changed SOW/ruling markdown",
  "ready": true
}
qualified Go corpus runtime: 6f26535b63460b25665f5b4ea17f1dcd72e05b35 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
make verify GREEN: every configured Go corpus gate passed
```
(The validator's WARN lines about historical number collisions are left out here; they appear on `main` too.)

---

**Daily records integration 2026-09-30.** Overdue: the last was PR 750 on 2026-09-27.

| Branch @ head | Added files | Lane | Add-only | SHA256SUMS | Credentials | Over 1 MB | Result |
|---|---|---|---|---|---|---|---|
| `records/zeo-ledger` @ `4f6aaa00` | 50 | ok | ok | ok | 0 | 0 | merged: `4822c80f` (SOW-38 to SOW-48) |
| `records/zeo-rt` @ `c1d7129a` | 41 | ok | ok | ok (one evidence dir without SHA256SUMS, a warning: ZEO-RT-SOW-65) | 0 | 0 | merged: `ebd84da4` |
| `records/pomar` @ `21ab8ba5` | 670 | ok | ok | ok | 0 | 0 | **left out:** the corpus check fails. `projects/pomar/evidence/pomar/POMAR-SOW-03/R-36-amendment-1-as-posted.md` still claims a ruling number (`ruling-collision`) |
| `records/zeoapp` @ `0737fe3b` | 435 | ok | ok | ok | 0 | 0 | **left out:** the corpus check fails. Two copies in `projects/zeoapp/briefs/`, of R-36 amendment 3 and of R-41, still claim ruling numbers |
| `records/zbs` @ `dc94b28f` | 358 | ok | ok | ok (ZBS-SOW-39 without SHA256SUMS, a warning) | 0 | **5** | **left out:** 5 files between 1.1 and 2.8 MB (4 PNGs, 1 PDF) |

**Candidate checks on this set:**
- per-file `zeo --commit-check` on the 21 added SOW and ruling files: all pass;
- `--commit-check-corpus`: 0 errors;
- `brief-check`: pass;
- `doctrine-check`: consistent.

Each merge's tree equals the one computed beforehand. No file is deleted. Only the generated `STATE.md` (`5a6314c0`) and `ruling-index.md` (`90835727`) are modified, both by the pinned `zeo` 54800dd4.

**The three left-out streams are told on their threads what to fix,** and they come in the next integration. R-42's filing (elders' r13 §2) follows as its own small PR.

**Size:** 91 added files. This PR takes an R-32c slot.

**Ready for your merge at `90835727`.** ZEO-LEDGER doesn't merge, approve or enable auto-merge (R-36f).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01RJRVC1FMyFA1Cpckq8ukWy
