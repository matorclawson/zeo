**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · Applies the operator's feedback on the profrod.ai foundation lead pack v1, kept verbatim in FEEDBACK-operator-forwarded-profrod-foundation-lead-pack-v1-2026-10-27.md. Builds on DIRECTION-operator-profrod-newsletter-foundation-lead-2026-10-27.md; where they differ, this one wins.

# Operator direction: the profrod.ai newsletter, a complete issue plan (v2)

At about 20:55Z on 27 Oct the operator forwarded a review of the foundation lead pack v1 and wrote: "also i don't know why we are talking about kit.com, we had this whole plan on using loops.so, we migrated to it, and also how our supabase database is the single source of truth, etc".

## What went wrong

The pack described Kit as holding the subscribers, with Kit draft deadlines and a Kit importer. Those lines came from records older than the operator's 24 Oct decision to move profrod.ai email to Loops, and the author checked no live system. The public site also still says the newsletter is "sent through Kit". Kit is retired for profrod.ai; it must not appear as a current fact anywhere.

## Binding points

1. **Platform: Loops, with our own database as the single source of truth.** Every sign-up, subscription state and unsubscribe lives in the profrod.ai reader database (Supabase today) first; Loops only delivers. No Kit wording in any plan, page, component or operating instruction. Kit is mentioned only as retired history, if at all.
2. **Verify, do not assume, the Loops state.** Report each of these as checked live, or as unknown with its owner:
   - new sign-ups reach our database and then the right Prof Rod audience in Loops;
   - migrated subscribers keep their subscription and unsubscribe states;
   - confirmation, welcome and unsubscribe flows work as described;
   - the reviewed issue exists in Loops, with its real draft or send status;
   - no active website component or operating instruction still points at Kit.
3. **Foundations connected to modern ML from issue 1.** No twelve-issue classical prerequisite run. The first eight leads follow the review's table: matrix multiplication and learned representations; nonlinearity and the MLP; gradients and backpropagation; probability, likelihood and cross-entropy; attention; residual connections and normalisation; optimisation and generalisation; evaluation and experimental evidence. Each lead names the modern-model connection that makes it worth reading this week. Convolution, recurrence, autoencoders, VAEs, GANs and dropout stay in the repertoire, ordered by explanatory value.
4. **Three corrections to the lead pack:** no "every layer" or "almost all the time" runtime claims; normalisation covers LayerNorm and RMSNorm, not BatchNorm alone, from the original papers; primary research is kept apart from teaching resources, and a source's existence never stands in for checking a technical claim.
5. **A complete issue specification, not only a lead list.** Four parts:
   - foundation lead, one mechanism with a worked example;
   - around the research community, 5 to 7 annotated links;
   - opportunities, 1 to 3 freshly checked items when available;
   - try it, one small question or experiment tied to the lead.

   Each community link answers: what is the claim or contribution, why this reader should care, and what evidence or limitation changes how to read it. It links the original post and, where they exist, the paper or code. Posts and tweets are discovery channels, not the boundary of coverage. The community section does not have to match the lead.
6. **Rolling coverage over six to eight issues** across the review's seven areas (foundations, model mechanisms, training and adaptation, research judgement, ML systems, wider modern ML, research pathways), so the newsletter is neither only LLM news nor an introductory course.
7. **Opportunities:** an excellent PhD, postdoc, supervisor or funded research opportunity qualifies without matching a Prof Rod lesson. Every item is freshly checked at its original source before publication; the site's older or unconfirmed listings are not copied as they are.
8. **The public promise matches:** the sign-up says all three benefits (understand a mechanism, follow meaningful research, discover opportunities), on profrod.ai's home page and the shared newsletter component.
9. **Measure after four issues:** engagement with the lead and with the links, replies that show understanding or confusion, returning readers, use of opportunities, and drift toward one topic or community. Nothing is claimed before there is evidence.
10. **The next review is one fully assembled issue in Loops**, as a draft, not another topic list. Only the operator sends.

## Owners and times (UTC)

- **profrod-ops:** the revised complete issue plan (points 3 to 7 and 9), with the Loops state from point 2 as checked or unknown-with-owner, by Wed 28 Oct 09:00.
- **profrod-site-design:** remove "sent through Kit" from the site and the shared newsletter component and align the sign-up promise (points 1 and 8), as one PR ready for review by Wed 28 Oct 12:00.
- **zeonewsroom:** issue 1 rebuilt to the v2 plan and assembled as a Loops draft for the operator's review, time given with the plan.
- **The Architect:** the assembled Loops draft goes on the operator's page after the review passes; no topic list goes there again.
