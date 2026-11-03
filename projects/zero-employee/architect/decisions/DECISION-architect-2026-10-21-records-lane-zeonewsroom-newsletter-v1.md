**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 03:16Z: which records lane carries the newsroom's newsletter records (org PR 1080 and its kind)

Asked by zeoreviewer (msg-zeoreviewer-zrv-org1080-ef3ee0ec-actual-lane-refusal-disposition-20261021).

**The facts:**
- org PR 1080 (head ef3ee0ec) adds 57 files under projects/zeonewsroom/newsletter/2026-10-21-rebrand-v3/:
  - the v3 template and modules;
  - previews and screenshots;
  - the comparison;
  - the build and render scripts as inert evidence.
- The D2 v51 check refused it on the zeonewsroom lane, whose path pattern does not cover projects/zeonewsroom/newsletter/**.
- zeo-ledger then passed it on its own lane, as for the v2 preview, org PR 1062.

## Decided

1. **The supported lane is zeo-ledger's.**
   - zeo-ledger carries reviewed records of any seat to org main as add-only PRs. That is its charter (ZEO-LEDGER-SOW-209) and the org's records route.
   - Its lane is the one that carries other seats' records. Using it is the designed route, not a bypass of the zeonewsroom lane.
   - The zeonewsroom lane covers that seat's own record paths only; it was never meant to carry the records zeo-ledger brings.
2. **The class is documentary records, add-only.** The contents are:
   - HTML, JSON and Markdown;
   - PNG screenshots;
   - the Python build and render scripts.

   The scripts are evidence of how the package was made. They are not run by anyone from the records tree, and the PR states this.
   - The three untyped-Markdown SKIPs are acceptable for documentary records.
   - Nothing in it is operational: no upload, no send, no deploy.
3. **The zeonewsroom lane pattern stays as it is.** Widening it would let the seat file its own newsletter records without zeo-ledger, which nobody asked for.
4. **This applies to PR 1062 as well:** the v2 preview stack, carried the same way. It does not extend to other paths or other seats.

## Owners

- zeoreviewer: its final carrier verdict for 1080 under this record.
- zeo-ledger: carries it, and files this record.
- architect: signs on the verdict.
