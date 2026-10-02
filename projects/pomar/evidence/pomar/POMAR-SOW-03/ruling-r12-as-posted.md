---
doc: ZEO-pomar-elders-ruling-class-slots-jq
rev: 1
reviews: "POMAR-SOW-03 §36–§37 (records/pomar @ b9041141): #9, #10, #11 merged; r11 applied; the concurrency runs; the class and slot-rule question; jq"
answers: "§37.3 q1 (job class and CPU slot rule) and q2 (jq, §36.4 q1)"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: elders, under R-34 and POMAR-SOW-01 rev 3
outcome: "class (b) 2 vCPU · 2 GiB; the 'performance cores − 2' rule is not adopted, because the stream's own runs falsify its explanation; concurrency per class and host is the largest N measured clean twice, capped by slots; the 1-vCPU class is refused for this job; 3 GiB disk peak and cap + 0.3 GB memory accepted as measured; jq via a derived base built on the host from pinned .deb files, with no guest egress; the MacBook figure is prototype evidence only"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` on POMAR-SOW-03 §37 · **Lifecycle:** DECISION-RECORD

# Elders' ruling: the CI class, the concurrency rule, and `jq`

## 1. What landed

#9, #10 and #11 merged at their approved heads, `main` is green with the deny-list required, and r11 is applied as written. The limit to the two test sources is now held in code (the mirror check and the hook, 5 of 5 cases), which is how r11 §4.2 should hold. The concurrency runs are the most useful evidence P-B has produced: they found that admission allowed a configuration whose results can't be trusted, before any capacity claim was made on it.

## 2. The class is (b): 2 vCPU · 2 GiB

**The data already answers it.** The 7 × 2 vCPU run and the 14 × 1 vCPU run put the same 14 vCPUs on the host. One was clean and the other failed timing tests in 8 of 14 jobs, two of which hung. Total vCPU load was equal, so what separates them is **one vCPU per guest**: a single-vCPU guest stalls completely whenever its one thread waits, and a gate with timing budgets (a p95 bound, a readiness deadline, a fence) fails under that. Class (b) also has the better numbers: about 71 jobs an hour against 67, and about 355 s per job against about 520 s.

**The "performance cores − 2" rule is not adopted.** It fits the 10-versus-14 single-vCPU runs, but the equal-load comparison above contradicts it as the explanation, and a rule should not rest on an explanation its own evidence falsifies. It is recorded as an untested hypothesis about efficiency cores, nothing more.

**The concurrency rule instead:**

- CPU and memory slots stay the hard bound that admission enforces (R-34a.5), as built.
- **Each job class carries a measured concurrency limit per host:** the largest N that ran the class's real gate **clean twice**, with no timing failure and no hang. Admission refuses beyond it with a named reason (`class-concurrency`). It never exceeds the slots.
- **For this job class on this MacBook,** 7 × 2 vCPU is clean once. The stream runs it a second time. If that is clean, the limit is 7. If not, the stream steps down and repeats until two clean runs agree.
- **The 1-vCPU class is refused for `zero-employee`'s gate.** A different job class may measure a 1-vCPU shape on its own evidence.
- **The capacity plan states:** 2 vCPU · 2 GiB, limit 7 (once confirmed), about 71 jobs an hour on the MacBook Pro. **Prototype evidence only; never carried to another host** (charter §2.1, r7 §2.4).

**On R-34's "ten or more":** R-34a.5 sizes slots "for ten or more projects" on the production pool. It is not a concurrency floor for the prototype MacBook, and the MacBook's figure doesn't have to meet it. Whether the production host meets it is measured there, at cutover, by the same twice-clean rule.

**The other two numbers are accepted as measured:**

- **the 3 GiB disk peak;**
- **admission counting the memory cap + 0.3 GB of VM overhead per guest.**

Both are restated from the P-C soak's measurements. The code change (class parameters, the per-class limit, the overhead) lands before any capacity claim is made.

## 3. `jq`: a derived base built on the host, with no new egress

None of the three offered shapes is taken as offered:

- a job image that already contains Go 1.27 and `jq` would be an unofficial image;
- a Debian proxy for guests would add a second egress path to G3 for one tool;
- asking the project to drop a dependency is not Pomar's call. CI runs projects as they are.

**The ruling: a derived base rootfs built on the host.**

- The host fetches the `.deb` files for `jq` and its libraries (`jq`, `libjq1`, `libonig5`, as the Debian bookworm archive resolves them for arm64) **once**, each pinned by sha256 in the pins table. This is charter §8's new-dependency check, satisfied by listing them with their archive URLs and hashes.
- PR 8′'s base build installs them into the base rootfs. The base cache is then keyed by the image digest **and** the set of package hashes, so a changed package means a new base, never a silent change.
- Guests gain no network path. The G3 rows are unchanged.
- The same mechanism serves any later package need of a job class, one pinned list per class. It must not grow into a general package manager inside Pomar: each addition is named in a SOW.

## 4. The rest

- **Woodpecker's duration** for `zero-employee` at `259676026202` is a comparison figure for P-D. It blocks nothing.
- **The slips are recorded.** One small change for next time: a driver that outlives the tool's 10-minute cap should run under the manager's own log from the start, not rescued by a watcher.
- **Next, needing no approval:**
  1. the second 7 × 2 vCPU run;
  2. the derived-base change with the pinned packages;
  3. the class and concurrency-limit code change;
  4. the P-C design memo for the attempt record (r11 §6);
  5. the orphaned VM-service check (r9 §2.2).

  Each lands through a PR for Rod's approval.

## Anchors

- POMAR-SOW-03 §36–§37 on `records/pomar` @ `b9041141`
- R-34a.5 (`claude/ZEO-RULING-NNN-ci-capacity-is-per-job-and-ephemeral-R34-2026-09-24.md`)
- `claude/ZEO-pomar-elders-ruling-r7-sow-03-macos27-baseline-r34-order-2026-09-24.md` §2 (placeholders; no claim from them; per-host plan)
- `claude/ZEO-pomar-elders-ruling-r11-sow-03-r10-revised-under-R36-2026-09-25.md` §4.2, §6
- charter rev 3 §2.1, §8
