# zeonewsroom `make verify` run receipts, 2026-10-08 and 2026-10-09

These receipts follow ZEO-RT's field list in [#796 6070382573](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070382573) Q3.

- **What they are:** actual runs by the zeonewsroom seat, under the operator's instruction of 2026-10-08 to implement the council ruling.
- **What they are not:** they are partial results, not full `make verify` acceptance. In every run, **the eight PostgreSQL tests are NOT_RUN** (`tests/test_editorial_postgres.py`, no disposable database configured).
- **The venue is not an admitted one.** They ran by hand on the seat's host, so they are records of runs, not admission.

**Common to every run below:**
- host `Mac-mini.local` (matormini); user `rodbot`, UID 501;
- uv 0.10.8 (`c021be36a`);
- `uv.lock` sha256 `e60d73d248f6be98b715f5f1366fe0b422dc404f9163902de949811bf81792c0`;
- `pyproject.toml` sha256 `a2903de5bfe658037ef5d39ddfa6b523d69907ae1eb721e5683467685ce92064`.

| Run | Source commit | Tree | Interpreter | Command | Exit | Log (this directory) · sha256 | Counts |
|---|---|---|---|---|---|---|---|
| PR #10 | `0cf1e82430e8e184559aeef17b4ae0806963b43d` | `3d09fe2adb44899e11cebb745a5e25e8abbf07b9` | `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom/.venv/bin/python` 3.14.3 (rebuilt with `uv sync --frozen`) | `make verify` | 0 | `verify-pr10-0cf1e82.log` · `4b30187057ab548ca67453003d98d100f5ca57e5d78ad2a49be8696153c6293d` | 70 passed, 8 skipped (**8 NOT_RUN**); ruff clean; mypy 35 files clean; doctor ok |
| PR #11 | `cd46884d6b64902704dcbb16c4dd1e76c2eb0f10` | `f9a06ea63352e959a641ddc88ed37318a502e9b0` | same | `make verify` | 0 | `verify-pr11.log` · `baa6e6439acd571a1ca45fc22d7ca12197d184724b073075163a6275ea84c3a9` | 56 passed, 8 skipped (**8 NOT_RUN**); doctor ok |
| **merged `main`** (PRs #10 + #11) | `db0ff22f9949d850fb03316c527276e6ba769017` | `188ebdfb780ba532a942acef05a645f703c383a7` | repo `.venv`, Python 3.14.3 | `make verify` | 0 | `verify-main-db0ff22f.log` · `0c7d9f6b8754462c421606e2102c1dfcaa6680209d11efee2b3bd316134c2009` | environment ok; 70 passed, 8 skipped (**8 NOT_RUN**); ruff clean; mypy 35 files clean; doctor ok |
| PR #12 (branch `zeonewsroom/publications-and-cli-20261009`) | `b8145e983e8fef337ba99c3b0ac9cd6c7fe3ee00` | `3c174f947e6eff625ae0f6ef12247fa67df1d010` | repo `.venv`, Python 3.14.3 | `make verify` | 0 | `verify-pr12-b8145e98.log` · `cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88` | environment ok; ruff clean; mypy 37 files clean; 76 passed, 8 skipped (**8 NOT_RUN**); dist-check and doctor ok |
| PR #12, second commit (Broker bounds test) | `893d3c569e563b9e7a40968d7dece7efa718039c` | `9ad9bf5e3937763ccefb4805a0d5b6603c7460b9` | repo `.venv`, Python 3.14.3 | `make verify` | 0 | `verify-pr12-893d3c56.log` · `ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8` | environment ok; ruff clean; mypy 37 files clean; 76 passed, 8 skipped (**8 NOT_RUN**); dist-check and doctor ok |
| SOW-01, fresh env | `83861cd1fbefc3104f1a5330c2a38f967f6db987` | `6747f4234b8fbea513ecceef8626278f6a137371` | `UV_PROJECT_ENVIRONMENT=<seat scratchpad>/venv-verify`, Python 3.14.3 | `make verify` | 0 | `verify-83861cd-fresh-env.log` · `90d567137404f234bcda308823e0eb8795df10578fdaec4a9a428d425a52841c` | 56 passed, 8 skipped (**8 NOT_RUN**); doctor ok |

**Notes:**
- **Exact source for PRs #10, #11 and #12.** Each run was made on the working tree immediately before its commit. `git status` showed only the files then committed, so each tree above is the tree that ran.
- **The stale-venv failure is kept for the record.** That run (`verify-83861cd-stale-venv.log`, exit 2 at typecheck) is not a result of the source.
- **Old receipts stay historical.** A new source or lock needs its own run.
