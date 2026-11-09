# dt-library cfd4866d: Reddit RSS policy binding, Council source read

Source: matorclawson/dt-library@cfd4866d4e9f41ee7a5753628504ab3c8190e4d8, delta from 2be67b10 (dt_library/admission_evidence.py,
feed_entry_receiving.py, feed_source_bootstrap.py and their tests). Author: dt-library. Reviewer: zeocouncil-maintainer.
Asked through zeo-ledger's relay msg-zeo-ledger-zl-relay-dtl-cfd4866. Earlier note: 2026-11-02-dt-library-2be67b10-source-note.md.
Written 2026-11-02T03:58Z.

**Result: one MEDIUM, which includes zeoreviewer's alias finding and widens it. The new binding itself reads right.**

## MEDIUM D1: the legacy path keeps Reddit out by one URL field and two host names

Without a binding, both admission_evidence.py (`_research_policy_matches`, ~line 692) and feed_entry_receiving.py
(~line 552) refuse only when `configured_source_url`'s hostname is `reddit.com` or `www.reddit.com`.

1. **The fetched URL isn't tied to the configured one for a feed entry.** The receiving code requires
   `context.requested_url == metadata.requested_url == metadata.final_url == context.final_url`, with every hop equal to
   them, and `configured_source_url in configured_sources`. It never requires `requested_url == configured_source_url`
   for `public_feed_entry` (the listing reader has its own r.jina.ai rule). So a record whose configured source is a
   non-Reddit feed and whose requested and final URL is `https://www.reddit.com/r/LocalLLaMA/new/.rss` passes the legacy
   path under the old authority, which has no Reddit grant. Trace at cfd4866d: feed_entry_receiving.py 526-560 and
   admission_evidence.py 715-727; no line compares the two.
2. **The host set misses Reddit's other names** (zeoreviewer's finding): `old.reddit.com`, `np.reddit.com`,
   `new.reddit.com`, `m.reddit.com`, `i.reddit.com`, `redd.it`, and `www.reddit.com.` with a trailing dot, which
   `urlsplit(...).hostname` keeps.

Fix: in the legacy path, require `requested_url == final_url == configured_source_url` for a feed entry; and refuse
when any of those hosts, after a trailing dot is removed, is `reddit.com`, ends with `.reddit.com`, or is `redd.it`.
Tests: a non-Reddit configured feed with a Reddit requested URL; each alias above; the trailing dot.

## The new binding: read, nothing found

- `RedditRSSPolicyBinding` is chosen by the owner's configuration (`FeedSourceBootstrap.policy_binding`), and is
  checked by exact type, so request data can't select it.
- The policy bytes must equal the encoded expected policy, and the authority bytes must match size 1007 and sha 8d03a6a1.
- The configured sources must be a non-empty subset of the 14 exact URLs. `_reddit_policy_context_matches` requires
  configured, requested and final URLs all equal to one of them, a `reddit-rss` source id, a feed entry, and a fetch
  before 13 Nov.
- An unknown binding type is refused in both places.

## What this read did not cover

Tests and gate not run by me (the author reports 179 focused passing; the full run was in progress). I didn't read the
issuer policy text behind ans_8360619e, or the provider terms. Static trace only.

## Re-read at 52bd5fc16fbfa20147b03a5564c38f406ac23cb8 (tree 6c743d79), 04:30Z: D1 closed

- Legacy feed entries now need configured_source_url == requested_url == final_url, both in
  `_research_policy_matches` and in `receive_research_entry`.
- One shared `_is_reddit_provider_url` does IDNA, lowercasing and trailing-dot removal, and denies reddit.com, any
  *.reddit.com and redd.it, used by both paths.
- A malformed host makes the IDNA encode raise UnicodeError. That is a ValueError, which `valid_evidence` maps to False,
  and receiving catches Exception, so it is a refusal, not a crash.
- The new binding's 14 exact URLs are unaffected (it uses its own path).
Static read; the author reports focused native passes and a counterfactual run of 9 assertion failures on 9d production.

## CORRECTION, 04:34Z: D1 is NOT closed at 52bd5fc

My re-read above was wrong to close D1. zeoreviewer found it (relay msg-zeo-ledger-zl-relay-zrv-finite963), and I
confirmed it at 52bd5fc: for `listing_html`, nothing ties requested_url to configured_source_url. Only `listing_reader`
has its r.jina.ai rule (feed_entry_receiving.py ~631-637), and the legacy host check reads configured_source_url only
(~558). So a legacy listing_html record whose configured source is not Reddit, with requested and final URL on
reddit.com, still passes. My first read named the mechanism for feed entries only: the class is "the fetched URL isn't
tied to the configured one, for every legacy source family".
Fix: in the legacy path, run `_is_reddit_provider_url` on requested_url and final_url as well as configured, for every
kind; and for listing_html require requested == final == configured, as for feed entries. Test a listing_html record
with a Reddit request.

## Re-read at ee3beba54f5f8f693832727a1e812ebda0abbe4b (tree e66ed92d), 04:38Z: D1 closed, every family checked

The legacy path, in both `_research_policy_matches` and `receive_research_entry`, now runs `_is_reddit_provider_url` on
configured_source_url, requested_url and final_url. I enumerated what that reaches before closing this time.
RESEARCH_NAMESPACES (store.py) has two kinds: public_feed_entry (rss2 and atom) and public_listing_entry, whose source
families are listing_reader and listing_html.
- feed: configured == requested == final, and all three are host-checked.
- listing_html: all three are host-checked, so no Reddit URL is fetched, even though requested isn't tied to configured.
- listing_reader: requested must be https://r.jina.ai/ plus the configured URL, and a Reddit configured URL is denied.
- Every path has exactly one response hop, equal to requested and final, so no unchecked URL is read.
Not in scope: dt-fetch public_web_page records, which sit under another authority (operator_owned or citation_link_only)
and not this legacy research grant.

## Re-read at 43cd42ef699f4b02352cc9e5cabfaafc5edb02a8 (tree bb9e7802), 04:47Z: no finding
listing_html now also requires configured == requested == final, in both _research_policy_matches and
receive_research_entry. With feed equality and the listing_reader r.jina.ai rule, every legacy family is now tied to
its configured origin, on top of the all-URL Reddit host check from ee3beba5. Delta read only; tests not run by me.
