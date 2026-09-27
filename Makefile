# Inactive Go corpus-gate candidate, 2026-09-12. Do not include alongside Makefile.
# Adoption requires the exact original preimage, archive custody and independently
# qualified Go artifact/source. Run builds/tests only in the admitted isolated venue.
SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
# GNU Make 3.81 (the make macOS ships) ignores .SHELLFLAGS, so every recipe would run without -e
# and pipefail and a failing command could pass the gate. Refuse it by name; run the gate with
# GNU Make 3.82 or later, for example gmake (elders' note r11, ZEO-RT 2026-09-27 19:12Z).
ifeq ($(filter oneshell,$(.FEATURES)),)
$(error zeo.make_too_old: GNU Make $(MAKE_VERSION) ignores .SHELLFLAGS; run the gate with GNU Make 3.82 or later, for example gmake)
endif
.DEFAULT_GOAL := verify
.NOTPARALLEL:

# All three runtime inputs are explicit. No PATH lookup or interpreter fallback
# supplies a missing ZEO. The source tree is runtime-owned, never copied into org.
export ZEO ZEO_EXPECTED_SHA256 ZEO_RUNTIME_SOURCE
GO ?= go
export GO
export GOTOOLCHAIN := local

.PHONY: verify verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed

verify: verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed
	@$(MAKE) --no-print-directory -f "$(firstword $(MAKEFILE_LIST))" verify-environment
	@echo "make verify GREEN: every configured Go corpus gate passed"

verify-environment:
	@set -euo pipefail; \
	: "$${ZEO:?Set ZEO to the explicit absolute qualified Go binary}"; \
	: "$${ZEO_EXPECTED_SHA256:?Set the independently qualified binary SHA256}"; \
	: "$${ZEO_RUNTIME_SOURCE:?Set the explicit absolute qualified runtime source root}"; \
	case "$$ZEO" in /*) ;; *) echo "ZEO must be absolute" >&2; exit 1;; esac; \
	case "$$ZEO_RUNTIME_SOURCE" in /*) ;; *) echo "ZEO_RUNTIME_SOURCE must be absolute" >&2; exit 1;; esac; \
	[[ "$$ZEO_EXPECTED_SHA256" =~ ^[0-9a-f]{64}$$ ]] || { echo "ZEO_EXPECTED_SHA256 must be 64 lowercase hex characters" >&2; exit 1; }; \
	test -f "$$ZEO" && test -x "$$ZEO" && test ! -L "$$ZEO" || { echo "ZEO must be an executable regular non-symlink file" >&2; exit 1; }; \
	test -d "$$ZEO_RUNTIME_SOURCE" || { echo "runtime source is missing" >&2; exit 1; }; \
	for tool in git jq shasum od tr awk; do command -v "$$tool" >/dev/null || { echo "missing bootstrap tool: $$tool" >&2; exit 1; }; done; \
	command -v "$$GO" >/dev/null || { echo "installed Go toolchain is missing" >&2; exit 1; }; \
	command -v gofmt >/dev/null || { echo "installed Go formatter is missing" >&2; exit 1; }; \
	actual_sha="$$(shasum -a 256 -- "$$ZEO" | awk '{print $$1}')"; \
	test "$$actual_sha" = "$$ZEO_EXPECTED_SHA256" || { echo "ZEO binary digest mismatch" >&2; exit 1; }; \
	magic="$$(od -An -tx1 -N4 "$$ZEO" | tr -d '[:space:]')"; \
	case "$$magic" in 7f454c46|feedface|cefaedfe|feedfacf|cffaedfe|cafebabe|bebafeca|cafebabf|bfbafeca) ;; *) echo "ZEO must have an ELF or Mach-O header" >&2; exit 1;; esac; \
	physical_source="$$(cd -- "$$ZEO_RUNTIME_SOURCE" && pwd -P)"; \
	test "$$physical_source" = "$$ZEO_RUNTIME_SOURCE" || { echo "runtime source path must be canonical" >&2; exit 1; }; \
	source_git() { env -i PATH="$$PATH" HOME=/nonexistent GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_COUNT=0 GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 git -C "$$ZEO_RUNTIME_SOURCE" -c core.hooksPath=/dev/null -c core.fsmonitor=false "$$@"; }; \
	source_root="$$(source_git rev-parse --show-toplevel)"; \
	test "$$source_root" = "$$ZEO_RUNTIME_SOURCE" || { echo "runtime source must be the repository root" >&2; exit 1; }; \
	source_head="$$(source_git rev-parse --verify HEAD)"; \
	[[ "$$source_head" =~ ^[0-9a-f]{40}$$ ]] || { echo "runtime source HEAD is not a full Git SHA" >&2; exit 1; }; \
	source_status="$$(source_git status --porcelain --untracked-files=all)"; \
	test -z "$$source_status" || { echo "runtime source must be clean, including untracked files" >&2; exit 1; }; \
	test -f "$$ZEO_RUNTIME_SOURCE/go.mod" && test -f "$$ZEO_RUNTIME_SOURCE/go.sum" && test -f "$$ZEO_RUNTIME_SOURCE/Makefile" || { echo "runtime source build inputs are missing" >&2; exit 1; }; \
	identity="$$("$$ZEO" --version --json)"; \
	printf '%s\n' "$$identity" | jq -e -s --arg head "$$source_head" 'length == 1 and (.[0] | .language == "go" and .source.build_identity_available == true and .source.build_identity_modified == false and .source.runtime_release_sha == $$head)' >/dev/null || { echo "qualified Go binary and clean runtime source identity disagree" >&2; exit 1; }; \
	printf 'qualified Go corpus runtime: %s %s\n' "$$source_head" "$$actual_sha"

format-check lint typecheck: verify-environment
	@$(MAKE) --no-print-directory -C "$${ZEO_RUNTIME_SOURCE}" $@

# The historical tools-wide interpreter compilation is explicitly retired from
# this runtime gate. Preserve the named target as the actual Go compile gate.
syntax-check: typecheck
	@echo "syntax-check: runtime Go compilation is covered by typecheck"

test: verify-environment
	@cd -- "$${ZEO_RUNTIME_SOURCE}" && "$${GO}" test -count=1 -race \
		./internal/orgbriefcheck \
		./internal/orggovernance \
		./internal/doctrinecheck \
		./internal/physicalpath \
		./internal/orgseatregistry \
		./internal/orgwatchdog \
		./internal/sowmirror \
		./internal/tooling \
		./internal/corpus \
		./internal/cipolicygate \
		./cmd/zeo \
		./cmd/zeo-cutover
	@"$${ZEO}" envelope --self-test
	@"$${ZEO}" org-tools sow-mirror --selftest
	@"$${ZEO}" org-tools registry selftest
	@"$${ZEO}" org-tools watchdog selftest

verify-identity: verify-environment
	@"$${ZEO}" org-tools brief-check .
	@"$${ZEO}" --commit-check-corpus --root "$$(pwd -P)"

verify-doctrine: verify-environment
	@"$${ZEO}" org-tools doctrine-check .

verify-changed: verify-environment
	@"$${ZEO}" doctor --changed
