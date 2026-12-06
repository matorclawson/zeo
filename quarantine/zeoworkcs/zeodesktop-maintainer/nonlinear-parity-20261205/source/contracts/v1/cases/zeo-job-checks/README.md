# Reviewed job-check composition

The cases in `cases/zeo-job-checks` pin the original ZEO composer at commit
`88b497f55e07e07f8680c991dc31b69281c73167` in `zeroemployeeorg/zeo`.
On the admitted gate, build `./cmd/zeo-job-checks` in a clean checkout of that
revision with Go 1.27. Then use the absolute binary path:

```sh
python3 contracts/v1/run.py \
  --cases contracts/v1/cases/zeo-job-checks \
  --engine "go=python3 contracts/v1/drivers/zeo-job-checks.py /absolute/path/to/zeo-job-checks"
```

Default discovery still runs cases for the built-in driver. These external-engine
cases run when explicitly selected with `--cases`. Repeat `--engine` with
distinct names to compare Go and Rust against the same cases.

`zeo_job_checks_compose` takes raw JSON strings `baseline` and `catalog`,
the reviewed `baseline_sha256`, and a map of synthetic fixture filenames to
UTF-8 strings in `inputs`. Raw strings preserve the exact catalog bytes for
digest and key validation. Use `existing_output` to seed a prior fragment.
The driver stages each request in a fresh temporary directory and checks the
composer's output file. It verifies the exact input-root line separately and
compares the rest of the fragment byte-for-byte. A refusal returns `invalid`
or `conflict` under the case protocol and must preserve output state. Refusal
cases assert stable reason categories alongside exit codes. The driver never
executes a generated fragment.
