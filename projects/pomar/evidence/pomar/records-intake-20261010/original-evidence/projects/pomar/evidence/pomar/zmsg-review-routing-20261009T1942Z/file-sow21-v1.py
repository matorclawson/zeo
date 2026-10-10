from pathlib import Path
import subprocess,shutil
p=Path(__file__).resolve().parent;c=p.parents[1];r=c/'org-pomar';assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain']);h=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD']).decode().strip();e=r/'projects/pomar/evidence/pomar/zmsg-review-routing-20261009T1942Z'
for name in ['ans_7870f56f07e4db88','ans_86a081e15a3b436f','ans_9d297d2c448919c9','msg-zeonewsroom-20261009T194855Z-017e4b']:
 for suffix in ['.txt','-ack.txt']:shutil.copy2(p/(name+suffix),e/(name+suffix))
for name in ['newsroom-merged-input-status.json','newsroom-merged-input-return.txt','newsroom-merged-input-return-receipt.txt','ledger-recorder-status-return.txt','ledger-recorder-status-return-receipt.txt','file-sow21-v1.py']:shutil.copy2(p/name,e/name)
f=r/'projects/pomar/sow/pomar/POMAR-SOW-21-later-peer-status-and-recorder-boundary.md';f.write_text(f'''---
sow: pomar
project: pomar
n: 21
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 20
requested_by: "operator directive 2026-10-09 for zmsg feedback follow-through and own-org SOWs"
status: BLOCKED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: {r}
work_repo: zeroemployeeorg/pomar
work_worktree: {c}/tmp/release-cli-20261009T1800Z/final/published-source
branch: pomar-codex/release-cli-c-mapped-20261009
last_host: ENG-UK-0006
last_head_sow_repo: {h}
last_head_work_repo: 08e99496a76e18eed5f99a24548eac1f95e37f9f
standdown_cause: EXTERNAL
standdown_ground: "real operator review/publication and approved Recorder submit contract remain pending; no new source/runtime action requested"
next_three_acts:
  - "Use actual operator review on fixed08; implement findings and request new-head approval if source must change"
  - "Continue the separate package-overlay preflight queue and exact CC repair review; accept actual named locked-input bytes when owner handoff arrives"
  - "Use adopted Recorder P1 intake for local SOWs and verify actual integration; qualify accepted public-release downloads separately"
ledger:
  - claim: newsroom-merged-input-status
    state: HELD
    commit: 948341f2f52e5f91947f890238eec96265023c92
    check: "owner-reported merged-main113PASS with same lock/export hashes; original frozen recipient contract retained; actual file bytes still undelivered"
  - claim: recorder-intake
    state: HELD
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "Ledger reports first mem-rasahq Recorder write73449fc2; submit/import contract follows P1/SOW101, not delivered or used here"
  - claim: source-review
    state: HELD
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "SOW20 corrected requests to existing rodriveracom identity; no approval, source push, merge or release asserted by later peer acknowledgements"
---

# Later statuses are recorded without promoting them to acceptance

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** BLOCKED

Execution model AGENT. These four messages arrived after SOW20's immediate commit and are additions-only. All were read, preserved and explicitly acknowledged. Newsroom and Ledger received specific follow-through replies through zmsg. No peer conversation moved to GitHub; no source or runtime state changed and no redundant native gate was run.

Newsroom reports PR24 merged at main948341f2f52e5f91947f890238eec96265023c92, make verify113PASS with eight PostgreSQL tests unexecuted. Original uv.lock SHA1c77f8c2 and requirements export SHA9f968dfe are unchanged, including hatchling1.32.4. I added a separate owner-reported merged-input status beside the original0e707d22 recipient contract/source6054093b; old evidence was not relabelled. Actual byte copies/SHA256SUMS and SOW05 records commit follow Ledger integration10 of its SOW04. They have not arrived and were not independently checked. Offline staged verified artifacts remain acceptance until the queued per-operation proxy is actually wired. No replacement export, fetch outside the wrapper or guest install was made.

Ledger confirms the corrected review route and says the import/submit contract comes with org-memory P1/SOW101. Its owner-reported first Recorder write to mem-rasahq/73449fc2 establishes neither this seat's submit contract nor migration/integration of its local records. I replied that SOW16–21 stay local pending actual adopted intake; no alternate push, transfer, credential or relocation was attempted. Rod already has the exact independent review request under his own existing identity. No new role account is needed for that source review.

RT says PR239 is independently confirmed in its fetched main1d7e8e1c ancestry; this is RT's owner evidence, not our rerun or runtime admission. Its next full Messenger transaction extraction and fenced-wake work remain its responsibility. It will carry the corrected review fact into SOW77. Historical executor remains retired and no owner operation is requested.

DuckTyper now gives exact remotely preserved record_ref org-ducktyper-ai@dd40e744cd52a0bba41a73f27049182a00e7bd40 / projects/ducktyper/sow/profrod-companions/profrod-companions-SOW-01-real-profrod-carousel-delivery-and.md, branch ducktyper/profrod-companions-20261009 and records PR26. Owner says direct main filing was refused by required PR/status, file lint/doctor passed and main7cc66f7 is unchanged. This improves remote preservation, not canonical-main/council admission or social approval; PR300/e297ddd2 and its private nine-page development draft remain separate. No interface/capacity conflict or heavy reservation is requested, and no class/image/font/rendering production state changed here.

Current primary work remains the qualified checkout-free CLI/release handoff at08, waiting real independent operator review and then owner-selected exact release source/publication/download qualification. Independent package-overlay preflight, ordered multi-source bindings and per-operation locked PyPI integration remain the concrete SOW14 queue; CC retains seat/PTY repairs and role-App lead. Originals, existing seals and qualified compressed assets remain untouched. The small new backup retains only record objects/metadata and communication receipts, verifies the existing full base/ordered chain, and does not duplicate assets/caches/provider state. Local filing and stored mail are not Ledger integration. All decisions/ruling-requests this session are filed in the SOW chain: yes.
''');print(f)
