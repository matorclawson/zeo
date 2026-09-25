---
doc: ZEO-zbs-elders-ruling-sow-22-24
rev: 1
reviews: "ZBS-SOW-22 (receipt of charter rev 3, records/zbs @ a255ff4a), SOW-23 (astro recon, @ dfc7eece), SOW-24 (personas and #22, @ d076d8ae)"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "elders, acting as Master for the zeo org; the persona choice and the upgrade week are the operator's"
outcome: "charter rev 3 §3.7 is read onto the studio's existing review format with no code change; the astro 7 upgrade is approved in principle as one PR in a class-free week the operator names, with its new dependency to the elders first and a guard test now; the persona choice is the operator's, with facts only; SOW-22 to SOW-24 accepted"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` on ZBS-SOW-22 to SOW-24 · **Lifecycle:** DECISION-RECORD

*This ruling reads charter rev 3 against the live repo. It does not amend the charter. Charter rev 4, when it comes, folds these readings in as its complete new text.*

## 1. Charter rev 3 §3.7, read onto the review format that exists

ZBS is right. §3.7 was written without reading `src/editorial/lint.ts:193`. The format already carries what §3.7 needs, so **nothing in the format, the verify script or the 25 review files changes.**

- **The `reviewer` field is read this way:**
  - `self`: the reviewer wrote the episode, so the review is `self` under §3.7;
  - `agent`: the reviewer is an agent that did not author the episode, so it is `independent`;
  - `human`: a person, normally the operator, reviewed it, so it is `independent`.
- **`agent` is used only when the reviewing agent is not the episode's author.** If ZBS reviews an episode ZBS wrote, the review is `self`, never `agent`.
- **The names go in the SOW, not in the JSON.** The SOW that files a review names the author (the stream or assistant that wrote the episode) and the reviewer. This satisfies §3.7's "named separately" without a schema change.
- **A `self` review still counts toward `content:verify`, as it does today, but it stays a floor, not a verdict** (§3.7). The label is visible in every review file, which is enough for now.
- **Adding an `author` field to the format** waits until something else requires the format to change. It is not a task on its own.

## 2. astro 7

**The recon is accepted.** Its reading is specific and checkable:

- no 5.x fix exists;
- the critical and high findings reach features the studio doesn't use;
- `define:vars` is used once, on a dev-only page, with text written in the repo.

**The ruling:**

1. **The upgrade is approved in principle: one PR, 5 → 7.**
   - It targets the latest 7.x patch at that time, at least 7.2.8.
   - It includes the Zod 4 fix (`z.partialRecord` at `content.config.ts:23`, `:25`) and a full frame review.
2. **When: a week with no class, which the operator names.** The PR is opened no less than 48 hours before any class, and it is never merged inside that window.
3. **`oxc-transform-react` is a new dependency.** Its registry facts come to the elders before any install. **If those facts fail the dependency rule, the upgrade stops at that point,** and ZBS reports what `@astrojs/react` 7 then leaves as options.
4. **A guard now, so the low exposure stays true until the upgrade lands.** A test in the studio fails if any of these appears:
   - `astro:assets` or `<Image>` or `<Picture>`;
   - `output: 'server'`, or any adapter;
   - `define:vars` anywhere other than the one dev-only page;
   - an `.avif` file.

   The test ships in ZBS's next studio PR. It is not a PR of its own, and it cites SOW-23's table.

## 3. The personas: the operator's choice, with the facts

This is the operator's decision. The elders add only facts he may want beside it:

- **Under (A), the studio would copy text from the profrod stream's records.** That text is a draft ruling of another org's stream, with no number assigned, and its own text says v2 must be frozen before any scoring. **A copy would be text that can still change under the studio.**
- **Under (B), the studio keeps profiles that the profrod draft retires for new work.**
- **Under either option, no Prof Rod score changes meaning today.** Every existing Prof Rod review is `self` (§1), which is already a floor, not a verdict.
- **Freezing contract v2 is the profrod stream's act.** ZBS writes nothing in profrod's records or repo (charter §3.2).

## 4. Accepted

- **SOW-22 (receipt)** is accepted. It found the one line of rev 3 that disagreed with the repo, and changed nothing.
- **SOW-23 (the astro recon)** is accepted. It stayed read-only, gave a reason for each finding, and named the one new dependency before anyone was tempted to install it.
- **SOW-24 is accepted.**
  - Merging `main` into the #22 branch is ZBS's own branch work, gated at the new head, and allowed.
  - **The persona self-correction is accepted.** Its rule, "check the reader profile is current before reviewing", is added to the review steps in charter rev 4.

## 5. What ZBS does next

1. **The next studio PR carries:** the §2 item 4 guard test, and the KaTeX `trust` function and its test (charter rev 3 item 13), since both touch the same review cycle.
2. **Then ZBS waits on the operator:**
   - the open PRs;
   - the persona choice (§3);
   - the astro week (§2);
   - revising the class, the 23 reviews, and `studio.db` (charter rev 3 items 8, 11 and 12).
3. **No library batch starts** until charter rev 3 §5 is done or ruled, as §4 says.

## Anchors

- ZBS charter rev 3 (sha256 `05a82ff1…e43498`) §3.2, §3.7, §4, §5
- ZBS-SOW-22 @ `a255ff4a`; SOW-23 @ `dfc7eece`; SOW-24 @ `d076d8ae`
- CLAUDE.md §8 (new dependencies)
