---
sow: zeo-app-emdash-recon
n: 16
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator capture allowed and Judge Dredd continuation
branch: master/zeo-console-elders-20260908
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 15
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Screenshot authorization resolved and strict actual window gate passed

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

The Operator granted Screen Recording and native preflight confirmed it: capture allowed, desktop unlocked and Accessibility trusted. The former OS authorization checkpoint is resolved. Source 785a305293800ee7cfa542b50e8708fe10dd7971 on runtime PR 94 contains the narrow native screenshot selector correction; production app and runtime behavior are unchanged from the previously reviewed implementation.

The first authorized capture was a 1920-by-30 black strip. Direct compositor inventory showed multiple offscreen layer-zero menu strips attributed to the same process beside the visible 1100-by-720 Operator consoles window. The old selector used first PID/layer match. It now requires capture authorization, exact PID/title, onscreen state and one unique candidate; otherwise it refuses. This was an instrument defect, not a renderer defect. The failed PNG, OCR refusal and inventory remain in evidence.

The corrected strict v9 run at 19:14 UTC passed all four actual-window screenshots, then the full make verify-operator-window target independently rebuilt and passed at 19:16 UTC. Its four Vision OCR results contain TOPLEFT, TOPRIGHT, BOTTOMLEFT and BOTTOMRIGHT. Distinct PANEONE/PANETWO selection, display counter 2 to 4, pause at 4 while the source reached 11, resume at 12, AFTERRESTART76e0fd9c with a new timestamp on the same admission, close/relaunch and paused withdrawal all passed. Source tuples 70510:240:60 and 70536:240:60 were unchanged. The fixtures and captured content were synthetic and test-owned.

make verify passed again, including full Go race validation. make verify-console is part of the passing combined gate. The prior ordinary-app gate remains applicable to identical unchanged ordinary-app source; it was not unnecessarily rerun. No new dependency, runtime budget or terminal behavior changed in this continuation.

Evidence is durable in projects/zero-employee/evidence/console-screenshots-2026-09-08 with manifest-v1.json. Rev 9 will embed every new PNG as exact base64, alongside all current source, old evidence, original proposal and Emdash recon in a single flat file. No external attachment is required to reconstruct a PNG.

HELD now refers only to Rod's laptop readability and real working-session acceptance. The Principal displayed the four captures and requested the specific text/seat-label/expiry-warning verdict. OCR establishes marker visibility, not human comfort. There is no remaining screenshot authorization or source/test implementation blocker from the latest elders comments. Daily-use and writable acceptance are not inferred. Resume with Rod's perceptual feedback and the working-session trial; do not ask for the resolved OS permission again.
