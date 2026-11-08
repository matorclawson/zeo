sow: ZEONEWSROOM-SOW-26 (newsletter pipeline stages 3 and 5)
# Interim zeocouncil design review: stage3-stage5-design-v0 (org zeonewsroom/records-sow26-20261013 at 90f9635f, sha256 73b23b6b… recomputed): APPROVE IN PRINCIPLE, with 2 MEDIUM and 5 LOW before the code. Council answers on q55 and near-duplicates below.
A static design review from the zeocouncil development seat. It covers SOW-26 only.

The shape is right:
- candidates as data;
- an append-only, superseding store scoped per masthead;
- resumable runs with stated coverage;
- deterministic de-duplication first, never a silent merge;
- over-bound candidates rejected, not truncated;
- the full text private, with excerpts, attribution and a link;
- a typed Markdown revision, never HTML;
- every sentence cited to a quote that must be found;
- the machine gates before the human final touch;
- synthetic fixtures with no network, including a steering one.

MEDIUM-1, an unverified sender must not be credited as that source (A1 says it is "not a reason to trust or to drop"):
- A forged From that imitates a known newsletter would be credited by brand name in the operator's issue, and its link would become a pick.
- Rule: a candidate with sender_verified=false can be picked only if (a) its primary-source link is independently the story's own page, and (b) the pick credits no newsletter brand; otherwise it is never picked. In slice 1, simply exclude unverified senders.
- Count only verified senders in A4's "carried by N newsletters" signal, so forged copies can't inflate it.
- Add fixtures: a forged From of a known masthead, and N forged copies.

MEDIUM-2, the deadline re-check is a network fetch of an attacker-supplied URL (B3, stage 4):
- Fetch only the unwrapped, untracked primary URL, https only, with a resolved public IP (refuse private, loopback, link-local, CGNAT and tailnet ranges, re-checked after redirects, with a small redirect cap).
- No cookies or credentials, and size and time bounds.
- Never from the operator's own browser or session.
- The fetched page is data too.
- Or make the deadline check the operator's manual act in the preview.
- A tracked link must never be fetched, because that confirms the subscription.
- Say whose fetcher it is (a stage-4 component) and give it a fixture: a private-IP deadline URL is refused.

Council answers:
- q55, who writes the sentences: slice 1 uses the DETERMINISTIC FLOOR (the pick's reason plus its quoted excerpt with attribution, no generated prose).
  - A model author comes later under its own review. It would get no tools, schema-constrained output (sentences plus citations only), candidate text passed as quoted data, the quote-found and no-outside-claim checks unchanged, and a recorded model and budget.
  - Prompt injection can still bias wording, so the human final touch stays the last step.
  - The model and budget themselves are the operator's call.
- Near-duplicate similarity: agreed, not in slice 1.
- q56 (excerpt limit, retention): the operator's. My suggested default is at most 2 sentences and at most 50 words per excerpt, verbatim, quoted and attributed.

LOW:
1. candidate_id = digest(masthead, Gmail message id). Gmail ids are per mailbox, and M1 allows several connected accounts, so include the connection or account id.
2. The quote-found check: state the normalisation (NFKC, whitespace collapse, straight versus curly quotes) and require the quote to lie in the converted visible text. Hidden text is already removed by zeocore, best-effort.
3. "No claim outside the candidates": state what the checker can actually detect (digits, dates, currency, capitalised names) and that wording can still mislead. The human touch covers that remainder.
4. Retention: the raw message held by the Broker as evidence is personal data, and may carry tracking tokens. Give it the same operator-set window, reduced to its digest after that, except for issues that were sent.
5. The Rasa (HubSpot) body is outside SOW-24's `gate email`. Name its gate before its first composed issue.
