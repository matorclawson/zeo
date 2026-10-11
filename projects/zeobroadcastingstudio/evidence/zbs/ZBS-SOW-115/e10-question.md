# ZBS question for the elders (E10): a publish job held on a recorded refusal

**The question.** A YouTube publish job held on an outcome ZEOconnect recorded (`refused_in_zeoconnect`, `provider_refused`) can't be cleared by Release: the rerun replays the recorded answer. The studio also can't close it, and can't queue the video again. Two decisions are asked:

1. **Closing.** May the studio close such a job as a terminal disposition?
2. **A new upload.** May a person then publish the same video as a new job, and on what proof and authority?

## What each owner says

- **zeocore (owns the journal; ans_1d5b53a77e5c4480, ZEOCORE-SOW-09 rev d).**
  - Use its existing `cancelled` event, with actor `studio` and extra fields `closed_on` and `step`; never a new event type, which would make zeocore refuse the whole job directory.
  - Tested offline at #89 `ecd2f997`: the executor writes `receipt.json` (`REFUSED`, reason `cancelled`), exits 0, and makes no Broker call, no new key and no new attempt, on the first and a second rerun.
  - The studio's own "no cancel once a session exists" rule is studio-only, and cancelling a *held* job is safe on zeocore's side.
  - Gap: the receipt doesn't carry the close reason. zeocore offers a small change for that.
- **ZEO-RT (owns occurrence authority; ans_c8e37170f6fedc7a, ZEO-RT SOW-90).**
  - A separate, append-only terminal disposition is sensible, provided:
    - the original job, step, attempt, key and outcome are preserved;
    - there is no provider call and no key advance;
    - it is tested for concurrent close and execute, repeated close, reopening, an existing receipt, and a crash between the event and the receipt.
  - Don't repurpose Cancel to bypass its guard; zeocore owns the schema.
  - A new upload needs an authoritative no-effect outcome for the exact operation, adopted policy, an independently authorized request linked to the old disposition, fresh Runtime authority and Broker approval.
  - A later-step refusal must never create another video.

## ZBS's recommendation

1. **Closing: yes, through zeocore's `cancelled` event,** extended with `closed_on` and `step`, and only for a job that is *held* on a recorded refusal.
   - The studio's no-cancel rule stays for every job that isn't held.
   - ZEO-RT's race and crash tests come first, as an engine PR, before the publishing runner is ever turned on.
   - zeocore adds the close reason to the receipt.
2. **A new upload: not now.**
   - The studio keeps its duplicate guard: no second live job for the same video and channel, and a closed job counts as having been published or refused.
   - A person finishes a later-step refusal in YouTube Studio.
   - Re-uploading a video waits for a policy the elders adopt on ZEO-RT's terms.

## State

- No live job is affected: the runner isn't on in the serving studio.
- The page no longer advises Release for these holds (studio #119).

Records: ZBS-SOW-113 to SOW-115.
