#!/bin/sh
set -eu
expected=389395e46ef40d129ee8234ffa8bd33bb9499c857b4952ab85d08a9f38039d4a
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
/tmp/zeo lint --json projects/pomar/sow/pomar/POMAR-SOW-19-record-driven-stale-event-qualification.md
printf 'sow_lint=PASS\n'
printf 'lint_end_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
