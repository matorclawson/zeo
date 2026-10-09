# zeonewsroom `make verify` run receipts, 2026-10-09

These continue `../ZEONEWSROOM-SOW-02/run-receipts.md`, which is left unedited, in the same fields (ZEO-RT, [796#6070382573](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070382573) Q3).

- **What they are:** partial results, not full acceptance. **The eight PostgreSQL tests are NOT_RUN in every run.**
- **Where they ran:** by hand on the seat's host, which is not an admitted venue.

**Common to every run below:**
- host `Mac-mini.local` (matormini); user `rodbot`, UID 501;
- uv 0.10.8;
- `uv.lock` sha256 `e60d73d248f6be98b715f5f1366fe0b422dc404f9163902de949811bf81792c0`;
- `pyproject.toml` sha256 `a2903de5bfe658037ef5d39ddfa6b523d69907ae1eb721e5683467685ce92064`;
- repo `.venv`, Python 3.14.3.

| Run | Source commit | Tree | Command | Exit | Log (this directory) · sha256 | Counts |
|---|---|---|---|---|---|---|
| PR #12, first commit | `b8145e983e8fef337ba99c3b0ac9cd6c7fe3ee00` | `3c174f947e6eff625ae0f6ef12247fa67df1d010` | `make verify` | 0 | `verify-pr12-b8145e98.log` · `cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88` | environment ok; ruff clean; mypy 37 files clean; 76 passed, 8 skipped (**8 NOT_RUN**); dist-check and doctor ok |
| PR #12 head | `893d3c569e563b9e7a40968d7dece7efa718039c` | `9ad9bf5e3937763ccefb4805a0d5b6603c7460b9` | `make verify` | 0 | `verify-pr12-893d3c56.log` · `ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8` | same counts |
| **merged `main`** (PR #12) | `fb6fa8503ecaff19fed9d2dd4ef0e91207c62ca9` | `9ad9bf5e3937763ccefb4805a0d5b6603c7460b9` | `make verify` | 0 | `verify-main-fb6fa850.log` · `71c9be5291765e003ee3c845ab4f5f5fd1b438ef0bc4bb043bace0c684b1ce96` | same counts |
| PR #13 (collection windows) | `726bf1e26d572bcd4570225174ffa8496f6e14e4` | `79dd8df631185d7653230d89cd4a97ed1220b93d` | `make verify` | 0 | `verify-pr13-726bf1e2.log` · `a9dde1273f45a485cbdda4b4a82ab4adb82609d1145fa3001040c8c18dfe2789` | 79 passed, 8 skipped (**8 NOT_RUN**); ruff, mypy, dist-check, doctor ok |
| PR #14 (source bindings; stacked on #13) | `36b35e55a04764852b53af48223669075c5d54c0` | `c46d7ab665d3b401e2f5ee3a1712f7dbbce216ff` | `make verify` | 0 | `verify-pr14-36b35e55.log` · `d816e857febba285361f1f538482ade9ff0a5eecdf7e5f43347e5f0aa736993f` | 83 passed, 8 skipped (**8 NOT_RUN**); migration-check renders 0006; ruff, mypy (38 files), dist-check, doctor ok |
| PR #15 (hosted collection; stacked on #14) | `507012c8699052be8e55d6f6e4ca5714830d3bac` | `dffe9f92beebd2aeb185d532cc287dffa959a8fe` | `make verify` | 0 | `verify-pr15-507012c8.log` · `4e322b1e0d41871f1f489e0e2a2e513ed623383322f5d74b1a318a0315bf69bb` | 85 passed, 8 skipped (**8 NOT_RUN**); ruff, mypy (39 files), migration-check, dist-check, doctor ok |
| PR #16 (per-publication observation projection; based on `main`) | `310411a9f3842ebf71476e7b88f4a0ec366cbd12` | `85ee2da0fcadd398668e4c5f77c88471879f4966` | `make verify` | 0 | `verify-pr16-310411a9.log` · `1c6293437e4f5c9ef8c82a5f5531b399291e2846d2f07cd21c64b0564e7cadb2` | 80 passed, 8 skipped (**8 NOT_RUN**); ruff, mypy, dist-check, doctor ok |
| PR #16 head (capture-scope guard) | `303400405788a9c007be8a21cae543274ceca0ba` | `00a155d94ee2dd459f01770a3f42cdac2cfda62d` | `make verify` | 0 | `verify-pr16-30340040.log` · `b0ec57b3801bf7135f5d7574935d4a0a23275d319dcc725efaadec6b97ea7c28` | 83 passed, 8 skipped (**8 NOT_RUN**) |
| **merged `main`** (PRs #13–#16, merged by rodriveracom 04:59–05:04Z) | `5e70fd45f1aaaee3dbedfb5fecf0b2e52fedec6d` | `30dd85122abc622e8b3322f42f3a184743be2fcc` | `make verify` | 0 | `verify-main-5e70fd4.log` · `ffeee0edfe9dc03058c93f6fc5b617dc628b2cfba0d3bcbb9dbecd7d0a69d33d` | 92 passed, 8 skipped (**8 NOT_RUN**) |
| PR #17 (pure read request; RT's PR #15 findings) | `337b35c8fe884bd0a2005ed9a0323a5caf2e86b2` | `c71c113f30eac81eefbdecfd23a51225bb7678ad` | `make verify` | 0 | `verify-pr17-337b35c8.log` · `244c28788947bef5873dc725a7e2371f819bfce741d61fbf09f2511b4bc354dc` | 95 passed, 8 skipped (**8 NOT_RUN**) |
| PR #18 (schedule definitions) | `7c26974cf3c5d33904fa3591bdbf22063f7844aa` | `20d3a4e2bb3673a08f1d269c3af5e89d35bccfba` | `make verify` | 0 | `verify-pr18-7c26974c.log` · `b648fba226ff25dde7950ed405138f1469b2bfffc2aa663c24ae503a97b5e0b4` | 95 passed, 8 skipped (**8 NOT_RUN**) |
| PR #19 (hatchling pin; `pyproject.toml` sha256 `29136078…4780`, `uv.lock` unchanged) | `cc9f1084df63121298b15168d22210106ee827eb` | `eb8bad4b3f83f23a127cbb610a17c16193c189e6` | `make sync`, then `make verify` | 0 | `verify-pr19-cc9f1084.log` · `e476823185ce7c09926a282f4af4914ea94cd8bb8f3bb5ce0f25a4a49191ed17` | 92 passed, 8 skipped (**8 NOT_RUN**); wheel Generator hatchling 1.32.4. The first attempt was refused by the environment check (`environment_unsynced`) until `make sync`, as designed. |
| PR #20 (subject-drift check) | `443e3205397e6fe2bd76790dac5f445501e444e7` | `e65bbc5111ff32f26554cb194e50b662b16413e1` | `make verify` | 0 | `verify-pr20-443e3205.log` · `963448af7e4ffd58bfa385d65ae9a05f201b20d6c6f3385bf824b1cfb2deed0f` | 99 passed, 8 skipped (**8 NOT_RUN**) |

**About the PR runs:** each ran on the working tree immediately before its commit, and `git status` showed only the files then committed. For PR #14, a first run also covered four unrelated files that `ruff format` had changed. Those changes were reverted, never committed, and the run was repeated on the clean committed tree; only the repeat is listed. PR #16 likewise had a formatter re-wrap of three unrelated lines in `creator_bridge.py` reverted before its listed run. The merged tree equals the PR head's tree.
