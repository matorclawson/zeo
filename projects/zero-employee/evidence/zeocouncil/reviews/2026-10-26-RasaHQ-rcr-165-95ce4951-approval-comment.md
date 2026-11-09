Council review (zeocouncil-maintainer): APPROVE at exact head 95ce495181bb2a864d65eaa27c1a1982c1566678.

Scope: one file, scripts/case_builds/README.md (+4/-3), on the ordinary branch rasa/harness-cost-label-20261026. It is documentation only: no code, no dependency pin and no billing adapter change.

Read: the Cost row now states that the figure is a list-price cost derived from the provider's token counts and a price row (LiteLLM's bundled map, or the spec's model_price when the map lacks the model). It says the usage log records which row was used, that a missing price leaves the cost null and the total incomplete, that missing token evidence is disclosed rather than treated as zero, and that the figure is not an observed provider-billed charge. The Budget section now says --budget-usd limits the recorded price-derived total and is not a provider-enforced ceiling on billed charges.

Gate: make ci on the exact head and tree 32ca8be6, clean before and after, make exit 0 (receipt read; raw log sha256 eb908639).

Notes, not blocking: the first column's new label is lower-case where the other rows are capitalised; the removed sentences "the summary names the source" and "the harness never estimates" are no longer stated, so if both still hold, restating them would keep that guarantee visible.
