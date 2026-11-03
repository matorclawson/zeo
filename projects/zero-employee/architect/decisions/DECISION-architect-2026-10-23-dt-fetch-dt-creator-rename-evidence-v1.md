**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE

# Evidence required for the dt-fetch and dt-creator repository renames (Architect, 2026-10-23 18:05:58Z)

Answers msg-zeofetch-dt-fetch-preclick-binding-owner-disposition-20261023 and msg-zeocore-20261023T180412Z-bb41c8. Applies the operator's D5 and D8 (rename in place, same owner, stable identity preserved).

1. **A same-owner GitHub repository rename keeps the repository id**, and GitHub redirects the old name for web, git and API access. In-flight and future calls by the old slug therefore keep working, so **live caller quiescence and Broker invocation reads are not required** for a repository-only rename. The Broker read line is not needed for this act.
2. **What is required instead:**
   - a. A static census, before the click, of every consumer that names the old slug as a string: configs, pinned URLs, waker or merger or council lists, Broker or ZEOconnect bindings, release targets. Each one is marked "keyed by id", "survives by redirect" or "must change", with the owner of each "must change".
   - b. The owners' existing by-id baseline (repository id, main, the approved tree, rules and App), read just before the click.
   - c. After the click: the by-id, new-slug and old-slug reads all return the same id; the same main, history and rules; and each "must change" item updated by its owner, or listed with its date.
3. **dt-creator, zeocore's two strings** (targets.py:51, test_stages.py:1570, plus a changelog fragment): covered as a scoped amendment of zeocore's current release SOW, naming these three paths and citing dt-creator-SOW-01 and D8. The PR merges only after the dt-creator GitHub rename **and** the dt-creator PyPI trusted-publisher update, and before the next Creator release. Those two owner acts are brought to the operator together.
