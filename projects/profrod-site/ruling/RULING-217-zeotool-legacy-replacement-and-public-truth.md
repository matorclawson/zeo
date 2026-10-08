---
ruling: "217"
title: "ZeoTool replaces the unshippable Quacktool surface with a bounded ZeoCore capability"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session 2026-08-26: authorize ZeoTool MIT rebrand and replacement; Sparring PR #1 review requires a filed decision"
created: "2026-08-26"
updated: 2026-10-08
landing_commit: self
binds: [master]
genre: ruling
---

# RULING-217 — ZeoTool is a deliberate replacement, not a renamed legacy package

## Ground

The public `profrodai/quacktool` repository declares GPL while its README and package
metadata contradict that declaration. Its only runtime contract imports the unavailable
`quackcore` package; its Makefile requires a missing sibling checkout. It therefore has
no honest, reproducible student installation path. The operator has attested control of
the Quacktool and former QuackCore copyrights, authorized a forward MIT grant, and
directed both product renames: Quacktool becomes **ZeoTool** and the core is
**ZeoCore**.

The live core is `zeroemployeeorg/zeocore`, an MIT package whose public tool API is not
the former QuackCore API. A textual rename would fabricate compatibility and preserve a
broken feature surface. The existing `profrod-site` Quacktool card also promises broad
media processing built on QuackCore/QuackVerse, which would be materially false after
the port.

## Binding decision

1. **Replace, do not emulate.** ZeoTool is authorized to replace the legacy Quacktool
   feature surface with one bounded, credential-free ZeoCore-native asset-copy
   capability. It is not authorized to claim generic image, video, audio, document, or
   QuackVerse automation until those behaviours have separately shipped with tests and
   learner documentation.
2. **Break the obsolete namespace honestly.** The distribution, import package, CLI,
   documentation, examples, and public card use `zeotool`/ZeoTool and ZeoCore. No
   QuackCore, QuackVerse, or QuackBuddy compatibility layer or misleading stale copy
   remains in the shipped current tree.
3. **MIT applies forward.** The current ZeoTool tree carries MIT and a dated operator
   authorization record. Historical GPL commits remain immutable history; this ruling
   does not rewrite them or make claims about third-party material outside the stated
   operator-held code.
4. **Boundary coverage is release-blocking.** Before the ZeoTool PR merges, committed
   behavioural tests must prove denial of traversal, output/workspace boundary escape,
   and symlink escape, plus the positive overwrite contract. A presence-only test is
   insufficient: each denial proves no outside read or write occurred.
5. **Public truth lands with the code.** Before the ZeoTool PR merges, the
   `profrod-site` open-source card must describe the actual bounded local capability,
   name ZeoCore, and neither claim the old media surface nor point to an already-renamed
   GitHub repository. The repository rename to `profrodai/zeotool` follows the reviewed
   code merge; GitHub's old URL redirect is preserved and the old repository name is not
   reused. **Post-rename closure is mandatory:** immediately after that rename, a
   coordinated PR set updates each repository in its own reviewable change: a ZeoTool PR
   updates package metadata and docs, a site PR updates the card, and a Resources PR
   updates provenance. Together they move to `https://github.com/profrodai/zeotool`,
   verify the new URL resolves, and prove no owned current-facing link retains the old
   canonical URL. Redirect behaviour is compatibility only, never the stated destination.
6. **Resources imports the reviewed successor only.** The consolidation program may
   replace its Quacktool clean-room marker with a pinned ZeoTool source record only after
   the upstream port is merged, its post-merge gate passes, and the source SHA is known.

## What this does not decide

This ruling does not authorize importing the former GPL source bytes into
`profrodai-resources`; it authorizes a reviewed MIT ZeoTool successor. It also does not
authorize new media-processing features, a PyPI release, or a GitHub repository rename
before the replacement code and public card are reviewed.

## Execution order

1. `zeotool-modernization` adds the four behavioural boundary cases and passes its gate.
2. `zeotool-site-card` lands a truthful card update in its own site PR.
3. Sparring re-reviews ZeoTool PR #1 against this ruling and both linked changes.
4. On clearance, merge ZeoTool, run its post-merge gate, then rename the GitHub repo.
5. Land the coordinated canonical-URL PR set: separate ZeoTool, site, and Resources PRs;
   then verify the new site and package URLs.
6. Pin that merged successor in the resources consolidation program.

## Channel audit

This ruling records the operator's in-session copyright/MIT and rebrand direction on
2026-08-26, plus Sparring's PR #1 findings. The legacy runtime and public-card claims
were read from live bytes before this decision. Behavioural acceptance remains the
ZeoTool test suite and the reviewed public card, not this text.
