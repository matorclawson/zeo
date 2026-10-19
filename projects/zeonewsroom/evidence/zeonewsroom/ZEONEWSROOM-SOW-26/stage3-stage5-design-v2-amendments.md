# Stages 3 and 5: design v2 (amendments to v0 and v1)

**Reads with:** `stage3-stage5-design-v0.md` (sha256 `73b23b6be944afdf...`) and `stage3-stage5-design-v1-amendments.md` (sha256 `ce6776104f1d6314...`), both unchanged. v0 plus v1 plus this document is the design; where they differ, this one governs. The council approved v0 plus v1 with 0 findings (`ans_601c957549e178ce`).
**Why:** a correction from zeoconnect (`msg-zeoconnect-20261013T190701Z-fbb05b`): a Broker artifact is **fetchable for 15 minutes only**.

## 1. The raw message is no longer kept by the Broker

v0 section A1 said the raw message stays in the Broker as evidence, and v1 item 4 of the LOWs said the Broker's raw messages follow the candidates' retention window. Both were built on a wrong assumption. The Broker's artifact (a page of raw Gmail messages) is fetchable for **15 minutes** (`expires_at` is the creation time plus 15 minutes; a fetch after it is refused). zeoconnect will add a sweep that deletes the expired rows, so the Broker holds third-party mail for about 15 minutes and a short grace, and no longer.

**So Newsroom's store is the evidence.** What changes:

- **The fetch step downloads and stores each page within 15 minutes of the call.** The budget is per page. A page not stored in time is a **missed page**: the run records it as missing and **resumes the same run** (AGENTS.md: collection must expose partial coverage and resume the same immutable run); it never starts another run that hides the gap.
- **A candidate keeps a reference to its stored raw message** in Newsroom's store, not to a Broker artifact. The raw message is **private**, kept with the candidate's scope, and **never published**.
- **The retention window is Newsroom's and the operator's** (q56), one number for the candidate and its raw message: a raw message is not kept longer than the window, and a candidate used in a sent issue keeps its raw message as that issue's evidence. The Broker's own window no longer matters to ours.
- **Nothing is aligned with the Broker's retention.** zeoconnect confirms there is nothing to align.

## 2. What this adds to the store design

| Added | Why |
|---|---|
| `raw_ref` on each candidate: a digest and a location in Newsroom's private store | the evidence copy is ours |
| a `fetch_page` record per page: the call time, the time stored, the digest, `stored` or `missed` | the 15-minute budget is visible, and a missed page is a gap the coverage statement names |
| a sweep of raw messages past the window, leaving the candidate's reference and digest | the operator's retention window is kept |
| a size bound per stored page | the untrusted-content bound extends to the stored raw bytes |

## 3. Why this is better and what it costs

It makes the evidence ours and independent of a Broker setting, and it means the Broker holds third-party mail for minutes. The cost is storage and a clock: Newsroom must store promptly, and a slow store loses a page, which the run then resumes. A resumed run asks again for the missed page; the Broker's incremental cursor makes that safe.

## 4. Fixtures to add

A page fetched and stored in time; a page whose store step runs past 15 minutes (it is recorded `missed`, the run's coverage is partial, and a resume fetches it again and stores it); a run interrupted between pages (it resumes the same run, never a new one); a stored raw message over the size bound (stored as rejected with the reason, never truncated); and a sweep that removes a raw message past the window and keeps its candidate's reference.
