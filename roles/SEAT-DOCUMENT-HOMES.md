# SEAT DOCUMENT HOMES — where Principal and Steward documents live

> Created 2026-08-31 under Operator directive, after Principal execution briefs
> were found filed in a WORK repository (zero-employee PR #34) where the Principal
> seat could not govern them. Rule of thumb that decides every future case:
> **work repos hold work; the org corpus holds governance. If a seat authored it
> as a seat, it lives here.**

## The two homes, per project

| Home | Owner | Contents |
| --- | --- | --- |
| `projects/<p>/briefs/` | **Principal** | Execution briefs, decision packets, acceptance rationales, disposition memos — the Principal's working documents. |
| `projects/<p>/strategy/` | **Steward** | Roadmaps and amendments, architecture direction, unit deferred-obligation ledgers, non-goals registers — the long-view documents (`roles/BOOT-STEWARD.md`). |

Related existing homes, unchanged: `projects/<p>/ruling/` (binding decisions),
`projects/<p>/sow/` (work-state), `projects/<p>/design/` (design memos),
`projects/<p>/handover/` (seat memories, seating packets, estates such as
`principal-trace/`).

## Rules

1. **Reachability is the point.** A Principal on a sessionless runtime (Codex)
   must find its documents by convention, not by archaeology. One path per seat
   per project, always the same.
2. **Documents are seat-owned, envelope-free.** These are working documents, not
   messages; no envelope needed IN the files. Decisions extracted from them still
   travel as enveloped durable messages that CITE the brief.
3. **Briefs and strategy documents bind nobody by themselves.** They become
   operative through decisions (Principal) or rulings; a brief is to a decision
   what a design memo is to an implementation.
4. **Migration provenance stays in git.** When a misfiled document moves here,
   the commit records the source repo, exact head, and SHA-256 of the bytes;
   the bytes themselves are not edited in transit.

## Scaffolded 2026-08-31

Both homes exist (with READMEs) for: zero-employee, ducktyper, sovereign-agent,
zeocore, zeo — and, in the org-profrodai corpus, profrod-site and
profrodai-website. First residents: the zero-employee Go execution briefs,
migrated from work-repo PR #34.
