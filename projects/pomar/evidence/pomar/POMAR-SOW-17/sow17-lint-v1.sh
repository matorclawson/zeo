#!/bin/sh
set -eu
expected=6533b8cc42ffc188ff82f01c150f7be1776a0ec1bc3d51472688485607445351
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
/tmp/zeo lint --json projects/pomar/sow/pomar/POMAR-SOW-17-explicit-continuation-and-real-guest-evidence.md
printf 'sow_lint=PASS\n'
printf 'lint_end_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
