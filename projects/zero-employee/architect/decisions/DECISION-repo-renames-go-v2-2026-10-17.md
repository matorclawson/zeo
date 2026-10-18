**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 (22:40 BST: zeo-site row) · **Status:** `ACTIVE` · **Supersedes:** DECISION-repo-renames-go-v1-2026-10-17.md

# Decision: carry out the repository renames now, and update every reference in the org (v2)

**What changed from v1:** the operator, 2026-10-17 about 21:00 UTC, after the archive dry run: ffmpeg-zeo and quackvideo become part of DuckTyper ("ffmpeg-zeo has primitives for ffmpeg, likely we need to find another name, while quackvideo should be dt-video, again as a video editor"). quackresearch "is what is today zeocreator", so it is archived as superseded. The two zeo-rt ruleset scratch repositories are kept. The archive list is in threads/repo-new/zeo-archive-legacy-apply-v1.heredoc.txt.

**Decided by:** the operator, 2026-10-17 about 19:30 UTC: "considering that we keep waiting and not much is happening, let's now carry out the renaming and re-organizing of our repos such that we can finally unify our umbrella, remember that this will also mean updating the references in the org".
**Mapping:** MAPPING-repo-renames-v2-2026-10-16.md (the three layers: infrastructure is zeo+word, publishing applications are dt-+word, media properties keep their names). The operator never answered the 9 open questions; his "carry out" adopts the Architect's bracketed defaults, listed below. Any of them can be reversed later: a rename can be renamed back and an archive unarchived.

## What changes
| Today | New | id |
|---|---|---|
| rodriveracom/zero-employee | **rodriveracom/zeoruntime** | 1328057021 |
| rodriveracom/zeobroadcastingstudio | **dt-broadcastingstudio** | 1375044344 |
| rodriveracom/zeobroadcastingstudio-assets | **dt-broadcastingstudio-assets** | 1402186799 |
| rodriveracom/zeonewsroom | **dt-newsroom** | 1358566111 |
| rodriveracom/ducktyper | **dt-animationstudio** | 1159694060 |
| rodriveracom/ducktyper-visuals | **dt-animationstudio-visuals** | 1386413285 |
| rodriveracom/ducktyper-assets | **dt-animationstudio-assets** | (read at the rename) |
| rodriveracom/zeo-site | **zeroemployee-site** (the operator, 2026-10-17 22:40 BST: "site: yes"; replaces the dt-site default: zeo-site is the zeroemployee.org website, and the common Astro platform is dt-publication-platform) | 1312759138 |
| rodriveracom/zeo-operator | **zeooperator** (default 5) | (read at the rename) |
| zeroemployeeorg/zeocreator | **zeroemployeeorg/dt-creator** (default 3; its PyPI name is unchanged) | 1357757063 |
| rodriveracom/zeoproofreader | dt-proofreader | DONE 2026-10-17 (1421258565) |
| zeroemployeeorg/ffmpeg-zeo | **zeroemployeeorg/dt-ffmpeg** (the Architect's pick for "another name"; the operator may change it) | (read at the rename) |
| zeroemployeeorg/quackvideo | **zeroemployeeorg/dt-video** (the operator) | (read at the rename) |

**Kept:** zeoapp, zeoarchitect, zeoconnect, zeocouncil, zeomerger, zeomessenger, zeorecorder, zeocore, pomar, profrod-site, the org- records repositories, zeofetch, dt-library, dt-publication-platform, and zeocore-examples (default 6).
**Archived (default 7; reversible):** zeroemployeeorg/org, ai-agency-os, quackverse, the duplicate zeroemployeeorg/sovereign-agent; rodriveracom/zeo-app, org, prof-site; zeo-rt's three scratch repositories; sovereignagents/brand. Each one is checked first: no open PR and no recent push, otherwise it is skipped and reported.
**Not in this pass:** the 26 private repositories in free-plan orgs (step S, still the operator's decision), and RasaHQ (not ours to rename).

## The order (so that merging never stops)
1. **The products accept both names first.** zeomerger looks repos up by name and checks the id (internal/merger/merger.go:205-208), and nothing forbids two names with one id. So its config gets the NEW names as extra entries with the same ids and seat prefixes. The council's installed config already has aliases for zeoruntime, dt-newsroom, dt-broadcastingstudio(-assets) and dt-animationstudio(-visuals). It gets dt-site, dt-creator, dt-animationstudio-assets and zeooperator, plus the new zeofetch, dt-library and dt-proofreader with their seats. That makes two reviewed operator pastes, in the R and U shape.
2. **Rename on GitHub:** one paste on the operator's iMac (rodriveracom), with a readback of each id. GitHub redirects the old names for git and the API.
3. **The forks follow:** the Architect renames each matorclawson fork to its parent's new name.
4. **The references:**
   - every seat points its clones' remotes at the new names (git remote set-url) and reads them back;
   - the Architect updates its tracker, its wrappers' repo lists and the operator's page;
   - zeo-ledger updates its push wrapper and the LIVE records (READMEs, CONTRIBUTING, charters, indexes, the operator's page, the mapping). Historical SOWs and rulings keep the names they were written under (append-don't-revert); a dated note at the top of the records index says what was renamed when;
   - each repo owner updates its own repository URLs (package metadata, CI workflows, docs), in one small PR each.
5. **The old names leave the configs** once every open PR and register line uses the new ones: one more pair of pastes, with veto_repo moved to zeooperator.

## Owners
- **The Architect:** the zeomerger paste, the fork renames, its own lists and the page.
- **zeocouncil:** its config PR and the install packet.
- **zeo-ledger:** the records and the push wrapper.
- **Each seat:** its remotes and its repository's own references.
- **The operator:** the three pastes (zeomerger, council, GitHub renames).
