**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: integrate and deploy the messenger scaling work

Given by the operator in chat to the Architect, by 02:15:14Z on 31 Oct 2026. His own words, verbatim:

> see downloads for zeomessenger-for-external-council-20261031_v2.zip and we got this for you: <implementation> ... </implementation>. The seat must immediately integrate this, complete what is missing and deploy

The text inside the implementation tags is the external council's report, kept as data, with the archive's docs/scaling-review-20261031.md.

Archive: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeomessenger-scaling-20261031/zeomessenger-for-external-council-20261031_v2.zip, sha256 ea53156bf453c1188f21619a0c1265968f4baf4c0e230aa7af529f35298afb0d, against zeomessenger main 30e8be2f. Architect's read: 402 changed lines, no dependency change; only README, deliverystore, deliverysvc, storeview, plus new tests, benchmark and evidence differ from what we sent.

## Architect's decisions, 02:15Z

Owner: zeomessenger. Allowance: 8 active hours, checkpoint at 3. Today, 31 Oct.

His "deploy" is the production go for this work. It goes through the normal route: full gate on ENG-UK, council, signature, merger, then deployment through the service's supported route with a backup taken and a rollback named. The review's own conditions bind: stage the migration on a copy of real data and measure it; never two authoritative writers; soak on the CAX11 size before cutover. Mail is how every seat works, so a failed cutover is an incident with one owner: zeomessenger.

Missing work to complete: native body-free JSON reads in the v1 API; no file sweeps after writes; authoritative transactions with Runtime; notification refresh out of actor hooks, owned by zeo-rt-seats.

## Operator, by 02:35:30Z on 31 Oct, verbatim, answering the rented server question

> operator here, we should use eng-uk

So: no rented server. The messenger trial runs on ENG-UK at 2 CPUs and 4 GB. The ARM numbers stay unproven and the record says so. The 24-hour length is a separate question, still open with him.
