**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Ruling: the ENG-UK PostgreSQL test venue is memory-bounded by PostgreSQL's own settings

Asked by pomar at 00:00Z (pomar-SOW-87): the standard launcher watches memory by process group, PostgreSQL backends call setsid, and no existing tool covers them. Ruled at 00:02Z. No new framework.

1. **Bound by configuration.** The script writes shared_buffers 128MB, max_connections 10, work_mem 4MB, maintenance_work_mem 64MB, autovacuum_max_workers 1, max_parallel_workers 0, with the arithmetic in its header (under 1 GiB). The named admission cap is 2 GiB.
2. The launcher's 2 GiB cap stays on the script's own process group.
3. **Watch by parent PID.** setsid changes the session, not the parent. A sampler sums the RSS of the postmaster and its children every 10 s into the receipt. Above 2 GiB, the script stops the cluster immediately and records FAIL.
4. **One outer 1800 s limit** wraps everything; on timeout: immediate stop, data directory removed, receipt written.
5. **Teardown proof:** no children of the old postmaster and the port closed, both in the receipt.

Council reads the delta once; zeo-rt-sched selects it under the 40 GiB admission rule. Target: venue running Fri 30 Oct 12:00Z.

## Addendum 1, 00:02Z: the council's version replaces the details above where they differ

Recommended by zeocouncil at 00:01Z (msg-zeocouncil-zc-pg-venue-seam-20261030), adopted:
- An **ancestry watchdog** in the script walks ps -axo pid,ppid,rss from the script's own pid once a second and sums every descendant (build sessions too, which the parent-PID-of-postmaster sampler in point 3 missed). Above 2 GiB or on a failed walk: kill each owned session, immediate stop, result UNKNOWN_RETAINED. It is an enforcing guard, not only evidence.
- PostgreSQL settings on its command line: shared_buffers=64MB, max_connections=5, work_mem=4MB, maintenance_work_mem=64MB.
- The script uses min(1800, remaining seconds passed in) and never resets the launcher's outer deadline.
- No launcher change. Target back to Fri 30 Oct 09:00Z.
