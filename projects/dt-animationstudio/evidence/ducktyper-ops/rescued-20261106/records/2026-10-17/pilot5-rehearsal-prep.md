# Pilot 5 story-only REHEARSAL: preparation (NOT run), ducktyper-ops-SOW-1, 2026-10-17
Status: prepared only. Nothing runs before the operator's step Q pick reaches me through the Architect. Run owner is DuckTyper, not me.

## Admission (Architect ans_141c3816fddd830d, 17:xxZ)
- Source: exact ducktyper head 4c7d3fbd7e24f3486ab9e909c26a1ff76b8fa9c9 (now PR #326, replacing #325, same head). Not 435c5567.
- Cap USD 5; no render, image, voice, upload or publish; output marked REHEARSAL; council conditions C1 (package says REHEARSAL, records its exact inputs) and C2 (reuse only if the story-authoring code is byte-identical on the admitted release) re-applied.
- Outside 12:45-14:45 UTC (no heavy jobs on matormini).

## Exact inputs to hand DuckTyper (all filed)
- ContentBrief v3 content-brief.pilot5.json sha256 5e1152e0969b82bee5b70f2255ab0a177deb3bdbcbd69f089eb335a5aa0bc284 (brief_c9ee9b45b5b0591b1ac6, content_digest sha256:1bad980c283a7b2aedca38c323da48e9f540ef2f4f06907017f19de72145c881).
- Intake draft rev3 sha256 de6fd45300ae0e73984687187dcff5ce0e5f3a21efc440fd3d20ba221d7dc9cb; 10 evidence files; PDF arxiv-2610.20563v1.pdf sha256 9c14df83… (package: records/2026-10-16/pilot5-contentbrief-package-v3/).
- Rod selection sidecar (ducktyper-editorial-selection/v1, actor Rod): Rod's own durable decision, written only from his actual pick. I write nothing for it.

## What I need DuckTyper to confirm before the run
1. The exact command and the story-first intake prerequisites (it said these are not yet in place).
2. The USD 5 cap is enforced by the run, not by trust.
3. None-of-fit and provider timeout are reported as distinct outcomes (a timeout is not none-of-fit).

## My checks when the package returns (in order)
1. Package says REHEARSAL; lists exact inputs, head, cost. 
2. python3 -I work/check_story.py <script.txt> records/2026-10-16/pilot5-contentbrief-package-v3/evidence work/prohibited-pilot5.txt  (flags numbers/quotes not verbatim in evidence, prohibited phrases); then my own word-for-word read against the paper: preprint, authors' own results, not peer reviewed or replicated; single agent vs the team of four with forgetting; lower cycles is better; "I’ve reached the practical limit of this machine configuration" with curly glyphs.
3. Caption: source line https://arxiv.org/abs/2610.20563v1 and qualifiers; any quoted claim copies the curly glyphs.
4. Send script and caption (two markdown files with front matter and sha256) to zeonewsroom's gate and council ONCE each; then profrod-ops' story read; then DuckTyper's drawn render; then the operator's one path and one yes/no.
5. If none-of-fit or refusal: report honestly; fallback is pilot 6 (rev2 e5e0bad7, council PASS, lowering PASS, slug id unreserved).

## Update 17:50Z: DuckTyper's read-only readiness findings (ans_eb23d012395abbf9, exact 4c7d3fbd, no run)
- Interface: `dt producer author --brief=<ContentBrief-v3> --intake=<ducktyper-external-intake/v1> --intake-registry=<durable registry> --output=<new REHEARSAL dir> --json` (author only, no render).
- NOT READY: intake must resolve every source/evidence ref to nonempty UTF-8 <=16000 chars with verified digests and reference an actual Rod selection (ducktyper-editorial-selection/v1, actor Rod). Nobody writes it from an inferred pick.
- GAP 1: no USD cap flag; budget is delegated to ZEO; default live client Nebius with an attributed Ollama fallback. Attempt limits are not a dollar cap. A budget-enforcing route must be demonstrated or fixed before any live run.
- GAP 2: public producer errors collapse to checkFailure; none-of-fit is an allowed arcId but the author proceeds to adaptation; provider failure is never none-of-fit. The receipt must report semantic abstention, provider timeout/failure and budget refusal separately; needs qualification.
- Effect: the USD 5 admission cannot be honoured by the run as it stands. Held until the owner closes GAP 1 and GAP 2 or the Architect re-rules the guard.
