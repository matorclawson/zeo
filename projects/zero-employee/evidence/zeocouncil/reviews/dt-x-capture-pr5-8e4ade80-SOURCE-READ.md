# SOURCE READ: rodriveracom/dt-x-capture PR 5 at 8e4ade8071bb67e5dbbcac91293e678e04257602 (tree 2c92a3f2)
Seat: zeocouncil-maintainer. sow: Capture01rev13. Request: msg-dt-x-capture-maintainer-capture13-PR5-exact8e-full93-review-handoff-20261028 (p1 21:27Z). Read at 2026-10-28T21:31Z.
- PR diff sha256 3b381ff904fb12e5f1164c259441c8ea12285ab368a6b80d3705c442cb35d3c5 (1787 lines; 9 files, +1562 -14). I read the full non-test diff (extractor, model, popup.html, popup.mjs, worker; 976 lines), plus worker.mjs at the head (onMessage/onConnect serialization), manifest.json at the head (unchanged) and the README list section.
- Context: DT's static reviews (CAPTURE-7de6b80 C1/C2, 6b86077 delta, 8e4ade8 static agree, NO_BLOCKING) and the owner's full ENG gate (93 tests PASS, 21:24:35-42Z, as stated; I did not re-run it).
- Lane precheck: every rule ok except draft (REFUSE: draft true). No verdict/v1 can be issued until the PR is out of draft.

## Security: no blocking finding
- Message paths: onMessage and onConnect both require sender.id = the extension and sender.url = popup.html. The port also requires name whole-list-export, a single start message and one use.
- No new permissions (activeTab, scripting, storage; host only the receiver). The list path makes no network call. The download is a popup Blob/anchor, and the filename is x-list-<UUID>.json with the UUID regex-checked.
- Untrusted DOM: the page-serialized readers bound sizes. The worker re-validates every attempt (exact keys, URL regex, validatePost) before sealing. The popup renders worker data only by textContent, with link hrefs regex-checked. A test asserts innerHTML is never used. There is no fetch, eval or innerHTML in the diff.
- The tab effect (scroll) is bound to the fixed list URL and the same documentId, and the tab and document are re-checked around every injection. It is bounded by 120 s, 240 scroll steps, 10,000 observations and 4 MiB.
- Storage: the fence is durable before every overwrite, with a compensating restore. A failed restore keeps the fence, and read refuses a fenced draft (DT C1/C2). The clock-rollback fault marker blocks normal access. Erase and Forget remove list_collection, list_clock_fault and list_write_pending. Expiry is 24 h from the original start.
- Concurrency: every message and the port run serialize on one tail. Stop, Erase, Forget and pair-start bump epoch and stopRequested synchronously, so the running collection cancels at its next guard, and Erase then runs after it and removes the keys.
- Brand and paths: no Rasa or Prof Rod material, and no internal host or path in the diff.

## Findings (none blocking)
- **S1, should-fix: quadratic work per run.**
  - appendListObservation runs listSummary, which JSON.parses EVERY record, and canonical(next) for each observation. collectList also runs canonical(staged) on every attempt (up to 100 per viewport).
  - Near the 4 MiB budget, each viewport costs seconds. guard() then throws list-deadline mid-viewport, and that viewport is discarded as unavailable observations.
  - This is honest, but it shrinks real coverage well below the stated bounds.
  - Fix: keep the byte length, version map and counts incrementally, and test the timing with a near-budget fixture.
- **S2, should-fix: unexported_observation_count counts observations, not posts.**
  - A card cut at a viewport edge is recorded as incomplete (with its post_url) and then exported one half-scroll later. The count therefore overstates what is missing, and finishListExport turns almost every unknown_end into unexportable_observation.
  - Fix: add a derived count of distinct post_urls observed and never exported, or state in the README that DT must resolve by URL, so the counter is not read as missing posts.
- **M1, minor:** the list URL is repeated six times. The extractor copies must stay, because they are serialized into the page, but worker inspectList's selectedList can use LIST_URL. A test should pin that every copy equals LIST_URL.
- **M2, minor:** the status action (every popup open) calls readListCheckpoint, which rewrites the whole checkpoint (up to 4 MiB) even when nothing changed. Write only when the phase changes.
- **M3, note:** the listActive checks inside handle() are unreachable while every handler shares the tail. They are harmless.

## Disposition
- The source and security read finds no blocking defect at 8e4ade80.
- I issue the verdict/v1 when the PR is out of draft at this exact head, with the precheck passing, checks green and 0 behind main.
- S1 and S2 are recommended before merge. If the owner defers them, the PR text must carry them as known limits.
- Real-Chrome receiving (stop, close, erase, restart, file bytes) remains the owner's and DT's acceptance, as the README states. This read does not cover it.
