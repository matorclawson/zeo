# specs/: contract packages (layout v0, 8 Nov 2026)

`services/<service>.yaml` (FORMAT.md v1) records what a service exposes and consumes, as found in its code. A package under `specs/<service>/` is different: it states what the service **promises**, precisely enough that another service can build and test against it without the provider's source. This follows the operator's rule of 8 Nov 2026: no service needs another service's implementation, source or storage to build, test or run. The record is org `projects/org/sow/service-contracts/`, SOW-1.

## Layout

| Path | Required | What |
|---|---|---|
| `specs/<service>/README.md` | yes | What the package covers, its status, the sources read with sha256, and open questions |
| `specs/<service>/manifest.yaml` | yes | `service_id`, owner, `provides` (capability, contract, major), known consumers, and what is left out |
| `specs/<service>/*.schema.json` | where data is exchanged | JSON Schema 2020-12 |
| `specs/<service>/*.openapi.yaml`, `*.asyncapi.yaml`, `*.arazzo.yaml` | where the interface is HTTP, events or a workflow | OpenAPI 3.1, AsyncAPI 3.0, Arazzo 1.0 |
| `specs/<service>/behaviour.md` | yes | Numbered normative rules (ordering, limits, errors, retries, what is not promised), each cited to the provider's code (see Rules, citations) |
| `specs/<service>/compatibility.md` | yes | The major version, and what counts as breaking |
| `specs/<service>/fixtures/` | yes | Valid and invalid examples. Each names the rules it exercises and its expected result |
| `specs/<service>/fixtures/README.md` | yes | The fixture format and the harness a runner must provide, complete enough to write a runner from it alone, without the provider's source |
| `specs/<service>/fixtures/fixture.schema.json` | yes | JSON Schema 2020-12 for one fixture file |

## Rules

- **Facts only, cited.** As in FORMAT.md v1, every behaviour is cited to the provider's code at an exact commit, as `repo@sha:path:line`, or as `file:line` under a header that names the repository and the full commit once. A package describes what the provider does today. A change to the provider goes through its own reviewed PR, never through a package.
- **Conformance is by fixtures, defined in the package.** The fixture format and the harness belong to the package (fixtures/README.md). A consumer must be able to run the fixtures without any file outside this repository.
- **No provider code here.** A provider check that runs the fixtures against the real implementation lives in the provider's repository, because it imports the provider's code.
- **Consumers pin.** Each consumer records the package path, commit and digests it was built and tested with.

## Status

A package's files do not carry a status that must change when it is merged. The repository is the status:
- on a branch or an open pull request, the package is **proposed**;
- once council approval and the operator's merge put it on `main`, it is **published** at that merge commit.

A consumer builds against a published package only, pinned by commit and file digests. A package's own version is in its manifest (`package_version`), separate from the provider's release version.

This layout becomes part of FORMAT v2 once a second package proves it.
