SHELL := /bin/bash
PYTHON ?= python3
ZEO ?= zeo

.PHONY: verify verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed

verify: verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed
	@echo "make verify GREEN: every configured corpus gate passed"

verify-environment:
	@command -v "$(PYTHON)" >/dev/null || { echo "python3 is required" >&2; exit 1; }
	@command -v "$(ZEO)" >/dev/null || { echo "zeo is required" >&2; exit 1; }
	@"$(PYTHON)" -c 'import pytest' || { echo "pytest is required for the existing collected test suite" >&2; exit 1; }

format-check:
	@echo "FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration"

lint:
	@echo "LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration"

typecheck:
	@echo "TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration"

syntax-check:
	@"$(PYTHON)" -m compileall -q tools

test:
	@"$(PYTHON)" -m pytest -q \
		tools/brief-registry/test_check_brief_numbers.py \
		tools/corpus-verify/test_check_doctrine.py \
		tools/corpus-verify/test_ci_changed_governance.py \
		tools/seat-registry/test_presence.py \
		tools/seat-registry/test_resolve_membership.py \
		tools/seat-watchdog/test_watchdog.py \
		tools/seat-watchdog/test_rotation.py \
		tools/hooks/test_pre_push_batch.py \
		tools/hooks/test_ci_governance_batch_v5.py
	@"$(PYTHON)" tools/message-envelope/lint_envelope.py --self-test
	@"$(PYTHON)" tools/stream-instruments/zeo-mirror-sync.py --selftest

verify-identity:
	@"$(PYTHON)" tools/brief-registry/check_brief_numbers.py .
	@"$(ZEO)" --commit-check-corpus

verify-doctrine:
	@"$(PYTHON)" tools/corpus-verify/check_doctrine.py .

verify-changed:
	@"$(ZEO)" doctor --changed
