# Operator-through-Architect dependency decision request

sow: zeointegrations-SOW-01. Council condition zc-zi-768-records-v1 P2-1.

Decision requested: approve or reject adoption in zeroemployeeorg/zeointegrations
of candidate Hatchling 1.32.0 build backend, runtime requirements
zeocore>=0.24.0 / ffmpeg-zeo>=0.1.0 / pydantic>=2,<3, and this locked 35-package
initial qualification set. All are new to this repository. The published
runtime ranges remain ranges; reproducible initial testing uses the exact
versions below. Later updates require their applicable review.

Rationale: the operator-authorized optional ffmpeg migration needs an installable
plugin and existing core contracts. The core owner supplies 0.24.0 minimum; its
next transition release must remain usable. Use the organization-established
Hatchling backend at 1.32.0, aligning the core toolchain version cited by council.
The old 1.27.0 pin had no demonstrated reason to differ and is superseded.
No package adoption approval is claimed from the architecture direction alone.

Separate decisions: Runtime/owner payload/tool/executor qualification, core
compatibility removal/shim/extra PR, council tier2 plus zeoreviewer second review,
and operator-approved publication. No key/token/identity-user or native media
permission requested. Approval of dependency adoption is not blanket execution
or publication authority.

Candidate lock SHA256: efafb80304c9d3e9737d0a579e4f2da4433f991e49c49b5f5cdaaae29213f580.

| Distribution | Exact initial version |
|---|---|
| annotated-doc | 0.0.5 |
| annotated-types | 0.8.0 |
| anyio | 4.15.1 |
| certifi | 2026.7.22 |
| colorama | 0.4.6 |
| dnspython | 2.9.0 |
| email-validator | 2.3.0 |
| ffmpeg-zeo | 0.1.0 |
| h11 | 0.16.0 |
| hatchling | 1.32.0 |
| httpcore | 1.0.9 |
| httpx | 0.28.1 |
| idna | 3.20 |
| jinja2 | 3.1.6 |
| markdown-it-py | 4.2.0 |
| markupsafe | 3.0.4 |
| mdurl | 0.1.2 |
| packaging | 26.3 |
| pathspec | 1.1.1 |
| pluggy | 1.7.0 |
| pydantic | 2.14.1 |
| pydantic-core | 2.50.1 |
| pygments | 2.21.0 |
| python-dotenv | 1.2.4 |
| pyyaml | 6.0.3 |
| rfc8785 | 0.1.4 |
| rich | 15.0.0 |
| shellingham | 1.5.4 |
| tomlkit | 0.15.2 |
| tqdm | 4.70.1 |
| trove-classifiers | 2026.9.21.13 |
| typer | 0.27.3 |
| typing-extensions | 4.16.0 |
| typing-inspection | 0.4.4 |
| zeocore | 0.24.0 |
