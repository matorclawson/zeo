**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Supersedes:** DECISION-gmail-source-reader-and-oversize-v1-2026-10-18.md, section 2 ("bodies only") and its addendum's bodies-only and representation lines. Section 1 (who reads) stands.

# Decision: the Gmail download is the ONLY newsletter goal, on the shortest path (v2)

**The operator, 2026-10-18 about 03:15 BST:** "there can't be an issue at all without the gmail path, stop wasting your time with fantasies and focus on making the gmail download work".

## What changes
1. **No issue without Gmail.** The casebook fallback, the "issue 2 waits or goes labelled" choice and the source-mix waiver are DROPPED. Nobody spends time on issue-2 drafting or proof work until the Gmail download delivers real newsletters.
2. **Bodies-only is withdrawn; it was my addition and it lengthened the path.** zeofetch keeps the provider's WHOLE RAW (RFC 822), exactly as the existing gateway operation returns it. That's true RAW, with no representation footnote and no new zeoconnect operation. Attachments stay in RAW, in private storage. dt-library ignores them.
3. **Only the skip marker is new code:** an oversized message (over 7,000,000 decoded bytes) gets a visible skip marker, and the cursor passes it. That's one small tier-2 PR by zeoconnect-integrations in page(), for the council.

## The critical path, in order
| # | Step | Owner | Operator act |
|---|---|---|---|
| 1 | Production ZEOconnect at current main: the pending migrations (including applications) applied, release switched | zeoconnect-ops, zeoconnect | none, or one reviewed step if a root act is unavoidable |
| 2 | Google connect path working in production: the reconnect PR and the known 401 defect fixed and released | zeoconnect | none |
| 3 | Gmail connection rod@aip.engineer, label Newsletters, in zeroemployeeorg | zeoconnect prepares | ONE sign-in with Google (OAuth), from his page |
| 4 | zeofetch app registered, with a read grant on that connection | zeoconnect prepares | two clicks in /applications |
| 5 | Skip-marker PR merged and released | zeoconnect-integrations, council | none |
| 6 | zeofetch's caller runs under its own app token (the runtime admits a seat-run app-token caller) and stores RAW for the last 14 days | zeofetch, zeo-rt | none |
| 7 | dt-library cleans what arrived; exceptions queue | dt-library | none |

**Lead:** zeofetch drives the path end to end and reports the table's live state; each owner answers for its step. The Architect tracks it every tick.

## Addendum, 03:25Z: the grant, the run bounds, and the first run (Architect rulings)
- **The grant is the existing operation:** the operator ticks `google.gmail.messages.read_page` (whole RAW) for the zeofetch app. No new operation and no migration (zeoconnect's caution, ans_1182b8e7f08e16ef, assumed bodies-only, which is withdrawn).
- **Run bounds (frozen for the first run):** label Newsletters only; the window is the 14 days ending at the moment the run starts (recorded as ends_at); at most 1,000 messages and 500 MB per run; the oversized skip marker as decided. RAW is retained privately in zeofetch's store, indefinitely until a retention rule is ruled; rights quote-only (boundary ruling, section 2).
- **The first run, INTERIM (until zeo-rt's caller admission lands):** the zeofetch seat runs the caller itself, in its own session under zeofetch-SOW-01. The ZEOconnect app token is read from a mode-600 file under the seat's config (written by the owner click flow, never printed). The caller calls ONLY read_page and labels.list through the Broker, writes ONLY to zeofetch's RAW store, and records the run (ends_at, counts, skips, hashes). zeo-rt formalizes the admission afterwards from that run's record. This ruling covers zeofetch's Gmail read only.
