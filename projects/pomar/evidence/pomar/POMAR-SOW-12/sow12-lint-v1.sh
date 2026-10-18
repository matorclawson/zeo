#!/bin/sh
set -eu
expected=2c4ee24db1a968128827036ab34d427a1310813501c1201f06eda554951b7cd4
printf 'lint_start_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
id
actual=$(sha256sum /pomar/inputs/corpus.tgz | cut -d' ' -f1)
test "$actual" = "$expected"
printf 'corpus_input_match=%s\n' "$actual"
go version
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly
go build -o /tmp/zeo ./cmd/zeo
/tmp/zeo --version
mkdir /tmp/pomar-corpus
tar -xzf /pomar/inputs/corpus.tgz -C /tmp/pomar-corpus
cd /tmp/pomar-corpus
printf 'inbox_scope=preserved Pomar SOW chain only; current council read separately\n'
/tmp/zeo inbox pomar
/tmp/zeo locate pomar
/tmp/zeo lint --json projects/pomar/sow/pomar/POMAR-SOW-12-ci4-host-check-passed-publication-handoff.md
printf 'sow_lint=PASS\n'
printf 'lint_end_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
