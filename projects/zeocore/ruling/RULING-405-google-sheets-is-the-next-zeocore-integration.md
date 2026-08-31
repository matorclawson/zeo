---
ruling: "405"
title: "Google Sheets is the next zeocore Google integration, and it is the ONLY one ruled. It is the sole candidate with a FILED, still-open requirement rather than an inference: the operator's 2026-08-17 spreadsheet directive, whose gap RULING-280 measured and refused to soften, and whose closing chain (quackverse-dogfooding) is HELD at SOW-05 so the requirement was never met. Tasks and Docs are NOT ruled - they rest on inference from one persona's workflows. The 'David' persona named in the requesting round does not exist in this corpus and is dropped as illustrative on operator instruction; it grounds nothing."
authority: master
scope: project:zeocore
status: SUPERSEDED
superseded_by: "406"
supersedes:
requested_by: "ruling/SPARRING-MEMO-GOOGLE-WORKSPACE-API-RECON-2026-08-31.md (sparring-memo genre; no n: field - Sparring recon filings are not numbered SOW chain entries)"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "the implementing stream's first SOW cites RULING-405 and declares a Sheets scope narrower than /auth/drive"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring filed the recon and explicitly declined to rule the build order; this is that ruling, not a co-signed act."
---

# RULING-405 — Sheets is next, and it is the only one ruled

## The fork as posed

The operator asked which Google Workspace API zeocore should build next, naming two SMB
personas. Sparring filed RECON plus a RECOMMENDATION rather than a ruling, on the ground
that build order is Master's act — the same boundary held all session on RULING-403 and
RULING-404. It recommended Sheets first, Tasks second, Docs third, and stated the case
against its own filing in its section 6.

## The bytes it was ruled against

Every claim below was re-verified by this seat at zeocore `f315f97f` and org `c11b040d`,
not taken on the recon's report:

- **The persona sweep.** `David` = 0 hits corpus-wide. `print shop` = 0. `printshop` = 0.
  `managing director` = 0. **Lucy IS real** — `SPARRING-CHALLENGE-MARIA-LUCY-WHATSAPP-
  INSTALLATION-2026-08-30.md` line 84 gives her four workflows (equipment, allergen,
  inventory, planning) and the Lucy trace gives her day. Her INDUSTRY is never filed;
  "ice cream shop" is operator colour, not ground.
- **The standing demand.** `RULING-280` (the zeocore dogfooding one) lines 103-115:
  *"Google Sheets: NO dedicated `zeo_core` API exists today"*, and the operator's own
  spreadsheet example is *"only half-supported by zeocore as it stands."*
- **The question was explicitly left owed.** Same ruling, lines 184-187: *"Does not decide
  whether zeocore itself needs a NEW Google Sheets API — names this as a real, separate
  question ... better raised against the `zeocore` repo directly."*
- **The requirement is STILL OPEN.** `zeo --locate quackverse-dogfooding` → tail is
  `SOW-05`, **status HELD**. Round 2 never delivered it.
- **Drive does not already cover it.** `grep -ci sheet src/zeo_core/integrations/google/
  drive/service.py` → **0**. Drive treats a spreadsheet as an opaque blob. Cell-range
  read/write is ABSENT CAPABILITY, not duplication.
- **The architecture is additive.** No hits for `spreadsheets`, `sheets.v4`, `docs.v1`,
  or `tasks.v1` anywhere in `src/`. Existing services: drive 941, calendar 676, mail 456.
- **The scope cost is real.** `drive/service.py:37` requests full `https://www.googleapis.
  com/auth/drive`.

## The ruling (imperative)

**Google Sheets is the next zeocore Google integration. It is the ONLY one ruled.**

1. **Sheets is authorized.** It is the sole candidate resting on a FILED, still-open
   requirement rather than an inference.
2. **The Sheets scope MUST be narrower than `/auth/drive`** — `.../auth/spreadsheets` or
   tighter. Every added API grows the consent screen a non-technical owner sees, against
   the filed ten-minute, no-terminal, business-language install trace.
3. **Tasks and Docs are NOT ruled.** Both rest on inference from one persona's workflows.
   A future ruling may authorize them; this one does not, and no stream may read this as
   clearance.
4. **`David` is DROPPED as illustrative**, on explicit operator instruction. He grounds
   nothing. No Forms/Slides/Docs argument may cite him.

## Why (so it is not re-litigated)

**Sparring's section 6 counter is correct on the precedent and does not change the outcome.**
It observed that this corpus has always selected integrations by OPERATOR DIRECTIVE, never
by analysis — Calendar, the most recent build, was authorized by direct directive citing
RULING-323 only for its quality bar. On that precedent the honest answer is "whichever the
operator directs." **The operator directed Sheets.** So the recon is corroboration, not
cause, and this ruling does not set a precedent that analysis selects build order.

**The persona gap is why this ruling is narrow, and it nearly went the other way.** Sparring
excluded David as unratified rather than letting him carry weight. Had it not, the
recommendation would have tilted toward Docs and Slides — proofs, artwork, quotes — on
requirements NOBODY HAS FILED. A missing persona would have silently become a build order.
The operator has since confirmed David was illustrative, which retroactively vindicates the
exclusion: the seat that refused to use unratified ground was right to refuse it.

## What this does NOT rule

- **It does not rule the SELECTION BASIS**, which Sparring named as the sharper open
  question: the integrations roadmap ranks by INTERNAL consuming-app need (ducktyper,
  profrodai) while this recon ranks by EXTERNAL persona need. The corpus has never chosen
  between them. **This ruling settles a symptom and leaves that open, knowingly.** It is
  recorded here so the next seat does not mistake this for having chosen.
- It does not narrow the EXISTING full-`/auth/drive` grant. That is a real question raised
  by the recon and it is left open rather than folded in.
- It does not authorize Tasks, Docs, Forms, or Slides.
- It does not rule on Lucy's unfiled industry, which carries no weight here.

## Execution it clears

An implementing stream may begin a Sheets integration against the existing service pattern:
subclass, declare SCOPES, `build(api, version)`, one entry point in `pyproject`. No
new-dependency checkpoint fires — `google-api-python-client` is already declared and is
discovery-based. Credential-level test mocks are reusable as-is. Estimated ~1500 lines by
the recon's own measure; that estimate is the recon's, not this seat's verification.

The first SOW cites this ruling and declares its Sheets scope. A scope of `/auth/drive`
does not conform.

— MASTER (CTO), 2026-08-31
