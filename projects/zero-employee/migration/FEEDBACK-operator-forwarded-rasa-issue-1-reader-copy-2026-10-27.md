**Created:** 2026-10-27 · **Status:** `ACTIVE` · Verbatim feedback forwarded by the operator at about 18:21Z on 27 Oct, on the Rasa Community issue 1 reader copy (https://github.com/matorclawson/org-zeroemployeeorg/blob/067435eb040c681f878294bfb82091acfeeacf41/shared/rasa-issue-1/reader-copy.md). His own words with it: "i am so confused about the rasa newsletter, where is the external content?" Applied by DIRECTION-operator-rasa-issue-1-r26-2026-10-27.md.

**This is clearer, but it still feels like a testing worksheet rather than a Rasa community newsletter.** It implements the structure of my previous feedback without fully solving the editorial problem. My earlier suggestion also pushed it too far toward testing; I would correct that now.

The strongest part is the router example. The reader can understand the problem and take something useful from it. But almost everything that follows repeats the same message: a passing test may not establish what you think it establishes.

**I would not send this version yet.** Here is what still needs changing.

**The opening needs an actual point of view.**

“A test can pass while the thing you care about happens somewhere the test never looks” is abstract and awkward. “What it did, or what the saved recording shows” introduces two different ideas before either is explained.

The placeholder for your personal experience should disappear. The author should use an observation you have actually supplied, or write a direct introduction that does not require an anecdote. You should not have to supply the editorial substance after the newsletter has supposedly been written.

**The router story explains the same mechanism too many times.**

We get the scenario, four assertions, a paragraph explaining them, a table, “How it breaks,” another qualification, “The habit,” and an exercise. Each is reasonable alone; together they are repetitive.

Keep the scenario, the table and the exercise. Move the detailed assertions to the linked tutorial. That makes the email accessible while giving technical readers a clear reason to click.

There is also an important wording issue: **“The fourth says the settings were kept” overstates what that assertion establishes.** It checks that the returned flag is true. The later explanation admits that the flag still reports success under the broken mapping. Introduce it as a reported value from the start:

> The result reports `settings_kept=True` in both versions. Checking that flag alone would miss the incorrect command.

That is both clearer and more technically careful.

**The payment exercise is too difficult to follow in an email.**

“Only the variant that removes both, so the signature covers whatever order and amount the receipt itself states…” requires readers to reconstruct the verifier’s implementation in their heads.

The interesting question is simple: **Does a valid receipt belong to the purchase you are checking?** Lead with that. Save the interaction between signature calculation and explicit comparisons for the article. Also, “Delete one check and the test still passes” is not inherently a failure: another check may correctly enforce the same requirement. The current headline obscures that distinction.

**The voice example needs a more careful headline.**

“A voice test can pass without the caller hearing the question” suggests an observed listening failure. The description establishes that the scripted caller does not listen and that the saved evidence cannot establish delivery.

A clearer title would be: **“Does your voice test check that the question played?”** That identifies the missing test without claiming more than the example shows.

**The community is still missing.**

There is nothing here about what people are building, what has changed in Rasa, what you have learned from teaching it, or where readers can participate. Those are reasons to subscribe to *Rasa Community*, beyond finding individual tutorials through search.

You already supplied a much more distinctive editorial observation in your London workshop reflections: technically sophisticated participants still encountered local setup problems, and some preferred browser environments. That could support a useful note about making agent development easier to start. The exact wording and any commitments should reflect what you want to say publicly.

For the next revision, I would give the seat this direction:

The revision is clearer, but the issue remains too narrow and repetitive. Rework it as a Rasa community newsletter with a useful technical feature and a broader view of what readers can learn, build and participate in.

Keep the router story as the main feature. Reduce it to the customer’s request, the incorrect command mapping, one comparison table and a short exercise. Remove the repeated explanations. Describe `settings_kept` as a reported flag, not evidence that settings survived.

Keep at most one supporting testing exercise. Select it for a distinct reader benefit. Make its summary understandable without reconstructing implementation details.

Bring forward verified candidates for the rest of the issue: a meaningful Rasa update, a community project or contribution, and an upcoming opportunity to participate. Explain why each deserves the reader’s attention. Do not invent items or force weak material into these categories.

Use Rod’s supplied London workshop reflections as a possible opening angle. Do not invent a personal anecdote, quotation or commitment, and do not leave a placeholder asking Rod to provide the substance.

Make the connection to Rasa explicit wherever it is real: what the reader runs, which feature they learn, or where the technique fits into their application. General Python exercises should be described accurately.

Keep graphics that explain something. Remove repeated closing sections and use one relevant closing invitation.

Return the complete reader-facing draft, with source verification and unresolved questions in a separate editorial note. The reader should finish with a useful idea, something worth trying, and a reason to stay connected to the Rasa community.
