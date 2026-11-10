# dt-library PR 42 at 4fe3dc39: whole source read (written 12:44Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-library-SOW-02
Ask: msg-zeo-ledger-zl-relay-dtl-pr42-4fe-fullpass-20261105. Head 4fe3dc39, tree c8fc6e16 (rebuilt from tarball), base b6d3d928, 0 behind, ahead 23, 15 files +3692 -111. Lane precheck PASS.

## Result: CHANGES. The code reads correct; five new guards have no killing test, and no new guard has a mutant.
Read in full: feed_entry_receiving.py, feed_source_bootstrap.py, and the diffs of admission_evidence, admission_runner, conversion_runner, store, tools/mutation_check.py. Test bodies read in part (names, fixtures).

Gate receipts: terminal 3b1ff1f3, log 8da2dd55, release d7479afe all match. result.json on ENG is byte-equal to the terminal. Log: 639 ok, 479 kills, ruff and mypy clean, baseline PASS. Run used DT_LIBRARY_MUTANT_TIMEOUT_SECONDS=270, workers 2.

## Finding M1 MEDIUM: routing PR with no mutants of its own
My N2 on PRs 38 and 41 said these guards need mutants before routing. This PR is the routing. tools/mutation_check.py gains none: grep for research, reddit, feed_entry, feed_source finds nothing, and the kill count stays 479 for about 1490 new production lines. So "479 intended kills" says nothing about the new code.

My probe on ENG-UK at this head: own extract, same layout and pandoc as the owner's run, baseline 639 ok, 22 applied mutants, each a full suite run. Log sha e5fd6865 (work/dtl42p/probe.log); one further mutant (v3 trigger) was invalid, target appears twice. 13 killed by assertion, 9 survived:
| Survivor | Guard | Reading |
|---|---|---|
| F3 | feed_entry_receiving.py:543 hop scheme https | real: _url admits http, nothing else refuses it |
| R3 | admission_runner.py evidence.citation_url != inspected.citation_url | real: only binding of the stored citation to the projection |
| S2 | store.py read_research_view candidate != binding.view | real: the social twin has a mutant, this one has none |
| S3 | store.py v3 table check before v3 to v4 | real: a weakened v3 is upgraded instead of refused; v2 has this test |
| B3 | feed_source_bootstrap.py _need(completed) | real, by reading: owner guard suppresses the failed final metadata check, the body already returned, positive escapes |
| F5 | preflight XInclude | equivalent, _feed_projection checks it again |
| R1 | research guard receipt type | equivalent, valid_evidence requires the type |
| R4 | context_utf8 bind | equivalent, hash chain through metadata and Subject |
B1 also survived; B2 catches the same change at guard exit, so it is a defence in depth, not a gap.

## Finding L1 LOW: redd.it subdomains
_is_reddit_provider_url refuses reddit.com, *.reddit.com and redd.it, not *.redd.it: i.redd.it, v.redd.it, preview.redd.it return False by probe. My D1 fix text said "is redd.it", so the gap is partly mine. Add the suffix.

## Finding L2 LOW: reader regex cost
2 MB of [ takes 70.6 s in _listing_projection (0.6 s at 20 KB, 6.9 s at 200 KB, linear at about 35 us per byte), with no timeout, inside the producer guard. Excluding [ from the label class removes it.

## Read, nothing found
Reddit binding and D1 are closed: requested equals configured for feeds and listing_html, aliases, trailing dot. XML preflight, projection, listing, canonical JSON, _SubjectBoundSource, evidence, research guard. Store v0 to v4 path, rowids, FTS, trigger; research rows are out of search and read(). CHECK probe: 2 accepted, 8 wrong combinations refused. _bounded as in my 04ceb3c8 note, N1 to N3 stand. Mutation harness: batches drain, no bound weakened beyond the approved set.
N1 and N3 from PR 41 concern list input and are not routed here.

Not done: no native or provider run. zeoreviewer whole read not seen at this time.
