DuckTyper needs bounded source/evidence budgets, a separate worker service, and terminal GitHub check results for blocked or canceled qualifications. This PR adds those policies while preserving historical defaults, receipt identities and verified-evidence requirements.

Current head: 6a67eaf626d49fbf7da49e7049f402a7a0143931, updated onto main9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b after PR131 merged. GitHub reports MERGEABLE and owner approval on this exact head.

Current qualification: Woodpecker pipeline56/workflow135/agent4 is running the full gate on this head. A new ci/zeo/runtime App attestation is still required. The standing controller retained its source-observation hold during main movement; the PR base now matches main and the supported controller retry/start is prepared under issue717's operator-delegation rule.

Historical evidence, not transferred to this new head: predecessor58d06c7aed009c90b3fdf3458827a10d5e42e2a1 passed full isolated make verify and received standing App4796237 success check106192438470 from pipeline49/workflow127/agent4. The check's output.summary matches runtime receipt digestsha256:cb402f0c9c5cd5c2538586264906dd7ff0d5e595942ab1688f1123240132d847. This was issue717's first unattended standing attestation.

The org worker and controller have been provisioned and activated; earlier statements that they were not active are superseded by the retained issue717 evidence. Bootstrap revocation remains a separate operator act. This PR does not authorize activating DuckTyper's new policy or changing its existing worker, venue or claim.
