#!/bin/sh
set -eu
expected=2e17e03c2dc2fa3b335ee91924b39cb65bd714a94f15adbafee1aae74d8c2d6a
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
/tmp/zeo lint --json projects/pomar/sow/pomar/POMAR-SOW-13-agent-environment-implementation-checkpoint.md
printf 'sow_lint=PASS\n'
printf 'lint_end_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
