# Console elder acceptance and trial polish — one-file review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on updated actual-window evidence; code is reviewable.

Issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/614
Exact polish source: `8efa6bc6e51162e2b48213b9d947c880c16fcca8`. Base is merged PR98, `3fb706f`.

Both elders accept Rev9 at source and recorded-window scope. No blocking defect remains in that accepted revision. Their full comments appear below. This response implements their five trial-polish notes and a compact resizable roster, without reopening the accepted kernel or claiming Rod's real-seat working session has occurred.

Implemented: one authority qualifier; remaining-time expiry copy; roster-level repair notice; admission ID in row help and accessibility metadata; one native window title; 210–300 point resizable roster. Instrument v12 checks the full ID on the selected native row and still requires the correct rendered pane marker with its sibling excluded.

**Revision 2 correction:** Both elders found that v11 still searched globally for the removed renewal copy. V12 preserves v11, checks the expiry label only after selecting the fixture, and binds it to the exact selected admission row. Eight controlled predicate cases reproduce the old failure and verify the correction. These are not native window evidence.

**Verification:** full runtime gate and final native console checks passed. The actual-window gate refused the locked desktop with underlying exit77; Screen Recording and Accessibility were already authorized. The final v12 preflight also returned77. Its native full-ID lookup and the new split geometry therefore remain behavior-unverified. The formatting gate initially rejected v10; its exact attempted bytes are retained here. Existing Ruff formatted v11 and AST equality proves no semantic formatting change. No actual polished-window screenshot, human taste acceptance, live Codex trial or writable interaction is claimed.

This file includes all changed source, relevant native context, exact diff, review bodies and logs. The single included screenshot is HISTORICAL: the earlier actual console, accepted as behavior evidence but rejected in visual character. No source repository access is needed to examine the changes. Prior Rev9 remains the accepted record; this packet does not repackage or invalidate it. The runtime's separate gateway work on issue641 remains the next integration dependency.

To reconstruct the included files and historical image locally, save this helper as extract.py and run `python3 extract.py PACKET.md extracted`. It performs no network access or source execution. Current images cannot be supplied until the desktop is unlocked.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~python
import base64, hashlib, html, json, pathlib, re, sys
packet = pathlib.Path(sys.argv[1]).read_text()
destination = pathlib.Path(sys.argv[2])
destination.mkdir(exist_ok=False)
pattern = r'^<!-- ZEO-EMBED (\{[^\n]+\}) -->\n~{32}[^\n]*\n(.*?)\n~{32}\n'
seen = set()
images = []
for match in re.finditer(pattern, packet, re.M | re.S):
    meta = json.loads(match.group(1))
    relative = pathlib.PurePosixPath(meta['path'])
    assert not relative.is_absolute() and '..' not in relative.parts
    assert meta['path'] not in seen
    seen.add(meta['path'])
    data = base64.b64decode(match.group(2), validate=False) if meta['encoding'] == 'base64' else match.group(2).encode()
    assert len(data) == meta['bytes']
    assert hashlib.sha256(data).hexdigest() == meta['sha256'], meta['path']
    path = destination.joinpath(*relative.parts)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    if relative.suffix == '.png':
        images.append((meta['path'], meta.get('caption', meta['path'])))
assert seen, 'No embedded records found'
page = ['<!doctype html><meta charset="utf-8"><title>Zeo review evidence</title><style>body{font:16px system-ui;max-width:1200px;margin:32px auto;background:#f4f0e8;color:#171816}img{max-width:100%;height:auto}figure{margin:24px 0}figcaption{padding:12px 0}</style><h1>Zeo native study and historical evidence</h1><p>Current study images are hosted native layout renders. They are not live runtime proof or an accepted visual verdict.</p>']
for path, caption in images:
    page.append('<figure><figcaption>' + html.escape(caption) + '</figcaption><img src="' + html.escape(path, quote=True) + '"></figure>')
(destination / 'index.html').write_text('\n'.join(page))
print('Verified and extracted', len(seen), 'files; open', destination / 'index.html')

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


### disposition/ZEO-APP-EXPIRY-HARNESS-CORRECTION-2026-09-09-Rev-1.md

<!-- ZEO-EMBED {"path": "disposition/ZEO-APP-EXPIRY-HARNESS-CORRECTION-2026-09-09-Rev-1.md", "encoding": "utf-8", "bytes": 2846, "sha256": "8146cb8aedc3e721f8869267a2c6ced6bb191c6162bb39dd4c2b21628460ec42"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
# Correct the selected-fixture expiry assertion

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING; actual-window evidence remains HELD.

Both elders accept the five polish changes at source-review scope and identify a blocking test mismatch in v11. Their comments are issue614/5593570169 and issue614/5593571269. The app deliberately stopped rendering the renewal suggestion, but the harness still waited for it. The locked preflight prevented execution from reaching that stale assertion. I missed that remaining consumer of the changed copy. The formatting AST comparison preserved the bug and never established the assertion's correctness.

V11 stays unchanged. V12 removes the stale whole-window search. After selecting the first fixture and verifying its rendered pane, the harness calls selected_expiry(0). That helper first checks the selected row's exact full admission identity and fixture label, then matches a complete positive remaining-minutes line in the selected row's text. It never searches global window text for expiry. The separate ConsolePolicySmoke tests continue to check calculation/expiry boundaries. This harness predicate checks row binding and label presence; it does not replace those policy tests or claim an atomic multi-query AX snapshot.

The private regression instrument extracts and executes the actual v11 predicate and v12 selected/selected_expiry functions from their ASTs, with controlled accessibility responses. It reproduces the old predicate rejecting the current fixture label. Eight literal cases then pass: correct fixture; later remaining time; removed copy rejected; matching expiry on a wrong admission rejected; wrong fixture name rejected; expiry elsewhere in the window rejected; expired row rejected; zero minutes rejected. These are controlled predicate tests, not a native execution. The app's actual AX hierarchy and new geometry remain unverified until the unlocked run.

Only Makefile and the new v12 harness change in the runtime repository. The native app, probe, runtime kernel, renderer, earlier scripts and policy tests are unchanged. The Makefile now invokes v12. Existing Ruff format/lint checks pass. The native preflight still returns77 with screen_locked=true, ax_trusted=true and screen_capture_allowed=true. No new screenshot or window verification is claimed, and no renewed capture permission is needed.

The next act after unlock is the existing actual-window gate using v12, followed by inspection of the compact roster and full-ID lookup and publication of a current screenshot. Rod's laptop comfort, real-seat redraw and working-session usefulness remain separate. The accepted Rev9 proof and bounded polish direction remain accepted at their stated scopes; no additional architecture or product change is commissioned by this correction.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/Makefile

<!-- ZEO-EMBED {"path": "source/Makefile", "encoding": "utf-8", "bytes": 19054, "sha256": "1b93dd1d13cdfd4c86f1cbfb4fbaed88e238e50a99674c46e0f503f0fcf78a48"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
# ============================================================
# sovereignagents — zeo Makefile
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

VENV_NAME := .venv
REPO_ROOT := $(shell pwd)
PYTHON := $(REPO_ROOT)/$(VENV_NAME)/bin/python
UV := $(shell command -v uv 2>/dev/null || echo "uv")

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

SRC := src/zero_employee
TESTS := tests

.DEFAULT_GOAL := help

help: ## Show this help menu
	@echo ""
	@echo "${YELLOW}zero-employee — Development & Governance Guide${RESET}"
	@echo ""
	@echo "${YELLOW}Setup:${RESET}"
	@echo "  ${GREEN}make setup${RESET}             - Full dev setup (venv + editable install + dev deps)"
	@echo "  ${GREEN}make check-env${RESET}         - Verify virtual environment & imports"
	@echo ""
	@echo "${YELLOW}THE GATE (run before every commit):${RESET}"
	@echo "  ${GREEN}make verify${RESET}            - Umbrella gate (project registry + active projects)"
	@echo "  ${GREEN}make verify-projects${RESET}   - Validate monorepo project topology"
	@echo "  ${GREEN}make verify-runtime${RESET}    - zeo-runtime gate (Python + Go)"
	@echo "  ${GREEN}make verify-app${RESET}        - Build and test the frontend-only voice POC"
	@echo "  ${GREEN}make verify-python${RESET}     - Python format, lint, tests, and distribution"
	@echo "  ${GREEN}make verify-go${RESET}         - Go format, vet, race tests, and crash gate"
	@echo "  ${GREEN}make meeting-runtime-test${RESET} - Focused meeting ledger, protocol, and socket tests"
	@echo "  ${GREEN}make verify-full${RESET}       - Clean caches + reinstall + full verify"
	@echo ""
	@echo "${YELLOW}Individual Checks:${RESET}"
	@echo "  ${GREEN}make format${RESET}            - Auto-fix code formatting (ruff)"
	@echo "  ${GREEN}make format-check${RESET}      - Check formatting only"
	@echo "  ${GREEN}make lint${RESET}              - Run ruff linting checks"
	@echo "  ${GREEN}make typecheck${RESET}         - Run mypy type checking"
	@echo "  ${GREEN}make test${RESET}              - Run pytest suite via uv"
	@echo "  ${GREEN}make dogfood${RESET}           - Run zeo on sovereignagents corpus"
	@echo ""
	@echo "${YELLOW}Tool Installation:${RESET}"
	@echo "  ${GREEN}make install-tool${RESET}      - Install zeo globally via uv tool"
	@echo ""
	@echo "${YELLOW}APP-V0 GitHub delivery:${RESET}"
	@echo "  ${GREEN}make app-v0-help${RESET}       - Print the safe activation sequence"
	@echo "  ${GREEN}make app-v0-build${RESET}      - Build the local Go delivery binary"
	@echo "  ${GREEN}make app-v0-daemon-status${RESET} - Report launchd state without changing it"
	@echo "  ${GREEN}make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json${RESET}"
	@echo "                            - Check local prerequisites without contacting GitHub"
	@echo ""
	@echo "${YELLOW}CI usage measurement:${RESET}"
	@echo "  ${GREEN}make ci-usage-help${RESET}       - Print the safe CI-C2 receipt walkthrough"
	@echo "  ${GREEN}make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/path.json${RESET}"
	@echo "  ${GREEN}make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD${RESET}"
	@echo ""
	@echo "${YELLOW}Clean:${RESET}"
	@echo "  ${GREEN}make clean-caches${RESET}      - Remove test/lint caches and pyc files"
	@echo "  ${GREEN}make clean${RESET}             - Remove build artifacts and caches"
	@echo "  ${GREEN}make clean-all${RESET}         - Remove build artifacts and .venv"
	@echo ""
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""

.PHONY: env
env: ## Create virtual environment using uv
	@echo "${BLUE}Creating virtual environment with uv...${RESET}"
	# --clear: never prompt when .venv already exists. An interactive "replace it?"
	# confirmation during `make verify-full` leaves leftover keystrokes (e.g. typing
	# "yes" when only "y" is consumed) in the shell buffer as a bogus next command.
	@$(UV) venv --clear $(VENV_NAME)
	@echo "${GREEN}✓ Virtual environment created in $(VENV_NAME)${RESET}"

.PHONY: install
install: ## Install zeo in editable mode, plus the dev dependency group
	@echo "${BLUE}Installing zero-employee in editable mode...${RESET}"
	@if [ ! -d "$(VENV_NAME)" ]; then $(MAKE) --no-print-directory env; fi
	@$(UV) pip install -e . --python $(PYTHON)
	@$(UV) pip install --group dev --python $(PYTHON)
	@echo "${GREEN}✓ zeo installed${RESET}"

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: format+lint, pre-push: tests + changed governance files)${RESET}"

.PHONY: setup
setup: ## Create environment and install all dependencies
	@echo "${BLUE}Setting up zeo development environment...${RESET}"
	@$(MAKE) --no-print-directory env
	@$(MAKE) --no-print-directory install
	@$(MAKE) --no-print-directory hooks
	@$(MAKE) --no-print-directory check-env

.PHONY: check-env
check-env: ## Verify virtual environment is active and zero_employee is importable
	@echo "${BLUE}Checking environment...${RESET}"
	@if [ ! -f "$(PYTHON)" ]; then echo "${RED}Virtual environment not found at $(PYTHON). Run 'make setup'.${RESET}"; exit 1; fi
	@$(PYTHON) --version
	@$(PYTHON) -c "import zero_employee; print(f'OK: zero_employee at {zero_employee.__file__}')" || (echo "${RED}Import failed — run 'make setup'${RESET}" && exit 1)
	@echo "${GREEN}✓ Environment check passed${RESET}"

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: ## Validate projection-only project manifests and path ownership
	@$(UV) run python scripts/check_project_registry.py

.PHONY: verify-runtime
verify-runtime: verify-python verify-go ## zeo-runtime gate: Python compatibility plus Go runtime

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-python
verify-python: ## Python format, lint, tests, wheel/sdist isolation, and installed entry point
	@echo "${BLUE}Running Python doctrine gate...${RESET}"
	@echo ""
	@echo "${BLUE}[1/5] format-check${RESET}"
	@$(MAKE) --no-print-directory format-check
	@echo ""
	@echo "${BLUE}[2/5] lint${RESET}"
	@$(MAKE) --no-print-directory lint
	@echo ""
	@echo "${BLUE}[3/5] release-fragment${RESET}"
	@$(UV) run python scripts/check_release_fragment.py
	@echo ""
	@echo "${BLUE}[4/5] test${RESET}"
	@$(MAKE) --no-print-directory test
	@echo ""
	@echo "${BLUE}[5/5] Python distribution coexistence${RESET}"
	@$(UV) run python scripts/check_python_distribution.py
	@echo ""
	@echo "${GREEN}=== make verify-python GREEN ===${RESET}"

.PHONY: build-go
build-go: ## Build the Go product binary without replacing Python zeo on PATH
	@mkdir -p bin
	@go build -o bin/zeo ./cmd/zeo

.PHONY: app-v0-help app-v0-build app-v0-daemon-install app-v0-daemon-start app-v0-daemon-stop app-v0-daemon-status app-v0-preflight app-v0-integrate
app-v0-help: ## Print the APP-V0 activation and canary sequence
	@echo ""
	@echo "${YELLOW}APP-V0 safe path${RESET}"
	@echo "  1. Read docs/github-app-delivery.md completely."
	@echo "  2. Run: make app-v0-build"
	@echo "  3. Run once: make app-v0-daemon-install"
	@echo "  4. Run: make app-v0-daemon-start"
	@echo "  5. Verify: make app-v0-daemon-status"
	@echo "  6. Complete the documented GitHub App and Keychain ceremony."
	@echo "  7. Obtain a machine-generated, secret-free transaction JSON. Do not hand-author it."
	@echo "  8. Run: make app-v0-preflight APP_V0_TRANSACTION=/absolute/path.json"
	@echo "  9. Canary only: make app-v0-integrate APP_V0_TRANSACTION=/absolute/path.json APP_V0_CONFIRM=MERGE_EXACT_HEAD"
	@echo " 10. Require the two App checks only after the canary is independently certified."
	@echo ""
	@echo "The integrate target can merge a PR. The preflight target cannot."

app-v0-build: build-go ## Build bin/zeo for APP-V0 without installing or starting anything
	@echo "${GREEN}APP-V0 binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

app-v0-daemon-install: app-v0-build ## Install the local launchd definition; does not start it
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon installation requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon install
	@echo "${GREEN}launchd definition installed; run make app-v0-daemon-start${RESET}"

app-v0-daemon-start: app-v0-build ## Start or restart the installed ZEO launchd service
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon start requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon start
	@./bin/zeo daemon status

app-v0-daemon-stop: app-v0-build ## Stop the ZEO launchd service without deleting its state
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 daemon stop requires macOS${RESET}"; exit 1)
	@./bin/zeo daemon stop
	@./bin/zeo daemon status

app-v0-daemon-status: app-v0-build ## Read launchd installed/loaded/running state; never mutates it
	@./bin/zeo daemon status

app-v0-preflight: app-v0-build ## Check local APP-V0 prerequisites; never contacts GitHub or merges
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}APP-V0 production activation requires macOS${RESET}"; exit 1)
	@test -x /usr/bin/security || (echo "${RED}macOS Keychain command not found${RESET}"; exit 1)
	@test -n "$(APP_V0_TRANSACTION)" || (echo "${RED}Set APP_V0_TRANSACTION to an absolute transaction JSON path${RESET}"; exit 1)
	@case "$(APP_V0_TRANSACTION)" in /*) ;; *) echo "${RED}APP_V0_TRANSACTION must be an absolute path${RESET}"; exit 1;; esac
	@test -f "$(APP_V0_TRANSACTION)" || (echo "${RED}Transaction file not found: $(APP_V0_TRANSACTION)${RESET}"; exit 1)
	@python3 scripts/check_app_v0_transaction.py "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | python3 -c 'import json,sys; s=json.load(sys.stdin); assert s == {"installed": True, "loaded": True, "running": True}, f"daemon is not ready: {s}"'
	@echo "${GREEN}APP-V0 local preflight passed; GitHub installation and live authority are still verified by the integrate command${RESET}"

app-v0-integrate: app-v0-preflight ## CAN MERGE: execute one exact-head governed delivery transaction
	@test "$(APP_V0_CONFIRM)" = "MERGE_EXACT_HEAD" || (echo "${RED}Refusing: set APP_V0_CONFIRM=MERGE_EXACT_HEAD after reading the canary checklist${RESET}"; exit 1)
	@./bin/zeo delivery integrate --file "$(APP_V0_TRANSACTION)"

.PHONY: ci-usage-help ci-usage-build ci-usage-record ci-usage-show
ci-usage-help: ## Print the CI usage receipt walkthrough
	@sed -n '1,240p' docs/ci-usage.md

ci-usage-build: build-go ## Build the local binary used for CI usage receipts
	@echo "${GREEN}CI usage binary ready at $(REPO_ROOT)/bin/zeo${RESET}"

ci-usage-record: ci-usage-build ## Validate and persist one provider-neutral daily CI snapshot
	@test -n "$(CI_USAGE_SNAPSHOT)" || (echo "${RED}Set CI_USAGE_SNAPSHOT to a JSON file${RESET}"; exit 1)
	@./bin/zeo ci usage record --runtime-root "$(CI_USAGE_ROOT)" --file "$(CI_USAGE_SNAPSHOT)"

ci-usage-show: ci-usage-build ## Show persisted CI usage receipts for one UTC day
	@test -n "$(CI_USAGE_DATE)" || (echo "${RED}Set CI_USAGE_DATE to YYYY-MM-DD${RESET}"; exit 1)
	@./bin/zeo ci usage show --runtime-root "$(CI_USAGE_ROOT)" --date "$(CI_USAGE_DATE)"

.PHONY: verify-go meeting-runtime-test
meeting-runtime-test: ## Verify meeting protocol, ledger, authority, replay, and Unix-socket API
	@go test -count=1 ./internal/meetings ./internal/service

verify-go: ## Go format, vet, race tests, and portable Unit 1 crash gate
	@echo "${BLUE}Running Go Unit 1 gate...${RESET}"
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go vet ./...
	@go test -count=1 -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" ZEO_TEST_EXPECTED_SHA="$$(git -C "$(REPO_ROOT)" rev-parse HEAD)" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
	@echo "${GREEN}=== make go-unit1-gate-macos GREEN ===${RESET}"

.PHONY: verify-full
verify-full: ## Full gate: clean caches + fresh install + verify
	@echo "${BLUE}Running FULL verification (fresh install)...${RESET}"
	@$(MAKE) --no-print-directory clean-caches
	@$(MAKE) --no-print-directory setup
	@$(MAKE) --no-print-directory verify
	@echo ""
	@echo "${GREEN}=== make verify-full GREEN ===${RESET}"

.PHONY: format
format: ## Format code with ruff
	@echo "${BLUE}Formatting code with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format $(SRC) $(TESTS); $(UV) run ruff check --fix $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format${RESET}"; fi

.PHONY: format-check
format-check: ## Check formatting only
	@echo "${BLUE}Checking formatting with ruff...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff format --check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping format-check${RESET}"; fi

.PHONY: lint
lint: ## Run ruff linter
	@echo "${BLUE}Running ruff linter...${RESET}"
	@if $(UV) run ruff --version >/dev/null 2>&1; then $(UV) run ruff check $(SRC) $(TESTS); else echo "${YELLOW}ruff not found, skipping lint${RESET}"; fi

.PHONY: typecheck
typecheck: ## Run mypy strict type checking
	@echo "${BLUE}Running mypy...${RESET}"
	@if $(UV) run mypy --version >/dev/null 2>&1; then $(UV) run mypy $(SRC); else echo "${YELLOW}mypy not found, skipping typecheck${RESET}"; fi

.PHONY: test
test: ## Run test suite via uv pytest
	@echo "${BLUE}Running pytest suite via uv...${RESET}"
	@$(UV) run pytest -q

.PHONY: dogfood
dogfood: ## Run zeo against sovereignagents sows repo
	@echo "${BLUE}Dogfooding zeo...${RESET}"
	@if [ -d "../sovereignagents-sows" ]; then $(UV) run zeo ../sovereignagents-sows; elif [ -d "../org" ]; then $(UV) run zeo ../org; else echo "${YELLOW}No target corpus found at ../sovereignagents-sows or ../org${RESET}"; fi

.PHONY: check-base-fresh
check-base-fresh: ## branch-gates (RULING-324): fail if HEAD's merge-base with origin/main is behind main's tip
	@$(UV) run zeo check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo CLI globally via uv tool
	@echo "${BLUE}Installing zero-employee as global uv tool...${RESET}"
	@$(UV) tool install --force .
	@echo "${GREEN}✓ zeo installed as global uv tool${RESET}"

.PHONY: clean-caches
clean-caches: ## Clear test, lint, and Python bytecode caches
	@echo "${BLUE}Clearing caches...${RESET}"
	@rm -rf .coverage .mypy_cache .pytest_cache .ruff_cache
	@find . -type d -name "__pycache__" -not -path "./$(VENV_NAME)/*" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -not -path "./$(VENV_NAME)/*" -delete 2>/dev/null || true
	@echo "${GREEN}✓ Caches cleared${RESET}"

.PHONY: clean
clean: clean-caches ## Remove build artifacts and caches
	@echo "${BLUE}Cleaning build artifacts...${RESET}"
	@rm -rf build/ dist/ *.egg-info src/*.egg-info
	@echo "${GREEN}✓ Clean complete${RESET}"

.PHONY: clean-all
clean-all: clean ## Remove build artifacts and virtual environment
	@echo "${BLUE}Removing virtual environment...${RESET}"
	@rm -rf $(VENV_NAME)
	@echo "${GREEN}✓ Clean all complete${RESET}"

.PHONY: verify-console
verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/service
	@./app/ZEOPlayground/build-operator-console-v2.sh
	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
	@./app/ZEOPlayground/test-console-policy-v1.sh
	@./app/ZEOPlayground/test-operator-console-v1.sh

.PHONY: verify-operator-window
verify-operator-window: verify-console ## Actual signed app controls and screenshots; unlocked authorized desktop required
	@mkdir -p build/console-window-20260908
	@go build -o build/console-window-20260908/zeo ./cmd/zeo
	@swiftc app/ZEOPlaygroundTests/ConsoleWindowProbe.swift -o build/console-window-20260908/window-probe
	@ZEO_REQUIRE_WINDOW_SCREENSHOTS=1 python3 app/ZEOPlayground/test-operator-window-v12.py

.PHONY: verify-work-study
verify-work-study: ## Build the separate synthetic native work study; no product acceptance implied
	@bash app/DesignStudies/build-unified-work-study-v2.sh

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/OperatorConsole.swift

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/OperatorConsole.swift", "encoding": "utf-8", "bytes": 17961, "sha256": "4f4a71311d5d19ba4448090e35b328c830e6dcce6bbb86900116c3b27fdb4a5a"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#if ZEO_OPERATOR_CONSOLE
import SwiftUI
import AppKit
import Darwin
import ZEOConsoleRenderer

struct ConsoleSeat: Decodable, Identifiable, Sendable {
    let id: String
    let organization: String
    let project: String
    let seat: String
    let expires_at: String
    let access: String
    let evidence: String?
    let entitlement: String?

    var expiry: Date? { ConsoleExpiry.parse(expires_at) }
}

struct ConsoleRepair: Decodable, Sendable { let reference: String; let code: String }
struct ConsoleCatalog: Decodable, Sendable { let rows: [ConsoleSeat]; let repairs: [ConsoleRepair] }

struct ConsoleSnapshot: Decodable, Sendable {
    let id: String
    let observed_at: String
    let columns: Int
    let rows: Int
    let cursor_x: Int
    let cursor_y: Int
    let screen: Data
}

enum ConsoleSocket {
    struct Failure: Error, LocalizedError {
        let message: String
        var code: String = ""
        var errorDescription: String? { message }
    }

    /// A local Unix socket only. The selected runtime is in the same-user trust
    /// domain. This does not authenticate a human or grant organizational access.
    static func call<T: Decodable & Sendable>(_ socketPath: String, method: String,
                                              id: String? = nil) throws -> T {
        let fd = Darwin.socket(AF_UNIX, SOCK_STREAM, 0)
        guard fd >= 0 else { throw Failure(message: "Cannot open the runtime connection.", code: "transport.unavailable") }
        defer { Darwin.close(fd) }
        let deadline = Date().addingTimeInterval(3)
        func setRemainingTimeout() throws {
            let remaining = deadline.timeIntervalSinceNow
            guard remaining > 0 else { throw Failure(message: "Runtime request timed out.", code: "transport.interrupted") }
            var budget = timeval(tv_sec: Int(remaining), tv_usec: Int32((remaining.truncatingRemainder(dividingBy: 1)) * 1_000_000))
            setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &budget, socklen_t(MemoryLayout.size(ofValue: budget)))
            setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &budget, socklen_t(MemoryLayout.size(ofValue: budget)))
        }
        var timeout = timeval(tv_sec: 3, tv_usec: 0)
        var one: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, socklen_t(MemoryLayout.size(ofValue: one)))
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        let path = Array(socketPath.utf8) + [0]
        guard path.count <= MemoryLayout.size(ofValue: address.sun_path) else {
            throw Failure(message: "The runtime socket path is too long.")
        }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: path) }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                Darwin.connect(fd, $0, socklen_t(MemoryLayout<sockaddr_un>.size))
            }
        }
        guard connected == 0 else { throw Failure(message: "Runtime unavailable. Trying to reconnect…", code: "transport.unavailable") }
        var uid: uid_t = 0
        var gid: gid_t = 0
        guard getpeereid(fd, &uid, &gid) == 0, uid == getuid() else {
            throw Failure(message: "Runtime belongs to a different local user.")
        }
        let requestID = UUID().uuidString
        let params: [String: String] = id.map { ["id": $0] } ?? [:]
        let body = try JSONSerialization.data(withJSONObject: [
            "api_version": 1, "request_id": requestID, "method": method, "params": params
        ])
        var length = UInt32(body.count).bigEndian
        var packet = withUnsafeBytes(of: &length) { Data($0) }
        packet.append(body)
        try packet.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                try setRemainingTimeout()
                let written = Darwin.write(fd, raw.baseAddress!.advanced(by: offset), raw.count - offset)
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else { throw Failure(message: "Runtime connection interrupted.", code: "transport.interrupted") }
                offset += written
            }
        }
        func read(_ count: Int) throws -> Data {
            var bytes = [UInt8](repeating: 0, count: count)
            try bytes.withUnsafeMutableBytes { raw in
                var offset = 0
                while offset < count {
                    try setRemainingTimeout()
                    let received = Darwin.read(fd, raw.baseAddress!.advanced(by: offset), count - offset)
                    if received < 0 && errno == EINTR { continue }
                    guard received > 0 else { throw Failure(message: "Runtime connection interrupted.", code: "transport.interrupted") }
                    offset += received
                }
            }
            return Data(bytes)
        }
        let header = try read(4)
        let size = header.reduce(0) { ($0 << 8) | Int($1) }
        guard size > 0 && size <= 1 << 20 else { throw Failure(message: "Runtime response exceeded its limit.") }
        let data = try read(size)
        guard let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              envelope["api_version"] as? Int == 1, envelope["request_id"] as? String == requestID else {
            throw Failure(message: "Runtime response did not match this request.")
        }
        if let error = envelope["error"] as? [String: String] {
            let detail = error["message"] ?? ""
            let explanation: String
            switch detail {
            case "console.endpoint_changed": explanation = "The admitted process changed. Its replacement is not admitted to this view."
            case "console.admission_expired": explanation = "This console's viewing permission has expired."
            case "console.admission_changed", "console.admission_unavailable": explanation = "This console's admission was withdrawn or changed."
            case "console.capture_unavailable": explanation = "Capture interrupted. Trying again…"
            case "console.geometry_changed": explanation = "The pane is resizing. Waiting for a stable screen…"
            case "console.unsafe_store", "console.invalid_admission": explanation = "The runtime console configuration needs repair."
            default: explanation = "This console is unavailable. Check its admission and reconnect."
            }
            throw Failure(message: explanation, code: detail)
        }
        guard let result = envelope["result"] else { throw Failure(message: "Runtime response is incomplete.") }
        return try JSONDecoder().decode(T.self, from: JSONSerialization.data(withJSONObject: result))
    }
}

enum ConsoleExpiry {
    static func parse(_ value: String) -> Date? {
        let format = ISO8601DateFormatter()
        format.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = format.date(from: value) { return date }
        format.formatOptions = [.withInternetDateTime]
        return format.date(from: value)
    }
    static func label(_ expiry: Date?, now: Date) -> String {
        guard let expiry else { return "Expiry unavailable" }
        let seconds = expiry.timeIntervalSince(now)
        guard seconds > 0 else { return "Viewing permission expired" }
        let minutes = Int(ceil(seconds / 60))
        return minutes <= 60 ? "Expires in \(minutes)m" : "Expires in \(minutes / 60)h \(minutes % 60)m"
    }
    static func isUrgent(_ expiry: Date?, now: Date) -> Bool {
        guard let expiry else { return true }
        return expiry.timeIntervalSince(now) <= 3600
    }
}

struct ConsoleRetry {
    private(set) var attempts = 0
    mutating func reset() { attempts = 0 }
    mutating func shouldRetry(_ error: Error) -> Bool {
        guard let error = error as? ConsoleSocket.Failure,
              ["transport.unavailable", "transport.interrupted", "console.capture_unavailable", "console.geometry_changed"].contains(error.code),
              attempts < 5 else { return false }
        attempts += 1
        return true
    }
}

@MainActor
struct OperatorConsoleWindow: View {
    @AppStorage("operatorConsoleRuntimeRoot") private var root = ""
    @State private var seats: [ConsoleSeat] = []
    @State private var repairs: [ConsoleRepair] = []
    @State private var clock = Date()
    @State private var selected: String?
    @State private var snapshot: ConsoleSnapshot?
    @State private var message = "Choose an explicitly configured runtime folder."
    @State private var revision = UUID()
    @State private var paused = false

    private var socketPath: String { root + "/service/zeo.sock" }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Read-only feasibility").foregroundStyle(.secondary)
                Spacer()
                Toggle("Pause updates", isOn: $paused).disabled(selected == nil).accessibilityIdentifier("console-pause")
                Button("Choose Runtime…", action: chooseRuntime)
                Button("Reconnect") { revision = UUID() }.accessibilityIdentifier("console-reconnect")
            }.padding()
            HSplitView {
                VStack(alignment: .leading, spacing: 0) {
                    List(seats, selection: $selected) { seat in
                        VStack(alignment: .leading) {
                            Text(seat.seat).font(.headline)
                            Text("\(seat.organization) / \(seat.project)").font(.caption)
                            Text(ConsoleExpiry.label(seat.expiry, now: clock))
                                .font(.caption).foregroundStyle(ConsoleExpiry.isUrgent(seat.expiry, now: clock) ? .orange : .secondary)
                        }.tag(seat.id).help("Viewing admission: \(seat.id)")
                            .accessibilityIdentifier("console-admission-\(seat.id)")
                    }
                    if !repairs.isEmpty {
                        Text("\(repairs.count) viewing configuration record(s) need repair. Healthy seats remain available.")
                            .font(.caption).foregroundStyle(.orange).padding(12)
                            .help(repairs.map(\.reference).joined(separator: "\n"))
                    }
                }.frame(minWidth: 210, idealWidth: 240, maxWidth: 300)
                VStack(alignment: .leading) {
                    if let seat = seats.first(where: { $0.id == selected }) {
                        Text("Operator-configured references · Authority unverified").font(.headline)
                        Text("Evidence: \(seat.evidence ?? "Not supplied by this runtime")").font(.caption).lineLimit(2).help(seat.evidence ?? "")
                        Text("Entitlement: \(seat.entitlement ?? "Not supplied by this runtime")").font(.caption).lineLimit(2).help(seat.entitlement ?? "")
                    }
                    if let snapshot {
                        ConsoleScreenView(snapshot: snapshot)
                            .accessibilityLabel("Read-only terminal snapshot; scroll horizontally and vertically to inspect the whole pane")
                            .accessibilityIdentifier("console-screen")
                        HStack {
                            Text("Observed \(snapshot.observed_at) · \(snapshot.columns) × \(snapshot.rows)")
                            Spacer()

                        }.font(.caption)
                    } else {
                        ContentUnavailableView("No console displayed", systemImage: "terminal",
                                               description: Text(message))
                    }
                }.padding(12).frame(minWidth: 550)
            }
            HStack {
                Text(message)
                Spacer()
                if let seat = seats.first(where: { $0.id == selected }) {
                    Text(ConsoleExpiry.label(seat.expiry, now: clock))
                        .foregroundStyle(ConsoleExpiry.isUrgent(seat.expiry, now: clock) ? .orange : .secondary)
                }
                Text("Input disabled")
            }.font(.caption).foregroundStyle(.secondary).padding()
        }
        .frame(minWidth: 850, minHeight: 550)
        .task {
            while !Task.isCancelled {
                clock = Date()
                let expired = seats.filter { ($0.expiry ?? .distantPast) <= clock }.map(\.id)
                if let id = selected, expired.contains(id) { snapshot = nil; selected = nil; message = "Viewing permission expired." }
                seats.removeAll { expired.contains($0.id) }
                try? await Task.sleep(for: .seconds(1))
            }
        }
        .task(id: root + revision.uuidString) {
            snapshot = nil; seats = []; repairs = []; selected = nil
            guard !root.isEmpty else { return }
            let socket = socketPath
            var retry = ConsoleRetry()
            while !Task.isCancelled {
                do {
                    let loaded: ConsoleCatalog = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.catalog")
                    }.value
                    guard !Task.isCancelled else { return }
                    retry.reset()
                    seats = loaded.rows
                    repairs = loaded.repairs
                    if let id = selected, !seats.contains(where: { $0.id == id }) {
                        snapshot = nil
                        selected = nil
                    }
                    // Do not silently move to another actor when admission ends.
                    if seats.isEmpty { message = "No admitted panes. Unmapped and expired panes are hidden." }
                    else if selected == nil { message = "Select an admitted seat." }
                    try await Task.sleep(for: .seconds(3))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    if retry.shouldRetry(error) {
                        message += " Retry \(retry.attempts) of 5."
                        try? await Task.sleep(for: .seconds(1))
                        continue // Preserve exact selection through a transient outage.
                    }
                    seats = []; selected = nil
                    message += " Reconnect to try again."
                    return
                }
            }
        }
        .task(id: (selected ?? "") + root + revision.uuidString) {
            snapshot = nil; paused = false
            guard let id = selected else { return }
            let socket = socketPath
            var retry = ConsoleRetry()
            while !Task.isCancelled {
                do {
                    let observed: ConsoleSnapshot = try await Task.detached {
                        try ConsoleSocket.call(socket, method: "console.snapshot", id: id)
                    }.value
                    guard !Task.isCancelled, selected == id, observed.id == id else { return }
                    guard observed.columns > 0, observed.columns <= 1000, observed.rows > 0,
                          observed.rows <= 500, observed.screen.count <= 256 << 10 else {
                        throw ConsoleSocket.Failure(message: "Console observation exceeded its limits.")
                    }
                    retry.reset()
                    if !paused { snapshot = observed }
                    message = paused ? "Display paused. Admission is still checked." : "Screen snapshots only; closing this window leaves the actor running."
                    try await Task.sleep(for: .seconds(1))
                } catch {
                    guard !Task.isCancelled else { return }
                    snapshot = nil
                    message = error.localizedDescription
                    if retry.shouldRetry(error) {
                        message += " Retry \(retry.attempts) of 5."
                        try? await Task.sleep(for: .seconds(1))
                        continue // Every retry checks the same admission again.
                    }
                    message += " Reconnect to try again."
                    return // Identity, admission and expiry refusals never retry.
                }
            }
        }
    }

    private func chooseRuntime() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.message = "Choose the runtime folder containing service/zeo.sock and its explicit console admissions."
        if panel.runModal() == .OK, let url = panel.url {
            root = url.resolvingSymlinksInPath().path
            revision = UUID()
        }
    }
}

private struct ConsoleScreenView: NSViewRepresentable {
    let snapshot: ConsoleSnapshot
    func makeNSView(context: Context) -> ConsoleScreen { ConsoleScreen(frame: .zero) }
    func updateNSView(_ view: ConsoleScreen, context: Context) {
        view.display(screen: snapshot.screen, columns: snapshot.columns, rows: snapshot.rows,
                     cursorX: snapshot.cursor_x, cursorY: snapshot.cursor_y)
    }
}

struct OperatorConsoleCommands: Commands {
    @Environment(\.openWindow) private var openWindow
    var body: some Commands {
        CommandMenu("Operator") {
            Button("Open Consoles") { openWindow(id: "operator-consoles") }
                .keyboardShortcut("k", modifiers: [.command, .shift])
        }
    }
}
#endif

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift

<!-- ZEO-EMBED {"path": "source/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift", "encoding": "utf-8", "bytes": 1494, "sha256": "8806c04798ed308e8ba084361b00a75b3b87459ca5bca55346e43a62b97534a3"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#if ZEO_OPERATOR_CONSOLE
import Foundation

@main
struct ConsolePolicySmoke {
    static func main() {
        var retry = ConsoleRetry()
        let transient = ConsoleSocket.Failure(message: "fixture", code: "transport.interrupted")
        for _ in 0..<5 { precondition(retry.shouldRetry(transient)) }
        precondition(!retry.shouldRetry(transient))
        retry.reset()
        precondition(retry.shouldRetry(transient))
        for code in ["console.endpoint_changed", "console.admission_expired", "console.admission_changed", "console.invalid_admission", "console.peer_unavailable"] {
            retry.reset()
            precondition(!retry.shouldRetry(ConsoleSocket.Failure(message: "fixture", code: code)))
        }
        let now = Date(timeIntervalSince1970: 1_000)
        precondition(ConsoleExpiry.label(now.addingTimeInterval(3600), now: now) == "Expires in 60m")
        precondition(ConsoleExpiry.isUrgent(now.addingTimeInterval(3600), now: now))
        precondition(!ConsoleExpiry.isUrgent(now.addingTimeInterval(3601), now: now))
        precondition(ConsoleExpiry.label(now, now: now).contains("expired"))
        precondition(ConsoleExpiry.parse("2026-09-08T03:00:00Z") != nil)
        precondition(ConsoleExpiry.parse("2026-09-08T03:00:00.123456Z") != nil)
        precondition(ConsoleExpiry.parse("broken") == nil)
        print("PASS five bounded transient retries; identity/admission refusals do not retry; expiry warning and parse boundaries")
    }
}
#endif

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift

<!-- ZEO-EMBED {"path": "source/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift", "encoding": "utf-8", "bytes": 9089, "sha256": "638480b841d72142136c01cf55f5bb3bc043203d4f4ef287de8e55bec666d4e4"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
import AppKit
import ApplicationServices
import Vision

func attr(_ element: AXUIElement, _ key: String) -> AnyObject? {
    var value: CFTypeRef?
    guard AXUIElementCopyAttributeValue(element, key as CFString, &value) == .success else { return nil }
    return value
}
func text(_ element: AXUIElement, _ key: String) -> String { attr(element, key) as? String ?? "" }
func walk(_ element: AXUIElement, depth: Int = 0) -> [AXUIElement] {
    var visited: [AXUIElement] = []
    func visit(_ node: AXUIElement, _ level: Int) {
        guard level < 32, visited.count < 4000, !visited.contains(where: { CFEqual($0, node) }) else { return }
        visited.append(node)
        let children = attr(node, kAXChildrenAttribute) as? [AXUIElement] ?? []
        let windows = attr(node, kAXWindowsAttribute) as? [AXUIElement] ?? []
        for child in windows + children { visit(child, level + 1) }
    }
    visit(element, depth)
    return visited
}
let args = CommandLine.arguments
precondition(args.count >= 3)
if args[2] == "environment" {
    let record: [String: Bool] = [
        "screen_locked": (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool ?? false,
        "ax_trusted": AXIsProcessTrusted(),
        "screen_capture_allowed": CGPreflightScreenCaptureAccess()
    ]
    let data = try JSONSerialization.data(withJSONObject: record, options: [.sortedKeys])
    print(String(decoding: data, as: UTF8.self))
    exit(0)
}
if args[1] == "ocr" {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    try VNImageRequestHandler(url: URL(fileURLWithPath: args[2])).perform([request])
    print((request.results ?? []).compactMap { $0.topCandidates(1).first?.string }.joined(separator: "\n"))
    exit(0)
}
if args[2] == "diagnose" {
    let pid = pid_t(args[1])!
    let app = AXUIElementCreateApplication(pid)
    AXUIElementSetMessagingTimeout(app, 2)
    var record: [String: Any] = ["pid": Int(pid), "ax_trusted": AXIsProcessTrusted(), "screen_capture_allowed": CGPreflightScreenCaptureAccess()]
    record["screen_locked"] = (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool ?? false
    if let running = NSRunningApplication(processIdentifier: pid) {
        record["bundle_id"] = running.bundleIdentifier ?? ""
        record["active"] = running.isActive
        record["hidden"] = running.isHidden
        record["activation_policy"] = running.activationPolicy.rawValue
    }
    for key in [kAXRoleAttribute, kAXWindowsAttribute, kAXChildrenAttribute] {
        var value: CFTypeRef?
        let status = AXUIElementCopyAttributeValue(app, key as CFString, &value)
        record[key + "_error"] = status.rawValue
        if let elements = value as? [AXUIElement] { record[key + "_count"] = elements.count }
        if let value = value as? String { record[key] = value }
    }
    let windows = CGWindowListCopyWindowInfo(.optionAll, kCGNullWindowID) as? [[String: Any]] ?? []
    record["cg_windows"] = windows.filter { ($0[kCGWindowOwnerPID as String] as? Int) == Int(pid) }
    record["nodes"] = walk(app).prefix(200).map { element in
        var row: [String: Any] = [:]
        for key in [kAXRoleAttribute, kAXTitleAttribute, kAXValueAttribute, kAXChildrenAttribute] {
            var value: CFTypeRef?
            let status = AXUIElementCopyAttributeValue(element, key as CFString, &value)
            row[key + "_error"] = status.rawValue
            if let value = value as? String { row[key] = value }
            if let elements = value as? [AXUIElement] { row[key + "_count"] = elements.count }
        }
        return row
    }
    let data = try JSONSerialization.data(withJSONObject: record, options: [.prettyPrinted, .sortedKeys])
    print(String(decoding: data, as: UTF8.self))
    exit(0)
}
if (CGSessionCopyCurrentDictionary() as? [String: Any])?["CGSSessionScreenIsLocked"] as? Bool == true {
    fputs("Operator desktop is locked; window automation cannot establish control state. Unlock the GUI session.\n", stderr)
    exit(3)
}
guard AXIsProcessTrusted() else { fputs("Accessibility permission unavailable to window probe\n", stderr); exit(2) }
let pid = pid_t(args[1])!
let app = AXUIElementCreateApplication(pid)
let nodes = walk(app)
let action = args[2]
func matches(_ e: AXUIElement, _ needle: String) -> Bool {
    [kAXTitleAttribute, kAXValueAttribute, kAXDescriptionAttribute, kAXIdentifierAttribute].contains { text(e, $0).contains(needle) }
}
switch action {
case "dump":
    for e in nodes {
        let role = text(e, kAXRoleAttribute)
        if ["AXWindow","AXButton","AXCheckBox","AXRow","AXStaticText","AXScrollBar","AXScrollArea"].contains(role) {
            print(role, text(e,kAXTitleAttribute), text(e,kAXDescriptionAttribute), text(e,kAXIdentifierAttribute), role == "AXStaticText" ? text(e,kAXValueAttribute) : "")
        }
    }
case "has":
    print(nodes.contains { matches($0,args[3]) })
case "has-row":
    print(nodes.contains { text($0,kAXRoleAttribute) == "AXRow" && walk($0).contains { text($0,kAXValueAttribute) == args[3] || text($0,kAXTitleAttribute) == args[3] } })
case "screen":
    let values = nodes.filter { text($0,kAXRoleAttribute) == "AXTextArea" }.map { text($0,kAXValueAttribute) }
    guard !values.isEmpty else { fputs("No terminal AXTextArea is exposed.\n",stderr); exit(4) }
    print(values.joined(separator: "\n"))
case "observed":
    print(nodes.filter { text($0,kAXRoleAttribute) == "AXStaticText" }.map { text($0,kAXValueAttribute) }.filter { $0.hasPrefix("Observed ") }.joined(separator: "\n"))
case "selected":
    let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
    print(rows.flatMap { walk($0) }.filter { text($0,kAXRoleAttribute) == "AXStaticText" }.map { text($0,kAXValueAttribute) }.joined(separator: "\n"))
case "selected-admission":
    let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
    guard rows.count == 1 else { fputs("Expected one selected admission row.\n",stderr); exit(4) }
    let prefix = "console-admission-"
    let identities = Set(walk(rows[0]).map { text($0,kAXIdentifierAttribute) }.filter { $0.hasPrefix(prefix) }.map { String($0.dropFirst(prefix.count)) })
    guard identities.count == 1, let identity = identities.first, !identity.isEmpty else {
        fputs("Selected row has no unique full admission identity.\n",stderr); exit(4)
    }
    print(identity)
case "press":
    let e = nodes.first { matches($0,args[3]) && ["AXButton","AXCheckBox"].contains(text($0,kAXRoleAttribute)) }!
    precondition(AXUIElementPerformAction(e,kAXPressAction as CFString) == .success)
case "select":
    let row = nodes.first { text($0,kAXRoleAttribute) == "AXRow" && walk($0).contains { matches($0,args[3]) } }!
    precondition(AXUIElementSetAttributeValue(row,kAXSelectedAttribute as CFString,kCFBooleanTrue) == .success)
case "scroll":
    guard let area = nodes.first(where: { element in
        let children = attr(element,kAXChildrenAttribute) as? [AXUIElement] ?? []
        return text(element,kAXRoleAttribute) == "AXScrollArea" && children.filter { text($0,kAXRoleAttribute) == "AXScrollBar" }.count == 2 && walk(element).contains { text($0,kAXRoleAttribute) == "AXTextArea" }
    }) else { fputs("No terminal viewport with two outer scrollbars is exposed.\n",stderr); exit(4) }
    let children = attr(area,kAXChildrenAttribute) as? [AXUIElement] ?? []
    for bar in children.filter({ text($0,kAXRoleAttribute) == "AXScrollBar" }) {
        let horizontal = text(bar,kAXOrientationAttribute) == kAXHorizontalOrientationValue
        let value = Double(args[horizontal ? 3 : 4])! as CFNumber
        precondition(AXUIElementSetAttributeValue(bar,kAXValueAttribute as CFString,value) == .success)
    }
case "window":
    let infos = CGWindowListCopyWindowInfo(.optionAll,kCGNullWindowID) as? [[String:Any]] ?? []
    // Screen capture is authorized before this action. macOS also attributes
    // offscreen menu-strip windows to this PID; layer zero alone is ambiguous.
    let candidates = infos.filter {
        ($0[kCGWindowOwnerPID as String] as? Int) == Int(pid) &&
        ($0[kCGWindowLayer as String] as? Int) == 0 &&
        ($0[kCGWindowIsOnscreen as String] as? Bool) == true &&
        ($0[kCGWindowName as String] as? String) == "Operator consoles"
    }
    guard CGPreflightScreenCaptureAccess(), candidates.count == 1,
          let number = candidates[0][kCGWindowNumber as String] else {
        fputs("Expected one authorized onscreen Operator consoles window for this PID.\n", stderr)
        exit(4)
    }
    print(number)
case "close":
    let window = (attr(app,kAXWindowsAttribute) as? [AXUIElement] ?? []).first { text($0,kAXTitleAttribute) == "Operator consoles" }!
    let button = attr(window,kAXCloseButtonAttribute) as! AXUIElement
    precondition(AXUIElementPerformAction(button,kAXPressAction as CFString) == .success)
default: fatalError("unsupported proof action")
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/test-operator-window-v12.py

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/test-operator-window-v12.py", "encoding": "utf-8", "bytes": 17163, "sha256": "9050b14ae258d40a4010150804ad7121422cdaeeea2d936e27fb552545f36b2a"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/usr/bin/env python3
"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.

Requires an unlocked desktop and Accessibility. Screen capture is attempted
only when macOS reports permission; missing capture is recorded, never PASS.
The actual pane text, selected row, pause and recovery assertions are mandatory.
"""

import datetime
import json
import os
from pathlib import Path
import re
import shutil
import socket
import struct
import subprocess
import tempfile
import time
import uuid

repo = Path(__file__).resolve().parents[2]
os.chdir(repo)
output = repo / "build/console-window-20260908"
output.mkdir(exist_ok=True)
run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
run_dir.mkdir()
probe = output / "window-probe"
binary = output / "zeo"
app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
tmux = shutil.which("tmux")
assert tmux and probe.exists() and binary.exists() and app_binary.exists()
receipts = []
environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
if environment["screen_locked"] or not environment["ax_trusted"]:
    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
    raise SystemExit(77)
if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
    raise SystemExit(77)

with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
    root = Path(scratch).resolve()
    socket_path = str(root / "tmux.sock")
    runtime = app = keep_awake = None
    identity = None
    logs = []
    admissions = []
    panes = []

    def record(event, **fields):
        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
        receipts.append(row)
        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
        print(json.dumps(row), flush=True)

    def tm(*args):
        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()

    def ui(*args):
        return subprocess.check_output(
            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
        ).strip()

    def call(method, admission_id=None):
        payload = json.dumps(
            {
                "api_version": 1,
                "request_id": str(uuid.uuid4()),
                "method": method,
                "params": {"id": admission_id} if admission_id else {},
            }
        ).encode()
        with socket.socket(socket.AF_UNIX) as client:
            client.settimeout(4)
            client.connect(str(root / "service/zeo.sock"))
            client.sendall(struct.pack(">I", len(payload)) + payload)

            def read(n):
                result = b""
                while len(result) < n:
                    part = client.recv(n - len(result))
                    assert part, "runtime EOF"
                    result += part
                return result

            n = struct.unpack(">I", read(4))[0]
            assert n <= 1 << 20
            return json.loads(read(n))

    def diagnostics(stage):
        if app:
            for action in ["diagnose", "dump"]:
                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
                record("diagnostic", stage=stage, action=action, exit=result.returncode)
            result = subprocess.run(
                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
            )
            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
            try:
                value = call(method, aid)
            except Exception as error:
                value = {"error": str(error)}
            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")

    def wait(condition, description, timeout=20):
        end = time.monotonic() + timeout
        last = ""
        while time.monotonic() < end:
            assert app.poll() is None, "test-owned Operator process stopped"
            try:
                value = condition()
                if value:
                    return value
            except subprocess.CalledProcessError as error:
                last = error.output
                if error.returncode in (2, 3):
                    raise AssertionError(last) from error
            time.sleep(0.2)
        raise AssertionError(description + "; last probe: " + last)

    def start_runtime():
        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
        logs.append(log)
        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)

    def frame(marker, phase=None):
        text = ui("screen")
        if marker not in text or (phase and phase not in text):
            return None
        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
        assert other not in text, "selected console contains sibling pane content"
        found = re.search(marker + r" COUNT (\d+)", text)
        return (int(found[1]), text) if found else None

    def selected(index):
        text = ui("selected")
        return ["Corner fixture", "Second fixture"][index] in text and ui("selected-admission") == admissions[index][
            "id"
        ]

    def selected_expiry(index):
        if not selected(index):
            return False
        return re.search(r"(?m)^Expires in [1-9][0-9]*m$", ui("selected")) is not None

    def select(index):
        label = ["Corner fixture", "Second fixture"][index]
        marker = ["PANEONE", "PANETWO"][index]
        ui("select", label)
        wait(lambda: selected(index), "exact admission row was not selected")
        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
        return observed

    try:
        # Bound the display-idle assertion to this test; never alter lock settings
        # or attempt to unlock an unauthenticated session.
        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
        for index, label in enumerate(["Corner fixture", "Second fixture"]):
            marker = ["PANEONE", "PANETWO"][index]
            phase = root / ("phase-" + str(index))
            phase.write_text("INITIAL")
            producer = (
                "from pathlib import Path\nimport time\n"
                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
                "for n in range(3600):\n"
                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
            )
            create = (
                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
                if index == 0
                else ["new-window", "-d", "-t", "fixture:"]
            )
            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
            panes.append(pane)
            if identity is None:
                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
                timespec="seconds"
            )
            admission = json.loads(
                subprocess.check_output(
                    [
                        str(binary),
                        "console-view",
                        "admit",
                        "--runtime-root",
                        str(root),
                        "--tmux",
                        tmux,
                        "--socket",
                        socket_path,
                        "--pane",
                        pane,
                        "--organization",
                        "Synthetic proof",
                        "--project",
                        "Operator window",
                        "--seat",
                        label,
                        "--evidence",
                        "Test-owned pane",
                        "--entitlement",
                        "Synthetic data only; authority unverified",
                        "--expires",
                        expiry,
                    ],
                    text=True,
                )
            )
            admissions.append(admission)
        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
        damaged = root / "console-view/view_00000000000000000000000000000001.json"
        damaged.write_bytes(b"")
        damaged.chmod(0o600)
        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        runtime = start_runtime()
        for _ in range(100):
            if (root / "service/zeo.sock").exists():
                break
            assert runtime.poll() is None
            time.sleep(0.05)
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )

        class LaunchedApp:
            def __init__(self, pid):
                self.pid = pid

            def poll(self):
                try:
                    os.kill(self.pid, 0)
                    return None
                except ProcessLookupError:
                    return 0

            def terminate(self):
                os.kill(self.pid, 15)

            def wait(self, timeout):
                end = time.monotonic() + timeout
                while self.poll() is None and time.monotonic() < end:
                    time.sleep(0.1)
                assert self.poll() is not None, "test app did not terminate"

        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app is not None, "test-owned app PID unavailable"
        diagnostics("launch")
        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
        first = select(0)
        wait(lambda: selected_expiry(0), "selected fixture remaining-time expiry label absent")
        second = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
        )
        record("live-counter", before=first[0], after=second[0])
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
        frozen = frame("PANEONE")[0]
        time.sleep(2.2)
        assert frame("PANEONE")[0] == frozen, "paused display advanced"
        source = tm("capture-pane", "-p", "-t", panes[0])
        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
        assert source_counter > frozen + 1, "source did not advance while display paused"
        ui("press", "console-pause")
        resumed = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
        )
        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
        select(1)
        select(0)
        observation_before = ui("observed")
        runtime.terminate()
        runtime.wait(timeout=10)
        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
        (root / "phase-0").write_text(phase)
        runtime = start_runtime()
        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
        assert selected(0), "recovery changed selected admission"
        observation_after = ui("observed")
        assert observation_after and observation_after != observation_before, (
            "recovery reused old observation timestamp"
        )
        record(
            "restart",
            admission_id=admissions[0]["id"],
            phase=phase,
            counter=recovered[0],
            before=observation_before,
            after=observation_after,
        )
        ui("close")
        # SwiftUI's single Window scene ends this viewer when its last window
        # closes. Reopen the real app with the same explicit runtime mapping.
        app.wait(timeout=5)
        previous_pid = app.pid
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )
        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1 and found[0] != previous_pid:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app.pid != previous_pid, "viewer did not reopen as a new process"
        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
        select(0)
        record("close-reopen", admission_id=admissions[0]["id"])
        diagnostic = json.loads(ui("diagnose"))
        if diagnostic["screen_capture_allowed"]:
            window = ui("window")
            for name, x, y, marker in [
                ("top-left", "0", "0", "TOPLEFT"),
                ("top-right", "1", "0", "TOPRIGHT"),
                ("bottom-left", "0", "1", "BOTTOMLEFT"),
                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
            ]:
                ui("scroll", x, y)
                time.sleep(0.3)
                png = run_dir / (name + ".png")
                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
                (run_dir / (name + "-ocr.txt")).write_text(ocr)
                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
                record("corner", name=name, marker=marker)
        else:
            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
        subprocess.run(
            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        wait(
            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
            "paused withdrawal left old screen",
        )
        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        assert before == after, "app changed source identity or geometry"
        record(
            "PASS",
            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
            source_before=before,
            source_after=after,
            readability_accepted=False,
        )
        diagnostics("completed")
        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
            raise SystemExit(77)
    except BaseException:
        diagnostics("failure")
        raise
    finally:
        for process in (app, runtime, keep_awake):
            if process is not None and process.poll() is None:
                process.terminate()
                process.wait(timeout=10)
        for log in logs:
            log.close()
        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
            tm("kill-server")

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/test-operator-window-v11.py

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/test-operator-window-v11.py", "encoding": "utf-8", "bytes": 16971, "sha256": "3cb6c31d1bbbe79691b565d43691b505a09b98623f1dec1f8a8117cee206fc33"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/usr/bin/env python3
"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.

Requires an unlocked desktop and Accessibility. Screen capture is attempted
only when macOS reports permission; missing capture is recorded, never PASS.
The actual pane text, selected row, pause and recovery assertions are mandatory.
"""

import datetime
import json
import os
from pathlib import Path
import re
import shutil
import socket
import struct
import subprocess
import tempfile
import time
import uuid

repo = Path(__file__).resolve().parents[2]
os.chdir(repo)
output = repo / "build/console-window-20260908"
output.mkdir(exist_ok=True)
run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
run_dir.mkdir()
probe = output / "window-probe"
binary = output / "zeo"
app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
tmux = shutil.which("tmux")
assert tmux and probe.exists() and binary.exists() and app_binary.exists()
receipts = []
environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
if environment["screen_locked"] or not environment["ax_trusted"]:
    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
    raise SystemExit(77)
if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
    raise SystemExit(77)

with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
    root = Path(scratch).resolve()
    socket_path = str(root / "tmux.sock")
    runtime = app = keep_awake = None
    identity = None
    logs = []
    admissions = []
    panes = []

    def record(event, **fields):
        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
        receipts.append(row)
        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
        print(json.dumps(row), flush=True)

    def tm(*args):
        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()

    def ui(*args):
        return subprocess.check_output(
            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
        ).strip()

    def call(method, admission_id=None):
        payload = json.dumps(
            {
                "api_version": 1,
                "request_id": str(uuid.uuid4()),
                "method": method,
                "params": {"id": admission_id} if admission_id else {},
            }
        ).encode()
        with socket.socket(socket.AF_UNIX) as client:
            client.settimeout(4)
            client.connect(str(root / "service/zeo.sock"))
            client.sendall(struct.pack(">I", len(payload)) + payload)

            def read(n):
                result = b""
                while len(result) < n:
                    part = client.recv(n - len(result))
                    assert part, "runtime EOF"
                    result += part
                return result

            n = struct.unpack(">I", read(4))[0]
            assert n <= 1 << 20
            return json.loads(read(n))

    def diagnostics(stage):
        if app:
            for action in ["diagnose", "dump"]:
                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
                record("diagnostic", stage=stage, action=action, exit=result.returncode)
            result = subprocess.run(
                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
            )
            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
            try:
                value = call(method, aid)
            except Exception as error:
                value = {"error": str(error)}
            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")

    def wait(condition, description, timeout=20):
        end = time.monotonic() + timeout
        last = ""
        while time.monotonic() < end:
            assert app.poll() is None, "test-owned Operator process stopped"
            try:
                value = condition()
                if value:
                    return value
            except subprocess.CalledProcessError as error:
                last = error.output
                if error.returncode in (2, 3):
                    raise AssertionError(last) from error
            time.sleep(0.2)
        raise AssertionError(description + "; last probe: " + last)

    def start_runtime():
        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
        logs.append(log)
        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)

    def frame(marker, phase=None):
        text = ui("screen")
        if marker not in text or (phase and phase not in text):
            return None
        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
        assert other not in text, "selected console contains sibling pane content"
        found = re.search(marker + r" COUNT (\d+)", text)
        return (int(found[1]), text) if found else None

    def selected(index):
        text = ui("selected")
        return ["Corner fixture", "Second fixture"][index] in text and ui("selected-admission") == admissions[index][
            "id"
        ]

    def select(index):
        label = ["Corner fixture", "Second fixture"][index]
        marker = ["PANEONE", "PANETWO"][index]
        ui("select", label)
        wait(lambda: selected(index), "exact admission row was not selected")
        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
        return observed

    try:
        # Bound the display-idle assertion to this test; never alter lock settings
        # or attempt to unlock an unauthenticated session.
        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
        for index, label in enumerate(["Corner fixture", "Second fixture"]):
            marker = ["PANEONE", "PANETWO"][index]
            phase = root / ("phase-" + str(index))
            phase.write_text("INITIAL")
            producer = (
                "from pathlib import Path\nimport time\n"
                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
                "for n in range(3600):\n"
                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
            )
            create = (
                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
                if index == 0
                else ["new-window", "-d", "-t", "fixture:"]
            )
            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
            panes.append(pane)
            if identity is None:
                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
                timespec="seconds"
            )
            admission = json.loads(
                subprocess.check_output(
                    [
                        str(binary),
                        "console-view",
                        "admit",
                        "--runtime-root",
                        str(root),
                        "--tmux",
                        tmux,
                        "--socket",
                        socket_path,
                        "--pane",
                        pane,
                        "--organization",
                        "Synthetic proof",
                        "--project",
                        "Operator window",
                        "--seat",
                        label,
                        "--evidence",
                        "Test-owned pane",
                        "--entitlement",
                        "Synthetic data only; authority unverified",
                        "--expires",
                        expiry,
                    ],
                    text=True,
                )
            )
            admissions.append(admission)
        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
        damaged = root / "console-view/view_00000000000000000000000000000001.json"
        damaged.write_bytes(b"")
        damaged.chmod(0o600)
        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        runtime = start_runtime()
        for _ in range(100):
            if (root / "service/zeo.sock").exists():
                break
            assert runtime.poll() is None
            time.sleep(0.05)
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )

        class LaunchedApp:
            def __init__(self, pid):
                self.pid = pid

            def poll(self):
                try:
                    os.kill(self.pid, 0)
                    return None
                except ProcessLookupError:
                    return 0

            def terminate(self):
                os.kill(self.pid, 15)

            def wait(self, timeout):
                end = time.monotonic() + timeout
                while self.poll() is None and time.monotonic() < end:
                    time.sleep(0.1)
                assert self.poll() is not None, "test app did not terminate"

        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app is not None, "test-owned app PID unavailable"
        diagnostics("launch")
        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
        wait(lambda: ui("has", "renew soon") == "true", "expiry warning absent")
        first = select(0)
        second = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
        )
        record("live-counter", before=first[0], after=second[0])
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
        frozen = frame("PANEONE")[0]
        time.sleep(2.2)
        assert frame("PANEONE")[0] == frozen, "paused display advanced"
        source = tm("capture-pane", "-p", "-t", panes[0])
        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
        assert source_counter > frozen + 1, "source did not advance while display paused"
        ui("press", "console-pause")
        resumed = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
        )
        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
        select(1)
        select(0)
        observation_before = ui("observed")
        runtime.terminate()
        runtime.wait(timeout=10)
        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
        (root / "phase-0").write_text(phase)
        runtime = start_runtime()
        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
        assert selected(0), "recovery changed selected admission"
        observation_after = ui("observed")
        assert observation_after and observation_after != observation_before, (
            "recovery reused old observation timestamp"
        )
        record(
            "restart",
            admission_id=admissions[0]["id"],
            phase=phase,
            counter=recovered[0],
            before=observation_before,
            after=observation_after,
        )
        ui("close")
        # SwiftUI's single Window scene ends this viewer when its last window
        # closes. Reopen the real app with the same explicit runtime mapping.
        app.wait(timeout=5)
        previous_pid = app.pid
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )
        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1 and found[0] != previous_pid:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app.pid != previous_pid, "viewer did not reopen as a new process"
        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
        select(0)
        record("close-reopen", admission_id=admissions[0]["id"])
        diagnostic = json.loads(ui("diagnose"))
        if diagnostic["screen_capture_allowed"]:
            window = ui("window")
            for name, x, y, marker in [
                ("top-left", "0", "0", "TOPLEFT"),
                ("top-right", "1", "0", "TOPRIGHT"),
                ("bottom-left", "0", "1", "BOTTOMLEFT"),
                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
            ]:
                ui("scroll", x, y)
                time.sleep(0.3)
                png = run_dir / (name + ".png")
                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
                (run_dir / (name + "-ocr.txt")).write_text(ocr)
                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
                record("corner", name=name, marker=marker)
        else:
            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
        subprocess.run(
            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        wait(
            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
            "paused withdrawal left old screen",
        )
        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        assert before == after, "app changed source identity or geometry"
        record(
            "PASS",
            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
            source_before=before,
            source_after=after,
            readability_accepted=False,
        )
        diagnostics("completed")
        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
            raise SystemExit(77)
    except BaseException:
        diagnostics("failure")
        raise
    finally:
        for process in (app, runtime, keep_awake):
            if process is not None and process.poll() is None:
                process.terminate()
                process.wait(timeout=10)
        for log in logs:
            log.close()
        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
            tm("kill-server")

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/test-operator-window-v9.py

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/test-operator-window-v9.py", "encoding": "utf-8", "bytes": 16934, "sha256": "560f83fdfa7fef875c29bbc7a804eb85a621a06d463aedb26cbabdea42fd71a0"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/usr/bin/env python3
"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.

Requires an unlocked desktop and Accessibility. Screen capture is attempted
only when macOS reports permission; missing capture is recorded, never PASS.
The actual pane text, selected row, pause and recovery assertions are mandatory.
"""

import datetime
import json
import os
from pathlib import Path
import re
import shutil
import socket
import struct
import subprocess
import tempfile
import time
import uuid

repo = Path(__file__).resolve().parents[2]
os.chdir(repo)
output = repo / "build/console-window-20260908"
output.mkdir(exist_ok=True)
run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
run_dir.mkdir()
probe = output / "window-probe"
binary = output / "zeo"
app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
tmux = shutil.which("tmux")
assert tmux and probe.exists() and binary.exists() and app_binary.exists()
receipts = []
environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
if environment["screen_locked"] or not environment["ax_trusted"]:
    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
    raise SystemExit(77)
if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
    raise SystemExit(77)

with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
    root = Path(scratch).resolve()
    socket_path = str(root / "tmux.sock")
    runtime = app = keep_awake = None
    identity = None
    logs = []
    admissions = []
    panes = []

    def record(event, **fields):
        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
        receipts.append(row)
        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
        print(json.dumps(row), flush=True)

    def tm(*args):
        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()

    def ui(*args):
        return subprocess.check_output(
            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
        ).strip()

    def call(method, admission_id=None):
        payload = json.dumps(
            {
                "api_version": 1,
                "request_id": str(uuid.uuid4()),
                "method": method,
                "params": {"id": admission_id} if admission_id else {},
            }
        ).encode()
        with socket.socket(socket.AF_UNIX) as client:
            client.settimeout(4)
            client.connect(str(root / "service/zeo.sock"))
            client.sendall(struct.pack(">I", len(payload)) + payload)

            def read(n):
                result = b""
                while len(result) < n:
                    part = client.recv(n - len(result))
                    assert part, "runtime EOF"
                    result += part
                return result

            n = struct.unpack(">I", read(4))[0]
            assert n <= 1 << 20
            return json.loads(read(n))

    def diagnostics(stage):
        if app:
            for action in ["diagnose", "dump"]:
                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
                record("diagnostic", stage=stage, action=action, exit=result.returncode)
            result = subprocess.run(
                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
            )
            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
            try:
                value = call(method, aid)
            except Exception as error:
                value = {"error": str(error)}
            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")

    def wait(condition, description, timeout=20):
        end = time.monotonic() + timeout
        last = ""
        while time.monotonic() < end:
            assert app.poll() is None, "test-owned Operator process stopped"
            try:
                value = condition()
                if value:
                    return value
            except subprocess.CalledProcessError as error:
                last = error.output
                if error.returncode in (2, 3):
                    raise AssertionError(last) from error
            time.sleep(0.2)
        raise AssertionError(description + "; last probe: " + last)

    def start_runtime():
        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
        logs.append(log)
        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)

    def frame(marker, phase=None):
        text = ui("screen")
        if marker not in text or (phase and phase not in text):
            return None
        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
        assert other not in text, "selected console contains sibling pane content"
        found = re.search(marker + r" COUNT (\d+)", text)
        return (int(found[1]), text) if found else None

    def selected(index):
        text = ui("selected")
        return ["Corner fixture", "Second fixture"][index] in text and admissions[index]["id"][-8:] in text

    def select(index):
        label = ["Corner fixture", "Second fixture"][index]
        marker = ["PANEONE", "PANETWO"][index]
        ui("select", label)
        wait(lambda: selected(index), "exact admission row was not selected")
        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
        return observed

    try:
        # Bound the display-idle assertion to this test; never alter lock settings
        # or attempt to unlock an unauthenticated session.
        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
        for index, label in enumerate(["Corner fixture", "Second fixture"]):
            marker = ["PANEONE", "PANETWO"][index]
            phase = root / ("phase-" + str(index))
            phase.write_text("INITIAL")
            producer = (
                "from pathlib import Path\nimport time\n"
                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
                "for n in range(3600):\n"
                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
            )
            create = (
                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
                if index == 0
                else ["new-window", "-d", "-t", "fixture:"]
            )
            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
            panes.append(pane)
            if identity is None:
                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
                timespec="seconds"
            )
            admission = json.loads(
                subprocess.check_output(
                    [
                        str(binary),
                        "console-view",
                        "admit",
                        "--runtime-root",
                        str(root),
                        "--tmux",
                        tmux,
                        "--socket",
                        socket_path,
                        "--pane",
                        pane,
                        "--organization",
                        "Synthetic proof",
                        "--project",
                        "Operator window",
                        "--seat",
                        label,
                        "--evidence",
                        "Test-owned pane",
                        "--entitlement",
                        "Synthetic data only; authority unverified",
                        "--expires",
                        expiry,
                    ],
                    text=True,
                )
            )
            admissions.append(admission)
        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
        damaged = root / "console-view/view_00000000000000000000000000000001.json"
        damaged.write_bytes(b"")
        damaged.chmod(0o600)
        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        runtime = start_runtime()
        for _ in range(100):
            if (root / "service/zeo.sock").exists():
                break
            assert runtime.poll() is None
            time.sleep(0.05)
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )

        class LaunchedApp:
            def __init__(self, pid):
                self.pid = pid

            def poll(self):
                try:
                    os.kill(self.pid, 0)
                    return None
                except ProcessLookupError:
                    return 0

            def terminate(self):
                os.kill(self.pid, 15)

            def wait(self, timeout):
                end = time.monotonic() + timeout
                while self.poll() is None and time.monotonic() < end:
                    time.sleep(0.1)
                assert self.poll() is not None, "test app did not terminate"

        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app is not None, "test-owned app PID unavailable"
        diagnostics("launch")
        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
        wait(lambda: ui("has", "renew soon") == "true", "expiry warning absent")
        first = select(0)
        second = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
        )
        record("live-counter", before=first[0], after=second[0])
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
        frozen = frame("PANEONE")[0]
        time.sleep(2.2)
        assert frame("PANEONE")[0] == frozen, "paused display advanced"
        source = tm("capture-pane", "-p", "-t", panes[0])
        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
        assert source_counter > frozen + 1, "source did not advance while display paused"
        ui("press", "console-pause")
        resumed = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
        )
        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
        select(1)
        select(0)
        observation_before = ui("observed")
        runtime.terminate()
        runtime.wait(timeout=10)
        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
        (root / "phase-0").write_text(phase)
        runtime = start_runtime()
        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
        assert selected(0), "recovery changed selected admission"
        observation_after = ui("observed")
        assert observation_after and observation_after != observation_before, (
            "recovery reused old observation timestamp"
        )
        record(
            "restart",
            admission_id=admissions[0]["id"],
            phase=phase,
            counter=recovered[0],
            before=observation_before,
            after=observation_after,
        )
        ui("close")
        # SwiftUI's single Window scene ends this viewer when its last window
        # closes. Reopen the real app with the same explicit runtime mapping.
        app.wait(timeout=5)
        previous_pid = app.pid
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )
        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1 and found[0] != previous_pid:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app.pid != previous_pid, "viewer did not reopen as a new process"
        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
        select(0)
        record("close-reopen", admission_id=admissions[0]["id"])
        diagnostic = json.loads(ui("diagnose"))
        if diagnostic["screen_capture_allowed"]:
            window = ui("window")
            for name, x, y, marker in [
                ("top-left", "0", "0", "TOPLEFT"),
                ("top-right", "1", "0", "TOPRIGHT"),
                ("bottom-left", "0", "1", "BOTTOMLEFT"),
                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
            ]:
                ui("scroll", x, y)
                time.sleep(0.3)
                png = run_dir / (name + ".png")
                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
                (run_dir / (name + "-ocr.txt")).write_text(ocr)
                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
                record("corner", name=name, marker=marker)
        else:
            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
        subprocess.run(
            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        wait(
            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
            "paused withdrawal left old screen",
        )
        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        assert before == after, "app changed source identity or geometry"
        record(
            "PASS",
            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
            source_before=before,
            source_after=after,
            readability_accepted=False,
        )
        diagnostics("completed")
        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
            raise SystemExit(77)
    except BaseException:
        diagnostics("failure")
        raise
    finally:
        for process in (app, runtime, keep_awake):
            if process is not None and process.poll() is None:
                process.terminate()
                process.wait(timeout=10)
        for log in logs:
            log.close()
        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
            tm("kill-server")

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift

<!-- ZEO-EMBED {"path": "source/app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift", "encoding": "utf-8", "bytes": 5725, "sha256": "f2ab9e92b473f28e03631c2e5d4a7efe7aca755d244b794f11eb273b50506ca1"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
import AppKit
import SwiftTerm

// Expose the displayed terminal cells to assistive technology. Read from the
// renderer's buffer, not from a second copy of the incoming snapshot/status.
private final class SnapshotTerminalView: TerminalView {
    override func isAccessibilityElement() -> Bool { true }
    override func accessibilityRole() -> NSAccessibility.Role? { .textArea }
    override func accessibilityLabel() -> String? { "Read-only observed terminal" }
    override func accessibilityValue() -> Any? {
        let rendered = getTerminal()
        return (0..<rendered.rows).map { rendered.getLine(row: $0)?.translateToString() ?? "" }.joined(separator: "\n")
    }
    override func isAccessibilitySelectorAllowed(_ selector: Selector) -> Bool {
        if selector == #selector(setAccessibilityValue(_:)) { return false }
        return super.isAccessibilitySelectorAllowed(selector)
    }
}

/// Render snapshots only. All terminal-originated effects and input are denied.
public final class ConsoleScreen: NSView, TerminalViewDelegate {
    private let terminal = SnapshotTerminalView(frame: .zero, font: .monospacedSystemFont(ofSize: 13, weight: .regular))
    private let scroll = NSScrollView()
    private let inputNotice = NSTextField(labelWithString: "")
    private var keyMonitor: Any?
    private var lastCursorX = -1
    private var lastCursorY = -1
    private var lastScreen = Data()
    private var lastColumns = 0
    private var lastRows = 0

    public override init(frame: NSRect) {
        super.init(frame: frame)
        terminal.terminalDelegate = self
        scroll.hasHorizontalScroller = true
        scroll.hasVerticalScroller = true
        scroll.autohidesScrollers = false
        scroll.documentView = terminal
        addSubview(scroll)
        inputNotice.textColor = .systemOrange
        inputNotice.font = .systemFont(ofSize: 12, weight: .semibold)
        addSubview(inputNotice)
        // SwiftTerm keeps keyboard focus for local selection/copy. Intercept
        // typing in this view with a visible explanation; never send it.
        keyMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] event in
            guard let self, let window = self.window, event.window === window, window.firstResponder === self.terminal else { return event }
            if event.modifierFlags.contains(.command), event.charactersIgnoringModifiers != "v" { return event }
            self.inputNotice.stringValue = "Input disabled — read-only observation"
            return nil
        }
    }
    required init?(coder: NSCoder) { nil }
    deinit { if let keyMonitor { NSEvent.removeMonitor(keyMonitor) } }

    public override func layout() {
        super.layout()
        scroll.frame = bounds
        inputNotice.frame = NSRect(x: 8, y: max(0, bounds.height - 22), width: max(0, bounds.width - 16), height: 20)
        sizeDocument()
    }

    private func sizeDocument() {
        guard lastColumns > 0, lastRows > 0 else { return }
        terminal.getTerminal().resize(cols: lastColumns, rows: lastRows)
        // Keep readable source cells. The viewport scrolls; it never squeezes
        // or crops the terminal document, and never resizes the source pane.
        let natural = terminal.getOptimalFrameSize().size
        terminal.frame = NSRect(origin: .zero, size: natural)
        terminal.getTerminal().resize(cols: lastColumns, rows: lastRows)
    }

    public func display(screen: Data, columns: Int, rows: Int, cursorX: Int, cursorY: Int) {
        guard columns > 0, columns <= 1000, rows > 0, rows <= 500,
              cursorX >= 0, cursorX < columns, cursorY >= 0, cursorY < rows else { return }
        let contentChanged = screen != lastScreen || columns != lastColumns || rows != lastRows
        guard contentChanged || cursorX != lastCursorX || cursorY != lastCursorY else { return }
        lastCursorX = cursorX; lastCursorY = cursorY
        if !contentChanged { positionCursor(x: cursorX, y: cursorY); return }
        lastScreen = screen
        lastColumns = columns
        lastRows = rows
        sizeDocument()
        // Reset local state: snapshots are observations, not a lossless stream.
        // Do not accumulate repeated snapshots as fictitious scrollback.
        let reset = Array("\u{1b}c\u{1b}[?25l".utf8)
        terminal.feed(byteArray: reset[...])
        // tmux returns LF-separated rows, whereas a terminal LF preserves column.
        let normalized = Array(String(decoding: screen.last == 10 ? Data(screen.dropLast()) : screen, as: UTF8.self).replacingOccurrences(of: "\n", with: "\r\n").utf8)
        terminal.feed(byteArray: normalized[...])
        positionCursor(x: cursorX, y: cursorY)
    }

    private func positionCursor(x: Int, y: Int) {
        let cursor = Array("\u{1b}[\(y + 1);\(x + 1)H\u{1b}[?25h".utf8)
        terminal.feed(byteArray: cursor[...])
    }

    public func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {}
    public func setTerminalTitle(source: TerminalView, title: String) {}
    public func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}
    public func send(source: TerminalView, data: ArraySlice<UInt8>) {}
    public func scrolled(source: TerminalView, position: Double) {}
    public func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {}
    public func bell(source: TerminalView) {}
    public func clipboardCopy(source: TerminalView, content: Data) {}
    public func clipboardRead(source: TerminalView) -> Data? { nil }
    public func iTermContent(source: TerminalView, content: ArraySlice<UInt8>) {}
    public func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/build-operator-console-v2.sh

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/build-operator-console-v2.sh", "encoding": "utf-8", "bytes": 2254, "sha256": "1a8efeacedc767fcc9d77e33237f2373b12ef90ff80d25717a06a93ffdb0b0e5"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/bin/bash
# Console feasibility build, v2: resources belong under Contents/Resources.
# Supersedes v1, whose root resource placement failed macOS signing.
# The wrapper uses CoreText; the optional upstream Metal renderer is not enabled.
set -euo pipefail
cd "$(dirname "$0")/../.."
NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh
swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
operator_app="app/build/ZEOOperator.app"
rm -rf "$operator_app"
cp -R app/build/ZEOPlayground.app "$operator_app"
mkdir -p "$operator_app/Contents/Frameworks" "$operator_app/Contents/Resources/ThirdPartyLicenses"
cp "$renderer/libZEOConsoleRenderer.dylib" "$operator_app/Contents/Frameworks/"
cp -R "$renderer/SwiftTerm_SwiftTerm.bundle" "$operator_app/Contents/Resources/"
cp app/ConsoleRenderer/.build/checkouts/SwiftTerm/LICENSE "$operator_app/Contents/Resources/ThirdPartyLicenses/SwiftTerm-MIT.txt"
swiftc -O -warnings-as-errors -D ZEO_OPERATOR_CONSOLE \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker @executable_path/../Frameworks \
  -framework SwiftUI -framework AppKit -framework AVFoundation -framework Speech \
  -framework ScreenCaptureKit -framework CoreMedia -framework CryptoKit \
  -o "$operator_app/Contents/MacOS/ZEOPlayground" \
  app/ZEOPlayground/*.swift app/ZEOPlayground/Experience/*.swift \
  app/ZEOPlayground/Voice/*.swift app/ZEOPlayground/Meeting/*.swift
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier org.zeroemployee.zeo.operator-feasibility' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName ZEO Operator' "$operator_app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName ZEO Operator' "$operator_app/Contents/Info.plist"
codesign --force --sign - "$operator_app/Contents/Frameworks/libZEOConsoleRenderer.dylib"
codesign --force --sign - --entitlements app/ZEOPlayground/ZEOPlayground.entitlements "$operator_app"
codesign --verify --deep --strict "$operator_app"
echo "Built: $operator_app — Operator > Open Consoles. Read-only snapshots."

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/test-console-policy-v1.sh

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/test-console-policy-v1.sh", "encoding": "utf-8", "bytes": 665, "sha256": "60790c843ed518c325d0e3c9455ecd95fd427ac91f1df5c8e24f2e0f6c0ced3c"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/bin/bash
# Compile the policies used by the actual Operator window, then exercise them.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/console-elders
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" -framework SwiftUI -framework AppKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsolePolicySmoke.swift \
  -o build/console-elders/policy-smoke
build/console-elders/policy-smoke

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/app/ZEOPlayground/test-operator-console-v1.sh

<!-- ZEO-EMBED {"path": "source/app/ZEOPlayground/test-operator-console-v1.sh", "encoding": "utf-8", "bytes": 3564, "sha256": "7ea0cacd448abdd451b87c5563229da9dedfdfbf83c19f68e276686a5e71cd35"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/bin/bash
# Full native socket/renderer smoke against a disposable, synthetic tmux server.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/console-feasibility
go build -o build/console-feasibility/zeo ./cmd/zeo
renderer="$(swift build --package-path app/ConsoleRenderer -c release --show-bin-path)"
swiftc -parse-as-library -D ZEO_OPERATOR_CONSOLE -warnings-as-errors \
  -target arm64-apple-macos14.0 \
  -I "$renderer/Modules" -L "$renderer" -lZEOConsoleRenderer \
  -Xlinker -rpath -Xlinker "$renderer" \
  -framework SwiftUI -framework AppKit \
  app/ZEOPlayground/OperatorConsole.swift app/ZEOPlaygroundTests/ConsoleSocketSmoke.swift \
  -o build/console-feasibility/native-smoke
python3 - <<'PY'
import datetime, json, os, pathlib, shutil, subprocess, tempfile, time
repo = pathlib.Path.cwd()
binary = repo / 'build/console-feasibility/zeo'
tmux = shutil.which('tmux')
assert tmux, 'tmux required'
with tempfile.TemporaryDirectory(prefix='zeo-view-native-', dir='/tmp') as scratch:
    root = pathlib.Path(scratch).resolve()
    socket = str(root / 'tmux.sock')
    server_identity = None
    runtime = None
    def run(*args):
        return subprocess.check_output([tmux, '-S', socket, '-f', '/dev/null', *args], text=True).strip()
    try:
        pane = run('new-session', '-d', '-s', 'fixture', '-x', '100', '-y', '32', '-P', '-F', '#{pane_id}',
                   '/bin/sh', '-c', "printf '\033[32mADMITTED-CANARY λ\033[0m\\nNative ZEO console feasibility\\nSynthetic data only. Input disabled.\\n'; exec /bin/sleep 120")
        server_identity = run('display-message', '-p', '#{pid}:#{start_time}')
        run('split-window', '-d', '-t', pane, '/bin/sh', '-c', "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
        time.sleep(0.1)
        expires = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=10)).isoformat(timespec='seconds')
        admission = subprocess.check_output([str(binary), 'console-view', 'admit', '--runtime-root', str(root),
            '--tmux', tmux, '--socket', socket, '--pane', pane, '--organization', 'synthetic-org',
            '--project', 'console-feasibility', '--seat', 'Synthetic seat', '--evidence', 'owned fixture',
            '--entitlement', 'owned synthetic data', '--expires', expires], text=True)
        assert json.loads(admission)['pane'] == pane
        with (repo/'build/console-feasibility/runtime.log').open('w') as log:
            runtime = subprocess.Popen([str(binary), 'daemon', 'run', '--runtime-root', str(root)], stdout=log, stderr=log)
            for _ in range(100):
                if (root/'service/zeo.sock').exists(): break
                assert runtime.poll() is None, 'runtime stopped during startup'
                time.sleep(0.05)
            else: raise AssertionError('runtime socket did not appear')
            subprocess.run([str(repo/'build/console-feasibility/native-smoke'), str(root/'service/zeo.sock'),
                            str(repo/'build/console-feasibility/native.png')], check=True, timeout=20)
            runtime.terminate(); runtime.wait(timeout=10); runtime=None
        assert run('display-message', '-p', '-t', pane, '#{pane_dead}') == '0', 'runtime shutdown killed actor'
        print('PASS native transport and runtime shutdown preserve test actor')
    finally:
        if runtime is not None:
            runtime.terminate(); runtime.wait(timeout=10)
        if server_identity is not None and run('display-message', '-p', '#{pid}:#{start_time}') == server_identity:
            run('kill-server')
PY

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### source/complete-polish.diff

<!-- ZEO-EMBED {"path": "source/complete-polish.diff", "encoding": "utf-8", "bytes": 43404, "sha256": "be7657e9df2f33447f8626c1a581071e42b08295f980c1e0ebb8e98db8be61a0"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
diff --git a/Makefile b/Makefile
index fbd7adf..15a1951 100644
--- a/Makefile
+++ b/Makefile
@@ -362,7 +362,7 @@ verify-operator-window: verify-console ## Actual signed app controls and screens
 	@mkdir -p build/console-window-20260908
 	@go build -o build/console-window-20260908/zeo ./cmd/zeo
 	@swiftc app/ZEOPlaygroundTests/ConsoleWindowProbe.swift -o build/console-window-20260908/window-probe
-	@ZEO_REQUIRE_WINDOW_SCREENSHOTS=1 python3 app/ZEOPlayground/test-operator-window-v9.py
+	@ZEO_REQUIRE_WINDOW_SCREENSHOTS=1 python3 app/ZEOPlayground/test-operator-window-v12.py
 
 .PHONY: verify-work-study
 verify-work-study: ## Build the separate synthetic native work study; no product acceptance implied
diff --git a/app/ZEOPlayground/OperatorConsole.swift b/app/ZEOPlayground/OperatorConsole.swift
index 4d6968f..1a426c2 100644
--- a/app/ZEOPlayground/OperatorConsole.swift
+++ b/app/ZEOPlayground/OperatorConsole.swift
@@ -148,7 +148,7 @@ enum ConsoleExpiry {
         let seconds = expiry.timeIntervalSince(now)
         guard seconds > 0 else { return "Viewing permission expired" }
         let minutes = Int(ceil(seconds / 60))
-        return minutes <= 60 ? "Expires in \(minutes)m · renew soon" : "Expires in \(minutes / 60)h \(minutes % 60)m"
+        return minutes <= 60 ? "Expires in \(minutes)m" : "Expires in \(minutes / 60)h \(minutes % 60)m"
     }
     static func isUrgent(_ expiry: Date?, now: Date) -> Bool {
         guard let expiry else { return true }
@@ -185,7 +185,6 @@ struct OperatorConsoleWindow: View {
     var body: some View {
         VStack(spacing: 0) {
             HStack {
-                Text("Operator consoles").font(.headline)
                 Text("Read-only feasibility").foregroundStyle(.secondary)
                 Spacer()
                 Toggle("Pause updates", isOn: $paused).disabled(selected == nil).accessibilityIdentifier("console-pause")
@@ -193,27 +192,28 @@ struct OperatorConsoleWindow: View {
                 Button("Reconnect") { revision = UUID() }.accessibilityIdentifier("console-reconnect")
             }.padding()
             HSplitView {
-                List(seats, selection: $selected) { seat in
-                    VStack(alignment: .leading) {
-                        Text(seat.seat).font(.headline)
-                        Text("\(seat.organization) / \(seat.project)").font(.caption)
-                        Text("Configured view · Authority unverified").font(.caption2)
-                        Text(ConsoleExpiry.label(seat.expiry, now: clock))
-                            .font(.caption).foregroundStyle(ConsoleExpiry.isUrgent(seat.expiry, now: clock) ? .orange : .secondary)
-                        Text(String(seat.id.suffix(8))).font(.caption2).foregroundStyle(.secondary)
-                    }.tag(seat.id)
-                }.frame(minWidth: 210, idealWidth: 240)
+                VStack(alignment: .leading, spacing: 0) {
+                    List(seats, selection: $selected) { seat in
+                        VStack(alignment: .leading) {
+                            Text(seat.seat).font(.headline)
+                            Text("\(seat.organization) / \(seat.project)").font(.caption)
+                            Text(ConsoleExpiry.label(seat.expiry, now: clock))
+                                .font(.caption).foregroundStyle(ConsoleExpiry.isUrgent(seat.expiry, now: clock) ? .orange : .secondary)
+                        }.tag(seat.id).help("Viewing admission: \(seat.id)")
+                            .accessibilityIdentifier("console-admission-\(seat.id)")
+                    }
+                    if !repairs.isEmpty {
+                        Text("\(repairs.count) viewing configuration record(s) need repair. Healthy seats remain available.")
+                            .font(.caption).foregroundStyle(.orange).padding(12)
+                            .help(repairs.map(\.reference).joined(separator: "\n"))
+                    }
+                }.frame(minWidth: 210, idealWidth: 240, maxWidth: 300)
                 VStack(alignment: .leading) {
                     if let seat = seats.first(where: { $0.id == selected }) {
                         Text("Operator-configured references · Authority unverified").font(.headline)
                         Text("Evidence: \(seat.evidence ?? "Not supplied by this runtime")").font(.caption).lineLimit(2).help(seat.evidence ?? "")
                         Text("Entitlement: \(seat.entitlement ?? "Not supplied by this runtime")").font(.caption).lineLimit(2).help(seat.entitlement ?? "")
                     }
-                    if !repairs.isEmpty {
-                        Text("\(repairs.count) viewing configuration record(s) need repair. Healthy seats remain available.")
-                            .font(.caption).foregroundStyle(.orange)
-                            .help(repairs.map(\.reference).joined(separator: "\n"))
-                    }
                     if let snapshot {
                         ConsoleScreenView(snapshot: snapshot)
                             .accessibilityLabel("Read-only terminal snapshot; scroll horizontally and vertically to inspect the whole pane")
@@ -236,7 +236,7 @@ struct OperatorConsoleWindow: View {
                     Text(ConsoleExpiry.label(seat.expiry, now: clock))
                         .foregroundStyle(ConsoleExpiry.isUrgent(seat.expiry, now: clock) ? .orange : .secondary)
                 }
-                Text("Input disabled · Authority unverified")
+                Text("Input disabled")
             }.font(.caption).foregroundStyle(.secondary).padding()
         }
         .frame(minWidth: 850, minHeight: 550)
diff --git a/app/ZEOPlayground/test-operator-window-v11.py b/app/ZEOPlayground/test-operator-window-v11.py
new file mode 100644
index 0000000..80eda67
--- /dev/null
+++ b/app/ZEOPlayground/test-operator-window-v11.py
@@ -0,0 +1,376 @@
+#!/usr/bin/env python3
+"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.
+
+Requires an unlocked desktop and Accessibility. Screen capture is attempted
+only when macOS reports permission; missing capture is recorded, never PASS.
+The actual pane text, selected row, pause and recovery assertions are mandatory.
+"""
+
+import datetime
+import json
+import os
+from pathlib import Path
+import re
+import shutil
+import socket
+import struct
+import subprocess
+import tempfile
+import time
+import uuid
+
+repo = Path(__file__).resolve().parents[2]
+os.chdir(repo)
+output = repo / "build/console-window-20260908"
+output.mkdir(exist_ok=True)
+run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
+run_dir.mkdir()
+probe = output / "window-probe"
+binary = output / "zeo"
+app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
+tmux = shutil.which("tmux")
+assert tmux and probe.exists() and binary.exists() and app_binary.exists()
+receipts = []
+environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
+(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
+if environment["screen_locked"] or not environment["ax_trusted"]:
+    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
+    raise SystemExit(77)
+if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
+    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
+    raise SystemExit(77)
+
+with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
+    root = Path(scratch).resolve()
+    socket_path = str(root / "tmux.sock")
+    runtime = app = keep_awake = None
+    identity = None
+    logs = []
+    admissions = []
+    panes = []
+
+    def record(event, **fields):
+        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
+        receipts.append(row)
+        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
+        print(json.dumps(row), flush=True)
+
+    def tm(*args):
+        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()
+
+    def ui(*args):
+        return subprocess.check_output(
+            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
+        ).strip()
+
+    def call(method, admission_id=None):
+        payload = json.dumps(
+            {
+                "api_version": 1,
+                "request_id": str(uuid.uuid4()),
+                "method": method,
+                "params": {"id": admission_id} if admission_id else {},
+            }
+        ).encode()
+        with socket.socket(socket.AF_UNIX) as client:
+            client.settimeout(4)
+            client.connect(str(root / "service/zeo.sock"))
+            client.sendall(struct.pack(">I", len(payload)) + payload)
+
+            def read(n):
+                result = b""
+                while len(result) < n:
+                    part = client.recv(n - len(result))
+                    assert part, "runtime EOF"
+                    result += part
+                return result
+
+            n = struct.unpack(">I", read(4))[0]
+            assert n <= 1 << 20
+            return json.loads(read(n))
+
+    def diagnostics(stage):
+        if app:
+            for action in ["diagnose", "dump"]:
+                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
+                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
+                record("diagnostic", stage=stage, action=action, exit=result.returncode)
+            result = subprocess.run(
+                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
+            )
+            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
+        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
+            try:
+                value = call(method, aid)
+            except Exception as error:
+                value = {"error": str(error)}
+            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")
+
+    def wait(condition, description, timeout=20):
+        end = time.monotonic() + timeout
+        last = ""
+        while time.monotonic() < end:
+            assert app.poll() is None, "test-owned Operator process stopped"
+            try:
+                value = condition()
+                if value:
+                    return value
+            except subprocess.CalledProcessError as error:
+                last = error.output
+                if error.returncode in (2, 3):
+                    raise AssertionError(last) from error
+            time.sleep(0.2)
+        raise AssertionError(description + "; last probe: " + last)
+
+    def start_runtime():
+        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
+        logs.append(log)
+        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)
+
+    def frame(marker, phase=None):
+        text = ui("screen")
+        if marker not in text or (phase and phase not in text):
+            return None
+        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
+        assert other not in text, "selected console contains sibling pane content"
+        found = re.search(marker + r" COUNT (\d+)", text)
+        return (int(found[1]), text) if found else None
+
+    def selected(index):
+        text = ui("selected")
+        return ["Corner fixture", "Second fixture"][index] in text and ui("selected-admission") == admissions[index][
+            "id"
+        ]
+
+    def select(index):
+        label = ["Corner fixture", "Second fixture"][index]
+        marker = ["PANEONE", "PANETWO"][index]
+        ui("select", label)
+        wait(lambda: selected(index), "exact admission row was not selected")
+        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
+        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
+        return observed
+
+    try:
+        # Bound the display-idle assertion to this test; never alter lock settings
+        # or attempt to unlock an unauthenticated session.
+        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
+        for index, label in enumerate(["Corner fixture", "Second fixture"]):
+            marker = ["PANEONE", "PANETWO"][index]
+            phase = root / ("phase-" + str(index))
+            phase.write_text("INITIAL")
+            producer = (
+                "from pathlib import Path\nimport time\n"
+                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
+                "for n in range(3600):\n"
+                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
+                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
+            )
+            create = (
+                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
+                if index == 0
+                else ["new-window", "-d", "-t", "fixture:"]
+            )
+            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
+            panes.append(pane)
+            if identity is None:
+                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
+            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
+                timespec="seconds"
+            )
+            admission = json.loads(
+                subprocess.check_output(
+                    [
+                        str(binary),
+                        "console-view",
+                        "admit",
+                        "--runtime-root",
+                        str(root),
+                        "--tmux",
+                        tmux,
+                        "--socket",
+                        socket_path,
+                        "--pane",
+                        pane,
+                        "--organization",
+                        "Synthetic proof",
+                        "--project",
+                        "Operator window",
+                        "--seat",
+                        label,
+                        "--evidence",
+                        "Test-owned pane",
+                        "--entitlement",
+                        "Synthetic data only; authority unverified",
+                        "--expires",
+                        expiry,
+                    ],
+                    text=True,
+                )
+            )
+            admissions.append(admission)
+        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
+        damaged = root / "console-view/view_00000000000000000000000000000001.json"
+        damaged.write_bytes(b"")
+        damaged.chmod(0o600)
+        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
+        runtime = start_runtime()
+        for _ in range(100):
+            if (root / "service/zeo.sock").exists():
+                break
+            assert runtime.poll() is None
+            time.sleep(0.05)
+        subprocess.run(
+            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
+            check=True,
+        )
+
+        class LaunchedApp:
+            def __init__(self, pid):
+                self.pid = pid
+
+            def poll(self):
+                try:
+                    os.kill(self.pid, 0)
+                    return None
+                except ProcessLookupError:
+                    return 0
+
+            def terminate(self):
+                os.kill(self.pid, 15)
+
+            def wait(self, timeout):
+                end = time.monotonic() + timeout
+                while self.poll() is None and time.monotonic() < end:
+                    time.sleep(0.1)
+                assert self.poll() is not None, "test app did not terminate"
+
+        for _ in range(100):
+            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
+            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
+            if len(found) == 1:
+                app = LaunchedApp(found[0])
+                break
+            time.sleep(0.1)
+        assert app is not None, "test-owned app PID unavailable"
+        diagnostics("launch")
+        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
+        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
+        wait(lambda: ui("has", "renew soon") == "true", "expiry warning absent")
+        first = select(0)
+        second = wait(
+            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
+        )
+        record("live-counter", before=first[0], after=second[0])
+        ui("press", "console-pause")
+        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
+        frozen = frame("PANEONE")[0]
+        time.sleep(2.2)
+        assert frame("PANEONE")[0] == frozen, "paused display advanced"
+        source = tm("capture-pane", "-p", "-t", panes[0])
+        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
+        assert source_counter > frozen + 1, "source did not advance while display paused"
+        ui("press", "console-pause")
+        resumed = wait(
+            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
+        )
+        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
+        select(1)
+        select(0)
+        observation_before = ui("observed")
+        runtime.terminate()
+        runtime.wait(timeout=10)
+        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
+        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
+        (root / "phase-0").write_text(phase)
+        runtime = start_runtime()
+        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
+        assert selected(0), "recovery changed selected admission"
+        observation_after = ui("observed")
+        assert observation_after and observation_after != observation_before, (
+            "recovery reused old observation timestamp"
+        )
+        record(
+            "restart",
+            admission_id=admissions[0]["id"],
+            phase=phase,
+            counter=recovered[0],
+            before=observation_before,
+            after=observation_after,
+        )
+        ui("close")
+        # SwiftUI's single Window scene ends this viewer when its last window
+        # closes. Reopen the real app with the same explicit runtime mapping.
+        app.wait(timeout=5)
+        previous_pid = app.pid
+        subprocess.run(
+            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
+            check=True,
+        )
+        for _ in range(100):
+            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
+            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
+            if len(found) == 1 and found[0] != previous_pid:
+                app = LaunchedApp(found[0])
+                break
+            time.sleep(0.1)
+        assert app.pid != previous_pid, "viewer did not reopen as a new process"
+        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
+        select(0)
+        record("close-reopen", admission_id=admissions[0]["id"])
+        diagnostic = json.loads(ui("diagnose"))
+        if diagnostic["screen_capture_allowed"]:
+            window = ui("window")
+            for name, x, y, marker in [
+                ("top-left", "0", "0", "TOPLEFT"),
+                ("top-right", "1", "0", "TOPRIGHT"),
+                ("bottom-left", "0", "1", "BOTTOMLEFT"),
+                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
+            ]:
+                ui("scroll", x, y)
+                time.sleep(0.3)
+                png = run_dir / (name + ".png")
+                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
+                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
+                (run_dir / (name + "-ocr.txt")).write_text(ocr)
+                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
+                record("corner", name=name, marker=marker)
+        else:
+            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
+        ui("press", "console-pause")
+        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
+        subprocess.run(
+            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
+            check=True,
+            stdout=subprocess.DEVNULL,
+        )
+        wait(
+            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
+            "paused withdrawal left old screen",
+        )
+        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
+        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
+        assert before == after, "app changed source identity or geometry"
+        record(
+            "PASS",
+            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
+            source_before=before,
+            source_after=after,
+            readability_accepted=False,
+        )
+        diagnostics("completed")
+        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
+            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
+            raise SystemExit(77)
+    except BaseException:
+        diagnostics("failure")
+        raise
+    finally:
+        for process in (app, runtime, keep_awake):
+            if process is not None and process.poll() is None:
+                process.terminate()
+                process.wait(timeout=10)
+        for log in logs:
+            log.close()
+        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
+            tm("kill-server")
diff --git a/app/ZEOPlayground/test-operator-window-v12.py b/app/ZEOPlayground/test-operator-window-v12.py
new file mode 100644
index 0000000..de003c4
--- /dev/null
+++ b/app/ZEOPlayground/test-operator-window-v12.py
@@ -0,0 +1,381 @@
+#!/usr/bin/env python3
+"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.
+
+Requires an unlocked desktop and Accessibility. Screen capture is attempted
+only when macOS reports permission; missing capture is recorded, never PASS.
+The actual pane text, selected row, pause and recovery assertions are mandatory.
+"""
+
+import datetime
+import json
+import os
+from pathlib import Path
+import re
+import shutil
+import socket
+import struct
+import subprocess
+import tempfile
+import time
+import uuid
+
+repo = Path(__file__).resolve().parents[2]
+os.chdir(repo)
+output = repo / "build/console-window-20260908"
+output.mkdir(exist_ok=True)
+run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
+run_dir.mkdir()
+probe = output / "window-probe"
+binary = output / "zeo"
+app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
+tmux = shutil.which("tmux")
+assert tmux and probe.exists() and binary.exists() and app_binary.exists()
+receipts = []
+environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
+(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
+if environment["screen_locked"] or not environment["ax_trusted"]:
+    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
+    raise SystemExit(77)
+if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
+    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
+    raise SystemExit(77)
+
+with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
+    root = Path(scratch).resolve()
+    socket_path = str(root / "tmux.sock")
+    runtime = app = keep_awake = None
+    identity = None
+    logs = []
+    admissions = []
+    panes = []
+
+    def record(event, **fields):
+        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
+        receipts.append(row)
+        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
+        print(json.dumps(row), flush=True)
+
+    def tm(*args):
+        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()
+
+    def ui(*args):
+        return subprocess.check_output(
+            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
+        ).strip()
+
+    def call(method, admission_id=None):
+        payload = json.dumps(
+            {
+                "api_version": 1,
+                "request_id": str(uuid.uuid4()),
+                "method": method,
+                "params": {"id": admission_id} if admission_id else {},
+            }
+        ).encode()
+        with socket.socket(socket.AF_UNIX) as client:
+            client.settimeout(4)
+            client.connect(str(root / "service/zeo.sock"))
+            client.sendall(struct.pack(">I", len(payload)) + payload)
+
+            def read(n):
+                result = b""
+                while len(result) < n:
+                    part = client.recv(n - len(result))
+                    assert part, "runtime EOF"
+                    result += part
+                return result
+
+            n = struct.unpack(">I", read(4))[0]
+            assert n <= 1 << 20
+            return json.loads(read(n))
+
+    def diagnostics(stage):
+        if app:
+            for action in ["diagnose", "dump"]:
+                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
+                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
+                record("diagnostic", stage=stage, action=action, exit=result.returncode)
+            result = subprocess.run(
+                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
+            )
+            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
+        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
+            try:
+                value = call(method, aid)
+            except Exception as error:
+                value = {"error": str(error)}
+            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")
+
+    def wait(condition, description, timeout=20):
+        end = time.monotonic() + timeout
+        last = ""
+        while time.monotonic() < end:
+            assert app.poll() is None, "test-owned Operator process stopped"
+            try:
+                value = condition()
+                if value:
+                    return value
+            except subprocess.CalledProcessError as error:
+                last = error.output
+                if error.returncode in (2, 3):
+                    raise AssertionError(last) from error
+            time.sleep(0.2)
+        raise AssertionError(description + "; last probe: " + last)
+
+    def start_runtime():
+        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
+        logs.append(log)
+        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)
+
+    def frame(marker, phase=None):
+        text = ui("screen")
+        if marker not in text or (phase and phase not in text):
+            return None
+        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
+        assert other not in text, "selected console contains sibling pane content"
+        found = re.search(marker + r" COUNT (\d+)", text)
+        return (int(found[1]), text) if found else None
+
+    def selected(index):
+        text = ui("selected")
+        return ["Corner fixture", "Second fixture"][index] in text and ui("selected-admission") == admissions[index][
+            "id"
+        ]
+
+    def selected_expiry(index):
+        if not selected(index):
+            return False
+        return re.search(r"(?m)^Expires in [1-9][0-9]*m$", ui("selected")) is not None
+
+    def select(index):
+        label = ["Corner fixture", "Second fixture"][index]
+        marker = ["PANEONE", "PANETWO"][index]
+        ui("select", label)
+        wait(lambda: selected(index), "exact admission row was not selected")
+        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
+        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
+        return observed
+
+    try:
+        # Bound the display-idle assertion to this test; never alter lock settings
+        # or attempt to unlock an unauthenticated session.
+        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
+        for index, label in enumerate(["Corner fixture", "Second fixture"]):
+            marker = ["PANEONE", "PANETWO"][index]
+            phase = root / ("phase-" + str(index))
+            phase.write_text("INITIAL")
+            producer = (
+                "from pathlib import Path\nimport time\n"
+                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
+                "for n in range(3600):\n"
+                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
+                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
+            )
+            create = (
+                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
+                if index == 0
+                else ["new-window", "-d", "-t", "fixture:"]
+            )
+            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
+            panes.append(pane)
+            if identity is None:
+                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
+            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
+                timespec="seconds"
+            )
+            admission = json.loads(
+                subprocess.check_output(
+                    [
+                        str(binary),
+                        "console-view",
+                        "admit",
+                        "--runtime-root",
+                        str(root),
+                        "--tmux",
+                        tmux,
+                        "--socket",
+                        socket_path,
+                        "--pane",
+                        pane,
+                        "--organization",
+                        "Synthetic proof",
+                        "--project",
+                        "Operator window",
+                        "--seat",
+                        label,
+                        "--evidence",
+                        "Test-owned pane",
+                        "--entitlement",
+                        "Synthetic data only; authority unverified",
+                        "--expires",
+                        expiry,
+                    ],
+                    text=True,
+                )
+            )
+            admissions.append(admission)
+        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
+        damaged = root / "console-view/view_00000000000000000000000000000001.json"
+        damaged.write_bytes(b"")
+        damaged.chmod(0o600)
+        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
+        runtime = start_runtime()
+        for _ in range(100):
+            if (root / "service/zeo.sock").exists():
+                break
+            assert runtime.poll() is None
+            time.sleep(0.05)
+        subprocess.run(
+            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
+            check=True,
+        )
+
+        class LaunchedApp:
+            def __init__(self, pid):
+                self.pid = pid
+
+            def poll(self):
+                try:
+                    os.kill(self.pid, 0)
+                    return None
+                except ProcessLookupError:
+                    return 0
+
+            def terminate(self):
+                os.kill(self.pid, 15)
+
+            def wait(self, timeout):
+                end = time.monotonic() + timeout
+                while self.poll() is None and time.monotonic() < end:
+                    time.sleep(0.1)
+                assert self.poll() is not None, "test app did not terminate"
+
+        for _ in range(100):
+            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
+            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
+            if len(found) == 1:
+                app = LaunchedApp(found[0])
+                break
+            time.sleep(0.1)
+        assert app is not None, "test-owned app PID unavailable"
+        diagnostics("launch")
+        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
+        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
+        first = select(0)
+        wait(lambda: selected_expiry(0), "selected fixture remaining-time expiry label absent")
+        second = wait(
+            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
+        )
+        record("live-counter", before=first[0], after=second[0])
+        ui("press", "console-pause")
+        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
+        frozen = frame("PANEONE")[0]
+        time.sleep(2.2)
+        assert frame("PANEONE")[0] == frozen, "paused display advanced"
+        source = tm("capture-pane", "-p", "-t", panes[0])
+        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
+        assert source_counter > frozen + 1, "source did not advance while display paused"
+        ui("press", "console-pause")
+        resumed = wait(
+            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
+        )
+        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
+        select(1)
+        select(0)
+        observation_before = ui("observed")
+        runtime.terminate()
+        runtime.wait(timeout=10)
+        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
+        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
+        (root / "phase-0").write_text(phase)
+        runtime = start_runtime()
+        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
+        assert selected(0), "recovery changed selected admission"
+        observation_after = ui("observed")
+        assert observation_after and observation_after != observation_before, (
+            "recovery reused old observation timestamp"
+        )
+        record(
+            "restart",
+            admission_id=admissions[0]["id"],
+            phase=phase,
+            counter=recovered[0],
+            before=observation_before,
+            after=observation_after,
+        )
+        ui("close")
+        # SwiftUI's single Window scene ends this viewer when its last window
+        # closes. Reopen the real app with the same explicit runtime mapping.
+        app.wait(timeout=5)
+        previous_pid = app.pid
+        subprocess.run(
+            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
+            check=True,
+        )
+        for _ in range(100):
+            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
+            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
+            if len(found) == 1 and found[0] != previous_pid:
+                app = LaunchedApp(found[0])
+                break
+            time.sleep(0.1)
+        assert app.pid != previous_pid, "viewer did not reopen as a new process"
+        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
+        select(0)
+        record("close-reopen", admission_id=admissions[0]["id"])
+        diagnostic = json.loads(ui("diagnose"))
+        if diagnostic["screen_capture_allowed"]:
+            window = ui("window")
+            for name, x, y, marker in [
+                ("top-left", "0", "0", "TOPLEFT"),
+                ("top-right", "1", "0", "TOPRIGHT"),
+                ("bottom-left", "0", "1", "BOTTOMLEFT"),
+                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
+            ]:
+                ui("scroll", x, y)
+                time.sleep(0.3)
+                png = run_dir / (name + ".png")
+                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
+                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
+                (run_dir / (name + "-ocr.txt")).write_text(ocr)
+                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
+                record("corner", name=name, marker=marker)
+        else:
+            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
+        ui("press", "console-pause")
+        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
+        subprocess.run(
+            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
+            check=True,
+            stdout=subprocess.DEVNULL,
+        )
+        wait(
+            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
+            "paused withdrawal left old screen",
+        )
+        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
+        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
+        assert before == after, "app changed source identity or geometry"
+        record(
+            "PASS",
+            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
+            source_before=before,
+            source_after=after,
+            readability_accepted=False,
+        )
+        diagnostics("completed")
+        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
+            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
+            raise SystemExit(77)
+    except BaseException:
+        diagnostics("failure")
+        raise
+    finally:
+        for process in (app, runtime, keep_awake):
+            if process is not None and process.poll() is None:
+                process.terminate()
+                process.wait(timeout=10)
+        for log in logs:
+            log.close()
+        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
+            tm("kill-server")
diff --git a/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift b/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift
index 49a225d..f4c986d 100644
--- a/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift
+++ b/app/ZEOPlaygroundTests/ConsolePolicySmoke.swift
@@ -15,7 +15,7 @@ struct ConsolePolicySmoke {
             precondition(!retry.shouldRetry(ConsoleSocket.Failure(message: "fixture", code: code)))
         }
         let now = Date(timeIntervalSince1970: 1_000)
-        precondition(ConsoleExpiry.label(now.addingTimeInterval(3600), now: now).contains("renew soon"))
+        precondition(ConsoleExpiry.label(now.addingTimeInterval(3600), now: now) == "Expires in 60m")
         precondition(ConsoleExpiry.isUrgent(now.addingTimeInterval(3600), now: now))
         precondition(!ConsoleExpiry.isUrgent(now.addingTimeInterval(3601), now: now))
         precondition(ConsoleExpiry.label(now, now: now).contains("expired"))
diff --git a/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift b/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift
index 1a23437..e8562d1 100644
--- a/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift
+++ b/app/ZEOPlaygroundTests/ConsoleWindowProbe.swift
@@ -108,6 +108,15 @@ case "observed":
 case "selected":
     let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
     print(rows.flatMap { walk($0) }.filter { text($0,kAXRoleAttribute) == "AXStaticText" }.map { text($0,kAXValueAttribute) }.joined(separator: "\n"))
+case "selected-admission":
+    let rows = nodes.filter { text($0,kAXRoleAttribute) == "AXRow" && (attr($0,kAXSelectedAttribute) as? Bool ?? false) }
+    guard rows.count == 1 else { fputs("Expected one selected admission row.\n",stderr); exit(4) }
+    let prefix = "console-admission-"
+    let identities = Set(walk(rows[0]).map { text($0,kAXIdentifierAttribute) }.filter { $0.hasPrefix(prefix) }.map { String($0.dropFirst(prefix.count)) })
+    guard identities.count == 1, let identity = identities.first, !identity.isEmpty else {
+        fputs("Selected row has no unique full admission identity.\n",stderr); exit(4)
+    }
+    print(identity)
 case "press":
     let e = nodes.first { matches($0,args[3]) && ["AXButton","AXCheckBox"].contains(text($0,kAXRoleAttribute)) }!
     precondition(AXUIElementPerformAction(e,kAXPressAction as CFString) == .success)

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/console-verify-v1.log

<!-- ZEO-EMBED {"path": "evidence/console-verify-v1.log", "encoding": "utf-8", "bytes": 4277, "sha256": "0ca9c8d9aa3903bc257fc57467f29d69fa74919930055cdd73275b41587caaa4"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	8.596s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	19.986s
Building (Swift 6.3.3)...
Building without gated NeuTTS weights; the app will report voice unavailable.
Building without the local meeting-summary model; the app will offer installation guidance.
build/ZEOPlayground.app: replacing existing signature
build/ZEOPlayground.app: valid on disk
build/ZEOPlayground.app: satisfies its Designated Requirement
Built: build/ZEOPlayground.app
Launch skipped.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
Building for production...
[0/6] Write swift-version--58304C5D6DBC2206.txt
[2/7] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/7] Write Objects.LinkFileList
[3/7] Linking SwiftTermBuildInfoGenerator-tool
[4/7] Generate SwiftTerm build information
[6/7] Compiling SwiftTerm AppleTerminalView.swift
[7/9] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[7/9] Write Objects.LinkFileList
[8/9] Linking libZEOConsoleRenderer.dylib
Build of product 'ZEOConsoleRenderer' complete! (29.67s)
app/build/ZEOOperator.app/Contents/Frameworks/libZEOConsoleRenderer.dylib: replacing existing signature
app/build/ZEOOperator.app: replacing existing signature
Built: app/build/ZEOOperator.app — Operator > Open Consoles. Read-only snapshots.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
[1/1] Compiling plugin SwiftTermBuildInfoPlugin
[2/2] Compiling plugin GenerateManual
[3/3] Compiling plugin GenerateDoccReference
Building for production...
[3/10] Write swift-version--58304C5D6DBC2206.txt
[5/11] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[5/11] Write Objects.LinkFileList
[6/11] Linking SwiftTermBuildInfoGenerator-tool
[7/11] Generate SwiftTerm build information
[9/11] Compiling SwiftTerm AppleTerminalView.swift
[10/13] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[10/13] Write Objects.LinkFileList
[11/14] Linking libZEOConsoleRenderer.dylib
[13/14] Compiling ConsoleRendererTests EffectsTests.swift
[13/15] Write Objects.LinkFileList
[14/15] Linking ZEOConsoleRendererPackageTests
Build complete! (28.59s)
Test Suite 'All tests' started at 2026-09-09 00:36:05.646.
Test Suite 'ZEOConsoleRendererPackageTests.xctest' started at 2026-09-09 00:36:05.646.
Test Suite 'EffectsTests' started at 2026-09-09 00:36:05.646.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' started.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' passed (0.051 seconds).
Test Suite 'EffectsTests' passed at 2026-09-09 00:36:05.697.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.051 (0.051) seconds
Test Suite 'WholePaneTests' started at 2026-09-09 00:36:05.697.
Test Case '-[ConsoleRendererTests.WholePaneTests testAllCornersReachableAndCursorOnlyUpdatesPreserveScreen]' started.
Test Case '-[ConsoleRendererTests.WholePaneTests testAllCornersReachableAndCursorOnlyUpdatesPreserveScreen]' passed (0.044 seconds).
Test Suite 'WholePaneTests' passed at 2026-09-09 00:36:05.742.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.044 (0.044) seconds
Test Suite 'ZEOConsoleRendererPackageTests.xctest' passed at 2026-09-09 00:36:05.742.
	 Executed 2 tests, with 0 failures (0 unexpected) in 0.095 (0.096) seconds
Test Suite 'All tests' passed at 2026-09-09 00:36:05.742.
	 Executed 2 tests, with 0 failures (0 unexpected) in 0.095 (0.096) seconds
◇ Test run started.
↳ Testing Library Version: 1902
↳ Target Platform: arm64e-apple-macos14.0
✔ Test run with 0 tests in 0 suites passed after 0.001 seconds.
PASS five bounded transient retries; identity/admission refusals do not retry; expiry warning and parse boundaries
PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending
PASS native transport and runtime shutdown preserve test actor

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/corpus-pr-body-v1.md

<!-- ZEO-EMBED {"path": "evidence/corpus-pr-body-v1.md", "encoding": "utf-8", "bytes": 744, "sha256": "2ba981c6dc8eb3a97f1a90014c0eb7e6f91b19f332534ed99f7dc5f6999b3916"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
Both elders accepted Rev9’s bounded console proof. This records their acceptance and delivers the requested trial-polish source and evidence as one 425 KB Markdown file, with all 24 embedded files verified by hash. Native implementation is review-ready in https://github.com/rodriveracom/zero-employee/pull/100.

Runtime and native console checks passed. The desktop is locked, so updated actual-window evidence and the new selected-row accessibility check remain HELD. The packet labels its earlier screenshot as historical and preserves the initial formatter rejection and exact archived script. Real-seat and laptop acceptance remain human gates. Delivery is on issue614; the wider issue641 runtime integration remains a separate handoff.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/corpus-verify-v1.log

<!-- ZEO-EMBED {"path": "evidence/corpus-verify-v1.log", "encoding": "utf-8", "bytes": 1595, "sha256": "f3d425318ea9e152c412f0a535fe64156f5ce1edcb7c97b6190436746974af94"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration
LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration
TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration
........................................................................ [ 81%]
................                                                         [100%]
88 passed in 1.46s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror='' (must be literal 'true') — default is stays org/-only
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre='ruling' is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
MIRRORED: /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpivecyhyj/good-SOW-1.md -> /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpivecyhyj/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 374 ruling file(s), 0 SOW n-collisions across 2854 SOW file(s)
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
doctor: no changed SOW/ruling markdown
make verify GREEN: every configured corpus gate passed

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/desktop-environment-v1.json

<!-- ZEO-EMBED {"path": "evidence/desktop-environment-v1.json", "encoding": "utf-8", "bytes": 84, "sha256": "6d60c151668459dcfc64a10045a537b66b4ee708fed9781a7efdae7f45bc581b"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "ax_trusted": true,
  "screen_capture_allowed": true,
  "screen_locked": true
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/elders-reviews.json

<!-- ZEO-EMBED {"path": "evidence/elders-reviews.json", "encoding": "utf-8", "bytes": 16212, "sha256": "8467a68ca03e00dced7ef878f82633182dc0e2001cce753508af58e860d618c8"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
[
  {
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593141967",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593141967",
    "issue_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/614",
    "id": 5593141967,
    "node_id": "IC_kwDOS8zl5M8AAAABTWCSzw",
    "user": {
      "login": "rodriveracom",
      "id": 101320,
      "node_id": "MDQ6VXNlcjEwMTMyMA==",
      "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
      "gravatar_id": "",
      "url": "https://api.github.com/users/rodriveracom",
      "html_url": "https://github.com/rodriveracom",
      "followers_url": "https://api.github.com/users/rodriveracom/followers",
      "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
      "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
      "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
      "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
      "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
      "repos_url": "https://api.github.com/users/rodriveracom/repos",
      "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
      "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
      "type": "User",
      "user_view_type": "public",
      "site_admin": false
    },
    "created_at": "2026-09-08T23:12:16Z",
    "updated_at": "2026-09-08T23:12:16Z",
    "body": "**ACCEPT Revision 9\u2019s bounded read-only implementation and actual-window proof. My previous window, switching, pause and recovery findings are closed at source-and-recorded-evidence review scope.** Rod\u2019s laptop comfort and working-session usefulness remain unaccepted.\n\nI verified both attachments, all **175 declared embedded blocks in Rev 8** and **253 in Rev 9**, and the decoded hashes of all **nine PNGs**. I inspected the four final corner screenshots. I did not independently execute the macOS application or its test suite.\n\nThe current reviewed source is `785a305293800ee7cfa542b50e8708fe10dd7971`. Comparing the supplied versions confirms that Rev 9 changes only the screenshot selector and an evidence note from Rev 8.\n\n| Previously open finding                              | Review conclusion                                                                                                                                                       |\n| ---------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |\n| Uncertain publication loses the admission ID         | Closed. The complete admission and typed error retain the ID after publication succeeds but directory sync fails. The caller can inspect or withdraw that exact record. |\n| Generic \u201cObserved\u201d could falsely establish switching | Closed. The harness checks the selected admission and its unique rendered pane marker, excluding its sibling\u2019s marker.                                                  |\n| Pause toggle did not prove frozen presentation       | Closed. Recorded display counter stays at **4** while the source reaches **11**, then resumes at **12**.                                                                |\n| Restart could accept an old frame                    | Closed. Old presentation clears; a unique post-restart marker and changed observation timestamp appear for the same admission.                                          |\n| Actual window and complete-pane visibility unproven  | Closed within the synthetic fixture. The final PNGs visibly contain all four corner markers in the actual Operator window.                                              |\n| Withdrawal while paused                              | Covered by the strengthened harness and passing record: displayed observation clears while the healthy sibling row remains.                                             |\n\nThe screenshot-selector correction is appropriate. It now requires the exact process, expected title, onscreen state and a unique candidate. The earlier black menu-strip capture remains correctly classified as a failed instrument result.\n\nThe Accessibility implementation also takes the right approach: it reads **SwiftTerm\u2019s rendered cells**, rather than exposing a second copy of the incoming snapshot that could pass while rendering failed. This supports the recorded interaction assertions; it does not establish a complete VoiceOver experience.\n\n**I found no new blocking defect in this reviewed delta.** There is no reason to repeat the accepted synthetic proof or reopen the strategy discussion.\n\nOne visual observation should inform the laptop trial: **the seat list occupies roughly half the captured window**, leaving a narrow terminal viewport and substantial unused space beneath two rows. Before expanding the design, test a compact, resizable seat list with most width allocated to the selected work. The repeated authority labels can eventually be consolidated into one clear persistent qualifier with details available on demand. These are usability recommendations, not conditions for accepting this feasibility result.\n\nThe next evidence should come from Rod using an explicitly admitted real seat on his laptop: reading actual output, switching seats, recovering the viewer and noting when he returns to tmux and why. Read-only observation cannot itself establish that routine interaction has moved into Zeo.\n\n**Disposition for the Principal:** accept the reviewed read-only corrections and recorded actual-window proof. Proceed to the bounded human usability checkpoint. Writable interaction, working-day acceptance, actor authority and business-outcome acceptance remain separate obligations.\n",
    "author_association": "OWNER",
    "pin": null,
    "reactions": {
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593141967/reactions",
      "total_count": 0,
      "+1": 0,
      "-1": 0,
      "laugh": 0,
      "hooray": 0,
      "confused": 0,
      "heart": 0,
      "rocket": 0,
      "eyes": 0
    },
    "performed_via_github_app": null,
    "minimized": null
  },
  {
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593149840",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593149840",
    "issue_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/614",
    "id": 5593149840,
    "node_id": "IC_kwDOS8zl5M8AAAABTWCxkA",
    "user": {
      "login": "rodriveracom",
      "id": 101320,
      "node_id": "MDQ6VXNlcjEwMTMyMA==",
      "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
      "gravatar_id": "",
      "url": "https://api.github.com/users/rodriveracom",
      "html_url": "https://github.com/rodriveracom",
      "followers_url": "https://api.github.com/users/rodriveracom/followers",
      "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
      "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
      "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
      "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
      "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
      "repos_url": "https://api.github.com/users/rodriveracom/repos",
      "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
      "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
      "type": "User",
      "user_view_type": "public",
      "site_admin": false
    },
    "created_at": "2026-09-08T23:13:15Z",
    "updated_at": "2026-09-08T23:13:15Z",
    "body": "Both hashes verified. The reply is delivered above and filed as `claude/ZEO-APP-console-rev8-9-reviewer-A-2026-09-08.md`.\n\nFirst thing to own: my sandbox hypothesis was wrong. The entitlements file is in Rev 8 and contains only audio-input; there was never a sandbox. The packet also rejected, correctly, my inference that a zero exit from the probe ruled out an accessibility problem \u2014 the old helper swallowed errors and a locked-session walk cycled back to the application element, so empty output could exit zero. The real causes were two instrument defects, and the rebuilt probe that distinguishes \"nothing there\" from \"cannot look\" is the right fix. Withdrawn without qualification.\n\nEverything requested in Rev 7 is present in Rev 8 source \u2014 the admission ID survives an uncertain directory sync via a typed error, the terminal's accessibility value is derived from rendered cells and refuses mutation, the input notice, cursor and scrolling are there \u2014 and Rev 9 closes the last automation gate. I extracted all nine embedded PNGs with the packet's own extractor, verified their hashes, and looked at the four final corners: a real macOS window, the roster, the SwiftTerm document with both scrollbars, `PANEONE COUNT 19 PHASE AFTERRESTART76e0fd9c` legible at 13pt, and the expected marker in each corner. The stated scope holds. That is a reviewer's eyes, not Rod's \u2014 laptop readability, real Codex redraw and a working day remain his.\n\nSince I had the captures in front of me, I added five polish notes for the day-trial build rather than blockers: \"Authority unverified\" appears three times on one screen (the privacy-pill repetition from the original critique, back in a new costume), \"renew soon\" promises a Renew control that doesn't exist, the roster-level repair message sits in the pane header, the admission-ID suffix is noise on every row, and the window title and header both say \"Operator consoles\". All are things Rod will notice in his first minute and that the design commission already ruled against in principle. No remaining implementation defect from this reviewer; Rev 9 is accepted for exactly what it claims. # Reviewer A \u2014 Rev 8 and Rev 9: dispositions accepted, hypothesis withdrawn, eyes on the captures\n\n**Created:** 2026-09-08 \u00b7 **Status:** `FINDING` \u00b7 **Reviewed:** Rev 8 (`bbf56012\u20269ea66d`, 1,238,338 bytes) and Rev 9 (`3a2346c9\u2026a8db0`, 3,452,904 bytes), both hashes verified locally. All nine embedded PNGs extracted with the packet's own extractor and hash-verified; the four `window-run-201643` corners were viewed at native size. Source spot-checked: `ZEOPlayground.entitlements`, `ConsoleScreen.swift` (AX value, key monitor, cursor), `PublicationUncertainError`. Not executed.\n\n## My sandbox hypothesis was wrong, and the packet showed it properly\n\n`ZEOPlayground.entitlements` contains only `com.apple.security.device.audio-input`. No sandbox; the bundle could reach the socket all along. The packet also rejects my inference that \"probe exited 0 \u21d2 AX was trusted\" \u2014 the old `attr` helper swallowed errors and a locked-session walk cycled back to the application element, so empty output could exit zero. That is a better reading of the bytes than mine, and the instrument rebuild that followed (explicit AX codes, compositor inventory, locked-state refusal, cycle exclusion) is the right kind of fix: it distinguishes \"nothing there\" from \"cannot look\". Withdrawn without qualification.\n\n## Items requested in Rev 7, checked in Rev 8 source\n\n- **Admission ID retained on uncertain durability.** `Store.Admit` now returns the complete `Admission` alongside a typed `PublicationUncertainError` whose text carries the ID; the fault-injected EIO test asserts decodable final bytes, matching ID, and successful withdrawal. The packet's framing \u2014 potentially-effective publication, never a replay signal \u2014 is exactly right.\n- **Rendered-cell accessibility.** `ConsoleScreen` is an accessibility element of role `textArea` whose value is derived from SwiftTerm's cells and which refuses `setAccessibilityValue`. The harness's PANEONE/PANETWO exclusion checks therefore read what the operator would see, not the incoming snapshot. Correct, and it is what makes the pause/switch/restart assertions mean something.\n- **Input notice, cursor, scrolling.** Local `keyDown` monitor shows \"Input disabled \u2014 read-only observation\"; cursor is positioned with CUP after each feed and on cursor-only updates; the terminal is a document inside an `NSScrollView` with both scrollers always visible. All present; behaviour proven by the v9 run rather than by reading.\n- **One request per connection** now documented. Accepted.\n\n## The strict window gate \u2014 what the captures establish\n\nThe four `201643` corners show a real macOS window (`Operator consoles`, native title bar and traffic lights) with the roster on the left, references and authority qualifier in the pane header, the SwiftTerm document with both scrollbars, `Observed \u2026Z \u00b7 240 \u00d7 60` under it, and the expected marker in each corner. TOPLEFT and BOTTOMRIGHT are legible at 13 pt on the black document; the counter/phase line reads `PANEONE COUNT 19 PHASE AFTERRESTART76e0fd9c`, consistent with the receipts. The menu-strip selector defect from the first authorized run is the kind of instrument failure that should be in the record and is. On the bytes and the pixels, the packet's stated scope holds: the app opens, reaches the runtime, renders the selected pane's cells, supports pause/switch/restart/close-reopen/withdrawal, and exposes every corner without touching the source.\n\nThat is a reviewer's eyes, not Rod's. It does not establish laptop readability, real Codex redraw behaviour, or a working day.\n\n## Five things I saw in the captures \u2014 polish for the day-trial build, not blockers\n\nThese belong to the eventual Operator profile of the real shell, not to this feasibility bundle, but they are visible now and cheap to fix before Rod's first session:\n\n1. **\"Authority unverified\" appears three times on one screen** \u2014 on every roster row, in the pane header, and in the footer. This is the privacy-pill repetition from the original design critique in a new costume. Say it once, in the pane header, where the evidence and entitlement references already sit.\n2. **\"renew soon\" promises an action that does not exist.** There is no Renew control; the only path is the CLI. Either add a Renew (re-admit with the same fields) or change the copy to \"expires in 30m\".\n3. **The repair message is roster-level but sits in the pane header.** \"1 viewing configuration record(s) need repair. Healthy seats remain available.\" belongs under the roster, where the missing row would have been, not above a healthy pane's terminal.\n4. **The admission-ID suffix is noise on a row.** `4c9e0fc0` under each seat is useful to the harness and to nobody else; move it to the pane header or a tooltip.\n5. **The window title and the window's own header both say \"Operator consoles\".** The same duplication the meeting-notes shell had. One of them can go.\n\nNone of these changes the verdict; all of them are the sort of thing Rod will notice in the first minute and that the design commission already ruled against in principle.\n\n## Verdict\n\nRev 9 is accepted from this reviewer for exactly its stated scope. The remaining gates are the ones it names: Rod's readability verdict on his laptop, a real Codex session in the actual window, and the first departure record. Nothing here reopens architecture, and I have no remaining implementation defect to report.",
    "author_association": "OWNER",
    "pin": null,
    "reactions": {
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593149840/reactions",
      "total_count": 0,
      "+1": 0,
      "-1": 0,
      "laugh": 0,
      "hooray": 0,
      "confused": 0,
      "heart": 0,
      "rocket": 0,
      "eyes": 0
    },
    "performed_via_github_app": null,
    "minimized": null
  }
]

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/instrument-format-v1.json

<!-- ZEO-EMBED {"path": "evidence/instrument-format-v1.json", "encoding": "utf-8", "bytes": 553, "sha256": "63966c115dc574baac86e38dd25c283e20a3e118974f497bc6934a0295295b53"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "ast_equal": true,
  "archived_v10_lines": 374,
  "final_v11_lines": 376,
  "checks": [
    {
      "command": [
        "uv",
        "run",
        "ruff",
        "format",
        "--check",
        "app/ZEOPlayground/test-operator-window-v11.py"
      ],
      "exit": 0,
      "output": "1 file already formatted\n"
    },
    {
      "command": [
        "uv",
        "run",
        "ruff",
        "check",
        "app/ZEOPlayground/test-operator-window-v11.py"
      ],
      "exit": 0,
      "output": "All checks passed!\n"
    }
  ]
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/issue614-publication-envelope-v1.md

<!-- ZEO-EMBED {"path": "evidence/issue614-publication-envelope-v1.md", "encoding": "utf-8", "bytes": 3461, "sha256": "ebdf58e95316844bd6e618bee7f1f7bbe8836b7b4c8ddfe0db30b760b2b83e09"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Principal under the Operator's Judge Dredd outage delegation and current elder-review instruction
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_accec8ba-357a-44f2-96b8-d80cfbfba16c
CREATED AT: 2026-09-08T23:44:36Z
CORRELATION ID: corr_zeo-app-console-trial
BOUND TO: rodriveracom/zero-employee PR 100 head 795184ee7a130ff8c5ef591dbf40ea2200761baf; rodriveracom/org-zeroemployeeorg commit 57aea3b55ee6b2c187acc3c6a5d8de6cbe857ec4
SUBJECT: Elder acceptance recorded and trial polish ready for review

OUTCOME: Both elders accept Rev9's bounded read-only console and recorded-window proof. Their previously blocking findings are closed at that scope. I have recorded that acceptance and applied their five trial-polish notes, plus the compact resizable roster, in [review-ready PR100](https://github.com/rodriveracom/zero-employee/pull/100).

**[Download the single self-contained follow-up Markdown](https://github.com/rodriveracom/org-zeroemployeeorg/raw/57aea3b55ee6b2c187acc3c6a5d8de6cbe857ec4/projects/zero-employee/briefs/ZEO-APP-CONSOLE-TRIAL-POLISH-SINGLE-FILE-REVIEW-2026-09-09-Rev-1.md)** — 424,512 bytes; all 24 embedded files reconstructed exactly; GitHub's blob matches local bytes. SHA-256 `6a5e57df92c9574290978ad63ff0a6accc5ad6d35e7b52fb46a22328e28d2952`.

Changes: one authority qualifier beside the selected view's references; expiry copy without the unavailable Renew suggestion; damaged-record information beneath the roster; full admission identity in help/accessibility metadata; one native window title; a resizable 210–300 point roster. The updated window helper checks the full identity of exactly one selected row and preserves rendered-pane/sibling exclusion. Runtime admission, capture, pause, recovery and terminal rendering semantics are unchanged.

The packet contains both full elder reviews, complete changed source and native context, the exact diff, test logs, archived formatting attempt and lock evidence. It includes the earlier actual screenshot, clearly labeled historical. No new screenshot of the polished build is claimed. The general native study remains separately merged; these console acceptances are not a positive taste verdict on that study.

Verification: full runtime gate, final native build and console component/policy/socket/real-tmux checks passed. The actual-window gate refused the locked desktop with underlying exit77; Screen Recording and Accessibility are already authorized. Formatted helper v11 is AST-equal to the retained initial v10 attempt, and its final preflight also refused. Updated split geometry and native full-ID lookup remain behavior-unverified until the window run. Corpus checks and required push validation passed.

The next evidence is Rod's laptop/real-seat trial: actual redraw, switching, recovery and the first departure to tmux with the missing job recorded. No further strategy approval is requested, and the accepted Rev9 proof need not be relitigated. Writable interaction, working-session acceptance and organizational outcomes remain separate. The runtime PR99 handoff on issue641 is preserved for the next native integration work.

OPERATOR ACTION: Unlock the desktop when available so I can complete the updated actual-window check and add its screenshot here. No new capture permission is needed. Laptop comfort and real-seat usefulness still require your working session.

ECHO: msg_accec8ba-357a-44f2-96b8-d80cfbfba16c

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/issue614-publication-readback-v1.json

<!-- ZEO-EMBED {"path": "evidence/issue614-publication-readback-v1.json", "encoding": "utf-8", "bytes": 184, "sha256": "99dd86ef9a853d6658da8b02c5f46d2f71b3c7ae442db7713564639210ac7c34"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593497432",
  "body_equal": true,
  "message_id": "msg_accec8ba-357a-44f2-96b8-d80cfbfba16c"
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/operator-window-v1.log

<!-- ZEO-EMBED {"path": "evidence/operator-window-v1.log", "encoding": "utf-8", "bytes": 4411, "sha256": "c68611096ca1d63c58f50c3aa51626a3d030b5c906623fe7a72e8e39de415f2e"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	8.486s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	18.309s
Building (Swift 6.3.3)...
Building without gated NeuTTS weights; the app will report voice unavailable.
Building without the local meeting-summary model; the app will offer installation guidance.
build/ZEOPlayground.app: replacing existing signature
build/ZEOPlayground.app: valid on disk
build/ZEOPlayground.app: satisfies its Designated Requirement
Built: build/ZEOPlayground.app
Launch skipped.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
Building for production...
[0/6] Write swift-version--58304C5D6DBC2206.txt
[2/7] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/7] Write Objects.LinkFileList
[3/7] Linking SwiftTermBuildInfoGenerator-tool
[4/7] Generate SwiftTerm build information
[6/7] Compiling SwiftTerm AppleTerminalView.swift
[7/9] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[7/9] Write Objects.LinkFileList
[8/9] Linking libZEOConsoleRenderer.dylib
Build of product 'ZEOConsoleRenderer' complete! (27.77s)
app/build/ZEOOperator.app/Contents/Frameworks/libZEOConsoleRenderer.dylib: replacing existing signature
app/build/ZEOOperator.app: replacing existing signature
Built: app/build/ZEOOperator.app — Operator > Open Consoles. Read-only snapshots.
[0/3] Write swift-version--58304C5D6DBC2206.txt
[2/4] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[2/4] Write Objects.LinkFileList
[3/4] Linking SwiftTermBuildInfoGenerator-tool
[0/1] Planning build
[1/1] Compiling plugin SwiftTermBuildInfoPlugin
[2/2] Compiling plugin GenerateManual
[3/3] Compiling plugin GenerateDoccReference
Building for production...
[3/10] Write swift-version--58304C5D6DBC2206.txt
[5/11] Compiling SwiftTermBuildInfoGenerator BuildInfoGenerator.swift
[5/11] Write Objects.LinkFileList
[6/11] Linking SwiftTermBuildInfoGenerator-tool
[7/11] Generate SwiftTerm build information
[9/11] Compiling SwiftTerm AppleTerminalView.swift
[10/13] Compiling ZEOConsoleRenderer ConsoleScreen.swift
[10/13] Write Objects.LinkFileList
[11/14] Linking libZEOConsoleRenderer.dylib
[13/14] Compiling ConsoleRendererTests EffectsTests.swift
[13/15] Write Objects.LinkFileList
[14/15] Linking ZEOConsoleRendererPackageTests
Build complete! (26.90s)
Test Suite 'All tests' started at 2026-09-09 00:38:33.382.
Test Suite 'ZEOConsoleRendererPackageTests.xctest' started at 2026-09-09 00:38:33.382.
Test Suite 'EffectsTests' started at 2026-09-09 00:38:33.382.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' started.
Test Case '-[ConsoleRendererTests.EffectsTests testHostileBytesReachCallbacksButCannotChangeClipboard]' passed (0.040 seconds).
Test Suite 'EffectsTests' passed at 2026-09-09 00:38:33.422.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.040 (0.040) seconds
Test Suite 'WholePaneTests' started at 2026-09-09 00:38:33.422.
Test Case '-[ConsoleRendererTests.WholePaneTests testAllCornersReachableAndCursorOnlyUpdatesPreserveScreen]' started.
Test Case '-[ConsoleRendererTests.WholePaneTests testAllCornersReachableAndCursorOnlyUpdatesPreserveScreen]' passed (0.044 seconds).
Test Suite 'WholePaneTests' passed at 2026-09-09 00:38:33.467.
	 Executed 1 test, with 0 failures (0 unexpected) in 0.044 (0.044) seconds
Test Suite 'ZEOConsoleRendererPackageTests.xctest' passed at 2026-09-09 00:38:33.467.
	 Executed 2 tests, with 0 failures (0 unexpected) in 0.084 (0.084) seconds
Test Suite 'All tests' passed at 2026-09-09 00:38:33.467.
	 Executed 2 tests, with 0 failures (0 unexpected) in 0.084 (0.085) seconds
◇ Test run started.
↳ Testing Library Version: 1902
↳ Target Platform: arm64e-apple-macos14.0
✔ Test run with 0 tests in 0 suites passed after 0.001 seconds.
PASS five bounded transient retries; identity/admission refusals do not retry; expiry warning and parse boundaries
PASS native client → runtime Unix socket → admitted tmux pane → SwiftTerm renderer; perceptual verdict pending
PASS native transport and runtime shutdown preserve test actor
HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof
make: *** [verify-operator-window] Error 77

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/operator-window-v10-unformatted.py.txt

<!-- ZEO-EMBED {"path": "evidence/operator-window-v10-unformatted.py.txt", "encoding": "utf-8", "bytes": 16949, "sha256": "c7113c2b018dc747de87149e57ad784a3f2897fc2e21fb3bb1df3cc052a372f5"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/usr/bin/env python3
"""Actual signed Operator app proof; isolated synthetic runtime and tmux only.

Requires an unlocked desktop and Accessibility. Screen capture is attempted
only when macOS reports permission; missing capture is recorded, never PASS.
The actual pane text, selected row, pause and recovery assertions are mandatory.
"""

import datetime
import json
import os
from pathlib import Path
import re
import shutil
import socket
import struct
import subprocess
import tempfile
import time
import uuid

repo = Path(__file__).resolve().parents[2]
os.chdir(repo)
output = repo / "build/console-window-20260908"
output.mkdir(exist_ok=True)
run_dir = output / ("window-run-" + datetime.datetime.now().strftime("%H%M%S"))
run_dir.mkdir()
probe = output / "window-probe"
binary = output / "zeo"
app_binary = repo / "app/build/ZEOOperator.app/Contents/MacOS/ZEOPlayground"
tmux = shutil.which("tmux")
assert tmux and probe.exists() and binary.exists() and app_binary.exists()
receipts = []
environment = json.loads(subprocess.check_output([str(probe), "0", "environment"], text=True))
(run_dir / "environment.json").write_text(json.dumps(environment, indent=2) + "\n")
if environment["screen_locked"] or not environment["ax_trusted"]:
    print("HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof", flush=True)
    raise SystemExit(77)
if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not environment["screen_capture_allowed"]:
    print("HELD: macOS Screen Recording permission is required for actual-window screenshots", flush=True)
    raise SystemExit(77)

with tempfile.TemporaryDirectory(prefix="zeo-window-", dir="/tmp") as scratch:
    root = Path(scratch).resolve()
    socket_path = str(root / "tmux.sock")
    runtime = app = keep_awake = None
    identity = None
    logs = []
    admissions = []
    panes = []

    def record(event, **fields):
        row = {"event": event, "at": datetime.datetime.now(datetime.timezone.utc).isoformat(), **fields}
        receipts.append(row)
        (run_dir / "receipts.json").write_text(json.dumps(receipts, indent=2) + "\n")
        print(json.dumps(row), flush=True)

    def tm(*args):
        return subprocess.check_output([tmux, "-S", socket_path, "-f", "/dev/null", *args], text=True).strip()

    def ui(*args):
        return subprocess.check_output(
            [str(probe), str(app.pid), *args], text=True, stderr=subprocess.STDOUT, timeout=12
        ).strip()

    def call(method, admission_id=None):
        payload = json.dumps(
            {
                "api_version": 1,
                "request_id": str(uuid.uuid4()),
                "method": method,
                "params": {"id": admission_id} if admission_id else {},
            }
        ).encode()
        with socket.socket(socket.AF_UNIX) as client:
            client.settimeout(4)
            client.connect(str(root / "service/zeo.sock"))
            client.sendall(struct.pack(">I", len(payload)) + payload)

            def read(n):
                result = b""
                while len(result) < n:
                    part = client.recv(n - len(result))
                    assert part, "runtime EOF"
                    result += part
                return result

            n = struct.unpack(">I", read(4))[0]
            assert n <= 1 << 20
            return json.loads(read(n))

    def diagnostics(stage):
        if app:
            for action in ["diagnose", "dump"]:
                result = subprocess.run([str(probe), str(app.pid), action], capture_output=True, text=True, timeout=15)
                (run_dir / (stage + "-" + action + ".txt")).write_text(result.stdout + result.stderr)
                record("diagnostic", stage=stage, action=action, exit=result.returncode)
            result = subprocess.run(
                ["ps", "-p", str(app.pid), "-o", "pid,ppid,lstart,stat,args"], capture_output=True, text=True
            )
            (run_dir / (stage + "-process.txt")).write_text(result.stdout + result.stderr)
        for method, aid in [("console.catalog", None), *[("console.snapshot", a["id"]) for a in admissions]]:
            try:
                value = call(method, aid)
            except Exception as error:
                value = {"error": str(error)}
            (run_dir / (stage + "-" + method + "-" + str(aid) + ".json")).write_text(json.dumps(value, indent=2) + "\n")

    def wait(condition, description, timeout=20):
        end = time.monotonic() + timeout
        last = ""
        while time.monotonic() < end:
            assert app.poll() is None, "test-owned Operator process stopped"
            try:
                value = condition()
                if value:
                    return value
            except subprocess.CalledProcessError as error:
                last = error.output
                if error.returncode in (2, 3):
                    raise AssertionError(last) from error
            time.sleep(0.2)
        raise AssertionError(description + "; last probe: " + last)

    def start_runtime():
        log = (run_dir / ("runtime-" + str(len(logs)) + ".log")).open("w")
        logs.append(log)
        return subprocess.Popen([str(binary), "daemon", "run", "--runtime-root", str(root)], stdout=log, stderr=log)

    def frame(marker, phase=None):
        text = ui("screen")
        if marker not in text or (phase and phase not in text):
            return None
        other = "PANETWO" if marker == "PANEONE" else "PANEONE"
        assert other not in text, "selected console contains sibling pane content"
        found = re.search(marker + r" COUNT (\d+)", text)
        return (int(found[1]), text) if found else None

    def selected(index):
        text = ui("selected")
        return ["Corner fixture", "Second fixture"][index] in text and ui("selected-admission") == admissions[index]["id"]

    def select(index):
        label = ["Corner fixture", "Second fixture"][index]
        marker = ["PANEONE", "PANETWO"][index]
        ui("select", label)
        wait(lambda: selected(index), "exact admission row was not selected")
        observed = wait(lambda: frame(marker), "selected pane marker did not appear")
        record("selected", admission_id=admissions[index]["id"], marker=marker, counter=observed[0])
        return observed

    try:
        # Bound the display-idle assertion to this test; never alter lock settings
        # or attempt to unlock an unauthenticated session.
        keep_awake = subprocess.Popen(["/usr/bin/caffeinate", "-d", "-i", "-t", "120"])
        for index, label in enumerate(["Corner fixture", "Second fixture"]):
            marker = ["PANEONE", "PANETWO"][index]
            phase = root / ("phase-" + str(index))
            phase.write_text("INITIAL")
            producer = (
                "from pathlib import Path\nimport time\n"
                "print('\033[2J\033[1;1HTOPLEFT\033[1;230HTOPRIGHT\033[60;1HBOTTOMLEFT\033[60;228HBOTTOMRIGHT',end='',flush=True)\n"
                "for n in range(3600):\n"
                " phase=Path(" + repr(str(phase)) + ").read_text()\n"
                " print('\033[5;1H\033[2K" + marker + " COUNT '+str(n)+' PHASE '+phase,flush=True);time.sleep(.5)\n"
            )
            create = (
                ["new-session", "-d", "-s", "fixture", "-x", "240", "-y", "60"]
                if index == 0
                else ["new-window", "-d", "-t", "fixture:"]
            )
            pane = tm(*create, "-P", "-F", "#{pane_id}", shutil.which("python3"), "-u", "-c", producer)
            panes.append(pane)
            if identity is None:
                identity = tm("display-message", "-p", "#{pid}:#{start_time}")
            expiry = (datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(minutes=30)).isoformat(
                timespec="seconds"
            )
            admission = json.loads(
                subprocess.check_output(
                    [
                        str(binary),
                        "console-view",
                        "admit",
                        "--runtime-root",
                        str(root),
                        "--tmux",
                        tmux,
                        "--socket",
                        socket_path,
                        "--pane",
                        pane,
                        "--organization",
                        "Synthetic proof",
                        "--project",
                        "Operator window",
                        "--seat",
                        label,
                        "--evidence",
                        "Test-owned pane",
                        "--entitlement",
                        "Synthetic data only; authority unverified",
                        "--expires",
                        expiry,
                    ],
                    text=True,
                )
            )
            admissions.append(admission)
        (run_dir / "admissions.json").write_text(json.dumps(admissions, indent=2) + "\n")
        damaged = root / "console-view/view_00000000000000000000000000000001.json"
        damaged.write_bytes(b"")
        damaged.chmod(0o600)
        before = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        runtime = start_runtime()
        for _ in range(100):
            if (root / "service/zeo.sock").exists():
                break
            assert runtime.poll() is None
            time.sleep(0.05)
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )

        class LaunchedApp:
            def __init__(self, pid):
                self.pid = pid

            def poll(self):
                try:
                    os.kill(self.pid, 0)
                    return None
                except ProcessLookupError:
                    return 0

            def terminate(self):
                os.kill(self.pid, 15)

            def wait(self, timeout):
                end = time.monotonic() + timeout
                while self.poll() is None and time.monotonic() < end:
                    time.sleep(0.1)
                assert self.poll() is not None, "test app did not terminate"

        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app is not None, "test-owned app PID unavailable"
        diagnostics("launch")
        wait(lambda: ui("has-row", "Corner fixture") == "true", "admitted fixture row absent")
        wait(lambda: ui("has", "need repair") == "true", "repair diagnostic absent")
        wait(lambda: ui("has", "renew soon") == "true", "expiry warning absent")
        first = select(0)
        second = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > first[0] else None, "display counter did not advance"
        )
        record("live-counter", before=first[0], after=second[0])
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied")
        frozen = frame("PANEONE")[0]
        time.sleep(2.2)
        assert frame("PANEONE")[0] == frozen, "paused display advanced"
        source = tm("capture-pane", "-p", "-t", panes[0])
        source_counter = int(re.search(r"PANEONE COUNT (\d+)", source)[1])
        assert source_counter > frozen + 1, "source did not advance while display paused"
        ui("press", "console-pause")
        resumed = wait(
            lambda: f if (f := frame("PANEONE")) and f[0] > frozen else None, "resume did not show fresh frame"
        )
        record("pause-resume", frozen=frozen, source_while_paused=source_counter, resumed=resumed[0])
        select(1)
        select(0)
        observation_before = ui("observed")
        runtime.terminate()
        runtime.wait(timeout=10)
        wait(lambda: ui("has", "No console displayed") == "true", "outage did not clear old display")
        phase = "AFTERRESTART" + uuid.uuid4().hex[:8]
        (root / "phase-0").write_text(phase)
        runtime = start_runtime()
        recovered = wait(lambda: frame("PANEONE", phase), "no post-restart marker on same pane")
        assert selected(0), "recovery changed selected admission"
        observation_after = ui("observed")
        assert observation_after and observation_after != observation_before, (
            "recovery reused old observation timestamp"
        )
        record(
            "restart",
            admission_id=admissions[0]["id"],
            phase=phase,
            counter=recovered[0],
            before=observation_before,
            after=observation_after,
        )
        ui("close")
        # SwiftUI's single Window scene ends this viewer when its last window
        # closes. Reopen the real app with the same explicit runtime mapping.
        app.wait(timeout=5)
        previous_pid = app.pid
        subprocess.run(
            ["/usr/bin/open", "-n", str(app_binary.parents[2]), "--args", "-operatorConsoleRuntimeRoot", str(root)],
            check=True,
        )
        for _ in range(100):
            lines = subprocess.check_output(["ps", "-axo", "pid=,args="], text=True).splitlines()
            found = [int(line.split()[0]) for line in lines if str(app_binary) in line and str(root) in line]
            if len(found) == 1 and found[0] != previous_pid:
                app = LaunchedApp(found[0])
                break
            time.sleep(0.1)
        assert app.pid != previous_pid, "viewer did not reopen as a new process"
        wait(lambda: ui("has-row", "Corner fixture") == "true", "reopened roster absent")
        select(0)
        record("close-reopen", admission_id=admissions[0]["id"])
        diagnostic = json.loads(ui("diagnose"))
        if diagnostic["screen_capture_allowed"]:
            window = ui("window")
            for name, x, y, marker in [
                ("top-left", "0", "0", "TOPLEFT"),
                ("top-right", "1", "0", "TOPRIGHT"),
                ("bottom-left", "0", "1", "BOTTOMLEFT"),
                ("bottom-right", "1", "1", "BOTTOMRIGHT"),
            ]:
                ui("scroll", x, y)
                time.sleep(0.3)
                png = run_dir / (name + ".png")
                subprocess.run(["/usr/sbin/screencapture", "-x", "-l", window, str(png)], check=True)
                ocr = subprocess.check_output([str(probe), "ocr", str(png)], text=True)
                (run_dir / (name + "-ocr.txt")).write_text(ocr)
                assert marker in ocr.replace(" ", ""), "corner not readable in actual-window screenshot"
                record("corner", name=name, marker=marker)
        else:
            record("screenshot-unavailable", reason="macOS screen capture permission absent; readability not accepted")
        ui("press", "console-pause")
        wait(lambda: ui("has", "Display paused.") == "true", "pause not applied before withdrawal")
        subprocess.run(
            [str(binary), "console-view", "withdraw", "--runtime-root", str(root), "--id", admissions[0]["id"]],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        wait(
            lambda: ui("observed") == "" and ui("has", "No console displayed") == "true",
            "paused withdrawal left old screen",
        )
        assert ui("has-row", "Second fixture") == "true", "withdrawal hid healthy seat"
        after = [tm("display-message", "-p", "-t", p, "#{pane_pid}:#{pane_width}:#{pane_height}") for p in panes]
        assert before == after, "app changed source identity or geometry"
        record(
            "PASS",
            scope="actual Operator window markers, pause, fresh restart, close/reopen and paused withdrawal",
            source_before=before,
            source_after=after,
            readability_accepted=False,
        )
        diagnostics("completed")
        if os.environ.get("ZEO_REQUIRE_WINDOW_SCREENSHOTS") == "1" and not diagnostic["screen_capture_allowed"]:
            record("HELD", scope="actual-window screenshot proof", reason="macOS screen capture authorization required")
            raise SystemExit(77)
    except BaseException:
        diagnostics("failure")
        raise
    finally:
        for process in (app, runtime, keep_awake):
            if process is not None and process.poll() is None:
                process.terminate()
                process.wait(timeout=10)
        for log in logs:
            log.close()
        if identity is not None and tm("display-message", "-p", "#{pid}:#{start_time}") == identity:
            tm("kill-server")

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/operator-window-v2.log

<!-- ZEO-EMBED {"path": "evidence/operator-window-v2.log", "encoding": "utf-8", "bytes": 90, "sha256": "cb92f51059dd0d2d17af7351e4ef6ae01c40406067638d99262499abe37c258a"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/pr100-state-v1.json

<!-- ZEO-EMBED {"path": "evidence/pr100-state-v1.json", "encoding": "utf-8", "bytes": 1986, "sha256": "ec275253ff6c23094ce8092de0dd56a49f467c0c75e24c59f4aad130d9a2f79e"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "headRefOid": "795184ee7a130ff8c5ef591dbf40ea2200761baf",
  "isDraft": false,
  "state": "OPEN",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-08T23:43:59Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34291890838/job/102280011847",
      "name": "python",
      "startedAt": "2026-09-08T23:43:13Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-08T23:43:33Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34291890608/job/102280011031",
      "name": "zeo",
      "startedAt": "2026-09-08T23:43:23Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-08T23:43:11Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34291890608/job/102280011979",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-08T23:43:11Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-08T23:46:33Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34291890838/job/102280012172",
      "name": "go",
      "startedAt": "2026-09-08T23:43:15Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-08T23:44:12Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34291890838/job/102280012001",
      "name": "macos-unit1",
      "startedAt": "2026-09-08T23:43:18Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ],
  "url": "https://github.com/rodriveracom/zero-employee/pull/100"
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/remote-readback-v1.json

<!-- ZEO-EMBED {"path": "evidence/remote-readback-v1.json", "encoding": "utf-8", "bytes": 260, "sha256": "1fc5cb9145eb9e17986c4e22a5c22f2042989f9f239d93ff800ddf6323a34746"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "commit": "57aea3b55ee6b2c187acc3c6a5d8de6cbe857ec4",
  "blob": "2e7d7ebb64eb194e28bf1702e16151c9414c8dc6",
  "bytes": 424512,
  "sha256": "6a5e57df92c9574290978ad63ff0a6accc5ad6d35e7b52fb46a22328e28d2952",
  "remote_equal": true,
  "embedded_files": 24
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/runtime-push-v1.log

<!-- ZEO-EMBED {"path": "evidence/runtime-push-v1.log", "encoding": "utf-8", "bytes": 2240, "sha256": "51d6d0710faaf62a173b17b326b1e4110c7e327ed05bf00cfa48e64988270cf6"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
pre-push: running the test suite...
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 71.48s (0:01:11)
pre-push: no changed sow/ or ruling/ files to validate.
remote: 
remote: Create a pull request for 'master/zeo-console-trial-polish-20260909' on GitHub by visiting:        
remote:      https://github.com/rodriveracom/zero-employee/pull/new/master/zeo-console-trial-polish-20260909        
remote: 
To https://github.com/rodriveracom/zero-employee.git
 * [new branch]      master/zeo-console-trial-polish-20260909 -> master/zeo-console-trial-polish-20260909
branch 'master/zeo-console-trial-polish-20260909' set up to track 'origin/master/zeo-console-trial-polish-20260909'.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### evidence/runtime-verify-v1.log

<!-- ZEO-EMBED {"path": "evidence/runtime-verify-v1.log", "encoding": "utf-8", "bytes": 5699, "sha256": "ca0e641bb45d3521c81ed7fc038e2d63a3abaf0903f6c33c95bbd02383703ec5"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: no public-surface paths in the diff

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 65.41s (0:01:05)

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/venv
Resolved 21 packages in 3ms
Prepared 1 package in 5ms
Installed 21 packages in 39ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-a5res9ju/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	4.625s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	2.136s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	2.668s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	2.133s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.372s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.308s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	10.852s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.798s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	25.517s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	3.991s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	27.112s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	19.100s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.503s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.562s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	79.788s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.258s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	4.042s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	3.104s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	2.324s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	50.289s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	30.329s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.341s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	2.945s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.154s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	25.103s
[32m=== make verify-go GREEN ===(B[m

[32m=== make verify GREEN (registry + active projects) ===(B[m

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/corpus-verify-v1.log

<!-- ZEO-EMBED {"path": "correction-evidence/corpus-verify-v1.log", "encoding": "utf-8", "bytes": 1595, "sha256": "d0f89fff34cdb0967584179e53e5f66ac819bf24f339825f7da6b3ce86e7cd8b"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration
LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration
TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration
........................................................................ [ 81%]
................                                                         [100%]
88 passed in 2.73s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror='' (must be literal 'true') — default is stays org/-only
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre='ruling' is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
MIRRORED: /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpl3bdc9wi/good-SOW-1.md -> /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpl3bdc9wi/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 374 ruling file(s), 0 SOW n-collisions across 2855 SOW file(s)
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
doctor: no changed SOW/ruling markdown
make verify GREEN: every configured corpus gate passed

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/elders-reviews.json

<!-- ZEO-EMBED {"path": "correction-evidence/elders-reviews.json", "encoding": "utf-8", "bytes": 11093, "sha256": "5fa09df7e9a5e12f058c078fcae9ee07b2e31a1c68aa6d7fe537aa96efc22c83"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
[
  {
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593570169",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593570169",
    "issue_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/614",
    "id": 5593570169,
    "node_id": "IC_kwDOS8zl5M8AAAABTWcbeQ",
    "user": {
      "login": "rodriveracom",
      "id": 101320,
      "node_id": "MDQ6VXNlcjEwMTMyMA==",
      "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
      "gravatar_id": "",
      "url": "https://api.github.com/users/rodriveracom",
      "html_url": "https://github.com/rodriveracom",
      "followers_url": "https://api.github.com/users/rodriveracom/followers",
      "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
      "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
      "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
      "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
      "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
      "repos_url": "https://api.github.com/users/rodriveracom/repos",
      "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
      "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
      "type": "User",
      "user_view_type": "public",
      "site_admin": false
    },
    "created_at": "2026-09-08T23:53:35Z",
    "updated_at": "2026-09-08T23:53:35Z",
    "body": "Hash matches. Reading the diff against the five notes.Hash verified. The reply is delivered above and filed as `claude/ZEO-APP-console-trial-polish-reviewer-A-2026-09-09.md`.\n\nAll five polish notes are applied correctly on the bytes and each is the small change rather than a redesign: the authority qualifier survives only in the pane header, the label is now `Expires in Nm` with no renew promise, the repair diagnostic sits beneath the roster, the full admission ID lives in the row's help text and accessibility identifier (which the probe's new `selected-admission` action reads), and the duplicated header text is gone. Runtime and rendering paths are untouched, as stated.\n\nOne defect the locked desktop hid: `test-operator-window-v11.py` still waits for `ui(\"has\", \"renew soon\")` after the launch diagnostics \u2014 a `+` line carried in from v9 \u2014 and the app no longer renders that string anywhere. The moment the desktop is unlocked, the run will stop at `expiry warning absent` before the first selection. It's the packet's own rule about refused runs coming back to bite: later assertions are unexecuted, not passing. The fix is one line (wait for `Expires in`, or the exact `Expires in 30m` computed from the fixture), filed as v12 with v11 kept as the record, then the rerun after unlock is the evidence.\n\nAccepted for the polish; not accepted as window-verified, and it can't be as written. Rod's laptop and real-seat trial remain the next gate.# Reviewer A \u2014 trial-polish packet (Rev 1, PR 100 head 795184ee)\n\n**Created:** 2026-09-09 \u00b7 **Status:** `FINDING` \u00b7 **Reviewed:** `6a5e57df\u20268d2952` (424,512 bytes, hash verified). Read: `source/complete-polish.diff` in full, `OperatorConsole.swift`, `ConsoleWindowProbe.swift`, `test-operator-window-v11.py`, `ConsolePolicySmoke.swift`. Not executed.\n\n## The five notes, on the bytes\n\nAll five are applied as asked, and each is the small change rather than a redesign:\n\n1. Authority qualifier now appears once \u2014 `\"Operator-configured references \u00b7 Authority unverified\"` in the pane header; removed from every roster row and from the footer, which now reads `\"Input disabled\"`.\n2. `ConsoleExpiry.label` returns `\"Expires in \\(minutes)m\"` with no `renew soon`; `ConsolePolicySmoke` now asserts equality with `\"Expires in 60m\"`.\n3. The repair diagnostic moved beneath the roster inside the list's `VStack`, with the file references in `.help`.\n4. The ID suffix left the row; the full admission ID is in `.help(\"Viewing admission: \u2026\")` and `accessibilityIdentifier(\"console-admission-<id>\")`, and the probe's new `selected-admission` action reads it by that prefix.\n5. The duplicated `\"Operator consoles\"` header text is gone; the native window title remains.\n\nThe 210\u2013300 pt roster is fine. Runtime, capture, pause, recovery and rendering paths are untouched by the diff, as stated.\n\n## One defect that will fail the window run the moment the desktop is unlocked\n\n`app/ZEOPlayground/test-operator-window-v11.py`, after the launch diagnostics:\n\n```\nwait(lambda: ui(\"has-row\", \"Corner fixture\") == \"true\", \"admitted fixture row absent\")\nwait(lambda: ui(\"has\", \"need repair\") == \"true\", \"repair diagnostic absent\")\nwait(lambda: ui(\"has\", \"renew soon\") == \"true\", \"expiry warning absent\")\n```\n\nThe third line waits for the string that item 2 removed. It is a `+` line in `complete-polish.diff` \u2014 carried into the new harness from v9 \u2014 and the app no longer renders it anywhere, so the run will stop with `expiry warning absent` before the first selection. The packet's own caveat (\"updated split geometry and native full-ID lookup remain behavior-unverified until the window run\") is accurate, but this is not an unverified behaviour; it is a known-failing assertion. The locked desktop hid it, exactly as the packet's earlier rule warned: later assertions in a refused run are unexecuted, not passing.\n\nFix: wait for the label the app now produces \u2014 `ui(\"has\", \"Expires in\")` is sufficient, or compute the exact `\"Expires in 30m\"` from the fixture's 30-minute expiry \u2014 and keep `ConsolePolicySmoke` as the equality check. File it as v12; v11 stays as the record.\n\n## Verdict\n\nAccepted for the five polish items on the bytes. Not accepted as window-verified, and it cannot pass as written; the v12 fix is a one-line change and the rerun after unlock is the evidence. Rod's laptop and real-seat trial remain the next gate, unchanged.",
    "author_association": "OWNER",
    "pin": null,
    "reactions": {
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593570169/reactions",
      "total_count": 0,
      "+1": 0,
      "-1": 0,
      "laugh": 0,
      "hooray": 0,
      "confused": 0,
      "heart": 0,
      "rocket": 0,
      "eyes": 0
    },
    "performed_via_github_app": null,
    "minimized": null
  },
  {
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593571269",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593571269",
    "issue_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/614",
    "id": 5593571269,
    "node_id": "IC_kwDOS8zl5M8AAAABTWcfxQ",
    "user": {
      "login": "rodriveracom",
      "id": 101320,
      "node_id": "MDQ6VXNlcjEwMTMyMA==",
      "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
      "gravatar_id": "",
      "url": "https://api.github.com/users/rodriveracom",
      "html_url": "https://github.com/rodriveracom",
      "followers_url": "https://api.github.com/users/rodriveracom/followers",
      "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
      "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
      "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
      "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
      "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
      "repos_url": "https://api.github.com/users/rodriveracom/repos",
      "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
      "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
      "type": "User",
      "user_view_type": "public",
      "site_admin": false
    },
    "created_at": "2026-09-08T23:53:43Z",
    "updated_at": "2026-09-08T23:53:43Z",
    "body": "**The polish is sound at source-review scope, but the updated window harness needs one correction before the unlocked run.** Rev 9\u2019s accepted behavior remains closed.\n\nI verified the packet\u2019s **424,512 bytes and SHA-256**, reconstructed all **24 embedded files**, and independently confirmed that formatted v11 is AST-identical to the archived v10. I did not execute the native app.\n\n**Required correction \u2014 the harness still waits for removed copy**\n\nIn `app/ZEOPlayground/test-operator-window-v11.py`, this assertion remains:\n\n```python\nwait(lambda: ui(\"has\", \"renew soon\") == \"true\", \"expiry warning absent\")\n```\n\nThe updated `ConsoleExpiry.label` deliberately removes \u201crenew soon.\u201d Consequently, once the desktop is unlocked and the roster appears, the harness will wait for text the application no longer produces.\n\nReplace that assertion with a check for the selected fixture\u2019s remaining-time expiry label. Bind the check to its admission row so unrelated text cannot satisfy it. Preserve the separate policy tests for expiry boundaries.\n\nThis is a **test/implementation mismatch visible in the supplied source**, not a native failure I reproduced. The locked-desktop preflight prevented the recorded runs from reaching it. AST equality confirms formatting preserved this stale assertion too.\n\nThe other changes address the review notes appropriately:\n\n* The roster has explicit **210\u2013300-point width bounds**.\n* Repair information sits beneath the roster.\n* The authority qualifier remains beside the selected view\u2019s references.\n* Full admission identity replaces the visible suffix in help/accessibility metadata.\n* The helper requires exactly one selected row and one full admission identity, while retaining rendered-pane and sibling-exclusion checks.\n* The duplicate title and unavailable renewal suggestion are removed.\n\n**No additional product or architecture change is needed for this review.** Correct the stale assertion, then run the existing actual-window check after unlock. The recorded environment confirms Accessibility and Screen Recording were authorized; no renewed permission request is indicated.\n\nMy disposition: **accept the bounded polish direction and source changes, with the harness correction required before updated-window acceptance.** New geometry, native full-ID lookup, laptop comfort and real-seat usefulness remain pending their stated evidence.\n",
    "author_association": "OWNER",
    "pin": null,
    "reactions": {
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5593571269/reactions",
      "total_count": 0,
      "+1": 0,
      "-1": 0,
      "laugh": 0,
      "hooray": 0,
      "confused": 0,
      "heart": 0,
      "rocket": 0,
      "eyes": 0
    },
    "performed_via_github_app": null,
    "minimized": null
  }
]

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/environment-v1.json

<!-- ZEO-EMBED {"path": "correction-evidence/environment-v1.json", "encoding": "utf-8", "bytes": 84, "sha256": "6d60c151668459dcfc64a10045a537b66b4ee708fed9781a7efdae7f45bc581b"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
{
  "ax_trusted": true,
  "screen_capture_allowed": true,
  "screen_locked": true
}

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/predicate-regression-v1.log

<!-- ZEO-EMBED {"path": "correction-evidence/predicate-regression-v1.log", "encoding": "utf-8", "bytes": 538, "sha256": "72a690145172e1073d280c5e0fac3fd243ee29d2c15068ec559a16707c248868"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
REPRODUCED: actual v11 assertion rejects the current fixture label under controlled AX responses
PASS: matching selected fixture
PASS: later remaining time
PASS: removed copy
PASS: same label on wrong admission
PASS: same identity but wrong row name
PASS: expiry only elsewhere in window
PASS: expired row
PASS: zero remaining minutes
PASS: eight literal predicate cases; no whole-window expiry query; no stale v12 assertion
LIMIT: controlled AX responses only; native row lookup, layout and screenshot remain unproven by this instrument

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/runtime-verify-v1.log

<!-- ZEO-EMBED {"path": "correction-evidence/runtime-verify-v1.log", "encoding": "utf-8", "bytes": 5700, "sha256": "1dc369f1318176d5a768a7f1beb6899459ca1e7e8860b82d8478af2d8140ee6f"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Python doctrine gate...(B[m

[34m[1/5] format-check(B[m
[34mChecking formatting with ruff...(B[m
169 files already formatted

[34m[2/5] lint(B[m
[34mRunning ruff linter...(B[m
All checks passed!

[34m[3/5] release-fragment(B[m
release-fragment: no public-surface paths in the diff

[34m[4/5] test(B[m
[34mRunning pytest suite via uv...(B[m
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 65.07s (0:01:05)

[34m[5/5] Python distribution coexistence(B[m
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/venv
Resolved 21 packages in 70ms
Prepared 1 package in 5ms
Installed 21 packages in 53ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-nxe9oewm/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

[32m=== make verify-python GREEN ===(B[m
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	4.745s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	2.130s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.698s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	2.112s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	2.315s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	2.541s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	10.800s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.962s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	23.521s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	3.477s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	26.437s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	18.222s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.231s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	2.867s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	83.164s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.401s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	4.212s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	2.976s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	2.658s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	49.673s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	29.347s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	2.381s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	3.012s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	2.218s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	24.144s
[32m=== make verify-go GREEN ===(B[m

[32m=== make verify GREEN (registry + active projects) ===(B[m

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### correction-evidence/window-v12.log

<!-- ZEO-EMBED {"path": "correction-evidence/window-v12.log", "encoding": "utf-8", "bytes": 90, "sha256": "cb92f51059dd0d2d17af7351e4ef6ae01c40406067638d99262499abe37c258a"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
HELD: unlock the authenticated desktop and allow Accessibility before actual-window proof

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### instruments/zeo-selected-expiry-regression-v1.py

<!-- ZEO-EMBED {"path": "instruments/zeo-selected-expiry-regression-v1.py", "encoding": "utf-8", "bytes": 3128, "sha256": "3e647b9b98f4cff6bea9d7450391c35afa5bfaa9062185f5be02f682e13121ea"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
#!/usr/bin/env python3
"""PROVES: actual harness predicates reject stale/global/wrong-admission labels.
PAID-FAILURE: a locked preflight hid the removed-copy assertion in v11.
proven-at: issue614 correction packet records this controlled execution.
"""

import ast
from pathlib import Path
import re
import sys

runtime = Path(sys.argv[1]).resolve()
old = ast.parse((runtime / "app/ZEOPlayground/test-operator-window-v11.py").read_text())
new = ast.parse((runtime / "app/ZEOPlayground/test-operator-window-v12.py").read_text())
functions = []
for name in ["selected", "selected_expiry"]:
    matches = [n for n in ast.walk(new) if isinstance(n, ast.FunctionDef) and n.name == name]
    assert len(matches) == 1
    functions.extend(matches)
state = {"row": "Corner fixture\nExpires in 30m", "id": "admission-one"}
calls = []


def ui(action, *args):
    calls.append((action, *args))
    if action == "selected":
        return state["row"]
    if action == "selected-admission":
        return state["id"]
    if action == "has":
        return str(args[0] in (state["row"] + "\nExpires in 30m")).lower()
    raise AssertionError(action)


namespace = {"ui": ui, "re": re, "admissions": [{"id": "admission-one"}]}
module = ast.fix_missing_locations(ast.Module(body=functions, type_ignores=[]))
exec(compile(module, "actual-v12-predicates", "exec"), namespace)
stale = [n for n in ast.walk(old) if isinstance(n, ast.Lambda) and any(isinstance(c, ast.Constant) and c.value == "renew soon" for c in ast.walk(n))]
assert len(stale) == 1
stale_predicate = eval(compile(ast.Expression(stale[0]), "actual-v11-predicate", "eval"), namespace)
assert stale_predicate() is False
print("REPRODUCED: actual v11 assertion rejects the current fixture label under controlled AX responses")
cases = [
    ("matching selected fixture", "Corner fixture\nExpires in 30m", "admission-one", True),
    ("later remaining time", "Corner fixture\nExpires in 29m", "admission-one", True),
    ("removed copy", "Corner fixture\nrenew soon", "admission-one", False),
    ("same label on wrong admission", "Corner fixture\nExpires in 30m", "admission-two", False),
    ("same identity but wrong row name", "Second fixture\nExpires in 30m", "admission-one", False),
    ("expiry only elsewhere in window", "Corner fixture", "admission-one", False),
    ("expired row", "Corner fixture\nViewing permission expired", "admission-one", False),
    ("zero remaining minutes", "Corner fixture\nExpires in 0m", "admission-one", False),
]
for label, row, identity, expected in cases:
    state.update(row=row, id=identity)
    calls.clear()
    actual = namespace["selected_expiry"](0)
    assert actual is expected, (label, actual, expected)
    assert all(call[0] in {"selected", "selected-admission"} for call in calls)
    print("PASS:", label)
assert not any(isinstance(n, ast.Constant) and n.value == "renew soon" for n in ast.walk(new))
print("PASS: eight literal predicate cases; no whole-window expiry query; no stale v12 assertion")
print("LIMIT: controlled AX responses only; native row lookup, layout and screenshot remain unproven by this instrument")

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### historical/earlier-console.png

<!-- ZEO-EMBED {"path": "historical/earlier-console.png", "encoding": "base64", "bytes": 171360, "sha256": "02faaef30cfc5a4cc53445bed96175d189aeee4a51af18d261abfbb7c71895a6", "caption": "HISTORICAL actual console screenshot. This is the earlier revision, not the polished build; its visual character was rejected."} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~base64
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
xpDOpfoCAOGbAAhG/AFkGLggPQjyHYT4UBcAW1pKxlz/O9OrT5v6E0QwXIsDk0fVboF/2mwf/5e6/+mBRPVv/l94CgaqQFelmwAA
AFZlWElmTU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAA5KGAAcAAAASAAAARKACAAQAAAABAAAEvKADAAQAAAABAAADQAAAAABB
U0NJSQAAAFNjcmVlbnNob3SclWyIAAAB12lUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9i
ZTpuczptZXRhLyIgeDp4bXB0az0iWE1QIENvcmUgNi4wLjAiPgogICA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMu
b3JnLzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPgogICAgICA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0iIgogICAgICAg
ICAgICB4bWxuczpleGlmPSJodHRwOi8vbnMuYWRvYmUuY29tL2V4aWYvMS4wLyI+CiAgICAgICAgIDxleGlmOlBpeGVsWURpbWVu
c2lvbj44MzI8L2V4aWY6UGl4ZWxZRGltZW5zaW9uPgogICAgICAgICA8ZXhpZjpQaXhlbFhEaW1lbnNpb24+MTIxMjwvZXhpZjpQ
aXhlbFhEaW1lbnNpb24+CiAgICAgICAgIDxleGlmOlVzZXJDb21tZW50PlNjcmVlbnNob3Q8L2V4aWY6VXNlckNvbW1lbnQ+CiAg
ICAgIDwvcmRmOkRlc2NyaXB0aW9uPgogICA8L3JkZjpSREY+CjwveDp4bXBtZXRhPgqsjmtZAABAAElEQVR4AeydCbhsaVWed9Pd
dDdDM0+CQneDgCCiCDKpKIMCAhIEB6RFhYCGmICJcYghqBGJBkw0KmGQMSqKAwiKAqLMomgAQYbuphVknoduhobUu+u+t76z7l91
6px7e7i31/88ddb0rfXv/dVfu3at2rvONPVoBpqBZqAZaAaagWagGWgGmoFmoBloBpqBZqAZaAaagWagGWgGmoFmoBloBpqBZqAZ
aAaagWagGWgGmoFm4AgycNwRrNWlmoFm4DAZ2M8Lcj856zZzP7X2k9PzjxnYD5f7yRnPPk37qbWfnJ5/zMB+uNxPznj2fv73w+V+
cpr/MQP74XI/OePZe/3vh8v95DT/Ywb2w+V+csaz9/rfD5f7yWn+xwzsh8v95Ixn7/V/JLlcx3H7m4Fm4EJi4HBfwOTXGtV20/eK
NW+T3GvNum3Vdq51fuPKnr+f/7pWqr3ftWLeJtnrr9dfXW/Vdv3sda2Yt0nutWbdtmo71zq/cWXP3+u/rpVq73etmLdJ9vrr9VfX
W7VdP3tdK+ZtknutWbet2s61zm9c2fP3+q9rpdr7XSvmbZJH+/rbtG9Ha2zd83+07k9v91HOwLoFqV/pbqaduvG9SmqM6uhTWjft
1I3vVVJjVEef0rppp258r5Iaozr6lNZNO3Xje5XUGNXRp7Ru2qkb36ukxqiOPqV1007d+F4lNUZ19Cmtm3bqxvcqqTGqo09p3bRT
N75XSY1RHX1K66aduvG9SmqM6uhTWjft1I3vVVJjVEef0rppp258r5Iaozr6lNZNO3Xje5XUGNXRp7Ru2qkb36ukxqiOPqV1007d
+F4lNUZ19Cmtm3bqxvcqqTGqo09p3bRTN75XSY1RHX1K66aduvG9SmqM6uhTWjft1I3vVVJjVEef0rppp258r5Iaozr6lNZNO3Xj
e5XUGNXRp7Ru2qkb36ukxqiOPqV1007d+F4lNUZ19Cmtm3bqxvcqqTGqo09p3bRTN75XSY1RHX1K66aduvG9SmqM6uhTWjft1I3v
VVJjVEef0rppp258r5Iaozr6lNZNO3Xje5XUGNXRp7Ru2qkb36ukxqiOPqV1007d+F4lNUZ19Cmtm3bqxvcqqTGqo09p3bRTN75X
uVuN3eJ7na/xzcBhMcCC3HZRil2HH/lHvtxga6ZvnS52Xc2R3xxqboqPYjXHWttg3Qdzaq0a36amtbbB1vo9fz//o3WzlzW1F2yv
vyUDctavv3799evPo8JK+voYcVNfM3vBOoM5tVaN9/wyslMmL3KZvkSP/OaA2xQfxWqOtbbBul3m1Fo1vk1Na22DrfV7/n7+R+tm
L2tqL9hef0sG5Oxoff35PLr9uT8ZM76NLzGb6iXO+pvwxHo0AxcpA9ssuk0YY0o2PvW6MzWWdurm4dOvrLHEEKs48cYyPtKrT1uZ
dfD5cJ7E6VNuwpqnJCfxI7/xGnO+KsXrH+VVn7aSXPT6GNXUpzQn7aqP5gEz8luvxqxZpXj9o7zq01aSi14fo5r6lOakXfXRPGBG
fuvVmDWrFK9/lFd92kpy0etjVFOf0py0qz6aB8zIb70as2aV4vWP8qpPW0kuen2MaupTmpN21UfzgBn5rVdj1qxSvP5RXvVpK8lF
r49RTX1Kc9Ku+mgeMCO/9WrMmlWK1z/Kqz5tJbno9TGqqU9pTtpVH80DZuS3Xo1Zs0rx+kd51aetJBe9PkY19SnNSbvqo3nAjPzW
qzFrVile/yiv+rSV5KLXx6imPqU5aVd9NA+Ykd96NWbNKsXrH+VVn7aSXPT6GNXUpzQn7aqP5gEz8luvxqxZpXj9o7zq01aSi14f
o5r6lOakXfXRPGBGfuvVmDWrFK9/lFd92kpy0etjVFOf0py0qz6aB8zIb70as2aV4vWP8qpPW0kuen2MaupTmpN21UfzgBn5rVdj
1qxSvP5RXvVpK8lFr49RTX1Kc9Ku+mgeMCO/9WrMmlWK1z/Kqz5tJbno9TGqqU9pTtpVH80DZuS3Xo1Zs0rx+kd51aetzFx9SmKp
i1XWWNqpi0eu8yem9WZgIwP7XUQ1r9qjScFU3Mg3ysWXuTWvxkY1ao41MzfzxBvXHuWJMZZ11DN/k6/GrJ35qYMXU3Vr6U/cOp85
zmGO9ihPjDFrpMx8/SNfjVk7samDF1N1a+lP3DqfOc5hjvYoT4wxa6TMfP0jX41ZO7GpgxdTdWvpT9w6nznOYY72KE+MMWukzHz9
I1+NWTuxqYMXU3Vr6U/cOp85zmGO9ihPjDFrpMx8/SNfjVk7samDF1N1a+lP3DqfOc5hjvYoT4wxa6TMfP0jX41ZO7GpgxdTdWvp
T9w6nznOYY72KE+MMWukzHz9I1+NWTuxqYMXU3Vr6U/cOp85zmGO9ihPjDFrpMx8/SNfjVk7samDF1N1a+lP3DqfOc5hjvYoT4wx
a6TMfP0jX41ZO7GpgxdTdWvpT9w6nznOYY72KE+MMWukzHz9I1+NWTuxqYMXU3Vr6U/cOp85zmGO9ihPjDFrpMx8/SNfjVk7samD
F1N1a+lP3DqfOc5hjvYoT4wxa6TMfP0jX41ZO7GpgxdTdWvpT9w6nznOYY72KE+MMWukzHz9I1+NWTuxqYMXU3Vr6U/cOp85zmGO
9ihPjDFrpMx8/SNfjVk7samDF1N1a+lP3DqfOc5hjvYoT4wxa6TMfP0jX41ZO7GpgxdTdWvpT9w6nzkjbMYyvk4Xv26uzEts60eI
gROOUJ2jqQyL6ouLh5JtV8efwwVY8YlJPeuoK8FZzxzn05+2c4pFGlfP2uKRqYNlOMfS2vnXmPWtqz/RYtKHnnOmLm5Uq8as3fOv
+JQjpRxpK5Pz1I03/zJxqJQbue311+vP11BdLa6Rkd91Y25iXWM1D9uYeOvozxwx6UPPOVMXN6pVY9bu+Vd8ypFSjrSVyXnqxpt/
mThUyo3c9vrr9edrqK4W18jI77oxN7GusZqHbUy8dfRnjpj0oeecqYsb1aoxa/f8Kz7lSClH2srkPHXjzb9MHCrlRm57/a1ff7JX
11jaqYtHyrO+yre2cfHr6iWuYvI5tO66emKtd8xKCThmd3DLHfMJlw8XCOmj2DY+cl2E6Axt62cdY0vkzr+bYrWu+5D+ndWW24Fv
NL++zNl2/sxBX5eXfvTLLB5fWDyYu+dfPT8LOuaRfOlLuS6+jb/57/XXr78+/vTxt99/+v23zz/6/KvPvzgnzLHuPFLMuvg2fjB9
/tHnHxf1+Qdr12NdSnXXNnLdOhZjXFn92kpwDOdKuYws/1pPiVddqW+ZsaqpvY10frCpb5N7VGE40FyaB09uDhZRjvrk5yITN/IZ
q/npd+6UOb961tdnHSQ+n0drGa+2+fjzAR6buJiU1tEH3oHP+fUpzdM2Xz+SB36lmJTi9VkPia/nT0ZWurzpkT/9SB74lWJSitdn
PSS+5j8ZWenypkf+9CN54FeKSSlen/WQ+Jr/ZGSly5se+dOP5IFfKSaleH3WQ+Jr/pORlS5veuRPP5IHfqWYlOL1WQ+Jr/lPRla6
vOmRP/1IHviVYlKK12c9JL7mPxlZ6fKmR/70I3ngV4pJKV6f9ZD4mv9kZKXLmx7504/kgV8pJqV4fdZD4mv+k5GVLm965E8/kgd+
pZiU4vVZD4mv+U9GVrq86ZE//Uge+JViUorXZz0kvqORf/fdfbuo9z/nhUfnR4dTHvrE6gPj0CcGv7oyfeat81HvmB1JyLG4k+6f
TyL2Jl28XLiYsNXB2I0WpxSjxJ/4nJ8YOEadd+ld/a019jp/zqNudWwOWNXvtrptxvWbnxKMceS2ueZkLX3b1iC352/+c91su3bM
6fW3YkBOtuWwX399/Onjbx9/87ix7bHDnNXRZyePHluQI6x5vf5W/MBT879cGawLxrq1M/Lr25ZD6vf6W3EMb9tyJ9dw6NC3bQ3y
mv/mP9fNNmuHNTP6/JvrEN3P3NRUF6Os6w+/21N1bPAMt3Nprf5aD4/6tvOTY92cZzedvBybaiTuqNCPPyq2cvuN9MkZZdQYtr7U
XVjUwK8ttvqxxdjpFpuLCxxDLHrOi80wbo2ld4Ul7jzExGUtfc6fOHTGCG9exmsNt28ucqBO4tHZPmpxYHBkbXw9/87nTk6SLzhq
/mVkyVevv9W6yTWTr6d+/S056uPPztfOylry4zG5StdVH3/6+NvvP6tXja8HXy++TpT6+/jbx1/WQr//7HztrKx+/2F9eLyoEp6M
9/F3tWrg5MI4/1/NsKpf+U97P5+/nSO335rGkMaJ5UgbXRwYdbfLuvgdmY9PjLo4ZcXrP6rl0bxTbLtPdD6xPiF13xKbueI3SfGJ
0Ydc1/EVL7ba1V/j2GAYdR/NVYKpOj7HNvvvHKM6GRvVxDfKG2HFIXPkHKmDqbY+a2FXHZ+DfOMpjSNzjtRrzJysic+66uKQiRWH
zJFzpg6m2vqshV11fI6ef8WPPDX/ro6lzDWWOtFq65NL7Krjc/T6W/EjT73+XB1LmWssdaLV1ieX2FXH5+j1t+JHnnr9uTqWMtdY
6kSrrU8usauOz9Hrb8WPPPX6c3UsZa6x1IlWW59cYlcdn6PX34ofeer15+pYylxjqROttj65xK46Psexsv7cH/dVqV+Jn7Fuv9O/
RK7/O5pDH9LGunOur7SKOL8e7HXDuTI+8mX8Eqkfzf+l0Sconzh9PhkuAP08CfrUs1llnk8Wdsb1I62JtLOqL+tUPXPRHeDqMNeY
Ehxz1bj56Uf3BUE8axjTx364D2KdRwx+hn7l0ruzPj7nUBennfzm/M5nfW3z9Sv1V1zPv3r+13Gjv/lfrX85cX1pu870K/VXHLav
v3Ux/c1/8896YrgmXF/ay2gff+VFKS+VJ+x+/S3ZWceN/j7+9PGnjz87XyseX3yNeJzRr9Rfcdh9/NnJaXLV5/+r9/o+/l64x1/W
Xb4+fW3qS/7F5utbHDH9SnwMbSU56I5q60euqy8mc62JXLfd1gSzDrfu2AQ+56NWDuKOTTgxlwiZBF8iNmjNRqwjNLc/n6DEizG+
ZopD3LVGfYJrgvVTgjnc+bOetZw7t1GfeOzUjW8rszZ6vjFZIzH6mNMXYM+/ev7lZ1uZ3Db/vf769XfoaylfI76u+vjTx99+/1m+
9/f776HHDI8Tu8k8tvT7b7//9vvvoa+lfI34eur3337/PZbef30PVbrOkevWP35G5qS+jB76V0xKUHUe62cFchziraN/Nyk+JTnW
q/nr/BV3ibGPtt/wgmAeo6E/JS88R+r6quSJBmcN4upIH/hdFFVPfM6ZOjmjkTWNZz11Y0rzajznrDFz05910B1g8qG/yqxFbNP8
YpXge/4Vz80/K2I5cu3lejGurLFefzKzOo7pkSsl/n799euP9cCjjz+8IpZDTpT6qySeo48/KzYqN9pKkH386eMP64FHH394RSyH
nCj1V0k8Rx9/VmxUbrSVIPv4c+k5/rgyRs+/MaRxpHrG0XPdZCxff6knpup1HufUr+2cHiczri/nNK/OV23r6DdPv7bxlJtiibvY
9EvaLY0Q5pMlKfpSEpNcn3h8qWsjdxvWUlpH23z8LKL8tiex6DmqnbHUnUdpTaVYbSV+dXLV9WPX4Rz4jetTZp3MT/8Im3FrZz66
eenXp8w6iUv/CJvxnj+ZW+nytvKsnhNjyWPi0j/CZrz5T+ZWurytPM2/nChzHSVP6R9hM97rL5lb6fK28vT6kxNlrqPkKf0jbMZ7
/SVzK13eVp5ef3KizHWUPKV/hM14r79kbqXL28rT609OlLmOkqf0j7AZ7/WXzK10eVt5ev3JiTLXUfKU/hE249usPzHWUmad0fwZ
VydXnRx0HtsO8q1hTvVRr/YfwIJjOL919jt/1llWXv7Vj5Vzau9lvmXFi/ivG30RT7v1dD5xNWHddtcnpD4B1lNSt+rOZS2l/lFO
zmM9Zc3TNidx6A7nFYdfbOLEI81BF4vOyNjSs9NX49pIxro5l9FD/9b5E2HMOYilnnbPv2Su+V/ysO1f19gIbyzXXOrkaPf6WzLY
62+0ktb7XGMjhDHXGJjU0+71t2Sw19+Sh23/usZGeGO55lInR7vX35LBXn+jlbTe5xobIYy5xsCknnavvyWDvf6WPGz71zU2whvL
NZc6Odq9/pYMXtrXHyy4btZxkWsmMaM1lD71JdM756mx3I6qm1/91li3TcYzH5/NNf3r9n+UL9bcS4S8pNzSmE9EEqMf6YM4uiSL
0Z+x9OlPaW6Vmac+kvrIrzXSzjg5jPSxsNgfc2pcrHHluhy5sc5I4mNehvWcR5/+EW5OPJArzrzR/Ik3PqprrdyWES7rmdPzL59L
+ZUPudI2PuJVLpv/1etixJOcJk+VX22x2s3/kpERr73+ltzkuhrx5JpKXF1f2mK1e/0tGRnx2utvyU2uqxFPrqnE1fWlLVa719+S
kRGvvf6W3OS6GvHkmkpcXV/aYrV7/S0ZGfHa62/JTa6rEU+uqcTV9aUtVrvX35KREa8X9/rzucrndbSd4Hge3V7sqhvPWuAY6TMv
fYnRn7i5SKljjuvrcOZ3TmtqW9M59Of2qJub9sWqX1JuaZS8JAMiR34xxBk+AYn3STC/Ysyt+XPBA3+yHq7MSTtrp1/dOsrEu31i
kQ7x2KlnXD+SYT1sY3PggI3u/PpTZmxdvvic0/mMeYDQRlZ8xtR7/hVPzf9qPef6ca3U9aRNvNefLK2k/ORrbBVdahnr9dfrj/Xg
cP1U2zWT8X79ydJKyo98rSIrLWP9+uvXX7/+Vq8NXz96tH3NaBPv448sraT8yNcqstIyBr7X34ob+dOjLWfaxHv9ydJKyo98rSIr
LWPgL+z1l/XZCudP6da5/WnnNqqLS7munvOLtTaSNcRPJzFGcX3W1havjRSDVAfHSDt185ao5V/iDuubM8KLRe4WT+yFpo9emBfa
ZGsKS5xhbH2pE4dctlnijWPrQ5q/UA8O4+YYkAP9SuKpV7xx862vJDeH2wU+Y+jGnM+4NnXE5f6nH91hXtbJ7dKPz+3PHON1W6kv
Ht0cayuNIRngjJmDv+df8SkvSvhp/ne+VuQEyZAr15bS2Aw6gDNmDrFef73+PJ65LpSsj3799euP9ZDD9YLPteKxRWnMPHDGzCHW
x58+/rieXBdK1kcff/r4w3rI4XrB51rx2KI0Zh44Y+YQ6+NPH39cT64LJevjWD/+uI/I3G90RvqWniUnvpbEGFOO8sjRb33za4y4
r83Egvf5MlcstttVc2rMuHNkLXWlWGxGzo+d82PXbdBWgrnYRt2Zi2tD3I4RKRCcPxLPNoIzBzv1GtMGU+vrG+WP8sRZZ1M+28Wo
dbSX0eVf6yTeeMbq/IlRd9uwzTUPn3F9uT3GwDnW8U98U/1NcecG0/Ov1m/zz4rYOXr9jY9/sNSvv53HDzjJ19A6fvr4A1PL0cff
Pv76esjXjuujj799/B2df7M+1h1fXTvr4q43cH386eOP66GPP75yVrKPvxfO8dfjjtJj0Yr5pbbuGJY412+tYS5+9ZzPGsZqPvam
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
WDdfxVV7NN9ort3q13i167zaPf/O57byIU+78Vnj1bZOlXW+aovfrV6NV9s6Vdb5qi1+t3o1Xm3rVFnnq7b43erVeLWtU2Wdr9ri
d6tX49W2TpV1vmqL361ejVfbOlXW+aotfrd6NV5t61RZ56u2+N3q1Xi1rVNlna/a4nerV+PVtk6Vdb5qi9+tXo1X2zpV1vmqLX63
ejVebetUWeertvjd6tV4ta1TZZ2v2uJ3q1fj1bZOlXW+aovfrV6NV9s6Vdb5qi1+t3o1Xm3rVFnnq7b43erVeLWtU2Wdr9rid6tX
49W2TpV1vmqL361ejVfbOlXW+aotfrd6NV5t61RZ56u2+N3q1Xi1rVNlna/a4nerV+PVtk6Vdb5qi9+tXo1X2zpV1vmqLX63ejVe
betUWeertvjd6tV4ta1TZZ2v2uJ3q1fj1bZOlXW+aovfrV6NV9s6Vdb5qi1+t3q7xa1TZZ1vZJNDfUaNp89Yyjlpwx+x1qlQ4oxt
9k/sMmO1rdVvHFlj2Jvmynji0L3aLDHMcZEONuSiGs6VJOpjG9CNqWfc7Uxf4pLIijG3yopbN3/OkzXSn/ODydqZM9LFrpufHOuP
8tO3X5z7Qj5XzrlAs7a6WGX1a+9FWqvnb/57/fXrr48/699DPFYqPc5WW/820tw+/vbxt4+/ffzt428ff3lPGA3fK5Riqq1/G2lu
v//0+89F8f7DOmPNOfay/sxBWicl/qyNzQCzbuT86lWOcnNe8RVX5602eHI55hMb8T/KWUAP2Sdx1HPo00bic3vFitOf+COiO9ER
KVaK1I3Wzjn1ufOU0IdUtzQ2I/FLzwrLk2U8CUwcetbSNq9itavMGupI64zmt4Z4MOKJmZ+6WHyMWtf8kQRf89NHziiPnNwWctaN
zK/8G6u5blPP3/y7Rqrs9bd6rdfXT9rJW7/+dr6e5Cb5Qu/jz5IR+JGjKvv1168/1sRuI9dNH392vp7kpnLYx58lI/AjR1X28aeP
P6yJ3Uaumz7+7Hw9yU3lsI8/S0bgR46qBKFviV7+xcdIDj1WVTnKr7liUopxLmyHPudKvz6lNcGYJ16fmJTErCF+lG8NMeT4Zck6
vNiam/4LRWfjLuzhHEmmRBpTrtsWcjmQMayDnnXU9SMdxuo82krxIznC4HN71MmtOj5x6IxqWx8/I2toI82rklgdYvCnPrJrbtqZ
q15l3d7MH+nmj2LVl1j1Knv+5XNcuVtny9+6ePoTq15l89/8sya2Ha6fbfCJVa+y11+vP9bEtsP1sw0+sepV9vrr9cea2Ha4frbB
J1a9yl5/vf5YE9sO1882+MSqV9nrr9cfa2Lb4frZBp9Y9Sr3u/6ss247iDOozxBf5TK6M65vJDflV7xY/OgOtsnmkr6Mm1d9Ykdy
hLUO+IxrJzdZ07yak3lizBthjR22dEMPu9CaAtbPnUqdtBEGnztu3Cm0ax1r6Re3W564UR4+G23USRudQb65s+PAH+tiZjx1YuJy
4eqr2GqTz0h/6svo6q/buvIsNfx1furwcP/RGbltS8/6vxU7ml9Mz7/iVp6a/15//fpbHl/6+LPkweOlfKw/+q6OJ2I9rmSO9fr4
u+JLnvr428ffPv728RcG8hia9pKd8V+PrZmrboaYPv728de10O8/y9fbRfH+6+uQueR/nW8dBrzPmblZK/PQR0O/eWmrI2ucWvrF
1frpTz1xefyxpnW1E591xKWvYkfbXTHaYK2VuvF9Szdi3wW2SMwNdj6lO0UZfegSmD4xxrAZYKpvDhz4Yw0l7tTFVl+11+VxQpT7
YT0lder2WTvzNvmshRzVyjoj7CjHWolXr3j97os2cuQzvqkOmNzurLMpL3OokXnYOTbVAZe1ss6mvMyhRuZh59hUB1zWyjqb8jKH
GpmHnWNTHXBZK+tsysscamQedo5NdcBlrayzKS9zqJF52Dk21QGXtbLOprzMoUbmYefYVAdc1so6m/IyhxqZh51jUx1wWSvrbMrL
HGpkHnaOTXXAZa2ssykvc6iRedg5NtUBl7Wyzqa8zKFG5mHn2FQHXNbKOpvyMocamYedY1MdcFkr62zKyxxqZB52jk11wGWtrLMp
L3OokXnYOTbVAZe1ss6mvMyhRuZh59hUB1zWyjqb8jKHGpmHnWNTHXBZK+tsysscamQedo5NdcBlrayzKS9zqJF52Dk21QGXtbLO
przMoUbmYefYVAdc1so6m/IyhxqZh51jUx1wWSvrbMrLHGpkHnaOTXXAZa2ssykvc6iRedg5NtUBl7Wyzqa8zKFG5mHn2FQHXNbK
OpvyMocamYedY1MdcFkr62zKyxxqZB52jk11wGWtrLMpL3OokXnYOTbVAZe1ss6mvMyhRuZh59hUB1zWyjqb8jKHGpmHnWNTHXBZ
K+tsysscamQedo5NdcBlrayzKS9zqJF52Dm2rVNx1c6a6mKYP5tF+HOMtq/6rEVezc9ao7jzj3DWtabzKvVXnP6suQ5jLbGZW3PE
KjOOj5H5S88R/OskR7DkvACt5w6ts50/cfoyB93GUo0T05dS4vDxSJschjEWrN/kWWMGLP6Yt8385GS+++X82NZJrPOLJ+Zwfmtk
fTEpjZtHzNyRjm80v9tinaxBzmg4tzFrYI/qiO/5V+tCTuRuxJv8Vmmufmtgj+qIb/6bf49LrgnXzmjduL6qNFe/NbBHdcT3+uv1
1+tv+RrxNeFrZ/S68fVVpbn6rYE9qiO+X3/9+uvXX7/+6vGC48PouOHxpUqPJ/prPfy1Jr4+/vTx5+I+/rh2c32yNhmsY7aPdSpu
oe469rL+ndf65iJTF+fkxEaj+msdcqw12i/zzXP/61ziqh/bmPNgp+5znn7iDHOX1ipPe1/S4vtK3iXJ2m542uqWqLZ+CSEuKcSq
LV5JvNbUl3XA6zc349ZAVn/a5qY0t/rIqyOxWTfnzTz91Ekd23xrrssD6xCLXfFirLvJNjaqp29dfXPXxXv+nWt6xIccyjW2fOrT
JqYP3bEuPpov8zflUVvsOlzPv2RgHT/N/2oNwdSID9eQa00cUt86fs1dFx/NZ82cJ+dKv9h19Xv+JQPr+Gn+V2vYdeWa0nYNjfz6
1vFr7rp489/8u4Zcb9V2DY38+tatL3PXxXv99fpzDfX66/Of0fHAY0hdJ+nP40v61TNOHecZ+ckRgy4m569+MfgdoxrE9CNrUyrr
qCszN33401Z3Hmx9WaPmVTtz0KnnyBi+auNz/hrXryR+WCM37HAKWafujBtqnDlSd84kyfg6XzbBzCfHPH3kg2VkTB2Z25t+8nic
cOBx4gGp7/iF7WOhHpwHnWFday69O7dDn3i3hznMF2Md/OKMIY3rM19sjYtTZt3R/COcNcklh+G86mLmYPzRL77nXz2vzf/OdRTL
Zl5frB3XCzH0Xn8wsZO35GgZXf3t19+SCzhiyJVrSf8yuvqbuOSw19+So+RNrlbsrbTkDq9YZB//dr6OV6zt5Ck57PW3ZKnX32q1
+JpaeVZarh28Yvv118efPv728TePo6ujxs7jRB5Djrb3n9ynevzL/SKmXXHYjorB7zFVzDqZXOfxN/3Ux+aB/vnF44IDD3SaYcjP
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
9SqJMdKPziPr6APLONDNOSjxgcFPHtKc4xaX6t3qYQ972GMWvs2DZtdvPGWauJrr2tdaVKDEgYF+tatO0wknTtPLXr5oTi0ujLvl
LYzuLs963DS97aen6bKL2qd82WILF3Uc6Cct/DSn3ru4sgz7qnc0uqucm11vX2z3ydQebPdJi+0+7sTp9e97+fTu406Y7n3VPWz3
rrNP0wc+8IHpQx/60HTqqacuKAvOtshtyOEzcP7550+/9Vu/Nb3tbW+bbnaz7S5iPPxZu0Iz0Aw0A81AM9AMNAPNQDPQDDQDzcDR
ysCJJ5540z/7sz976bve9a5zF/tgQyk/0KPbl1GmT6xSKrQTawxpPHXnTxy681b/1vZ+bml0UuW6DU5/3Vh3PjfUekpi4qylbdML
25h47Rlzl7vcZXHp1C6D2xi5sus6156myx+48mqUQgwM2Dssfudtm9sbP/mWxZVdT1jUvfHqqq5R7ROvsmh2LX43Duy17r24Uuum
I9QOH7cxzld2nbLYphM2bDexBQbsD1zzdkfk9sYXv/jF0x//8R8v7vp8/7xNV7ziFadFc3F60IMetLgwzqdnx+ZeJMbrXve66Z/+
6Z+mW93qVtMNbnCDi2TOi3OSz372s9Of/MmfTPB///vf/+LclJ67GWgGmoFmoBloBpqBZqAZaAaagWbgKGHgrne96xVf/Wruapwv
GuLKLHop9GMc2vZYiPFhH5k48NVP3DzrgBsN40i2I4d16nyJWavvtTPhBltwNGliMu5OkKtfbEp158CuD2PKdXF+sP5qgtZKfrOL
2xg3NbtMBgOWnG3GO391mj7/ic3NLutwmyNYcrYY/GbXfBvjpmaXdcAsbnmcc/TtU/7lX/7l9NSnPnW+uourim5zm9tMNF5e9KIX
Tb/5m7+5z6pHJu2v//qvp+c+97nTO9/5ziNTsKs0A81AM9AMNAPNQDPQDDQDzUAz0Aw0A8cYAwd6JVwEVfsp9InwKdHr0Kekx8MD
24c56/o/xlOaq8zYnvVNV3gxgRtmYW13BL/6CO9GmidGv3WRGcO2Q4ifoVRPW5+SGI/jb3jDG14D58bBD9Tzm13bDrDkbDPe/8LF
1Vp7uNUMLDlbjPkH6vnNrm3HAjvnbIsf4L74xS9Oz3zmM+fImWeeOS1+6G7W3/72t08/8zM/M73kJS+ZfSeddNL02Mc+dlr829Pp
y7/8y6eXvvSl0+Ie4enrv/7rp/vc5z5zzhcWv432e7/3exNXZX34wx+ebnSjG03f8R3fMS2es7mZZv71rne96VWvetX0nd/5ndM3
fMM3TM973vOmV77ylTOG+vjufe97T09+8pOnv/3bv51r//Zv//ZE8+vHfuzHJraZJtjf/M3fTO973/um008/fVp0s6fb3va2M/aX
fumXpn/5l3+Z7nSnO0008651rWvNeXPwwB+uZHv2s589sZ8XXHDBvE8PfvCDp6tdbdlP/bu/+7vpBS94wXT22WfPvq/+6q+et/f4
44+fuBruhS984TwfcWrQKLzvfe87nXbaaXOz8DnPec68fR/5yEem61znOtO3fdu3TXe84/LWVnxw/ta3vnWCsxvf+MbTd3/3d8/b
mduoDgfMx1xf8iVfMnP+rd/6rXOYxuSmuazRshloBpqBZqAZaAaagWagGWgGmoFm4Nhl4ECvhJ+5umDxoP/i1VX0Uhj2cdDTp14l
uBzEvXIMP/XsH2E79K2Lg6MW8T0NdmrdWFfMnTLPid04JD5x1lFmjBri9CuJsX3GsRm5zcTSngGLP9Y44SpXucruDS9uy9vLbXhg
/Q+OzrhOnv/uxdawhrYcYMnZZvDfGP2B+m3wYP0PjtvgBxgaQ4t/AjAt/gnAwWYXMJpV/obUO97xjunzn//89N73vnd605veNF/5
de1rX3tuNv3O7/zO3Pwi51nPetb0h3/4h9NlL3vZuSlDQ4cmF3mZ/7KXvWxuAjHny1/+8ul3f/d3SZ++8Ru/cfrkJz85UfP1r3/9
3Nzh1j4GTStvaaRZ9Pu///vzdnOrI42gX/mVXznYHPvgBz84z0mTjEbdNfkdtxjs78/93M/NjbnrXve60/Wvf/05l21lvPnNb54e
//jHz7+jRaOLbed2zyc96Ulz/BOf+MRcn30ldvLJJ8/NLZp9DBtii7U6ffu3f/v0sY99bPq1X/u16Z//+Z8nfqPrZ3/2Z6fXvOY1
Exx+6Zd+6dzIY3uoWwfb8su//MtzLg08GlzPeMYzpsX92TN001y1VtvNQDPQDDQDzUAz0Aw0A81AM9AMNAPHJgMHeiVcBEVPxd4K
eo607bPY+xGnXxuZ/Z+0qUeMHId6rSPO+cSZt6vcdIXXumQ3PCd3YjdeDH5x6lnXPCUx8dawZmKyBjoY4hVz2UVzYfeGFxV6bMUA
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
3vGOd0z/+I//OD943j/84Q9fGNPMNV/zmtdMr371qy+0+u9617um3/3d391X/f/3//7f9KxnPWt65Stfua/83ZJ4Xn/zN39z+ud/
/ucZ+lu/9VvTe9/73mHaJuwLX/jC6a/+6q+Gee1sBpqBZqAZaAaagQuXAW5jXHdl16aZySF33Xjuc587PfOZz5xe8pKXTH/xF38x
vec971kHPSb8//bf/tuJc69L0tjP8+r2cz7Nud0f/MEfTOecc47uWf6H//Afpre97W07fJck4+Mf//h8bsn5JY/Xvva108c+9rEL
bROZg+d/m9/HutA2YsvC26yJbTB1Oj4TyffLX/7yg58PKq7tI8qA/RebVRan32KvRYw9GDFVVjzx2uDKGuLB6Xeu3B58xMUkHn04
Rrc0ArRYSv0p0UeDjXAjjWtvU1OMDbnMRU/b+kj96Tsi+m//9m9PT3nKUw6+4K5ylatM3/Zt3zb9xE/8xK7/neKIbMCaIi9+8Yvn
Zsyd73zn6aY3veka1LHj5tu/pz/96dOVr3zl6d/9u393oe/YH/7hH86X2/MbE7zxcDJ2+umnT9/1Xd91pP4N7MF9eN/73jdf3n/Q
cYSVT3ziE9NZZ52156rkwcNtbnOb6YY3vOGe87dN4JJc3xTf/va3z/Oty12H5VsOv+mgwffnf/7n04Mf/OD5t0LW1Wp/M9AMNAPN
QDPQDBwZBg7nQ/qm3J/6qZ+aN/Ba17rWRAOC/xZ4n/vcZ/4SdLf/Endk9uyirfKKV7xiuu9977vrpDTF/vt//+/zl5L8LtolbXBO
9qM/+qPzF7rXv/71J87f2N4f/uEfnh70oAfNm8uXvfe///0vaZt+cHvOPvvs6cd+7Memq1/96vP55Ec/+tH5P1X++3//7+fPAweB
+1Ro5H7qU5+aHv7wh88VOBfmVt9L8/iZn/mZ+XPXKaecMr/WuQL0677u6+a1w2/+HWujroG97J+fnfaSswbrAQQ56uWYJk67SuPZ
qAKTTSrnoNcDzvnQjS3UeVhPqR+pL2tnfNbXNbw2Ji0yjeck6Pjt3mkzkbp4pA/i5PHQx87a7FqoO0ZiCZCT85qH/4iM3//935/+
63/9r3Nj67a3ve106qmnTrwRsTh5c37MYx5zRObZT5EXvehF0/Of//zp2te+9qWi4bUfjg4351u+5Vumr/7qr56bMXwDRfPz7//+
76db3/rWh1v6qMj/0Ic+NG/nXe961+mEE9YdMg5vVy53uctND3nIQ7YqsglLE9pBc/Sf/umfNFs2A81AM9AMNAPNwIXMgF867Wea
TblXu9rVpkc+8pHTd3zHd8xfPj7vec+bfvqnf3q6053uNN397nffz3THRA7Nv7/927+dz1EviQ2vJz3pSdPf/M3fTL/+678+n0tD
OufRv/zLvzx9zdd8zXSzm93sqHkefud3fme6/OUvP99+y/6wD3xG4CKIwxmcq/LlsuMbv/EbJx6X9vEjP/Ij073vfe/5i2zuMPmP
//E/Tn/8x3883e9+9zvmqKlr4GLaQfopjOyhoPMwRpyhr0piYCseP1iGMSW+rIM9Goknjp15ae/I3+3Tq4UtsCP5gJGxOikQd85c
a2oTzwf+Uc7IB5Z62eRKm/hhDbqm3ELH+Mmf/Mnpe7/3e2edhgffTHDwQ9KB/sEf/MHpS77kS6Zb3vKW0+/93u/NP77Jt08Pe9jD
5hzeyP/X//pfE1dlcbsWOC5Z/aqv+qqJWyXN5yoaXtCPetSjpm//9m+feLPgjR3Mda973dn3r//1v57+y3/5L9NLX/rSufbjH//4
+WqWJz7xifOb3q/8yq/Ml31zixhvJg984AOnb/3Wb52xfKvCtxUcMGjmfdmXfdlEXg6ujnnc4x43N3b4loGGD/PRWGO87GUvm29B
e9Ob3jRd5zrXmQ/MnIjQEOGN7GlPe9o8H/G/+7u/m253u9tNP/RDPzRvC1dJ8SbB1Tcf+MAHphvc4AbzvnNQY3Cl0y/8wi/Mb+Bw
xhsiB7kv/dIvneP1D5e3c9UXc5122mnzN35nnnnmDNttrlprk82JxI1vfOOZg3/5l3+ZobxBcRsdl2fTCKUJZiOMy51f8IIXTOee
e+58NdhNbnKT+aTs+OOPn3Pf8IY3zLcIcpvkjW50o9l34oknbtqE+bnlOX/zm988cWsf35ZxonelK11p/rbpV3/1V+f5WZ98+/mV
X/mV0zd/8zdPXKGWg+eHfeF5YfDNEuuME8nrXe96B6Fw+id/8iezzZq61a1uNX3DN3zDfOk5lxjzXIG/y13uMq99gDQFeU5olHEl
Hvhb3OIWcw22m1sRPvKRj8zflHGiwHPma+MBD3jAwTpeoUUd95MT3hF2Lr74w+sELvgGmEYwg7VGo5o8rnBzbRB7znOeM28HHPVo
BpqBZqAZaAaagcNj4HCuNtg2lys8uCLoqU996nyuyBdy/NQF5wCce9385jeffu7nfm4+v+Q8k3MLvqT2/IYrjDgn+PEf//H5zo1H
P/rR87kq5w+cB/2bf/Nv5it5OMehDrdXcf773d/93dP3fM/3HELQbnP86Z/+6Xye+vVf//Wz5L/a8QUdt/Jxbsl59n/7b/9t+rM/
+7O5Nuf4OTjn5IqX173udfN/xGN/+UzCLV80/Ricx3zf933f9P3f//3zudm67eZzwbr9zTmPlM5zwnbxOcLBXRKcN3NOZsOL81bO
17hVlXNNLjS44hWvOKewnzx/nF9++Zd/+fxZzIYQa4bmE+eWXHnFZyt45TyQwTnz//k//2f+DMXnDe4O+dqv/do5xsULfH7grgLW
DM/7NnfL8M8VWAfcZsvPnXAO/wM/8APzdvA5kME5M2uM+Tgn5rMRn/c4N73mNa85r18+9/z8z//8/HmI/eAzI+uY5gc/88HD3K/4
iq+YPxtyHsxzTx1inGez3awJBmvxf/yP/zE3GZmHz3pHe4OIKzh57fC5hZ+ZYcDXb/zGb8zc8QX37W9/+/l59z9G+tyyZvj8+NCH
PvRgE3HTeuJ1xuc51gSfWVgrfD7nMxzzfOd3fufMJ5/vaDbf7W53mz/n82X8frdptAZYqxfDoNfCgwuPGNmzSb3GRjZ1Rjnpo3+T
NnUY+pDWSd1tRDLEoJuLfnDYKDroOKBYABN9ZOtTHkidhZOZ60aOsInJPAqN8sRbC2nePPmR/ENjiKYGBzebXdTngMqllQwO0lzp
9c53vnN61ateNT372c+em0gcsJ7whCcc/N0kmji8OHmjppHFNzK8iGiIZD4H0NNOO22ek1vJ/L2qf/Wv/tV8MKcmB3ZureNAx6Bp
5UGaBt2v/dqvzdvNGyBNC5pRNsdonLGtHBBp1HkCMBda/GF/aQrQkDrjjDPmuuRyMGdw7/ojHvGI6fWvf/38zRrbzu2evunSzKA+
+8q/SuXbEJp8HPwZ3MPPQZw3Iy7fpaHBpcIclGi88MZIk4UmB29snACwPdStg23hzYRcDugcjDhw/N//+39n6Ka5aq1tbC6p/eAH
Pzg3ZXgj47lm/1kbNI84qXnLW94yl4I/9p9t58SGy85p/jE44eC5Zf84OeEky7wZsOYPzzsnPDSYeLNlbn5by1v8OPjSSONNlAYn
843qsl5Ytw4O6tTwjVo/zVfmYrCPnIRwMkKjiBi3C7Lt8E2DDf7/6I/+aN4vrtjiDYLfa6A5R5y1TQOT9cP65USINwgenKTmJdy8
lniDo6EMjzyX7mfFur3Mw4M3im/6pm+a3TR7OclgeznB4vlj8Fzyxska79EMNAPNQDPQDDQDh88A7+f7HXvJ5XyDD/fcZsb5FucX
nIdyfsn5GU0dBucNnLfk+QXnk55T8gGXD9Q0EMjnnIrzc/B8Yc05BV8Icm7K+TVz1bHbHJzbcj7GlU6cG3OLH/Nw7szgS2u+6Gab
Oefni1TOmRy/9Eu/NNvsG9vL+SNfWPM5hKtgGDR1+Gyx23av21/nOpKS8y3O8W0wZW1+EsYvuvFzrk+jii/X/+Ef/mF+HvFzfsrt
rJx/8uU8Xyr/5//8n6c3vvGNhOf9hgu+zOdzDbzBCeeNnBNTj3m4QIFcGousDxpVNI44d+czE1/e87xwfrnN4LmkWcl5PM8/zdFc
YzTfeDBYQ2wv64DPcPDxi7/4i/N5KOfKPI98QU3Dj/Nw9oG1nbmsUbaTz2zsK58lWZfsExco8Nphfi6WIJ95aCxSk4sUjvbBOuKz
pZ91aXbzOuDzLc1d+OXzH4M1w/riszrN0Dvc4Q7Tf/pP/2nO3209cVzgWHLPe95zXk88h09+8pPnuqwbnmc+67F2mJvjxl/+5V/O
8f1u02gNzAUv3j/0V3gwOKjTM9LGlzp2joyhp5049HzDSJx5xjOGr9pZN2Ozf90VXqPiFjKGXTdGjBMlVt2cipFIcN7SCAZbLPWx
02c9YozELj2H8ZcOL4MP0HXgo4MMhgOxgy7+aaedNl/lRJOLgzjfGNEcYfCiownEi4oOMU0Mv6nggEaDgIYEgxc4b3x8y8HBG5s3
W17YNHp44dLAoj4PDnjkM3jhsY28qXIwoLmQV7LwxjK6jYw3Zb5N4qoc3lw5oPMmwhsXVyPx4uagyr3rNKx48dNc4M06b+9kLg7O
NHf45oHLUcljexnsE80P3qDZbi4J5iTDAxrfusAHjRbeWGhu8TtSOdwWfueAphJxrpqDAxpCm+bKOpt0fluAN1/456qjq171qhPf
tLz//e+f9503Hp5P/DRQwHJA5vlgkEdTiG8M/CF23mh5U+O31xjoNFcdNEvzx1vJ55sampesFQ/4NEF5bngOOOlj8Fy4flgfrE8a
Pjl4E+AKLd5Qr3GNa8zbDAa+c/BNiU1VcAy+6WRfvZKNhhjNM7aZb1+4Go/nk2Yc3+jxvMMVObxZcJLKlWx8K8Jj3bjjHe948Js/
nl9OAt3edTn663azhvn2hW9oeX7gkEYgvMqVuS2bgWagGWgGmoFm4JLFAOe/fKHGnQScj/Khk/d2rxTnanfOMfnSlqs96p0L6/aG
L7+oSTOCczLPy/yHRZync/7Cl7BcUcMXsl5Ns67mOj/na5zrcm7Ej7jzsySchyM5l/SciMbaPe5xj4NlaIgxOH+iMcO5DNtHQ8Mv
rflSj3O43bZ73f4enOwIKt4N4dVWm0rzBaqfpTjv5otsBs0Evjz1963Q+UyAnyYRn4m4eMAvOfkcQrMCfjkvdk3wBT+NMBuEPJdw
x3k0A/75TMGX09yZMBpcEchdGpzL81mFXNYG57i7De60oBnF+S9f+HInEF9gs918PmAt89lxNDh/5bMNzy/nw/DDfnCuyzaw3TRm
eF1wzs/nUM7dubKJq5nY1zvd6U6j0pdoH190c8EFDTzO3bnLyeeZYwFXbrIGGKwfnnuaxqwNGpFc+cbgMxs4ngNev5vWE3jm8PXH
HDSJWUcOrsD0cxXbxxf0HH/2u018vtttDTj3hSzprzCOWzzUtenNVB8xR+YkDl0bDINaDPzmiRNjzgwc/DGPUOrYh+TS8KqgOpFJ
4owrjSPx6V+oBwefoomLMSebXIDx68N26Meu9a0pdt02GN+T5KDEoGlTBx/wGXmFCIv2tNNOm/02BLiqhG+X+AaAkbdUYdP8sOHF
izk/gPMBn2+caHTQRHCkrg/Jm4tXpN3gBjeYQ1ymy2CeHN7Olj50m3wcIDgAM/jWw2Ed6/JGxn7zBsC+OnjzZXDA5QBP4wcOuGKH
gzXfOPAgxgnGz/7szx7cRi5xtvnCPLy5MW9teLktNOZ4ONyHTXOJ3U2yb+wD3PKcU5MGlw0qv6GjDk0q39h5zjgQ0tjkTYkTFeow
eFOygTQ7Fn/SppGab6AcqHmzolbiuPKQb3lYJza8OGg6aOiQUwdv0GwLbyB808RVhpwgbDPgnPm4PTcH8/D8cuLGVWY83+w3g/XK
dt3rXveam8S8AcMTV3B5OXvWQod3B2/cnuTm/hvfVtLoYy3xemPfsV3j29ZoXDPQDDQDzUAz0AyMGeA9dd056jhj5d3t/ZgGAV+m
cX7IeRFX63DOzTkM58p8aco5EVfUbDu4dY4rQ/jylXMjJF/oeh7JLUwOmkV8sbefwa1o+VtPnCN7lwBfznrOTG32yZ+/wOaLb67Y
4UtXvizmyqW8RRCMY7ftXre/nIsf6eHnED5D0ajbNPKcj4aen7H4XGEd8/lshp+1ACd+7iIOz5wb05Diy2GuxOELdD4jcOshjRE+
c3Ce7c+7WBdpky596nwGYX3R2GD9cXfKtoO1JcecG3N+nl9sb6rD+bOfiajB+bDn10pec34uoQHooJGba0v/0SDZbnjmC2o+V3Cn
EK8hnnc+I3GFm3f0sJ8M/KyNXBP4+RKdsWk9zYDFn7oW+TzDF/aOjPNZhtfv4WyTdS9maf/EZgOSx7IRcOjGiSMiBln92sRsmonH
VkfycE4J17cI7ahtXfHW0Q/+4KDhVQPVBuxkFktbHZy5icPvDon9/+ydBZglxdWGKzgJ7r4MFoJLgOCLuxMsWAhBAiRAcAkQPITg
wTU4BA3BIT/ursHdPQJB5q+37nx3z9RUX5vZZZc953n6VtWpU6eqv+57+/RX1X1VL3tILiSvl12VXm1S4/iBP9uX9B2nfNkgN1ji
ChuvVTuQGax0QcTykofI4MvGl0GPkkFi8YXQP/1B9vCDBVsMCcIPMwQCkl/sec+AVnNBFvCDrZViqUHPB19GhIsEsxhclPEJOcCP
PtLV1ZVSfejHU2WlurDwoyBhxRSza1z48cOY8MsPCAQb+83F2ZJ1+b7IFzMqXCx4dp/HIvnBYqaO1V4ao+1bedXJDyljZSzgpNVr
7Lv2rVFfOfFo/do8hCaBBRgzFkg6lkcrcGFJKxdAKxxb9pF3R0HqcOx5/wAXKYS2Wu2ldhBGIq1K74jALiewmPXggsmFtF2B7GFW
gpkjVpi1SiTxneDiax/xVd+sKINQAltmQxkbS60lHGM29pWVX3ynsOOczcUSdRxTMO1kPwkCdC5y4WTFJecewRSBrYsj4Ag4Ao6A
I+AIDAwCXG+HBuEFkUG8pTjcjpbHtoinub4Tc/PaBa2KEnHEEwrEjAiEEbE3AoEFIUKcwes3eAQOH5qMI+aTbWpQ+GjWB03onz7k
C6KGiUfiQ+4RKEvsJDlxFKQNj1SysoR7El4xksed3JAT+yoOrxp31f5WxZ0aUycpsSJEF0+y5BPWPNJHTKb3C1f5ByNWrVmBlIL0
AjvueyxJxbEFZ618I15ng5TgiRcejyT+JT7nXo1zp1VhNRX40zev5uA+ED86/qyyEv7cG2HbqnT6nbH+OW8Rnuhpp2/rY3jKs3CE
Y8d3gHsL7hc5fvrOQOxRnwvHgHtDK9yzcg/R6Hyy9u3m+zMmvifIQJwD7Y7b2IuTQQXvwgY/U1utM0QXVUlkQzvxL/JBHXxMXk4N
ez6ow79sbCrfmEpPHr0to0NKulpNz6eIJqvEmQQHKqsTm2JnCSbZoredWz15bdghsiW1Y8r7T8bGnnLev/qST7XpKOXiwSNaCLMi
vHidMu9dgs3lx49lkxIuOBABsP562T3PDvNjqHch8UgjZAjLmAcPHlx/Kbh82FSrwpixYVk17azoh5WLNRv9aLkny3+54ItwUP+2
fSkPIQGxwiOEXGTZb56FhmjjB1R+eMSM9wrwIkDICJaQl4iLvA8epSSQ4LlqvuT6onNRpG/IIGbpwJDn9FmaSoCgd6ZZf1pWzgWL
Z655hBRMGS/SqC/rp5U8JCWkGo98QlZxkWWmjUc5IUQh/c4666wUMPGjxUbgxzkBQcqPrQTSiDKzlVyYIUHtBVt2ecq5xuooAiP6
pG/G0GzmLPdDmWNAAMbyXi7+rQozZMwiQVYyi8qyc2YemcHTDAjnIXX2XRfUsyoMsonzC5KN75cChbx/HrmkDQEE5z77aWdVcvu8
rKCSQInvKgK5B4YEPXx39Lhm3tbLjoAj4Ag4Ao6AI9A+AppwbL9lvAGIMUEnoliZOI2YhFhMwmQe8QOPefH6B1b2EEcRoxGzEMcT
QxKLEAsRJ3DzyuogiChiYOIz4h4m83gsMZdGfciW/njcCjLrvvvuS2NkQhThETpiYlaxEN/Rp4Qxsn9gQ0o8RHuJJish64i7Go27
0f7K30CnPCrIpDkT9iwIYDKeexNidnv/VNUv9xbE3byni4l33ttE7Iwe4R6LV7gQZxObc8/D5DG+IT14vy/EFMeSR9mYeGajPX64
ryLO5LzgpfEcg2bCkxE8JcN9EMdEq8oYI/tHf8T1HPNWhPact6xUVBzdSrvchn3mfAADsOA+A/xPOOGEZMp9HasiuWcDS85HLSog
PmfxwfAokLvc03LPoxWMHHfOKSbaOX78aRfv7AU/FmNw7PnO61FoHv/le9zsfOrP/nc6JvocqHOgH+MXf4KLqhPX8jLwL4g4HbW3
ba0ut6NtybZVvdrKL+0qZbRCjXZGjjCRDqfKq6l0lG2n5K3YsnxLpxR76rji5TrqJNRpw5Y2dlzU5T6iqjPhS8KPFoQSsxQIP6as
DoFY0eoR9Mwo8EPIjx7LTLmQ6j1ZIsCYdeFiyxcYAo3ZKn7kEOuLMrNZvKuL5cxc4GC7NQbqactjc9zUc/HQSzXxgx2PbUESQPww
FiTvIynNB4QTj+lBdnGRYt9Z5QS5xQWXdwwwA8YLMnmRH/vJ8mARa3JV1Q+EIT9A/LBCtkCS6fl7LkIEKuDKDxt98wPO445crCBo
EPlmLCxjh/UXvvzQKd+oL42znZTVfFzIIHJ4tBFyk4uvZoggg/jBI+iCjCMAgbiBkIJg0bjBE+KQY8SxZVaGts2Ed1Uwi3nOOeek
FWf4ZQzgJlJHfeDL5vMy5x+Pi3JR0OOppf5zH11dXenZdohI3hvAvhK0MWsCCch+EHwgzHxJ+G5Qp5fPc9xZtUiqYFW2pLxDDltW
sfF943vIfpZsNUaltNdYLrnkkhRMiggmoOX70g7Jhz8XR8ARcAQcAUfAEWiMAGQRN9SdCG2rxF7fcxtiaVbcQBwxoUZMSmwsIU7k
/T6sfGGVF++Kwh8xLYTA/pFg4mXyxDPEJbwTlrEQ4/LeJvwRjw4ePLge08u30qo+VE9MQrxMLIJvYkC9T4p4m0lTVlmBHTExE7+M
jxiJWBaiDVKMeE3jxzckDuPiMUxw4J6hatyN9lfjHOiUWBhCgkfP9F414nniZr02hj7z46sy+8pCAeJKnubgngY8tGKM/WXimHdc
ES+CB+QNMS4TuxAc2POUBucG9xek3Ktxb8T9DvcMHJvN4+OO+lfxEg4aE3X0R/zNvQpEGb4YH/c2xPvcL1h7m899s8qN14HwFA0T
srk0aqs6Us4rSDjeOcW7vjhnuSfhfgWBHOJ7wdghf7kH4XzkSQvyrEprtuIuH9vQKmu/5J93ZHFPwGONHF/Od4477+niuHOPweov
znHie763nDOcZ0yAcz/NuYE0Op/UXynNx4QNOun7M6b8HGBhRKui/lu1r7CzPAomcCkitdQEHXYIPAurv6wN9WyI2qsN7bQlgx4b
6Wxb9UEqf7RRXnrZ5W0pq4529Yap0ORDncjMlm2eelsmr7LNW0JKeulK5VF7/MjGlslLT6q6QfHL3ntJVKzsj/ADwRdr+umn7+UG
hpwvIz9yLKlmloWb89LFW8w6N/FVq1t6OY8FVvOwEqrqpIbRtl862kMM2Mfkcp+tlPkxwbdWYeVtmMmAIGNf2xWIG8ZHEFDaL/pG
tFKnmX9mjpjFIzjIpVlfuX27ZZbb8iNLsGQF7OibGcOScDGivjTmkr10+OU8Kp1fsmkl5cJK353+ZTHPzNOefbci8q00vmaYWD/Y
gm27+Fgf4MT3TOcYK9P4jvLy0NL4bFvPOwKOgCPgCDgCjkDrCBDTQHAQ37QjXKNZdQ3x0KkQUxKvlmJr4gliaWLWktCWGLIUzxKP
4rNZLFLVBxPSrLKBbCBuwldpP7l3AIdSP8QyEBJV4yfuYuw2Hms07kb7W8IHHZPO7R5X64sVNsTJWpVm61rJc/wgq0oCPmBQire5
HwK7qlX9jc6bUl9VOo4/j1RW9VPVDj24Mn6IuoGQqvMMLPT9qMq30z/na7PXjfT3vGk0HohM7sur7lP5Lao6Ho3Op0Z9NqvrdEyd
ngOtHINmY44+eMfLy3GDwCpt/KBDcJGqPs/bcjRLdujshl525CWyoUweUVor1cpwRCU9NqW61LYZS0HDZkKn6oC7XspsylsfyitV
W8pslBHVS69yrXbIp9WrT2ptfoj1AOSYlWhFSj+4ascFqVU/alP1A696e4GTjh80SLX+SDOyqdOLFmPiYt/oUbxmfef71ehxt2Z9
5b7aLVddoDgujc6FqsCmWf/47Q9Zw1JnZqUgLLUCsVmfpfqqdwQ0GlszTGw/2JYCP2vTLG+DV/6Wmn/uWXrppfuFX7M+vd4RcAQc
AUfAERgZESDeIn6DbGmVHCEWok2JBGoHwyoyCB/EE43qG9W1Go8264NxVMVN1DWKF4llGo2xFHc1GncjX4ylJOwfJEmnwqss+iON
7oXAx8Z7th/uh6pID+w6wcL6Vx58GvUju1LKd6DqXqJk30xXdZ6J7KJ9Vb6Zb1vPPjeT/p43jfxDoOaLDax9o+PR6HyyPtrNdzqm
Ts+BVo5BC/sgTgZT8S/Kk4qjIZ8L9tTLh+VnsLVl+ZFO7aTP7SnbOuVJOfkg3/L+ZROrknyvRHipERY0UJnU5qlHrE726NWZdLmd
2pIi2DFwfXOsPfUIOkQ25GWHTj5kR/0wEQgslllW/cAMk0F4J45AiwgQVLEcfGR7jxXvtuC9C+y3iyPgCDgCjoAj4AgMPAIQLZAP
rNBm1QorXyC/RIBxY8fGjRpEDTf6/SW7Bn4vBs4jr9r4LsQdECT9IbwGDlH3NLwgYEmzqjH5eVOFzMDoWzkGLfRkuRNxOGpGnTbL
60A2IVanttJRjx1lbehUrxT/1p+1oU52SqnHPq+jPpdujBqJdYKd7URt0eUElHzKhlS+sFVZ9dLRTnnqlCfN81ZnH2lUnvpB8eJ6
RUxdHAFHwBFwBBwBR8ARcAQcAUfAEXAEOkCAx1V5VM7FERACLPRoRlb7eSO0hk7ayjFo1nOcgLCPNMLt6P1cypNCMNnN6sirrLxS
S2ShQ0o62cMBUS+eyObVnhSux7ZRXVT3FgyrhE5oqM6UV1ntbFkdKcVGfsjn/Vk72SqVX1Lrw+ZlS2ol92vrPO8IOAKOgCPgCDgC
joAj4Ag4Ao6AI9AiAqzGa/T4WItu3Ow7ggDnQulR2nz3/LzJERm4cqvHoMUeLedi8zRvxr+U6sXH5HUiu0rDkq04I3ygk54UUblW
avIpZ1Vm1pk6UMelnZA/bNVWdvRBXhtl+SQvsfXoVLY+5du2IS9/Smnr4gg4Ao6AI+AIOAKOgCPgCDgCjoAj0CECPILKe1VbITk6
7MKbjSAIcA5wLrTy/ig/b4bOQYXsavUYtDACy5mIZ0FHXmWlcleql431Z+3JY2NFbaSzZdmqL+tXeWsvH73S0ju8ZGCdSKdUnapM
KnvyGpxN1QadBqY8bSS5Li9bO+VJ1T+p8rR1cQQcAUfAEXAEHAFHwBFwBBwBR8AR6AcC3GTzziBS/o2Od3rpHW39cOtNh3ME9M49
HXsIr1bILu2WnzdCorMU/BEw7/QYNOlZnIl4FPEv+WosFjfZf64Q52Ld0xa9UtXlZelzW+vT5rGXD6VqK1/FNCe81FjGKpNasfqq
jqS3bW1e/rQj1OX1lFUve6XSkwK+bduondp76gg4Ao6AI+AIOAKOgCPgCDgCjoAj0CIC3HTz3qZm725q0Z2bjSQI+HkzwhxoeJSc
6NLgc/4FO+mwUV4+SmXxNLZOeXyoLWkusiPN6+WXNjbf8J1avQxjQ3WAE4R6tkZCG9vO5uXf+lE9qerlH53q0alvpbbOtlHeU0fA
EXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAEHIEhCJT4F9VankXcDTqrt7byhU42tp34G1tPHr1ti86KfFhdKa8+U53eudXIUANSBxoI
juRMqWzkz/qXH9WVUuvH5rGVb/lRPXXkpSdV2faPnYsj4Ag4Ao6AI+AIOAKOgCPgCDgCjoAj4Ag4Ao5ADQFxKZSUz1PqxMEoRWfF
8i82b23Iy7f8UFZetuhkh4562ShFj6hs7VNFK4NIhj0fdnlb7oyyOlKbvCx9Varx5O1UVkp79Y/O5vM6yi6OgCPgCDgCjoAj4Ag4
Ao6AI+AIOAKOgCPgCDgCvREQzyJeRbXSKxXnQ2rzuT1ltVGdUqvP+R/5tba2H/KIUnzZNtZ3MlQHqZB9qDGpGtrOZK4OZGP1ypPK
n9XZfFU/1m9V/9YP+WZ95fZedgQcAUfAEXAEHAFHwBFwBBwBR8ARcAQcAUdgZENAPAv7LV5GnIpSYYItgt6K9Ojkw+pkq75kg146
8tLLP2nJD7aSSptGhJca41wdKKVOA5GdTVVnO6YtZSvWn/S5jnKuk23uT3pSjcHqPO8IOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAKO
gCPQFwHxLzaVleVfLEeT69XW6vGBHp3aKqXOitrbetrZJw6tPfm8r1TfiPDCOY1sQ5vXIKwuOY0fqrMDVF1ur7JsKbMxNuXVVqlt
ozx18pGnauepI+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAKOQA0BOBU4lJx/sWXqZVNr1Zd/kV5pbp9zNyqTiv9RW9JW+7dt6LMu
JcJLBjgnr7IaUdbAVK+yHRD20tu82khn/aFTPW1t3tqTR0r1tZpane1fek8dAUfAEXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAEatwJ
OIhfESbwKeKMxK1gozyp8raN1WMvQW/bq046lbGXX0uEUS9b2chObVWmvj74VOj5sAbkrUNM8nrZUCcwZGfbkldZPlQmlVBnN1un
vNrLTnpSWye9fHvqCDgCjoAj4Ag4Ao6AI+AIOAKOgCPgCDgCjoAj0Jt7gUuxnIry4ljASzbkq/gf2qnOtpU/UoS6fCvZWFvyaq9U
9baMrj6IVOj5wEiGpBogqdX3mPdKrI0qrA902nHVK1U/2NtNemuHD41FetJS/7be846AI+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AI
OAI1fqbEv4iHIS3xL+hz/kW2qgNfy9vYPDaIfGsM0pOiU2rb0g5RXa1UKyuf0hL5RCM2RHl1XtPWPmWjQcje2ijfqo3s5VvlvH+N
i/rSPqidp46AI+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAJ9EbDcCrWULf8iLkd24l+kl0e1UXtSRGmet/bWBjvVKW/bUpdLSZds
NFjbwBqrIwagDVvysrODy/3ZOuxtGT+tCu2q2lq9xoTfRm1a7dftHAFHwBFwBBwBR8ARcAQcAUfAEXAEHAFHwBEYGRAQb2N5Fu23
6ihTX+JfpMtT2khHHmnURxWfY9vIX0mXOsgJKtspjdWQvJxhY/O2bAdl25CnTroqO6vHL2Wk1J90ssHO5tUXehdHwBFwBBwBR8AR
cAQcAUfAEXAEHAFHwBFwBByBMgLiUyyXgi4v29a2DXrZSy+dUvE4lHOhjdrLTn7yMm2tvXzJPpVLhJd2xhqSVwdyVErVNq+z7ZWn
b/XxTU8Dtc/HpTaYaRxqq3KpTjY97j1xBBwBR8ARcAQcAUfAEXAEHAFHwBFwBBwBR8AR6EGgGf8CryJuRZyNTS2Q6LHNeRqVrS/a
yQ95RHa1UuOy2tr+erXPdwyndgDW2DrJbWyZvBWVleJT9vKvlHbUWQIMHaL2ytuydKSI/Cmtaf3TEXAEHAFHwBFwBBwBR8ARcAQc
AUfAEXAEHAFHQAiIfxE/BI+S8y2yJaVO9UpVr7LS3B7f4mnUj2xVVhvZVZWlL6Xomr7w3XaMvYAgr86xIa/BSY+NxOpkrzr1obJ8
UVad2qtMXa5TmToXR8ARcAQcAUfAEXAEHAFHwBFwBBwBR8ARcAQcgcYIiEuxfA8tLP+iMjrs2ZSnDpEf1de0Q/SUaZP7Vbtc36ic
9y8f6jOlYvB6KWNBxkpVT1kbulJ9Pihs0OW2spNeqbWVjr4QlW2qfM2iL3jSe+oIOAKOgCPgCDgCjsC3hsBbb731rfXtHTsCjoAj
4Ag4Ao6AI1BAQPyLUmsiroXUbrJBJ16nkc7W5X7UvtS/2pGqXa6z7W1dylcRXmqEkc2rjE6bdEoZiBXb3ubpW7bWF7qcWbT+yMtP
KZVPa5e397Ij4Ag4Ao6AI+AIOAKOgCPgCDgCjoAj4Ag4AiMzAuJfLI+S42H5GuosD2Pb5XbWj+xkoxQ9edWrjS3LVnWUEdvO2tdq
42cV4YWBOiYvh+SR3FlexkZtVKcydQiklnSyydNk2GOnOtooT5qX1YZUdlbneUfAEXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAEHIG+
vIl4mhI2ln9RveVdbF71pDn/g51slcre9t+oP9qp3raRn0rCy3ZIPi/jwOqsc+VL7WybPE8725Y+KMtPXmfryUtkp7KnjoAj4Ag4
Ao6AI+AIOAKOgCPgCDgCjoAj4Ag4AtUIWP5FVuJjxN+QWs6FvMqysW3zvGxKT/WV+teTgXm/8ktq+5f/VF+1wkuD7mXc41HOeoq9
iC/s1Qa70k7QTjbkEWyls+3Q5f3lZbXDD2LLuW3Nwj8dAUfAEXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAExJtU8S/UWxuLWCP+xbbJ
7SwXZe2UJ9V4yEtv/dhxkLd2qc52ImMcWCdqlOtkr45VJpUPtVGKLXnrU2XaIZRlnxTxQ+0o5/Z5/7atzcuXp46AI+AIOAKOgCPg
CDgCjoAj4Ag4Ao6AI+AIjOwIwJlY3sRyNSVsLP+idkplr7JsSz6tTvZqTx06297WKU+KXd6+Xl8ivNSxjORAnVWVsVdb2Vodedqq
TnnKjIMyovpaqfYpW+lkS9nmaVu1qkxtPXUEHAFHwBFwBBwBR8ARcAQcAUfAEXAEHAFHYGRHwPIncCvaxMuoLJxy/gU7a1sqq63q
xP/gi/7VXnborc72afPyR2r18lN8h5c1tJ3UG/V0LjvZUNaGrfTkZau8tUNnd9LaUiexeuubtvKnlDbWRj48dQQcAUfAEXAEHAFH
wBFwBBwBR8ARcAQcAUfAEej9R4ZVHAp68THt8i/iaNQezMX/4FfkF3rbv7W3+rb6r1rhZZ3nHVO29eQZgAatevTaNEBSu2GLWH95
Wf6TYc+H/MpW/VfZWL3nHQFHwBFwBBwBR8ARcAQcAUfAEXAEHAFHwBEY2RGAS8n5GHSSvF78TIn/oU3uCx0+5NNyOaojRVQn25p2
iF421NO/RH0qlb7PCi8Z2A5snoaUrY68BkY9Ihs7iFpN7TNvr7pW+sfWtrdtc31V/2rjqSPgCDgCjoAj4Ag4Ao6AI+AIOAKOgCPg
CDgCIysCOY+S45DX5/yP7HO7XE87a5PzP9TZ+ry9yqTyZe1tPtnmK7xyA+2IBmI7KOVlhx+1tXbSKaXO5mlXNQbrh7zs1Bc67Y/q
8O3iCDgCjoAj4Ag4Ao6AI+AIOAKOgCPgCDgCjoAj0BsBcSdoxc004lFye9pZHWWJ9UdedvJPmU1lay8fStU2t6e+pEvtRBDJCak6
I2+d2jprQ77Kjja5YKuNOrUlrx0kXxL1a1PyWsklX6ov+XCdI+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAIjOwKWE7I8DbiIV1Eq
nXgXpbbe4il/Sm2dfNn+S/Wyow9tlv+RTmNRmnw1ci7HNNAOyHFq3PNh661eeduh8vLXcHA9DmyfNk81/tia7Qe2Lgimh/kAAEAA
SURBVI6AI+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAI1BMTR5Cm14l9Uh468+BzKiOrRK5/rKaudbEi1UY+oT/Kys3l0Of9j7bCt
S25IhYw1WDso8tLLiepVJpUP8rbe5qljZ7CVXil15KljjMqTKh+zSWxZ/SqVjaeOgCPgCDgCjoAj4Ag4Ao6AI+AIOAKOgCPgCDgC
fREQr2I5F+WtNbpGYust34Q+52lkqzTnf+hH7fK0agzylertAEoN5JQ6NWQQVk+dBi4bpehVh10u2FX5wlZ16hOdzVNG1If2x/Zf
s/BPR8ARcAQcAUfAEXAEHAFHoAUEvvrqqxas3MQR+HYR+K6fp63sXys23+5R8t4dgeEeAXEp4mYYsOVclLd2No+95V9UJz8qk8qO
Oonq1T9l2aJT3trZPH6sX9Wh77MULCl7PjBkU8e2jrx1Sln25CVqm9vmZdmrP8ryJx+UrciHUtmXbKzO846AI+AIOAKOgCPgCIyQ
CLzxxhvh2WefDd3deVg0Qu7OcDHoZ555JhxzzDFh7733Dq+//nq4/vrrw/zzzx8uvfTS4WJ8GsQ555wTDj300MA5MFDyr3/9K5xx
xhlhn332Sfs9UH5HdD/ffPNNYBsIeeihh9Jx47waSNltt93CYostFt56662BdDvc+Cp9Dwf6u3rfffelY3PzzTcPN/vtA3EEvgUE
LJ+i7qVTmaCjpFMwohQbbWqbt6sq40P9YKNylR/1mdvJPqWj9SrVBqeGVKmjzCwVsVO9HTR6VlqpHmP5xE5t0GtFFnnE+lFZbZOB
+ZB/0lHjlrc1pp5thgCzI6ONlp8OzVp5vSPgCDgCjoAj4AgMCwQuvPDCcPrpp4fXXnstdTfhhBOGVVddNey5555hlFHycGpYjKjW
x0033RS4CV1mmWXCj370o2HX8QD19Omnn4YNNtggfP7552GCCSYIm2yySSKUvvjii/Dqq68OUC8D4+Zvf/tbeOyxx8JKK60Upp56
6gFxCmlyyy23hDHGGCNMNdVUA+JzRHfCd+ryyy9Pu3HttdeGrq6ulnfppZdeCtdcc00YNGhQWG211VK7p59+Opx99tmBc2qFFVZo
2Vczw5dffjl8/PHH4ZNPPglTTjllGNG/i/n+Quza7+HQ+K4+8cQT6dh873vfS79h+Ri87AiMhAhYrsbuPnrNAoiHsbY2TztsZEeK
5OWatven+lFgY/1aP9SrjAdrZ/MhZziqGuFEAySP4IitkeRt5F87UKqXT6X4z+3Q2f5tvfpQO9IBkffeey/N/M0888xhnHHGGRCf
Q8MJsxXMVCy44ILFH29m8y6++OLw4osvhsUXXzwNgYBn3333Deuuu+7QGJL7dAQcAUfAEXAEHIEOEbjsssvC/vvvn4itn/zkJ2G8
8cYLd9xxR/jLX/4S/ve//4UDDjigQ8/9b8YqjKuvvjpMMcUUIyThBRkB2TXHHHOESy65JHDj+8Mf/jAsueSSbREd/Ufy2/HA6iPk
73//e5hmmmm+nUEMR71yLtxwww31EV111VXhN7/5Tb3cLAPhdfzxx6eVVyK8mrXptP6ss84KH374Yf24jejfxRyHn//8572+hyP7
dzXHx8uOwFBAAH7FklqWV6E7y8/Y7q2dzWNvy3BA+Ld61ZOq/1J9rK73j63aoc+lV52Ip9yIsgzpECHVpk5sam3U1jJvti/V06ZK
5Fv16ltlWy9/uY3tU+3aTrl4rbnmmokc2nDDDcOPf/zjsO2226YZlbadDYMGmq24//77i71Bbv3hD38IXMRfeOGFtmcymUHiYs6F
x8URcAQcAUfAEXAEhh4CPLrIY2zIXnvtFbjJPfbYY9NjaKOPPnq46KKLwvPPP5+u5SuuuGLYYostUv0SSywRVl555XDyySfXB8cj
WkcffXRaGUYss+WWW4ZHH3001bOaQu0POeSQsMgii6RH+lgBfuKJJ6ZVRXPNNVdK8cm4mChjdRDypz/9KWy99dYpTx1jXGONNcJ8
882XVk1dd911qY6PX/3qV6mvU089NflTu7pBlqHtxhtvnHwxRvr6+uuvk1WrfZ177rlpv3kEDDyZ/IPk2XXXXZMfMGTl1CuvvJL2
e7vttgtnnnlmqsN2jz32CML0ggsuSOPfbLPNUv1pp52WyhBmCCQk41x99dVTmdV5lI844oiExQILLBA++uij8Pbbb4cdd9wxLLro
omHppZdOj1TSl4RVQfhgcpK2jR6xq8KUCdBNN900YbfOOusEHotEWC3DmFgdhPziF78I5513XspXtaGy3X5sm9IxSB3Gj0bHuBFO
rAA6/PDDw7LLLhvmnnvudM4R33YqnM///ve/E9EC+QmZK+FRYjD79a9/LVXYb7/9ku6ee+4JN954YyKmqSQGx9auEvzPf/6T8ONx
Wb4bDzzwQN3PP/7xj8D5RB0rNzneejdV1flDPM93mHO39F2EzGQM6623Xr0f9gfd7373u7qOTLN9w0bHvnQcua/Ar84v7PnOomMF
aCe/PTxSrO9hq9/VRucKY3r44YfTbyQTB2CHvYsj4AjUEbCcCkrLrVCnjTpri50t2zy2EulVtqn1Ib3tHx3t5UMpetuWfC/JCSFr
kHdAQzF+5Eu2tmNsbNnmqUOszvaHXmXbj2UEVY8f5a0/9HkZXdtCIMaPNQHJNttsE2aZZZZw6623hoMOOqhtX8NDAzubx8WLGRSW
XxN0tSLMIEF4Pfnkk62Yu40j4Ag4Ao6AI+AIdIgAq7E/++yztLKcG0jJPPPMExZaaKFUfOSRRxLJwiNOd911VyIupptuunSzfdRR
R6WVSxgedthh4aSTTgpjjjlmmsh78MEHE9EByQNJo/Z//etf0+omVrNfccUV6f1WtF977bXTI1T4JA6aYYYZ0mOA1NGfHmmEUPrz
n/+cxg2Rw0TcTjvtVCfHINfo68gjjwxjjz12fYUKfnK5/fbbw8477xwef/zxRApBcJ1yyinhhBNOSKat9sWYJ5988kT0QCRB6kw0
0URpH3DEqjkwZTyQUYyP1TMIxAI4QLLx2B8EC/W87wvBjrLII27uKTNhisgfj6TShjjyv//9b9h8880T0QO5ONtsswVwJy5DIIDY
t+eeey5MO+206RE7cKySEqb33ntvWp30z3/+M0B2sXoJMvP8888PkKXsL6QOMvvssyd8GrXBrt1+bJvSMaC+0TGGfGqEE+QjxCTH
lhj9gw8+SMeLfe5ERJYxwQ0+HC/FzZBrHNc333yz7vqdd95JOsgsHjOefvrpU934449fP59kjG8eQeTRWQimXXbZJVWB+fbbb5/6
GTx4cPoucq5AYiGl84fjxjgYD8e19F2cc845U388BqtJamJ42kBeW2m2b9jq2JeOI8Q2fiGmEH63IPQYGysmO/nt0X7z/Wrlu9rs
XMEP3y9+IzlWPLljCbo0cP9wBEZeBCxvUrsw1LAQ/0LJ6lVWu7yu1rrxJ23UzvqRjtboKStVHan0MdvHD7okOeGljqhUnlR5OVVH
2CkvG3SI9EqpV15pMuz5KPVDlfRqb0GXTnY9rlJS6sPWt5TnQsfsDIEBM5qQQjxCQODAj6Wk0WwYMzTM1LC0ed555w0//elPU6Co
tq3M6jAjy0wEMz9cFC3Z1OpsRdVsnp1B4d0gzHCyceEiaGO2mBma2267rTiDxH4we4gNF36EVWCU2W9Es0L5bG4j3FJD/3AEHAFH
wBFwBEZiBCA8EN1IWyikk43qWBHCKgzdUPOIFkSRVvDsvvvuYa211koEEiuKIK8kvA+M9xdhy3V8qaWWSjex3BhutdVWaZU7thBQ
TJhxo4vwSgRiJPrR+494Gfof//jH8Nvf/jbpRSakBvGD8fG4Jjf2rDw57rjj6ptWhHEDTSzCY2X4OiuucGPs3PC30xePhEIi7LDD
Dqn7//u//wus8mBlE8LrKrgpn2yyyVJZHxCBxD8IRBGruXjBeydCDMixAFvIMOIs3r0EoQNZM+qoowZeS8GqE+IohElX+gUn3rPV
THJMiUHBiycVNLHJ8YHYY39JER6LZZUUx6Gqje271X5sm9IxoL7RMYbMbYQTJAwy7rjjpnORVXas0oIkzAXShxVDWpWY10Ow8Kjw
D37wg7TCcfnll08m+Xmbt1OZVZMcSwRSE3wnnXTSVOaDlX0cS+Juzl+OMySpMGdskMDcZ/A95J1tnH8Se/5AmlkpfRe5d2GVJ8K9
xpdffhnuvvvudE/Tn3eJlY4jqx8h+VgxCo6QmAir1ZBOfntSw56PVr6rzc4ViEvGxnf9yiuvTCS2Jg1sX553BEZSBOBOxK3At5BH
rL6mqemkl05tVSaVD/IlbqaqHr022pK37ZW37XMb2iUZTZkGqRxiQl6Oldp6uSl1qLaQbKpX2zyVH6XU2w29+pcv2aoOvWxsXVt5
Ap+xxhorzVBstNFGKfhjxufAAw+svyRWs2HMhEKEMXPADBovgacNQQQXYN6NwEwngSUEELOFzPRAYHHh48JKAElAxiwEM3ua3WBG
lh9lLsIEQQQj6DRbgV1XV1eareBiXRLN5kHgESRqNo9ZGIIJfBEg8N4KAkrIKgJd9mfhhRdOS/l5BJKLLLModjYXoox/ieFiihBA
45PZE0SzQlzImcUEi2a4pYb+4Qg4Ao6AI+AIjMQIsHID0cvqLRR6XGrGGWesq4lbiAcQbrARyBWu0XoMkEkqK6w24dqP8DJ0ru8S
ruMQUqwuInaQ2Lx0pKw60Yo0EXK8HwuhHyvEFhJu7iGhJJBtbCLziB0QCCLiI4TYotW+ZpppptRGeLLCqhWBlCDmglDhReRIvjqm
FT/YQIgQiyE8OYBwXIgdrYATMRTC+1gR3pFG/8IjKQsfFlPhzQooPZ5Jk0Y+Wm3TST9Vx0DjKR1jYmKkCif+ZAASB0KHDXz5AwXi
9FxY3cREK98D4vFcIN441mys6tMKPghC/sGzv6LvKRPmrFhiNRqEljDX94TVanyPOfe0SpC+7fnT6lggOiHZIG0hzIjfl1tuuXQ+
t+ojtysdR8hYJssh2++88846ScwjuZ3+9uT9Niu3+p0CB5HHfL+4H3FxBByBXgiId+GiT15CWZt0NlUdbchbUblUZ+2Uz/tFLx+y
ydNifSPCyw5GHVonVke+ZJ8PQjZqSz0+2WwdZUuMxWKSvH+1oVI+SW0+Nez0gx9EZhy50LEkmA2ZZJJJwsEHH5wCRM3MMIPGTAY/
nswgcoHkn3+0vJcl9ASSzO5BenEh43l/LqzMujG7xwopSCYCP/sSWi7MPB5AwMuFiosJ7exsBUvhudAzu1T68dZsHn1ywcM/ARyP
BlhhFpWAgA0/kGx6fJMZpKeeeioFmczmtvuSe2YEWamGMEPKPpRwgyh0cQQcAUfAEXAERnYEuLnkOsxKEFaG6LoLAcV7gxDeXSR5
//33w7vvvptumPUYE7EHN9HENNxga5UH12AeOWLCThNUTMBZ4d08TMYRG7BSHeJEqzWsnSa8IGaIN5j4wicrXETedHV12Sb1iUOU
EAysIJNoFT1t2Fdu/FnlIRwmnnjiNJ5W+5LfdlOwow+INfBmDBAnVliZhehRN/Avif03TWFBfAfGCMeCY8K+EUOy3xxDHnlklb78
l3xLZ/uAcOTY4V8ED8fF2qid0lbbWB+ttlEfedroGDfDCexZrcOELDExTxKwOpCVhzmxyzuyIJJ4j1tJ7EoukSfY8bgfhBHnNgKB
A+HLd6XqWOv7kBo0+WAfOU58Txgb5xrfY/bNks8W80Yubd+Qs/hn5RU4IaWX6escbmXfqvqG3ILwAn9WKvIoIyvdIBg7+e2p6qdK
3+xcEcnNsdXx029klU/XOwIjEQLiX76K+2w5F5snQGCTjnwueT22sse2VJaetqwuy4U21FnfskGXSy+7EuGlRnJc5QA7a5vb5WX5
y9vVooSatfyRYg/pJVF7EWGqly1lRHbyVdP245OXhTLryFJZ3ncBGcWPJSQVP+iamSnNoHHhgFximS9BE8JKLi2T5l1YSLNZHc2m
sAILUouLGRcQBZEDOVtBYMcLOXmRK4ERAYLGngbbj49OZgT70Z03dQQcAUfAEXAERmgEuMnlesxjRGxMRkFQ/SOuZoG84r1a3FQq
HuDxP971xWp0bBHeQcoNLY+sMQnHI42s6BKpwmoYVo+URKvCWIXD+z510yxb3ZAzqcd4iBn0GCQTefStl7nTf5Vo9Utejy8mFnm1
AxOFvAwcYoN+WL3SSV95H43K4MYqIiYHN48TihBxECBWtGqMlftgoMlRa5PnIWTwxXHklRm8Q4w+8M0jd+AGcXDMMcekmJMbc+LJ
doQJUmHHkwAcQ0hTfGvlVO5vWLWx/TY6xvxJVCOceKKCc5rVRYwdHFn5x0rAXPBTNaHKaklIIWJsCGG+YwjvimPiGxyZ6IbkYmUW
5Oz3v//9NAls+9GjlLxuhMlixt9M+F5AtnGsOcd59xXEJ/cfxOStSum7SFuIKHzzfWe/Bg8e3MclpGWzfevTKFNwTrP/ehyXF/Mj
nf72ZO6bFpt9p7hX4pjx/eS7DLZ8/1wcAUcgIQB3AtlEyiZuJWZTOSeiqLc2JTu1wR8ie/WFTnWqz/umDfxPPjb0ua3K6gefvQil
pIgfGMio5Eh2pLLVQNWJ6mxZ5JXaYKN6UuXVd+6Deul6svVxqk595HaybztlNRP/wEIgxw8lq5P0gkNmCphp5CKBMIPGRYqNH1BW
cjGjyiOR2BFsIBBnvAOCC2tXV1fSKVCtmtXJZ1xTo/ihv5DWbAX6/s5WECyz/BnhsUwukJr5TcqeDzuDZGeGqK6a8bKzU41ws/14
3hFwBBwBR8ARGJkRYLU4sQjXfFaIc/PNi+chYriptjECNpBX3EBDVkGIaWU1jwLyTh/iFEguCBBuyFk1Jh9KhTcvmyeWgVTg3UJ6
TFL1tOVl9bz4npXmCP2sssoqaVUWJA4kAiu8GQuS95GUFR+MF4KO/YUYYiUMjzrqn/La7UtxiMagtNS9bMGAF9VzAw+xAvmGqC1j
hETixeUQSnoMMfcpe/S8HuKs+PqIWWedNcWEvPIBsobV/DxFwPteWaEEdhxviARsEY0rFXo+rG/pmVzlcVTiOnBibKwg4t1SErVT
2qyN7NSetN02Gr98NTrGzXCCDOaVH5CD/LkB8TTvZYNEa0eYzEZYTSeyi7JIWr33i/OY1Uq8o4qnLiBZEO0L74fiO8EKIt6jR/wv
0X6rTEo78ONfE1nJyf0BMT2PZfJyeCvqQ7q8XPouYgvhJeHdXYw/F/putm95f9ofq1df6PgNkHTy26O2pX5UpxSbZucKv2O8B5BJ
fJ5g4fdPpJzdB/n01BEYiRAQ/6IUbkV5YFBeKTpsEGtLvS2Lm0GvtqonVR4ySza5D9lEk7oNefSIUvJqS74u1kBK6WwD5alTXvak
alPKq45Um+wAAX+kqmPFl9qgz+uiKmAjvWxK6aB4wbmCBp0K79hihgVyhwsyK614pxXBIoEHs3kQWwRe/HMPM475DBp12LCKi0CD
gIOlyiz7hRiinkcL119//eQXQow+WZbNX4EzK8NLSwm4EP51hfFAmDE+gi+CLC74draC2Qv+RjsXXnzPLCGzpHqkkb/4JkAgcIDc
48KEXwIsglVmzZjhQkiZ8YKw4l9s2GfGxyo43i9BsAAuEIJc+CACuaCwEg7yTP/i1Ay3fNxedgQcAUfAEXAERmQEWPVdWnnSzj7x
6gOur1yDrfDIH9dtVnlwfSUuYNKqdHPL6hFWqUCsaMLK+irluXGHkKm6MYRUoc7WQ7gx2Uc/AyHETNzUlvZpoPuy491rr73SKydY
HUQsR1zEY53gbUkJHjtEwKkdYTU9K8N4r1MuxHus+rIkTG7TShnsiPnaWTE0rNrY8Tc6xo1w4nFQzjUeO7TnoPU9UHmOFfE3j+s2
6ovvhMiaVvtmgpmVaHx3OxX7XeSchJzjjyMQ4nMRpyX/re5bqW0ruk5+e1rxm9s0Olew5feMp29cHAFHIBIv3/veWhGHV+L2ddwg
n+wGV4OeNNerrDpSbdQpb9OoTn5IpYf7UR49orLqatraJ3US8rlNr3Lp1zR3gDMasVmR81wvm1wve1LIKUR9yZY016mdtVFbdNJL
RzpgQmAF8cQ7vPQuLpwzo6N/INTMFnYQRQjElvLMpDHTw8vkeR8DgRDvr+JxA4RZHYInZnVYDcasDjOJVqouqJqtYJk1sxXMWkAu
8chBVRvplaofLsosAyd4Yxy8T4OLARdH3vvFEmVmuphBYqaLGShmcyG8eLyT1XDM8PLye2aQaKc+lKov0ma4WVvPOwKOgCPgCDgC
jkBIq61awYFHd6qEm2nih3ak2c1h6cYeMm2gyC7GyvuXqmSg+7L9sGKLlVK8P1XCJKd95xj6doku+WpEZrHCi62/0gi7Kt/Dqo3t
v1GfjXAibu0vmWzH0SgP4dponGpb+k6oriq1/+pYZdNMb/vdPz4GrfsX3sPbiOzCb6v71mwMVfWd/PZU+Wqkb3Su0K7Z71kj317n
CHwHEYBvEQdjd89yM9YGPYSWFWtr9eTF5+Q+SnrZk1qeJ9fT1ortv1dd7oRG1lj1aqSy0ryTkl7kluooK69Uq7Pwp3rqcr3KsrHl
Un66SDTV3tCI534Ksy5srGJi6W9JGs2GMasBGVR1kezvrM6wnq2wM0jCgplnZqZKs6+yKaWNcCvZu84RcAQcAUfAERjREBiIFV5V
+8yKLggZ4hNWWrsMLAL8Yx/vDuPVE7yzi5eBV8WCA9uze3MEOkeAR6CJzXm6wv65RecevaUj4Ah81xCIC1PWjPv0Sty0KosVXVrt
BQ+klVyqV5k6W698VNd9yUY6myoP74NPK3mZOnxVia3DX71MoUpkWLJBp3ra5zaqV51sRVQxAOWpUx575UkRPeIoPfb2kUZbxsZu
/X6kkQG4OAKOgCPgCDgCjoAj0F8Ehibh1d+xeXtHwBFwBBwBR8ARGPkQyAiv0uOLOdGFDVJFfFEH3yM78pbAEhll9VYn7kh+qEOH
yK5WGlK2bairl0UqqYEq6wY9FbYT2ead2bayUWrbkxd5pXqBqHLev/Sk1CHqX+WadshnlX6IheccAUfAEXAEHAFHwBFwBBwBR8AR
cAQcAUfAERg5EYA3KXEnJR0IWb3ylu/BJi9jx4aezfI/qovqoqiPUqXa2v7UT7IvEV4aBAZyrkYqy4ay1SWn2Qe2iFLs7Q5Sl49D
DKDV01590QaxZfmv1QzpT2VPHQFHwBFwBBwBR8ARcAQcAUfAEXAEHAFHwBFwBGoIwKM041+wsXxLXsaT6pWik0gHf6ONOvLWVyP+
B7sS/yPfeYr/PkRTUpoPNZJKQFDOB6eybJWizweW74j6kZ1S2x/+8rLaUac25F0cAUfAEXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAE
GiMgLiXnW2wZG/Ev5G1Z3uVHqdXTVpv0SmVv+6NO/cnOltW/2sqGtK6z/9KoBjLAWd0QZRTKVmfbqL7ULtfZsvxZXyLEpLM29IOg
kz4p/MMRcAQcAUfAEXAEHIHvEgL/+9//wmuvvdZrl/iHxap/IbvwwgvTP0VPM800vdrcfvvtYYoppggzzzxzL/2wKrAP7IsVXvrO
mEZkef7558Obb74ZllhiiRF5N3zsjoAj4Ag4AiMvAuJmbCo0xLeQUg9Po3dzYYM+J6lKOmwR+bN92bz6qVn3/rRtVVNlj88klvCq
K2NNnpdzGqnOOkensrWVfa6jrE028oEe0ER6UY9YH9hqHNTZvLWjzsURcAQcAUfAEXAEHIEREgH+HXCDDTYIq6yySn3866+/fvrX
tbrCZPi3xi+++MJoatkbbrghLLDAAt8a4XXFFVeEDz74IDzwwANhvPHGC7PMMkuYddZZ0771GWyF4thjj01k3nzzzVdhMezVTz/9
dLjnnnuc8Br20HuPjoAj4Ag4AgODgPiXKh5F3ItSehX/Qko7pfA4qovZXiI76mWjdkptA9mjk73GKPtSan30IZVsZakD1ds6dOpY
KbrSoNAj1FkwaKeNepunLF/K5/3kZewGTL7++uvw5JNPpr/7/vjjjwfE73XXXRf4t6ZOhBnSP//5z+Grr77qpPmAtrnyyivDRRdd
VPTJXyG//PLLfeq6u7vDM888Ex588ME+s719jEcABbPWF198cVsjBbN///vfbbVxY0fAEXAEHIGRE4HJJpss7L///vXtRz/6UTjs
sMPCpZdemgCB4FphhRUCZNcjjzwSPv/886QnVlhsscXCmmuuGd544406eBA06AYPHhxOP/30pCfWWW655cLuu+8eFllkkbDvvvsG
rtfI2WefHZZZZpmw9NJL16932O+9997JdpNNNqnHNC+++GI455xzUjv7scMOO6TxL7jggmHVVVdNeYi80ljYnx133DEsuuiiYa21
1govvPBCOO2008Kpp54attpqq3D++edb1/U8cdFee+2VxvTTn/40PP7442m/f/aznyWbZ599Nqy44orhm2++CR9++GFYd911Q6P9
Lo0NRzfffHPyw6ouVs7lgs/ll18+YQjJ+Mtf/jJ89tlnyezuu+9Ox+onP/lJwg/bTsaQ9+llR8ARcAQcAUegHwiITxHvorTKpext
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
bkV6q/O6I+AIOAKOgCPgCDgCjoAj4Ag4Ao6AI+AIOAKOQIEA3InlW8StWL2wQie9dOqrNqViUMc/lyo7eh30oW77q2775z70S5IT
XtLbkoAKqhK7nYT1ly3X0VcT0eQULy/L+uKjA7vGVyzbp57N+nndEXAEHAFHwBFwBBwBR8ARcAQcAUfAEXAEHAFHoDXnIp4GXBpx
LLLbPsJTnE2ZTT62FO9j/RVfsaw/9VJ9PcKL4AqqYDaIJiGdnYytqy+lYlqdHUOxKBv5Yrc+1BHpVU/KOXmZMWNGeO6558JDDz0U
3nnnnTkJVet7xx13hDfeeKPWbktl2rRp4YILLgjM678tN910U7j22mtLp3HfffeFV155ZTYbP7f64osvhieffDJwLvO68DPz1113
XZtOA8w+/PDDNvVxZ0fAEXAEHAFHwBFwBBwBR8ARcAQcAUdgLiMA/wI3xGo6cTIMYeuWZ8Em/oW6xOpUtzGo5236osPf2tAj0ile
oS1eG+rKCC86aTDV86B2UPlKZ31tXXYbE52dAzZEMdVGp/74U+dQLLVVRlOyUc6RvP/+++GHP/xhuOqqq8KDDz4Y/ud//ifcdddd
bY4JKXLSSSfV+l1//fUBXbPCmMwBmT59epgyZUoqm+3/cfgxpyuvvDIMGDCgNPyf//zn0KGDfQtDIg3333//cPnll4dbbrklfO97
30sxSgPMJWWO/VwKWwvDezF58uRau5nKJZdcEt57771mXN3HEXAEHAFHwBFwBBwBR8ARcAQcAUfAEfi4ELD8S+sv8LO4GTu25V2k
Vwy1tf87ehvT+skmnfUjDuOI/6EtO3rEziO3JYdO6bX1izqj1QB23yzrLV8Fp0SnUpOjLWLL9rF+qhOfOqLxVUpn7dTV1hjyo5wj
IbML0uv73/9+6NixY3j33XfDW2+9Fe68887w73//Oxx22GEp/tFHHx2233775HPhhRfW/Hbbbbew3XbbJWIHguPhhx8O5513XuoD
6XXssceGXr16hZ/97Gdh8cUXD+PHjw/HH398yoBaa621Uvynn3466WbOnBn+85//hMMPPzzcdttt4Vvf+lbK8oJIu/fee0Pv3r3D
oYceGpZddtlW53zkkUeG/v37h5tvvjmVP/jBD8LSSy8dLr744pS59tRTT4X99tsvrLTSSuHXv/51Gnu55ZZL4yy44IJpTrn++eef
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
PP5Z35//8M+/9L95HIR918PnPw6//sH/4un/W/ZDH3+Y/ov4YXp+lP2n/+/f1D1ejf+Px+1/HN5e89t/9H99+wriF/7xb3h8d9/z
8N0/7msefzz9Mx+/nvj5Dz/ir/3fH5/f/vDw+Bte/5+v+N88n4/z/wPjm/+hebJPPc/+Fn3bf/UrHn+767c+/Pj/93//WPf4L3k/
+X91+9rld/yo/+rhMx+/6veFf+zx7o8Dpu94jH/343mf/N3f9bY/TW7tvbfvw+737Xmfb338OuJH/vJ/+/BFf+h/+3jepzx8+5f/
ijfFj73fvJ/bQOrxjqxv/a+//uHz/8pvffhhjz9q//CDPvPhW3/a/+4W/y4GiY9fV/yOx2Egl/uexwHYJ/FpOZncVI/fFn38euWn
Pn4K7Iv+8GPd47/c/o9f9gtvA8Wnvv/dwxf//cf/D+qnP/6W11f/xlvFvfgNwMX93hyTiUAEIhCBCPxnIcDv9fAJi9/yW37L7Qee
ucS3fMu3PPzG3/gbbwMJBgS7+A/a/Q0cc3ySgv8QdfFpKIYbfLWRT9fwJ/N92qd92u0/gL/u677u9ikPPuHjV5Gs+1j7W3fP8rU+
hnh8nY7/sOXrTvwJgZzL/Rh4vXY/+vIf1gz5/JQXXxnk0yV8ooeBxK5791/Nx+rzFTmGA3zShIVlkMDQZodufBWVYd7H8lW9j/Uu
p/59f/3w1xK/+cVvMvE1RoYYP+Nn/Izb/fcH3e/99XOed+4/yPlnzcez/6D34wfR+euNP4XUr+jteffy9/rz19kH4bdnrP+x8rl3
v+155fN++eTW/smr6PhrlL9P+FH63/t7f+/t70EGoPxzhU93sfjTYqnna8H8/cnfX9ybfybx1zl/yMWXf/mX34ZODNO+9mu/9jbQ
3cHardHFC39/8Pe4vy3G3x9f+ZVfeaF8+ir31d8/3I87wYY78/cZ/0zgn1+tCETgHQL+Bz9zlMevPz3PdFa4Mxb07I1pV29PYqvH
5wxj5FnGn3bvvu4ZaFln7Hn/KU/5F68mPRhroxWaJ2Z+a42ZJ+ewizemj2616FnErvptDJ17/HNd9T01r+75FNJH/5f/z1c1DHEe
Hh9/w+ujX/t/ug2M+Dqd66M/6/+i+/CvP//pe+dPgU96+B8ehzqf9FN+1eMb/p+ePmX0mODri9/+o//ntx+59yt+zw0eHX6Enof1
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
8T/+8At/4S98oO5bvuVbbr1+2k/7aVelz7G///f//m0o9qN/9I9++JN/8k8+fPVXf/XDT/pJP+k5nxOBCEQgAhGIQAQiEIEIRCAC
EYhABA4Czk2Ypegrca6DZe28BZ/HnBYdy7017rHMenaP/ux17k8N+132e45dDbyuLkPBeaFT99z00TFnzP35xuhJzouZV0+9uXvD
L/Krx3evpc/Hvf7Df/gPD9/4jd/48NN/+k9/8ZWCf/Nv/s1t/8//+T9/+JzP+ZyHn/tzf+7DD//hP/zhr/yVv3LTftmXfdnD93zP
9zz81t/6Wx/4rY2PfOQjD3/jb/yN2/Mpn/IpD1/1VV/18BN+wk+4fQrs7/ydv/Pwa3/tr334IT/kh9yGX3/1r/7Vhy//8i9/+FN/
6k89cP7f/Jt/8+En/+Sf/PCP/tE/evgLf+EvPPBpsC/6oi+6DdI++ZM/+eHP/bk/9/Czf/bPfviSL/mS25CMugZeH/f/ySuMQAQi
EIEIRCACEYhABCIQgQj8l07A+YlzF+w5Y4EBOnPsd5kz5v6qpzG0e85VfGP2PmOcxdq457/4BNWT7N03gfi54I1/taeeQ3zYs3Z/
1plzmLX5p+qn1zPO3rU+/ZhIYj9h66//9b/+8Bmf8Rm3YdI25ZNUDJt+yS/5JQ+f+qmf+vAX/+JfvKU/7dM+7eFf/It/cfP/9b/+
18/2277t226fwuLTXgy7qOdrkt/+7d/+8EN/6A+9DbsQf+7nfu7Dv/pX/+rh8z7v8x6+4iu+4jZM+/k//+ffBl9/5I/8kdvg7Bf9
ol90+/rj3/27f/fhu77rux7+3b/7d7dPhFHPJ8PYE29FIAIRiEAEIhCBCEQgAhGIQAQiEIELAvuJLmYrPs5U7u1p5TxntcbIU2uO
vbmd/1zNb6zDnmtj9sOe8VvdvU94eamz0MM2rr8HoDOOvzl8H3IstC7fvHvt9tjeAOJ92FPd9rTHx2wZGjHw+qW/9Je+qOVriP/0
n/7Th1/8i3/xbUD1837ez3v47u/+7pvmK7/yKx/+6B/9o7eBFJ/E+kE/6Afdvs7I73OhoY7FJ7f+2T/7Z7cYgzPXD/gBP+D2yTCG
aHzii0+DfeZnfuYDAzM+MfZTf+pPfUDzK37Fr7j1ZbjFsocWbSsCEYhABCIQgQhEIAIRiEAEIhCBCFwQ2PnLvRmK8xesA7KdvxDf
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
Nd7bLW5xi91//ud/7p7whCdE9d7lfq199KMfvbvzne982D/lKU/Z/e3f/u1ggG5r/eu//uvuhV/4hXe3ve1tDxK4P/nJT97d+973
HrlD4tSZ7+dFX/RFD38Ga/e/Vv/3f//3uzvc4Q67l3/5lx/pJz3pSTuY5OK+ef//+I//eAjzWX3FV3zFsX/sYx+748/DRa8XeqEX
GttHPepR47Pzmq/5muNzroZ7n89+5jOfufvnf/5nJcPe8pa33N31rnc9il20ecYznrHjc8dngs/GvOjPn+kd73jHQ2rrM3AQ3ADH
vx5e/dVf/ehzufV5vQGtKy2BEiiBG0qAv6nw4aLrF585CyvjGTO+V52f3RBXj48+98Ryn3nimcMn71K7psnY0Ds4sni2NPMi50Ee
kjF8lrnUGsfm0AsNlzGssbTEvYwvobHcpyXB/jZf/MVf/L5D1ZcSKIESKIESKIESeD4S4B/cGerc0PWDP/iDuy//8i/f8Q/of/7n
f777lm/5lt0rvdIrjWHJr/7qr47hwn3ve98b2va5on/Qgx60+4M/+IPdm7/5mx/1/5Vf+ZXdN3zDN+xOTk523/d93zcGdq/2aq+2
Y8jzwR/8wbt/+7d/2/3u7/7u7gEPeMCo/Z//+Z/dh33Yh+0YqjDs+M7v/M7d273d243h0C//8i/vvuRLvmQM+n7hF35hxxBl6/0z
0Pjoj/7oHcOz7//+79/993//9xgKPe1pTxv9GWpwfc/3fM/ocZvb3Obovt387M/+7O4rv/Ird9wX7+NVXuVVxsCI2o/8yI8c7+Ov
/uqvxnt7y7d8y90//dM/7X7qp35q9+AHP3j3ZV/2ZWNo9zd/8ze7e93rXuP9fPqnf/ru27/923dv8iZvMoZIvA/6s37+53/+8J4Y
mvEeGCQ9/vGP333RF33R7mu/9mt3L/7iL7577dd+7d1Tn/rU8f4e8YhHjGHRd3zHd+zud7/77Xgff/RHf7RjsMUFfz439OA+GNww
WOL+P/ZjP3b37//+72Mo+AM/8AO7d3iHd9gxPHLx5/l5n/d5O4ZMv/Ebv7F74AMfuHuLt3iL3e///u/vfvM3f3P0oyf39vZv//Y7
hpEf8iEfsoMxcYaWDkDf7d3ebdwzcS44MsRd/n59fG64r2/8xm8cf0YM17bOZuj3Qz/0Q4ezf/RHf3T327/927v3fu/39rYvtAwo
P/ETP3F8hqj7wz/8w/GeLOI9ftRHfdSOIdzbvu3bjvDWZ8CaK7UMWvnrmT9nPk/f9V3fNYZqDHu3Pq9X2ru6EiiBErihBJb/P/2p
pYZ/e+GwaMsyECOX+dlnzxzG+OKO5Z7clSx0Xurt4V57pT3VH2wWepjW4ZOWwRn/z6jFv9Xpxb+O4+Jf37zw6fUii33R5Xqx04u/
+3vJ5eLvMvhXb1wvfXrdYbF3Wq6XW647Lxf/Wumuy3Xdcr3icr3Scr3ycr3qcr3acr3Gcr3mcr3Wcr3z8jdWXSVQAiVQAiVQAiXw
fCewPPl0g+9heQro5I3f+I1PluHBofbP/uzPTpaBw9gvg5qTj//4jz95m7d5m5P/9//+38lP/MRPjPjyD9Inn/zJn3zyBm/wBifv
8i7vcrI8ATTif/zHf3zyzu/8zkO7DJ5GbBkGnSwDqpNP+qRPOnnHd3zHk6/6qq86Wf7h/tDnrd7qrU6WYdvJMmQ4WYZTJ6//+q9/
8pmf+Zkny5NBQ7MMqk7e+q3fetwn8WU4MuL5sgxcTpbhzQgtQ62TD/qgDxr+D//wD58sg5KD9N3f/d1PlqHeyTLEOvmt3/qtQ3wZ
lJwsw6Ox5/xlQHbyyEc+8oT3uTyhddDNDmx+/dd/fYSXYcrJ8nTWyfJE3Mkv/dIvnXzKp3zKQb4MXE4+4zM+47CfnWWgdrI8kTPC
v/d7v3fyoR/6ocP/nd/5nZNloHaQw3YZWhz2yyBp8DoEFufHfuzHxr3znpYnukYK/rwfFve3PHE0GCxPpp18xVd8xYgvA6aTZQB0
8tVf/dUny2BqxJahz8kyKDvhnH/5l38ZPJbB1Mjxnpah0vCXQdjJz/zMz5w85jGPOTFPgn2e+0Zv9Ebj3FF0+sL5y7Bw7JYB28nr
vu7rnvCZycV9vf/7v/8I8ecHS3gtA82DbBn0nLzZm73Z+PNaBm+HOJ8jPgcu3t8yDBzbKzmbzxX3LUv7XGT5LC1PRw7JMog+WQaR
gzuB5em0kzd90zc9WQar468J+2x9Bsxjv/d7v/dkGfqO0DKsXf1MLQPAk3d913cdf00tA7Xx57EMCUfN1ud1JPtSAiVQAs8FAsxM
luvep9e9Fstc5VWWixnL3ZeLmQuzF2YwPH7MTIbZDI9qM6t5meW6/XLdbrmY4/D4MbMdrhdfLuY+XMyAmAcxF+JiRuTMyPkR86T5
Ygbl3Ml51GwXyWGROywaz0sBEzT91BAzZ579ZStrso435DLuGbwxl/XE8Lnw1bJnqbPXPtrXEiiBEiiBEiiBErjKCPAVQL7ylE+G
8WQPX4fiiTEWX9f7yZ/8yfH0Ek9LLQOy8RU7vuLGkyo8BcaTYTwltAykdl/3dV+3u+6663bLgGK3DI/G17l40ocnoZZh1+5P//RP
d8vgbPce7/Eeuz/5kz8ZdTwltAwxxtND3/Zt37b77M/+7N0yuNm97/u+73j65+u//ut3PLHFkz08OTSvZZA2Qsvfq497XQYfY8+T
UHzF0XWPe9xjPB3F1wb96hxPTvF+4cB74mtm3CtfReTJpG/91m/dLYM9WxzZ7M+TRHwNcBm27F7mZV5mtwx6xpNfPM20DLF2L/3S
/LvW84un0PhannnvESWsf/qnf3o85cXTY3e7293GfZ7vchaB+7y4H55k46t/PLHGWgZYu9d7vdcbT3KxXwaamN0ytByWF74WyZ8d
T2Xx5BBfaYQHaxkkDssL/HiiiCfZYLYMlXY8icZngq/QfdM3fdP4iugyiDlwt/gDP/ADdx/3cR83vm7JV0CXQer42qJ5LJ+JZYA4
Qjyttwxld+/1Xu81niR7n/d5n/G542k0PrPv9E7vNJ5sgiP3w1calwHoqOUJL54i44k+1mVn83ni6TPqeXruStd97nOfg5S/dngC
7eY33/9jB3998H7zr7mLPgOHRovD5/BjPuZjxtN7PNnHE2/zWgZq4zPMk2N8/ZOLv5Ze5EVeZHz2/eshP6989bWrBEqgBJ6LBJid
+JVG5yseZ849lpkLV65ZRz8WcZb61Jkzz16dMf7Heb43NLPWfdaPgRGNciFQtNZoTeuNegiauXb//yL7uP3VY/XNzT3IGzt1D/dp
zjNmnfraEiiBEiiBEiiBErhqCPCVJ3/zyZvmH8z5h2R/C2l5umv8dhFfD+PrbHwt6uVe7uXG700xiOI3rhg+8PUsBh/87tfyhNMY
lPA7WCzOYMDFYIt/aGewwQCHQRBfJWTxdUNiP/7jPz6+arg8gTWGRvzDOIOf29/+9qPHEG+8fPd3f/f4ytv7vd/7DQW/H5Vfn8v3
hYCvNH7ap33a+AoYv1vF1+QYqHzIMlhbnq4agxsGC6yf+7mf233qp37quPjaIWurPwMPvva3PFE2hiX05muCrK/5mq859OHrk3MP
7lf2/HYWQ8lXfdVXHQM/hnMMqm7oYkjyBV/wBWPQ8uEf/uFjIMdg77LF0I+vLvJ1UL7+By++ojcvBmqwgRl/BnwlNNftbne78efH
VzD5zOXia6owYEDFMIaBFHsXXwfkM+nQkQEWQy3uiXuBIZ89+r7hG77h+Hol98yfNV/ldPFbdHzVc3lKbrAkftnZfJWRPwuYrS0+
vx/xER+xlhoxhrs/8iM/svvCL/zCsWcwzMCRr17muugzkDqGvsuTdbv3fM/3HF95ZQA9Lz7D/DW4PNU2/pria618FZU1nzP/9TD3
6r4ESqAEbgQCzl+0zmVsbVxL3PlLasnn3tkMcWvNY/UZZqmZe6hZJAcNPnGWFt9a/MO6kie8vDmKPDAbH5otznxI7vWz1n6ewR4w
atKiIac1t4QOyzMOgTolUAIlUAIlUAIlcLUS4AfqGVDk4qklngZhSMHKwQg+/9DMAIbfkPq1X/u18UQOT9kwbGD5O1U8kcPTYizq
/CF8hl/LV8TGsIHBBAMnnh5icSZ5fqOL3xGb/wE972UUxAvDFgYc3Jc6hnE5IMLnaSUWvxm1fMVr9wEf8AGH34Dyx+59Qoynnnji
iN/oYuAHFxZPx7B4gomePDnFQIWBH0+OcT6/6cWAg6eEGKIxrGLx1JtPz1133XVj+MTvUnE/DHPo5w/l814YajhUgRMDHp4QuiGL
98HvbDGs5Ak5nljiDJ7g4okuB4RzT3gwvPN982fMEI7FIGf5at5gwJNbDCRZ6HkvPE0FN94T78Fr+erkjiGqi9+QY3DKfziAxTCL
gY1PSfF01yd8wico373Wa73Wbvna4xiCcSZPnfE0HZ8pnsZysMh7ZhDmYtDIZ8snxYhfdDa/W7Z8hXDHb2v5dJa9tPyIvU/GGdMu
X+ccTy1+8zd/8+EH/PlM8NnhCTienOMMnoxjALb1GbCflqfbWPRnQOyfjXmG0SyeBmTlwGvr8zqEfSmBEiiB5w4B5y/MV5inOFPR
cio58+xdarAudcbcm9ead8ZjHGsNlqXFt05f7dr+ip7woiFN8hCbYec4MdYc98bsh8aYWiwx41uatXjG8LtKoARKoARKoARK4Kom
4Neb+OoXwxR+uP5Lv/RLd8vvah3eF09eEedrVwxHGHZh+S/+MTzgq4j8QDhP6DDsYqDDj3vzVJODrEOzU4enuvgxbYZaDAAYKPA1
Q/6LdgzP6MWZ5BlmcDFQ4kfM1xZPjPEUDcM7B3XoGJrwlUsGAww/0DG4Yn3WZ33WeC/8eL2Le2ZIx/CMxXtnmMVTV3zlka+QcfHE
GYsfs19+u2oMtX7xF39x9GPYxVNZDHgYzvC+eFLIgSADEvvwxA6DQDR8dZHFkMsfyedrjtwzQzOeNOJriQ6WhvgKXz7ncz5nfJV0
+S20MUxiSEJvmPCk1NbiiT6+Kgg/zucrrP4XB3m66h+Xr8+xGODw1T0Wgz3681lgAMnnifvnCSx6vdiLvdj46ijDThbvh88Six/R
Zzjoe+TpLj5D/ig9Gp78+9zP/dzRk88kQzw+L/zXO/ncMUzkPPoTZ/FnxGeWJ/NyeLV1Nu+Vz/Xnf/7n7+50J37qd33x2eBrkfPi
ybjld9jGAI4/WxeDQb7qyVCUzylPPPJ03EWfAWuxfEb4GjBfM+YzwhNr82JwyF9HDvv48/XPbOvzOvfovgRKoARuRAKXzV84KjXO
bPIWnOdkTJ9a88553NvLODX6arJP9jKOTa31I58JCzw0Cy1Sr7VG7VqciZ15rBPEOabOPL3wM+5eTe7X/Lss/4f6yxzUVQIl8P/Z
exOwWfKqzDOggGJHQSxAgbouICKKILgj0D4oqCyCCzCuuK/j0vY4jtPdj2P3+LjiPmq7ggsiKiIiigKCgCIiyCJuFAiyrwVSQMHE
L+L+vny/c/+R31IFJdY5z80823vOP/LNyMyI80XmbQaagWagGWgGrkgG+O0or1A6yXZwYsxVTFydxBVV/K4TV6VwNQxXuDA44Eog
rtphGMVX1/haFv/LHEKc/wGQQRdXEfG//DFUOHPmzPJbQwyR6MnVTgrreEUOXzFDGOZwxZVXdfE1LK5A4ySf/1mPQRLDNv53vfnH
xm21aIZLz3jGMw6udmGY49CK3w3jSjSGIAwI+JohX61jUMF2cgUSwnCDr10+73nPW7aDOIMLrjDKocUCPnvHYITBBnwwtGDg5kCN
fnwNkEEdV6zxP+dtCc8BV3FxRdQFF1ywfB2NYQi/hwXfDPwY/NzxjndchksMjRAGPgwPGeZU4XHydUyGagyF4JbnAn75HS4GeCPh
+WMIw+NC+AodQya+/sYAjCulsFO4UomvTbLPsE1gGOxxlZfbz2PjijD6Mbhk3/KqM67ygyeucuI3yPgfDhEGWOxn8Kcw0OIKN66E
A8/vvM3/IcKSZj/kuWY72Hd4nGwrg0fW92oorjBjv4CX0do8Xoa54mnO/sCw6TjC/5DJ2lnPQNSrrujBMJWr9R760IcuLbf2gVyP
9Rmy8Rpgf+Drn16xmDjWgguGyVzxxv+OyXBv3/6a9W03A81AM3B5MTB/Nt537nXRfPOrhZfONjd9tDfmQmlXnxyCJufNWGpt5j7W
EUOqT4xeW5I5+h34OFsicIQhZp76ijFvTqyDKjZAmxw2oq0mxie2PpobsaxPX5v8LeeDp9+ZdUsz0Aw0A81AM9AMNANXKAOnHXi5
0QxXOEHPk3RzDAs4wWaQkMLwwa+QGWewxCDCoYzx4+pRT4Y09K3rH7cnv2vEwMLh1lF1DF+42oire/KKoK06ftuKgQJDrxSuaOLq
sMpRYrR5fPRh2FQFPtkOBlanFR4TV0+dZijKEIv1/brqaBvY/vl/2lyGMXUgxvYTS/7Zn5JbhmPwVGtHaxGDK/axur+y/7C/cJXT
ceWkax+370lx+/aBk/biqjz2ewaoVbb214prvxloBpqBy8pAGXgx6GJWw8ApbxkDg5gnl3ly+OLMEUfwkYxnjA/q9LH98DZOPaKf
NcQPfAsJKsZqMQOkjIlHW6MexciZd1iVOGNobgj4OvAyT067anJXm29c4dUDr5mIlmagGWgGmoFmoBm4Yhm4rAOvK3bre/VmoBlo
BpqBZqAZ+I/GwDzwut/8mC6abwyocuDF7AefwRa2A670Mz5DDoZcYsh7I59xfHLMbsSkbx6tkB9J1tlvwTlYyiIXIwYYsUhfDH7G
FnC5c6PU4H2gQnM7wJFHiFuHrmvpgxWHTTx9Yi3NQDPQDDQDzUAz0Aw0A81AM9AMNAPNQDPQDDQDKwPMTXL+Ii91/pLzFez0qdFX
2ydzzGm8EXduY83W/Mce4BVrtvSCy0GThaktNiYR+HXj9MWqidcNy3VZw3XEis/16Fd968hZg93SDDQDzUAz0Aw0A81AM9AMNAPN
QDPQDDQDzUAzsJ8BZyl13lJ95y/ObfTtbh91xsF6M64Wv7WeuFyPGnxrxRzSOXjKhEVqc/jeiI3yuRHW1Q3BF2cPtPGM2QNd4/qJ
sW/G2m4GmoFmoBloBpqBZqAZaAaagWagGWgGmoFmoBnYMcD8xFlMna/oo73tKnd1R8XMZw97O79xO8RWnbXmiFlv7JDeGnhlUdoU
4+fNmNoNx0eyPm3WFms/8MTqZI94in1G2p7gzWdt281AM9AMNAPNQDPQDDQDzUAz0Aw0A81AM9AMXNkZcP6CzllK8pLzGuLOWdBZ
U3HZQ5wYNfHahzrx2GKxEXwk6xK/Zuf7rYEXABfGtiE2UptVH4w15vTJIQy1jImpegGexZmzhhwxfHNqckj112jfNwPNQDPQDDQD
zUAz0Aw0A81AM9AMNAPNQDPQDDg3YbbibYuVnL+IsV5/pOv8hxrr1NaxhlLXS586/ayxdnPglQtiV58GGcvm2qO6rKk2ddbSH8G3
jzn9zGMr4vRbNwPNQDPQDDQDzUAz0Aw0A81AM9AMNAPNQDPQDGwzkPMXUTl/IYafMxds/YoFnzl8MMjoW31gaw+/Gei61i9Nzt7l
GofyW1d4UeBi2QjbZsYPNZyD+uBGD4K6xOCDy5hrENMGh+BnzLolOd/pV5z51s1AM9AMNAPNQDPQDDQDzUAz0Aw0A81AM9AMNAO7
+YqzlOSkzlUqJn2xdV4DRpyYnEWJB6ON1reG7bIPdpXELblcRDANsolFNX1d0rYAAEAASURBVCaevCLGHumDAUvMnsdZv9bZkziS
66+R9d5tyFjbzUAz0Aw0A81AM9AMNAPNQDPQDDQDzUAz0Aw0A+t8JmcszmrgZjRrMaYGl/X4znnEoL3ISSwxbqO5jXE0oq42/qie
+CJuiD6aZtnQBsa2/KwVmzFsas2lndthHrwiFo2oV2+9p85bxttuBpqBZqAZaAaagWagGWgGmoFmoBloBpqBZqAZOMwAg6icozBr
Oc78xS61ljgxxD5pk3MNtOuDUbKOGL6i7bpq84d0DppM2ADfDTWndiPx2UCEOm/4W7WJAYfYA3trfeL2VIPXtq/1xsG0NAPNQDPQ
DDQDzUAz0Aw0A81AM9AMNAPNQDPQDOwYcI6yi6zWaP7CjIVb1hw1fzGvprt90MykzOErxvAzzuyIXN7ADGU08KJZNqcwF6h5sMTq
ZG60AeC8zeaBuF7N1bi+vWmAXeuMo1uagWagGWgGmoFmoBloBpqBZqAZaAaagWagGWgGxgw4ayHLfAXJmDOY0fzF3Fo1vs+e2de4
69k/u2R/87XO+qw7+G7loeDsZHHa4mosN8AcOq/cshYtptpO98yrs9aazLl+xsTV2vabgWagGWgGmoFmoBloBpqBZqAZaAaagWag
GWgGdvMZ5il1prLFDzMYJGu2ao07rFordwM189lLjGukj20va4e40RVe2chBkg8mc9q5gDhi1opDGxOXMWwfoPkRPtezBpxrGkPb
B7ulGWgGmoFmoBloBpqBZqAZaAaagWagGWgGmoFmYGUg5yij+Ys8OYcRryZvDns0g7Fv4qzLPuJGPaytePuMaoZXeCUwm+bGJ4ah
WeLImTdOLYLvbQmEL9Za8mLNWZMYbL/HKc68vnWtm4FmoBloBpqBZqAZuEIYuOlNb3qFrNuLNgPNQDPQDDQDzUAzsMHA6CKoOkdx
vkILbPKpM19rqSFW4/bIeRJYRKx9U2P7TUJ7ZA32gRz14GiWTWx80GA2HDZlTNt6/brhxHPjzauzPm3z1GPbAz9lK56YtpuBZqAZ
aAaagWagGWgGmoFmoBloBpqBZqAZuLIx4GwltXOUjMnLSeYv1ttPTS9s8mLUOV8azZ/AjeZYc/hc2Qd0A9woGmMbt5t5fDcSrZ35
ul7iqLe3NeSxufnAzc2hRapP0LVXRN83A81AM9AMNAPNQDPQDDQDzUAz0Aw0A81AM9AMjBhgruL8hby2cWvSd+6iBpP50fzHPmLV
1llT1zevzj5pkz8Qmx0EipHNLHRhH1Ri7EfMuDhbpy/OXOrMuSZ57eyjTQ2iNr5G+74ZaAaagWagGWgGmoFmoBloBpqBZqAZaAaa
gWYABnJmwhxFP2cq2jImhvkPtnkuUjIHFtsb/kgyv2/92pderpt9E7f3UjAX3mpS4+JzgYrJjUpcbqC2/bImc/ZWZz9tc9a1bgaa
gWagGWgGmoFmoBloBpqBZqAZaAaagWagGdgNjZy/OENxpiJHxDMm3jzaWrWx9BNPj8zZn5i2eHFq82pxh7RXZB0KhjNaiHTGWQDf
hckjLmxcf83u7ombq33wzVlR+9WvOoIXY03rZqAZaAaagWagGWgGmoFmoBloBpqBZqAZaAaagTEDo/mLSOcyaOZIdeZi3h76WW+N
OX0xW7XkrUGDy9q0wR7IvoGXiwl2Af26iPHU1GRd2vbPPuLR5u1nrZo8oja+Rtf7USzzbTcDzUAz0Aw0A81AM9AMNAPNQDPQDDQD
zUAzcGVlgLlJnb/IRc5UwIjLeGLtRSwx1qGVo/Li0K6dsSPtfQMvF3eDcgFy3lgkseKJZ/+MkxtJ9kkbrPVq8+SwjaPN5frgWpqB
ZqAZaAaagWagGWgGmoFmoBloBpqBZqAZaAZWBpyl4GlXTY45izf8Kjl/0XY2k1h7m8PXFkdMHLFct2L1E7/0cSMWZ75LQNrm/fog
/ijvQuKrb3xL27PW6aupT2za5sAmnnhLM9AMNAPNQDPQDDQDzUAz0Aw0A81AM9AMNAPNwMqAcxPnKvJiXG0ezY24MWrEpV3ziXEe
Zcy+1CP2V9tLXeP2WavnexcwkACL0cZpbNyaulEZ10bXuppzDeK5TsbJVT8fLHlk31orou+bgWagGWgGmoFmoBloBpqBZqAZaAaa
gWagGbjyMuDsxDkL2lvOZWSozl8SK2YUI0etPcUYx0f8nx7Tr2uuyN09WDG76GzVgdeh5FnHjcLNJm6gG5K1mbMGXbGZy/q0wYxw
riFWjD66rpe5tpuBZqAZaAaagWagGWgGmoFmoBloBpqBZqAZuLIyUOcozl9qHH5G8xVxmbOHMbU9rFFn3lqwaYNJHPmUYW7fwIvm
tWk2qYvnYuQQ9eqt99ljqz/x0frZx/WzX+bbbgaagWagGWgGmoFmoBloBpqBZqAZaAaagWagGdhm4DjzF6udvziPIZ42fmLsTTzF
eY8xZlNgrSWevmtkntheGQ28LKKRTbMJsVwkc3WD9NVgs78+eddSm8v1xKGVzBMTY751M9AMNAPNQDPQDDQDzUAz0Aw0A81AM9AM
NAPNwLkMMFNBnMUwU/GW85ZRPmczS5Ozd8btTZhY7UfcmP2JKQ7C8M3bG61N7hwZDbwsAKyt3orZPPtRY9wNy3pjiSOf39msOWpy
W+yX6xirtcRbmoFmoBloBpqBZqAZaAaagWagGWgGmoFmoBloBtb5CrMTb3LivEYfLabOX8w5r8laapTME7Nf6hEmsdhgEDU2PdIn
NvwNL0AC1WDrhmaOPDJaBFytxc+YtcQYmlFjf3FqsOawFfLcMpc14lo3A81AM9AMNAPNQDPQDDQDzUAz0Aw0A81AM3BlZyBnL6NZ
Sp2xJF913iI24/TUT9tYzn9qXh/NDbEOzc145rAXySuyjFmIr50LJA6bHDhEvXq7+4pxoypeXMa1rbErcW7WqMmLVRNraQaagWag
GWgGmoFmoBloBpqBZqAZaAaagWagGdgx4MwlZyx1liLGeNW7bqslHg02e4Ow3jgxa8iZV5tzhmWcurTxD0TwQaAYFHLLjQDiYtWu
CyXOnJpabXDYiTefmJoHYwzN40FnbHZbmoFmoBloBpqBZqAZaAaagWagGWgGmoFmoBloBjYYYPbiXCbnKgk3jk4sGOcw2ObQiNr6
NXr4vmJG2LoGHTJ2qOO+gZcbSAG2i1ef5pmri+mrqU+79iav8HteimtYq28evS+XuLabgWagGWgGmoFmoBloBpqBZqAZaAaagWag
GbgyM5AzFH9PfcRHzl+0s5Ya42hy+tiJzficOpARxuSoxr7mxB7o0cALMDcXA4y91aTGrTWupg9iL3H4OdgCYw67iv1y+4yJdQ39
y6Tf9a53Tf/6r/86/eM//uP0b//2b5ep1/ti8Zvf/Obpuc997r+bTf+Xf/mX6SUvecnltj2n7cf+8M///M+X23bY6M///M81D/Sl
l146PfnJT57YFy+rvP71r5/+6q/+6tht3v72t0/PfOYzj40/Cvi85z1veuMb33gU7L2a//e4Te9NAk66T7w3t63XagaagWagGWgG
TsTAO+Zj9Yvm45y8veV1J2qxgJ/809P0qhedvG6r4hUvnKY/+5mt7Dj+hpdP0wv/ZJpe9pz5DCpOfd75tmn6+ydN00ueNccv+7Hh
ePErZ5Rjbo6LrgjJY+7TnmeMziN4LCc91v2Hf/iH6VWvetWJaeCcGQ5PKifdvtqfc5U3vOENNfzvyq/ncy9+8YunJz7xiQtfJ93+
0z4/G4QwS+EWbzILss5YRuVinL/YQ02NuVzDNy7r1a6R9eaM6YPF5uYaxtCLjAZegEfNjFGYmOqTc9Gaw8+cPtthHTEJyO3LPDZC
LwTf2BIY+MZPpN/2trdNv/iLvzj95V/+5TLw+pVf+ZXpBS94wYl6vK+DGU6cZEDC4/21X/u1iTft94Tw5vBP//RPl1vr0/Z7xzve
MXG7rML+xP6l/Mmf/InmgeYNEj5P8wFy0OSscdLtvuSSS6atD8/a+zj+X//1X19hBxJuHwcyv/d7v6c7vbe2qa57sAFXsHHSfeIK
3txevhloBpqBZqAZ2GbgtS+epkf9l2l6/h/ubgyOTirnXf3cs4uT9jiEn09VzrvGoche54VPmKZHfus0/cuzp+nJ/980Pea/r/CL
XzNNP/9F8yDsT6fpab80TY/436fp0st+PLp3W65ESY7VfvVXf/VyfcTHPf7LY+7THpuNziN4MCc91uX85BWveMWJeGDg9DM/8zPL
cO2owsrJSbev9uc8yfOy9+R5aF33JH6ez73lLW+ZfvM3f3O64Q1vOF3lKldZzvPc/uP0PM3zs6cvc5TjzF9y3oKdPu3x66ynxpzf
5JzHWrR5Y/qupW9+nyY3XW25375zA22sTwUxfe3ayTq1efFq4onRhnjISP88wGfFB44rxtzloplSM/T67M/+7OmqV73qcoXXxRdf
vPTm6p7HP/7x05ve9Kbptre97fSZn/mZ00tf+tLlShx24pvf/ObTPe95z+XE+kUvetF04xvfeLrf/e433eAGN1iu1OGEu8Z5gV7n
OtdZ4je96U2XdcGn/P3f//30B3/wB8uL+mM+5mOmT//0T5+e8pSnLFN41r/mNa853eMe95jOnDmzXEnzW7/1W0vuggsumD7v8z5v
uva1rz39+I//+JJnms523v/+91/qRr1ZGw5+4Rd+YXr1q1893eEOd1jWJP60pz1t+ou/+IuFm0/91E+dbn/720+//uu/vmz/Qx/6
0OmLvuiLJq4Qq9tLrcJVS3Lxfu/3ftNnfdZnTTe72c2miy66aHlcXFUH55/0SZ803fnOd7Zs6fvLv/zL09d93dctbxRsC28Un/iJ
n7g8B5/2aZ82Xe1qh3fxpz/96dMznvGM+Y9k757Y3jve8Y4H/TB4Ln/7t397euUrXzl98Ad/8PS5n/u5m7zwRn3eeevuuPW88Wb0
x3/8x8t23epWt5qucY1rLM+Ni3KlGuuxPTx3rIc85jGPWT4seG54zqjjueK5Zl2eUzTbyHNHXnnsYx87feiHfuh061vfeulNj4/7
uI9btuMmN7nJBMcve9nLFvjWdr/uda9banm+P/qjP9rWh/Zbnyv2Jx7Dl33Zly28PeIRj5i+4Ru+YXrrW986PfzhD5++6qu+6qC+
Gjwf3M4///yFF7abAWvdZ+GJv2Tc+973Xlr8xm/8xvTxH//x0y1ucYuDfSdfX1v7McXsbz/7sz+77NMMTr/5m7956fmsZz1reuQj
H7m8Pr7gC75gutGNbrTsY+4PH/ZhHzbd5z73Wfb1peDsHcNA9j0+rD7lUz7lYB+t+9rHfuzHnrPu1v7G8wInPA727+td73rLamz7
j/3Yj028N7z2ta+dvvzLv3x5XX7N13zNkv/DP/zDhROee17jPPfw9hEf8RHLewk88l5RX1McJLhPbL2XvOY1r5l+53d+Z0LzOgf/
kIc8JKlouxloBpqBZqAZ+PfBwLXnY+d7/p+Ht4Wrq9748mn67P82Tc/+nfkKqSdP032+Z5p+7kHTdIuPnaZ/fsY0XXDrOf9fp+na
7z9NXJF14Z2m6cV/MU1P+dlpesd8VdVNbrP2ffovT9Nz5j+cXf1a0/QpXzFNH36XaXrNP0/TY/+fdQ1wnzOvc83r77bhkrfurhh7
xLfMtedP08ufP00f+GHT9OnzYOv9P3iHxbrGtafpAT8wTe83x1/2t9P0W9++5v/2sfN2fsTa/13zlTT/68HT9NK/nqab3XZ9LDf9
yHVIdpt7TNObXznbfzPnbjdN9/3eeeA2D/GOkvp47/Gfp+kP/sd6xRzbeM/vnLf15tP01P81Tf86b//rXjJN5193mj51Pt77kE+c
pjfMx5iP+5/T9NqLpunmM6/3+q5pev0c+4N5/S+ea3gsv//fp+khvzpNDO8eOT+uhzz88FY96afmS5IeN2/vfBwPv7e959z3X+a+
/+/M84vnx3+rue//NU3XueF2fGv7Dq+019s6JuI4jeNgvgHDeRrHpxyb/emf/uly/MixM+c/DDS+9Eu/9Jzjv1x065g7zzP4lgcX
H3CsyTneR37kRw6Pl6973fl5mIXzrr/5m79Zzqce8IAHLMe2uSbnsBwzcjzI8TTnWMiTnvSk5Y/w9OF89Ja3vGWWHWk/5znPWfqx
tucPJ+FkdCx+3GNlvrHDuW89D/393//95fnhPAEMj/HBD55fM2eFISPnuMc9lubc/wM/8AMnjuvf+c53Tj/1Uz81ffVXf/VEn3rO
wBJ53P61X/u1y/ncXe961+knfuInlnORP/qjP1q4cvupGZ0fEb+szw899gizFGYrDr6EVh8MN/Dcan4OLWI/HPFi8bfEnPXUuBY5
b8QQ8as3uL/qIEbIBi4kzMUyby71aGFrwG3l6wPIGur0U2uTR7I3BF2yRE9590Ef9EFLJdNq3mwYZPGCYULLyfHd7na3iZ2XnZTh
FXFsBmQMwBiu8Gbyjd/4jdOHf/iHTwwjkK04WIYoDAw44f3bv50/FIo84QlPmD7ncz5n+vqv//plQMMLjBNWTkQZLjAE84ochkYM
4771W791uv71rz89+9nzX4lm4U0U/1u+5Vuma13rWtMTn/jEJT7qTYLePB7etDm5Z5jBCS/2l3zJl0wMCHjB0vcLv/ALl23nMTNg
2eq5LDjf0YOBFnjedPlwQOCSE3SGDJ//+Z+/fIjkV/oYAlz96lc/OFF//vOfv7zRMZz7u7/7u3OuMGN74eWLv/iLl21kEMXjSGHw
xps7QxA+yPgwQEaPQd7Jj543npPf/d3fXfYF3ghZn21LYWBz97vffRm8OewiD2/sA7zJM/RA+OBE2HcYDH3bt33b8obLcC6FweaL
56vgGKIx0GHggXBpNINE3pzZXmS03cT5cGAN9g8ehzJ6ruCJ553HxnpsM9vE6+ADPuADLD1Hv/zlL18eC4MyBsN8SPD8jvbZM2fO
LM8p+wTrgGGYs/U6Gj1fbgCDa/YBPqwcdpHjIIJ9kNc8fREGj6z9Td/0TcsHmfElOd/BJUPxr/iKr5ge9KAHLfsJj2G0r7Hddd2t
/Y3nhWEt63rw4pr89YzhG8MmnmPekxTWYJsQnhOeQz7A2R/ge+s1lfvE1nsJXDBIY59gsJzrun7rZqAZaAaagWbg3wUDb5uPmbgq
yhtfabzj58/Dq2fOg5T52I4B1id9KX8FmyZy17jOND34p+eDgfnUiGEL8tbXzx/08zEQg65XzcdSnzwPXu769evXCJ/5iHUwduf5
xJkhF1+jfOavz8OrD18HOdedj39e/ry1j/fvvGTu+YbVozdrfeGPzmcu8zY87w9E7TTDo7fPfZ/wI9P0e//3PPj5yjX3+nnwc8G8
DnLV86bpxh8yD51eunssDO/uNw+Gnv3b03TDW0zTA39yHUzV7Vk7nHtfHy/DvTe+Yt7WH1sHTX/4fWvNJRfPBxvzttxv9m85Dwaf
/itrnGHXB8zb9MAfXwdaz3jYNN1o3o7Xz9t48avnwdlfrv3Ynpc9dx7o3ezwNrxpPq79y19b6//TPBj8x6et+cf+j3XQ9qD58TAM
/OMf2h/f2r7Dq+31to6JOE7jOIvjNC4E4Hgf4dzAq3Q4HuRYaeu404W3jrk9z2Atzl843+R8i2NgZHS8bE/Ojzhe4+ohzs9SOBZ8
1KMeNX3GZ3zGcizJt0w4luUP7wzVOKZlgMc52EmFAeBd7nKX5bzO85aTcDI6Fj/usTLndDy2eh7K+QLnhQiac6+Ukx5Lc17AOSfC
4PD93//9lwsPts4Z8ridGnjhGJ/zH87ZOJ9D3P6t86PL4/lZFjr3bn5jWuYnzFSYo9TZij46b7O7CLGcvxA0hlYSU/u4rtoadPao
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
pY+utbXOmhpPv/agb+bxEXut3npfa2udNTWefu1B58y7nr300bW21llT4+nXHvTNPD5ir9Vb72ttrbOmxtOvPeicedezlz661tY6
a2o8/dqDvpnHR+y1eut9ra111tR4+rUHnTPvevbSR9faWmdNjadfe9A38/iIvVZvva+1tc6aGk+/9qBz5l3PXvroWlvrrKnx9GsP
+mYeH7HX6q33tbbWWVPj6dcedM6869lLH11ra501NZ5+7UHfzOMj9lq99b7W1jprajz92oPOmXc9e+mja22ts6bG06896Jt5fMRe
q7fe19paZ02Np1970DnzrmcvfXStrXXW1Hj6tQd9M4+P2Gv11vtaW+usqfH0aw86Z9717KWPrrW1zpoaT7/2oG/m8RF7rd56X2tH
dSCJI+CRijsqT4212IrblDlsfYc99Mc2Tr2+MeusyTw5fbWx2ou8GLXY9DNGD3xj+GKrDQYRr70Ez8aNgUlurU3+K4bazOOfIzY9
J7EnMKo5KsYgKDdQfGrs6rMZDp3M1aEW8cRoqzNvDI3oJybtihn54skh+N6WwHzHOvXxpy+OuirGwCP41tZYzeNXbGKwU47qndi0
rduK1Xz1rTOuJp62uKpHmIylva+nOPU+bG5D4o1nLO19PcWp92FdZwuzr0fmRn0yn3Zi0x5hMpb21vZmPPFp55ppjzAZSzvXyR4Z
T3zaFa8/wmQs7VzHerU49T6sNVuYfT0yN+qT+bQTm/YIk7G0t7Y344lPO9dMe4TJWNq5TvbIeOLTrnj9ESZjaec61qvFqfdhrdnC
7OuRuVGfzKed2LRHmIylvbW9GU982rlm2iNMxtLOdbJHxhOfdsXrjzAZSzvXsV4tTr0Pa80WZl+PzI36ZD7txKY9wmQs7a3tzXji
08410x5hMpZ2rpM9Mp74tCtef4TJWNq5jvVqcep9WGu2MPt6ZG7UJ/NpJzbtESZjaW9tb8YTn3aumfYIk7G0c53skfHEp13x+iNM
xtLOdaxXi1Pvw1qzhdnXI3OjPplPO7FpjzAZS3trezOe+LRzzbRHmIylnetkj4wnPu2K1x9hMpZ2rmO9Wpx6H9aaLcy+Hpkb9cl8
2olNe4TJWNpb25vxxKeda6Y9wmQs7VwnexjPmOfOxEbn2mJrf+OprTemrx7FzaG9gdM+SufwaevqLDH0qjY+YlztuvqJMZcafuxF
HKn+Gt3xbD21iHWrt94bOw7/S4XDo2xylO0GgNNWZ60xdeLFmUNrk3NAlAMp46lrXfbQVlOXdvrEzUEithocchxf3FJwtiZj9Mhb
5lyTHUGbfN0xqEfU1QZvrmqwSGLWyHoPvtbU9ROPXfHZQ6wY/V5/x5ucoJM7OWv+V4bkI/mSs6ortvq9//X+V/cJ9yHj6n79ra84
+Vi93b3x1Nqiqt+vv3791X2CfYWYcXW//tZXkXys3u7eeGptUdXv199uP5MjNDzJlbr3v5Uh+Vi93b3x1Nqiqt/7324/kyM0PMmV
uve/lSH5WL3dvfHU2qKqv2//k281tVmfdvY3Lr7qik185nJd4uJGcXIZ10fXm722MOTplf2yhroUfOcUmUsbvBhsc2rzauLcqEHU
q7e7N76ld8hiWVDCm6743CjB5Ig7rNInj21ttckj5qlH8NO2LnUOxMQ6xKs564yriSP6aAStba2aPLZ5fG37qcllXfXhzJg6YyOu
a0xfvXbc7WC5LeZSW1d1YtIGh9i31qWfuKVocJd4euoPoEuIPNLrrzzI10gnTyv63PtRndyeiz53v9qqJ47s60V+q57cSGrfrfqK
G/UitlW/D0/Ox7VV3+uvDMrTPj7BVB734cnZt9aln7h9/Xr95j/3G/et0T4DDhFT69JP3FI0uEt87ocD6BLq9Vdmmv+Vh639p+4n
+/an3O/stw9PrvlfGZKvkU6eVvS596M6uT0Xvb5PZ9+teuKJO+ueo7bqzwGeDdS+W/UVt69f73/9+Vv3o337CzlfI7Uu/cTt63fS
/c+16Znr1T7mxNVtIM+svjQnAABAAElEQVQNEevQiV7a4tTi9dXEqcFXmzMGRhuMa4hXg9NWW4dGMp6xzC3A+Y68GGL6aHkzjs5Y
xrXJa5819ysL9qPWbC6ubb3aPqO8DwqMePVoWETOGzVgKn403AIjNu3s4Xri1K5nHTXGxBizn744fTRivD7+6oslro0e+fS0Xg12
n4jb0sepBXOa+qxzndrH+EiLzT7G1KO6jFWcvjqx1U6MdtW1pvrijeurjY90YrSrHtVlTLwxfbXxkU6MdtWjuoyJN6avNj7SidGu
elSXMfHG9NXGRzox2lWP6jIm3pi+2vhIJ0a76lFdxsQb01cbH+nEaFc9qsuYeGP6auMjnRjtqkd1GRNvTF9tfKQTo131qC5j4o3p
q42PdGK0qx7VZUy8MX218ZFOjHbVo7qMiTemrzY+0onRrnpUlzHxxvTVxkc6MdpVj+oyJt6Yvtr4SCdGu+pRXcbEG9NXGx/pxGhX
ParLmHhj+mrjI50Y7apHdRkTb0xfbXykE6Nd9aguY+KN6auNj3RitKse1WVMvDF9tfGRTox21aO6jIk3pq82PtKJ0a56VJcx8cb0
1cZHOjHaVY/qMibemL7a+EgnRrvqUV3GxBvTVxsf6cRoVz2qy5h4Y/pq4yOdGO2qR3UZE29MX218pBOjXfWoLmPijemrjY90YrSr
HtVlTLwxfbXxkU6MdtWjuoyJN6avNj7SidGuelSXsYqvfmKrLZa4dtXWZNxYrRv5YqnnhmhnTwZMiJj0ienXQdRRvmslThuN6Nd1
yFlfdea00fRyjoGvUI9ULZa4thp82vhDAXSUiHED9GudcTdIH50xberJeTOO70AKTB00pa9tj9TkzNsHX1tsxRhHIw7V9BMvFtw+
Ox+bNjWIfTM+ioEVQx57JGJGOWJb+VG8xvR7/eaffWEk7iOjHLGt/CheY/q9//X+x74wEveRUY7YVn4UrzH93v96/2NfGIn7yChH
bCs/iteYfu9/vf+xL4zEfWSUI7aVH8VrTL/3v97/2BdG4j4yyhHbyo/iNabf+1/vf+wLI3EfGeWIbeVHcWKc76NTjtr/wIJRsj5t
82iHSsbAJRY7h0TixalH8Yxh2wuNEDNeY+TFj/qQG92oQzKX/pI8eydmFJNHMEj1ja/ZI+4tPgJ2kAbPAlk3ih0UDLDkHDxlL2P2
Ro9u1pvLOmzjaMSBVea0yWujkaw3ZzwxGfNxuKZajNq42jo1uBRxGas2GOpHYl+1GGuMq81X3/hI22uUs49aTK2p+epbN9K1V2Ls
ozZXa2q++taNdO2VGPuozdWamq++dSNdeyXGPmpztabmq2/dSNdeibGP2lytqfnqWzfStVdi7KM2V2tqvvrWjXTtlRj7qM3Vmpqv
vnUjXXslxj5qc7Wm5qtv3UjXXomxj9pcran56ls30rVXYuyjNldrar761o107ZUY+6jN1Zqar751I117JcY+anO1puarb91I116J
sY/aXK2p+epbN9K1V2LsozZXa2q++taNdO2VGPuozdWamq++dSNdeyXGPmpztabmq2/dSNdeibGP2lytqfnqWzfStVdi7KM2V2tq
vvrWjXTtlRj7qM3VmpqvvnUjXXslxj5qc7Wm5qtv3UjXXomxj9pcran56ls30rVXYuyjNldrar761o107ZUY+6jN1Zqar751I117
JcY+anO1puarb91I116JsY/aXK2p+epbN9K1V2LsozZXa2q++taNdO2VGPuozdWamq++dSNdeyXGPmpztabmq2/dSNdeibGP2lyt
qfnqWzfStVdi7KM2Z41xtfnqGx9pe2WO+pTsp40e4ajLeOK2bIdV1GonditmHI1U3x7G9dHWZF3mtcljK9o1L4/mxatrHJ8apObW
6ODegky5cMawa3yr1rgbgZ8xhkbmHCjh5zBJfOqat29q+yXWmL3S156X3xx8kaM2e+aa5tXm8BF9HzO+ok1OWy0m6xJnvmrrrSNP
DN96czymjM/uARYbqdg1un1/nPXtK6e8eKxzW12h11+Z8LmSly0tj/IGTk6JZb75X1ns/W+3X7ivrMz069/XUb/+dvuC+8ZI5/uL
efepfv/Zvc7got9/1z2k3393+4WvFV87/f6zMtHvv/3+62vB18ZI9+fPykpy5XsKseTnyvr5Ize+pyQvcuW+ldj8nDK/T1trT9dB
a1NvX2PmyVU7Y5mjh0Icv+bFmAOPnXFj1las8ZGmljiSdfjEiW1xASbFPmrrwBhL/LFsmhxHcjFrWFS79iA+yhGzznxiM0ZPX5DG
8RNffXMZN4a2X82nz7rWJD7j5NM/6x48ZutHcR9/5uxXn0jjYGud9amtz7rMY4/6gLc288bV9ko/bXsQ25LsL6b2sN64eoTPXK+/
MiR/8pW6+T/3vanuQ/JnXC2P6afd+1/vfzDAPrEl/fo7l5/6GpI/42o5TT/tfv2tDMHJlvT+1/tf3T/qa8i8cbX7VPpp9+tvZQhO
tqRff/36q/tHfQ2ZN652n0o/7X79rQzByZac5vW31Svjck8s1884uZFfn8PEaFftkIr46OZaDp6sT7/W1Rw9jKERa6pv3HVGvvWp
sZGsWyOH780b1U/uzG3qfGI2QSXhAtaysIOhhBpHi61aPHFz2cu4GnzitPnaonZiHWSpzVVNX9f1K5DGEksMHzGOba05Yoj+lgaT
T1zW1LhYeiWn2sbBIcZXb/+9WDSPBb1PxIOxRtu6xBhDywW264i1l3EwIxFPzhpt8Ykxhu71d2zIs1zJpfEd8rAlnqg12iITYwzd
/O/YkGe5kkvjO+RhSzxRa7RFJsYYuvnfsSHPciWXxnfIw5Z4otZoi0yMMXTzv2NDnuVKLo3vkIct8USt0RaZGGPo5n/HhjzLlVwa
3yEPW+KJWqMtMjHG0M3/jg15liu5NL5DHrbEE7VGW2RijKGb/x0b8ixXcml8hzxsiSdqjbbIxBhDN/87NuRZruTS+A552BJP1Bpt
kYkxhm7+d2zIs1zJpfEd8rAlnqg12iITYwx9RfOf26LttqqJp30aHDU8VvpsCbnMu2bGzW/FGDy5jhj0voFUxeEj1qATo5158MSJ
jda3Z9XWqc3rZy9i+Ag4buaJKYkxNtQCh8mN4L6amksf2w22NTEx5h1OgTFPnXFjWactBo2oyaedPaypPagXhz2qF4NGEoNvT+36
+I2jEfNZl/EFNLijDql1+OYWwBF3uX7WGc/y2vs4mKwf2fY4TW9rs2/tk7mRbY9aZzxrToPJ+pHtOqfpbW32rX0yN7LtUeuMZ81p
MFk/sl3nNL2tzb61T+ZGtj1qnfGsOQ0m60e265ymt7XZt/bJ3Mi2R60znjWnwWT9yHad0/S2NvvWPpkb2faodcaz5jSYrB/ZrnOa
3tZm39oncyPbHrXOeNacBpP1I9t1TtPb2uxb+2RuZNuj1hnPmtNgsn5ku85pelubfWufzI1se9Q641lzGkzWj2zXOU1va7Nv7ZO5
kW2PWmc8a06DyfqR7Tqn6W1t9q19Mjey7VHrjGfNaTBZP7Jd5zS9rc2+tU/mRrY9ap3xrDkNJutHtuucpre12bf2ydzItketM541
p8Fk/ch2ndP0tjb71j6ZG9n2qHXGs+Y0mKwf2a5zmt7WZt/aJ3Mj2x61znjWnAaT9SPbdU7T29rsW/tkbmTbo9YZH9UQI49QV8Wc
8epnPHNp16ESNeTFOKCqvcSoxelbr2+ePmlferaxOFxtdGIzN7KNoVPsR2zEf2K1qTmRjJ6g4zbYV2uODWIIhDZmf4dD+ObQ2sb1
xac/somJpQc2sXozDsacdfqZG8Uyj40kzse/ZtZ78hlPbswlXpuckjXG0DVefbEZT3tr/cTYY6QrrvrWZDztXn99DuVJnRwZG+mK
q741GU+7+W/+2R+q5D5Sc+lXXPXFZjzt3v96/2N/qJL7SM2lX3HVF5vxtHv/6/2P/aFK7iM1l37FVV9sxtPu/a/3P/aHKrmP1Fz6
FVd9sRlPu/e/3v/YH6rkPlJz6Vdc9cVmPO33lf0vt9nHhCaO+DgqzvyKWu+3YsbR3LJn5uiiz+AJsab6xsWjHVZtxbJGTO3rmsb1
xW9pcWhFLH7a5o3LR8aPtK92JGIbwMa4KIOi9LXJp1Q/c9jUcXPwREyxZ+rMWYeG+OxBDHF9fG/EuOEzycT28ajn0CJgxFqXa5kD
jI3kTpB54vRDXMf+a3TXA1+s2v61Br/GWEs8vRR74VuHLTa3t2LFEHf7qbWPeWNoY/ZSi9EXhzamFiuGeK9/mCc4kR/5QhuTS7UY
fXFoY2qxYog3/4d5ghP5kS+0MblUi9EXhzamFiuGePN/mCc4kR/5QhuTS7UYfXFoY2qxYog3/4d5ghP5kS+0MblUi9EXhzamFiuG
ePN/mCc4kR/5QhuTS7UYfXFoY2qxYog3/4d5ghP5kS+0MblUi9EXhzamFiuGePN/mCc4kR/5QhuTS7UYfXFoY2qxYog3/4d5ghP5
kS+0MblUi9EXhzamFiuGePN/mCc4kR/5QhuTS7UYfXFoY2qxYoi/r/DPtqfUx6TvY9uHFUONPKlHnGQvbXBZj63UuFi1OM/tnTOQ
N2YPc9YQR4hro+sNTBUxxvF93GrXF6M2j0bcLuP2Nq8mrmiriVsvZlPbcBNQEjZODYTF7aUupQd544nzBYOuvcWZoz5j9iOPiBOD
rrfEaauzzhjaHtpq4vn43Q7yiP1Wb/UTL8aY/fbhzamtVde4vjpx2GyzO2ld35rUFZP9ErdlJ77Xb/57/+vXX7//7D5jeE/cJ/3+
uztQg6f8PNnHm7nE9+dPf/70509//vTnT3/+8LlaP1v9zEhdMfl5krgtO/H9+XPFfP7w3Pg8ptbO5y6fr4xrm09trmow4shp+/5j
bKRrjFqEWkQfXW/miSfedWtshCeWuFxDvNocPoKPjOJyjkYSa27N7O7BVPwuu2FZsJE+MuzGcMDgRm71FIsWo86F6KWYrzX65q3J
uDa90garj0asT1sMsX121ohFI/bXzidpFKt5MAq9RvmMpW1d6pPkxarpk7Z9icEf+iip9T4m6zKvrQaTdtb0+s0/+8ZRUvef3v8O
7zfJj7YabtOWa2L9+jvMo9xUXfnr/e8wb8mPthou05ZbYr3/HeZRbqqu/PX+d5i35EdbDZdpyy2x3v8O8yg3VVf+ev87zFvyo62G
y7Tllljvf4d5lJuqK3+9/x3mLfnRVsNl2nJL7H11//MxqPPxaavBpH1UjfnU1qOVjFUbTMVmjFzW1GGUWHH20idPjb55Y+bRyKg/
MV9H5sHay94Zw1YSZwxNnL72z5g1xBDXX7099wBPKtm81rMh7vzmxKO1WdN82sYSSz/r0NlfHFohj1hnzlpy1mEjI6x19gOXdeZT
18cv3idIrL1GcXIIWPLWJDbjYBXj6hq3Z8axXcO42j7k3fHSFqcWryaea6ZNDhxCfCT2yTXTrjXi1eRzzbTJ9fqw0PyzX4zE/Sj3
ubRrjXg1+dzn0ibX+x8s9P7HfjES96Pc59KuNeLV5HOfS5tc73+w0Psf+8VI3I9yn0u71ohXk899Lm1yvf/BQu9/7BcjcT/KfS7t
WiNeTT73ubTJ9f4HC73/sV+MxP0o97m0a414Nfnc59Im1/sfLLzn9788d5Vz1tXmeRlJPo9imQfYr9aIz3zdX+xDrXbuF8bMm8s4
/RXjaNet+fSxrUmbmDd6Zz9t4oj9Kh4fIe924xsf2eQSC0Yxh++aW1hr9mqKTyMuar0bthVnjRHWtc1lPbZx6/VTazu0GmHBeMu8
MXuos1fF6/OYt4ZhibGnWq5GGGLmEy828+Iyhp0CRtnqZ16dfY2NdOK0WSPXNJ71o9goX3slBjv7aNca41k7io3ytVdisLOPdq0x
nrWj2ChfeyUGO/to1xrjWTuKjfK1V2Kws492rTGetaPYKF97JQY7+2jXGuNZO4qN8rVXYrCzj3atMZ61o9goX3slBjv7aNca41k7
io3ytVdisLOPdq0xnrWj2ChfeyUGO/to1xrjWTuKjfK1V2Kws492rTGetaPYKF97JQY7+2jXGuNZO4qN8rVXYrCzj3atMZ61o9go
X3slBjv7aNca41k7io3ytVdisLOPdq0xnrWj2ChfeyUGO/to1xrjWTuKjfK1V2Kws492rTGetaPYKF97JQY7+2jXGuNZO4qN8rVX
YrCzj3atMZ61o9goX3slBjv7aNca41k7io3ytVdisLOPdq0xnrWj2ChfeyUGO/to1xrjWTuKjfK1V2Kws492rTGetaPYKF97JQY7
+2jXGuNZO4qN8rVXYrCzj3atMZ61o9goX3slBjv7aNca41k7io3ytVdisLOPdq0xnrWj2ChfeyUGO/to1xrjWTuKjfK1V2Kws492
rTGetaPYKF97JQY7+2jXGuNq69BgR5JY8ls+ccQ17WecnLVqY+gq1qntqw8eW19NPAdMiXFIJBZtjDqxVY9yGcPOPq4/ihNTXEc/
NTkELZf6aMW8eOPH0tn4WAUB8glRk8p+1XZDo8UQX+vwuVlv3mFT5jJmHetlvPr2S3yNpU99xbpt5lJrV0z6YLbEtcErxvTN1bj5
y6rp6xq1Fzl3/l6/snP5+M1/73/9+hu/lvr9p99/+/NnfW305+/4PeKyRvvztz9/+/N3/Crqz9/+/P2P+Pnr693PVHxtXwnGxBrf
p7dqag98sfSTY2yxqUe2WHI1P/JHsa0extFsG7V+TtqHnLaaGJJ+2mv2cD7fY8y7ltr4Xg14nxy3We1jHVqbdRLHg2QQhTbuYGoO
LWKtcXFV13z6YmlIvPrEiXnTT02d25n12iOdeGxEHDax7EuMvNj0jdd6MEiNp4/ti8X1qMn18RGwdX1qsw4cAs51at0COHtnrq5X
feBircfv9Zv/3v8Ovy55ffTrr99/eH9E6vvmGl3vzdX32+qP+vT7b3/+9Odvf/72529//vJ5kdLHH3388R/h+IPPt9HjcP+u2tdA
vh6sN4ZfbftQj82N91XWV7JOvNuHj6TWrnH87IttPzQ3+4qzl3n9LVzWud3W4pvXJufnSOJcZ04fHMcas9b+aMT86p3g3gYnKDkE
HdWzMT4wwBVzXD97aFuLj+hXbR5M2uDyRl5/ZBNDcv2KXxHrPTlEDRfitUd5YlWo84lNG5z9aw1+rrNlj+pqLNfEdsdPXGJG8Vx/
lM9YtbN3r9/89/537us+XyP5+jHer79zOYMn+UnOqp0Y7N7/zuUyOUr+jPf+dy5n8CQ/yVm1E4Pd+9+5XCZHyZ/x3v/O5Qye5Cc5
q3ZisHv/O5fL5Cj5M97737mcwZP8JGfVTgx273/ncpkcJX/Ge/87l7Pk6Ti2HFZda2se3xjYtK0lljLyrXP/38IYT71lsya5mk+/
Yljf2HE1/XJfXBrEXeazJ3bWaUfpYm7FK+7Ap+Aksm+BUS/xaG3XE68mDgEOqMSjvYFBrFEToy597BxUpU1O7Ehv5cXO5Yukb41P
IgBi+tpL4dmctjqxxPTNp85c2onJNdNOTNpH9dnqYV3Np592rpm2fTKGba265q2r+fTTrvX69tFXW6s2rrau5tNP27qq7VPj1qpr
3rqaTz/tWq9vH321tWrjautqPv20ravaPjVurbrmrav59NOu9fr20Vdbqzautq7m00/buqrtU+PWqmveuppPP+1ar28ffbW1auNq
62o+/bStq9o+NW6tuuatq/n00671+vbRV1urNq62rubTT9u6qu1T49aqa966mk8/7Vqvbx99tbVq42rraj79tK2r2j41bq265q2r
+fTTrvX69tFXW6s2rrau5tNP27qq7VPj1qpr3rqaTz/tWq9vH321tWrjautqPv20ravaPjVurbrmrav59NOu9fr20Vdbqzautq7m
00/buqrtU+PWqmveuppPP+1ar28ffbW1auNq62o+/bStq9o+NW6tuuatq/n00671+vbRV1urNq62rubTT9u6qu1T49aqa966mk8/
7Vqvbx99tbVq42rraj79tK2r2j41bq265q2r+fTTrvX69tFXW6s2rrau5tNP27qq7VPj1qpr3rqaTz/tWq9vH321tWrjautqPv20
ravaPjVurbrmrav59NOu9fr20d+nE5s2NfhIrpm2eHErele35ROnxtsIN8q5jrn0Rz0zn/YIS8xhXOaxecwOytImh9h79VY/eTJe
da2r+U2f5kdJ3YD0R/ZWzxq3Fm1OzQMybszt1Dcvtg60wIvRVtceNZ6+WGJIrrNGduu4LcbR1qNrPn1x1GQcXzGuNo62f8bSPk5e
vP2P0uDBIPb3cRhfs7u8fmprjB21rnnwrtPrH95v5EVO5Uc/dfOfbOx4dD/b0lTJs/zKpXE7m9dPbY2xrfVqHLzr2N9exu1pXj+1
NcbqOls+eNexv72M29O8fmprjG2tV+PgXcf+9jJuT/P6qa0xVtfZ8sG7jv3tZdye5vVTW2Nsa70aB+869reXcXua109tjbG6zpYP
3nXsby/j9jSvn9oaY1vr1Th417G/vYzb07x+amuM1XW2fPCuY397Gbenef3U1hjbWq/GwbuO/e1l3J7m9VNbY6yus+WDdx3728u4
Pc3rp7bG2NZ6NQ7edexvL+P2NK+f2hpjdZ0tH7zr2N9exu1pXj+1Nca21qtx8K5jf3sZt6d5/dTWGKvrbPngXcf+9jJuT/P6qa0x
trVejYN3Hfvby7g9zeuntsZYXWfLB+869reXcXua109tjbGt9WocvOvY317G7WleP7U1xuo6Wz5417G/vYzb07x+amuMba1X4+Bd
x/72Mm5P8/qprTFW19nywbuO/e1l3J7m9VNbY2xrvRoH7zr2t5dxe5rXT22NsbrOlg/edexvL+P2NK+f2hpjW+vVOHjXsb+9jNvT
vH7Vx6mjJ+f/dcCTtWnnGqP16zaKr3F9NH1cH98ctdoZN0be4ZOxkR7VinNddWLr+uljI/ap9pKMu8RFeKkf8ZiYvbZPzl7QEUl7
uJH6ow0b5RwgsUzNm8t4xZkzrj/SNUYNayjkxRA7zvrWqq1XG0dvxeQuMcTAmxvViheDr2RtjWUu7X04c+itbcltTozblzH6JN6+
GRttmzh0lVprvtdfmWj+3SNWnfsLEfe3qg9X9f5f9yP5ST4T06+/laHkhEjyhV/3O31yKbWPueyXmOZ/ZSg5IZJ84ct31eRSah9z
2S8xzf/KUHJCJPnCr7zrk0upfcxlv8Q0/ytDyQmR5Atfvqsml1L7mMt+iWn+V4aSEyLJF37lXZ9cSu1jLvslpvlfGUpOiCRf+PJd
NbmU2sfc/9/eHW7Hjey6Av5xz/s/8w2sfCOYrlI7E2cymV21lpskAKLU7JI68cns036tOfO/JtQzCdLzSj3nrg7Xa/rg2q81Pf/W
pG+3xxO362lvvzuIz27/1kfXC+eXVDg4z46du8Zg8HjIG5956+zffbxbx2PHRduLH2xVtxdd4g5vzTJP48+u9shFuxi4uNoHN3to
HZrWhaNP7hdWKw0trvU4mGufWnjrV/uHz8LxES/2/WtzvQ9Ve+E7RscjeNaq52LeP2D0Ta5r84fxTt374fvaaOc+tDPqhac++99z
zlzMNPmZf6Zwn//kztCM4V4tPXSpz/m7z1nmcs7fPY+cj6x+vjlDM17K51c9VKnP+bvnnbmc83fPI+cj65y/aw55dQ/NeCv2mR6K
1Of+u89b5nLuv3seOR9Z5/675pBX99CMt2Kf6aFIfe6/+7xlLuf+u+eR85H1I/efMyZeDtfrxHY1PDGrPxN1/wuo3fW9NdfL9J01
qX0Tp6a56NVytQhP9IstGE3HvBe64Pnp999aPs0Hy6JrbuUV3po8/IdiG/5Q4zdxX2x6d150eBcOn710zefB1yscXfCuGw/nodke
rdefmKVfX7DupaHr94MLZtElrnD99GLreYSb+ll3H69E+NTPWg+9esbJq0V6tbjbj16kV884ebVIrxbP/vcZN6NVNK8VF2zyalGf
WjzzP/PPWXi1nJedbvJqUZ9aPOfvnL+chVfLednpJq8W9anFc/7O+ctZeLWcl51u8mpRn1o85++cv5yFV8t52ekmrxb1qcVz/s75
y1l4tZyXnW7yalGfWpznr2t5x/ik18KtalyiZV+RJnzr1HSJfrkEo0m0/HItNb+niKNP3XvBRXyin3DW0/400wOe2Bx8Yv3+af5W
/H9/q+tuyoVYfVHJm2sNLm8qSx/8Qq/XFda/iAqfNQcUDIdPzIKnZ/bhEnHpoYUl9lLnw5fzSO1HD85h0YNPbEx/YnrTZwVT219v
99F0Hz96XGJj7TO5rumCZfGYOK75t4Z6wbUWJpKrE+X6xMYnNjl8YhZfOvFi7z3pXuHtKdcj9h58YeLU0r3Cw7d2+uHb50mvvzXt
MXFc99lLxLUWJk5t8ObkE29POS9RL749msOLzcm7t/2bh4u49oWJUxu8OfnE21POS9SLb4/m8GJz8u5t/+bhIq59YeLUBm9OPvH2
lPMS9eLbozm82Jy8e9u/ebiIa1+YOLXBm5NPvD3lvES9+PZoDi82J+/e9m8eLuLaFyZObfDm5BNvTzkvUS++PZrDi83Ju7f9m4eL
uPaFiVMbvDn5xNtTzkvUi2+P5vBic/Lubf/m4SKufWHi1AZvTj7x9pTzEvXi26M5vNicvHvbv3m4iGtfmDi1wZuTT7w95bxEvfj2
aA4vNifv3vZvHi7i2hcmTm3w5uQTb085L1Evvj2aw4vNybu3/ZuHi7j2hYlTG7w5+cTbU85L1Itvj+bwYnPy7m3/5uEirn1h4tQG
b04+8faU8xL14tujObzYnLx72795uIhrX5g4tcGbk0+8PeW8RL349mgOLzYn7972bx4u4toXJk5t8Obk8MT8/TkL5u/itDuu9f4u
rWfWbxt836P96Btb5TBRX6K//8NaE2zizSe3aPk1nrx91MHMK9GiFYPTtSaYn+DtR5fIm3b6tvaHcsY/1LQQt4+Lg3lTs45NMPzC
9q/h0EwP9Yy8258Gt4qugTZx5dHX07l+cfZGSx9N83rwIg1+1nzw6bNoEy2+TzUuMb9gzA2985h+6emFdy3q1nSOT8w6+5/5n/N3
7r/z/Lmeh3n1jJz5rbgz2vP8veZmHveE3mf4xKzz/XO+f873z/n+Od8/1/Mwr56RM78Vd0Z7vn/O90/OgvNwn5D3GT4x61d//9ov
e9kzueXczvsfn9ia6dH+0TY/+5qTe//ptXCpO+8aLuK6hom4jrlG33+NpycLdlV3Hbx78bzUdHxEvBmpfyrG7KsXT28k/snzwcFE
b6bjqj8eWbhEOa83wbeX7NOLbsZoVtekf/pOPb+pg7uG1FPTXA5A9nQQ9HdP8qyV19Tpvzo+Hjoe0+9n95/X2Pu7xo5z/+4PRyuf
+tRZdN0vD+/9zrjiYIl85bjGcbxbkzwLN+OKgyX2Pt5Pe0STRTc1F3v275ntZkWTmSXPopUn0tHg4K1JnoWbccXBEs/+7z8Ls+m5
9JyCZ5nzVd01XGztxML1PtM7eotuavC8Zwy/w8LxlSe2PnUW3dn/mocZXdX7me1m1T3Js2jliXQ0OHhrkmfhZlxxsMSz/zU7szCb
ngvObFuTPAs344qDJfY+ybPa40Ju3dTgu4fn1NLYI5FWjmscN/v5zx69eH0iffvKcTxSZ6mn58W+n9lOe/a/5piZZRZZZiVPNCca
HLw1ybNwM644WOLZ//1nYTY9l55T8Cxzvqq7houtnVi43md6R2/RTQ2e94zhd1g4vvLE1qfOovtT9/f3Xu8j7zHL++n8K97/m3m9
2Nd+9oDbX90R13Hmqfs9Tt6+YvgsdaIc7hpTT2+aRCv93QNPxPGhg9Mk4pL/rRWDn10uouMrz6mdtf7Gk88VbOJd431guP5FVzzh
na+w8FnhfCCdB9v9woy++5Nn9V4X8vGVxnuhmPu3rvPoV9q+Lp6NdY5PhPNsrHVy+l2kmz70zbfm7H8/kHaz6nnRzNjzxXVf842f
+Z/557z0mfhevgvO1C62mObJk+acv3P+chaezkpzzs2Ml8P1iuu+5hs/5++cv3P+Pt43u/vFvTVj63F9nzXf+Ln/zv137r/r7uj7
Zne/0MzYelzfZ803/ifcf3k/Wa71KUbn/Xdf8CzYVb33zC9t/G4BL7an/XGz7j300eLE7vVLo2jxcnVi93TdmvRlwa7qrhvn8bR/
9/f+wWfNzx7hs9RXdb3O3uY+5Iw+EH8TWG2+2qMxb05vRzoalwVP/SrHi90T7LPe3Zc8qz1XNWzuETzL/p3D2jv9U/MdegzpW92A
vcfKu7FsoH7c7BvJt3WwjuHjCUstF2GJZ/9M4fXq2VHDOoY787/PXObR83HegmWpr2r/yqMVsI7hz/zvmWcePR/zDpalvqr9K49W
wDqGP/O/Z5559HzMO1iW+qr2rzxaAesY/sz/nnnm0fMx72BZ6qvav/JoBaxj+DP/e+aZR8/HvINlqa9q/8qjFbCO4c/875lnHj0f
8w6Wpb6q/SuPVsA6hj/zv2eeefR8zDtYlvqq9q88WgHrGP7M/5555tHzMe9gWeqr2r/yaAWsY/j/1fnnvfcs+pc0zSW3zD99n1n0
0fZecFh4n0PndMGyuqaf2KW8XnFTC+eZ68j7t+h7JsFmH31ic7PmNzV09k9sTN93+MMe8B+ONvrhxhcNfPvC5eEMgK4x1jD/Ygqe
GA6vTrTCWa3tPLw6cXdN4bLE6PqavK830fcXWhh/+G6v9uoe+vZLDt/5tt/M06/PXq3hT5M6i2bXc6k+vurjkch759U9HGG7HroZ
9QVPnnX2v+eQmfSMwsy6sTP/az6rGWVOc7UuedY5f/ccMpOeUZhZN3bO3zl/qzOTM7JafZaSZ537757DapY9s0t535Pn/jv33+rM
OCcz9llKnnXuv3sOq1n2zC7luf/M5Dx/zvNndc+4T2Z0boInz/L8uar73qIV8YmNtY+8tfLsM3+JFK73Tz/vVYw+CydXJ8LcG9+h
t9D7+yXX1MH1rbxh9lLbXy/ee+z9p9Z1NA5rv5/Of/b/S+O8AG8uuHxGXL8hQ2sueS8+sNnTdTT0Ioyu9+8Po3XJVyse+ZnLXrgZ
ow/WutR04bNcW+Ow8KueYDT6xPRYdKmT+1En7nxmb7SrFV2WeFXX6/RIPXVn//XnMmfXc+3cPMXJZb5Z4f28Ad9fzvzfz8UcE3t2
PbPOW9948umRmp72zP/Mv8+F85F4zt91l5iJe6YjTpxczzCaqTv337n/+lw4H4l9dvpcdd76xpNPj9T0tOf8nfPX58L5SDzn77pL
zMQ90xEnTq5nGM3Unfvvf/P+63OwymGJcmdr1jlDfoHUXPJ5/uh4rXph3UufuNqD74rjN3uD5yc9+hLtK+LU3yR/aaa+a3n3wXiE
C/blqzf9CvNXF2q/vJn+V1K7ved/jqc/+pVH8+0JF2dv8GD49CaHp85qfnqoE7NmLyyxtTyDdU9yNS691gqjp1nFaHIjmG3qrPjN
Nbnp/8RPbbxbL7fn2d8k7mhGZjNn+sRPbVxbL7ebPdRTr24dD1jv2TnP1stxPNT2S8RNTx4rfmqnn97gWTyu6nqlwU3PJ35q49h6
uf3soZ56det4wHrPznm2Xo7jobZfIm568ljxUzv99AbP4nFV1ysNbno+8VMbx9bL7WcP9dSrW8cD1nt2zrP1chwPtf0ScdOTx4qf
2umnN3gWj6u6Xmlw0/OJn9o4tl5uP3uop17dOh6w3rNznq2X43io7ZeIm548VvzUTj+9wbN4XNX1SoObnk/81Max9XL72UM99erW
8YD1np3zbL0cx0Ntv0Tc9OSx4qd2+ukNnsXjqq5XGtz0fOKnNo6tl9vPHuqpV7eOB6z37Jxn6+U4Hmr7JeKmJ48VP7XTT2/wLB5X
db3S4KbnEz+1cWy93H72UE+9unU8YL1n5zxbL8fxUNsvETc9eaz4qZ1+eoNn8biq65UGNz2f+KmNY+vl9rOHeurVreMB6z0759l6
OY6H2n6JuOnJY8VP7fTTGzyLx1VdrzS46fnET20cWy+3nz3UU69uHQ9Y79k5z9bLcTzU9kvETU8eK35q+cI79h7y8DR6O2bP8FbX
ctdFk8hTbC559zxp7NE99O3Rub30NicXo33y49H7t3/nfBKz9PZeF/O590/7w9EF/HDjJxq8yUjlT/vtuMYNqjH+85Jak1wvfdcw
HnqnZuqmXt06HmJrZj6vc/as6t5r+qn5qv9unPvzWfk31nl6Zs3nVTz7X7Obc1rNs7HO0zvr6berz/zP/HN25lqdp8Y6T++sp9+u
PufvnL+cnblW56mxztM76+m3q8/5O+cvZ2eu1XlqrPP0znr67epz/s75y9mZa3WeGus8vbOefrv6nL9z/nJ25lqdp8Y6T++sp9+u
/pHz1x5zv1m3tvO536qOvv3k4uRnHU/Y9/QtBF/t177dK58eqdPjX3vhW985PrHxzmkmlrqvjy6xuda0R+Pd+2V5NvjVa7eHAWT/
1gTPvz7KBwQXv0Fva9aN73xXPY0lN3w5flXbc+7HI7x+2o7dR6u396MT22OV/12dPdM/5z/3oRXxs4Z/Juo9+5/5n/P3/vk37x/3
ioifNfwzUe+5/879d+6/c//1n7/m88OzQsTPGv6ZqPc8f87z5zx/zvPnPH/2f3/0rBQ9X2cN/0zU+7/y/M37zHu2Xr3/qdcH74jj
v+JgrQ0GT3xaUzfr7m0vOf3Uwef9p6/1yeH61FPXWrn50Or1WcC/LH71/4ZXX9h8M7POlxrMG02/N5uIF8P3ght2uGBdt16uT/20
f3Otb1ye2PunxukVXcPU6Keb/fSNyxO7n5bXjLSz32HHz77Wh1PrS60XNz3CZ4Wn0ceHx5uwXlofWK2PTyKu2t/Ss/81kZ6RuZnj
mf/6/DhTM5qbOSbSnPP3fgLn/jv3XybQ94j7xn10nj/r54dnyozmZo6JNNdpu1/P/XfNomdkbuZ4zt/6/DhTM5qbOSbS3Cfvys75
O+cvE+gz4tw4R+f+W98/7qkZzc0cE2mu03a//q/ff5mE82VG5maO97TeZ3Ou+lYxXlnhej3Nn9b1dV9yfEfajtmbZnrs9ufffPeu
/BrTx6d7O6fr3uZ/Sf4rf+H1dMF5s/1GU/tJn2Ekz4oWJp/xTfj9JVr++ppPjk++0sCiay09LDHa/NDKaRPpk2e5EZLbK3nr5CK+
/cN1fzRWc+0RftZ6OtKI3QdLzP6uofH2mnm//8mpV14TO/uf+Z/zd+6/8/y5nprz+ehZOuN5/s6JfKxXs5zY+f453z/n++d8/5zv
n+v5OZ+PH5+qF3K+f3aTufHVLCd2vn8+9/1jbqarNj/4jOFpw9HD1PrUePiMzj/95FPzEGF51uhrbvKprZUu3M5H307Tff39p89+
notwUX9q/Tutnp+Ov/oXXt5Iv6mZqx0AdaKh9CDkYnS7RbPySQ8+0f6w8OnzL9GSZ4VvzRv47QWf2n44MX2tC84rOK4xebQ7X300
iau12j+64N6/2vWE677kq9XXgKfFtc/UnP1N5J535paZ9dzM9FZfmRk3TotrHzqaM38Tued95n/OX+6Pvm/cL/dpuTL3WOO0uPah
ozn3n4nc8z7337n/cn/0feN+uU/LlbnHGqfFtQ8dzbn/TOSe97n/zv2X+6PvG/fLfVquzD3WOC2ufehozv1nIve8z/336+8/U3dG
1YnmD5t14/Sicz3r1T7R9vlPT5b9+r5pX5o38feXlX9jne/67LHaX09fEyyRf3g+eD3w1uiLFq/vy+IvM95cYfYzxEjkojb1q+sL
z1PvjO0hX/Xg0m//5I2nnovXSsdH1Esb3HrCaBJXXu2z0q56eNF7H3DXg09sDXyF4ea+cN593e3z1Nc98es+/uKTTzTt1T5Pfd0T
j+5L3evJJ7r2ap+nvu6JR/el7vXkE117tc9TX/fEo/tS93ryia692uepr3vi0X2pez35RNde7fPU1z3x6L7UvZ58omuv9nnq6554
dF/qXk8+0bVX+zz1dU88ui91ryef6NqrfZ76uice3Ze615NPdO3VPk993ROP7kvd68knuvZqn6e+7olH96Xu9eQTXXu1z1Nf98Sj
+1L3evKJrr3a56mve+LRfal7PflE117t89TXPfHovtS9nnyia6/2eerrnnh0X+peTz7RtVf7PPV1Tzy6L3WvJ5/o2qt9nvq6Jx7d
l7rXk0907dU+T33dE4/uS93rySe69mqfp77uiUf3pe715BNde7XPU1/3xKP7Uvd68omuvdrnqa974tF9qXs9+UTXXu3z1Nc98ei+
1L2efKJrr/Z56uueeHRf6l5PPtG1V/s89XVPPLovda8nn+jaq32e+ronHt2XuteTT3Tt1T5Pfd0Tj+5L3evJJ7r2ap+nvu6JR/el
7vXkE117tc9TX/fEo/tS93ryia692uepr3vi0X2pez35RMdr6mbdnjPP/vllVWIv3n19clqa7ku+2h82e3jyaH720Iqthdk/sbH2
b7zz7pXjE+fa7T91X1avLuLLzMvImw4082A+GHxjhqJvdc2Ndc5Xb+r8i6327L2Sdz8usftSZ/HtHrk9WrfKg7nO5HPxyf6rG2vq
/87+8fX+uj+5/Tufe6r1qvt9rXzoz/5n/uf8vX8OuHdW9437a0b3E5xH6pUP/bn/zv137r9z/83nRZ4Pq+eG58uMnifw6Rd8egY7
z5/z/DnPn/P8mc+L+azwLMozY7XO8+f9VOY8w86ZBjvP3/vv/c5Qn7Xknk+Z19Pq+Zo/TM3bXrv5Z5/Wzv6n61j1zv7e3zXC7Cvi
d3vyxutLrZcGN/dqLZ8vjTb8UtO/YdbXYSixMaiO0x7XePtNvP1xrW+ed0c9Ik4t8lx9uLjW0j3tv9J/dv/0vtJG4zroE7P6unb1
m/DbS7+/6beqn/Q8z/4f5/rZuZnh/PzVn/WZuln3PvLV5407+6/vq56P/Jz/c/7n/TZrZ+UJX92PT3qe5/yd8zfPyaydlSf8nD9T
us7T6r6imHN8Ve/6Gj/zN40z/5ync/4+PtedkFf32+R3fY2f+880fv/950qePkf3h8+Ntmt5/Oh5z/gZXk/2ou89wsNp8ROnTeSn
Z0YeE0/d3MoH/3f2nzNd7f8l2K/+3/BaXWTenJ/mDdGbn1zzPdTk+e0rT7r077zC9fJhBdMTrPdpfec7TXu2nn8wGh4irmuY9ydO
DV1wee/5HX4XVlpYC2GJPGFqerj6KdKufLvvSXf270ndZ+s9uq6e5todT7oz/57Umb+z8n4q64o20TmCdQdspdNHT6t+irQr3+57
0p39e1Ln/Dsr76eyrmjP+Tv3v+eIM9EnBrY6J/roadVPkXbl231PurN/T+o8/5yV91NZV7Tn/J3nn+eIM9EnBrY6J/roadVPkXb6
dp3+qUs9NbkOOrkYj75Ouo75XUZWsPxMfXvRBaNrvvNoV8ve4ZL3/sH4Jrf6uuTRtRYu4ujUPP+R+Dt+4TXfmAHAd4OAv9Lj6fnu
In34fDhZ3Zvch/ZGbl70htavFxZN/9CFz2qPC7leV/hneqemPTt3nfbpPtzUp6bvfNe78uGJ47fzaH3v2fmu1x48OuLO/tdUdjM0
M7x5BZfjgpnrzFP3onvlocce9MHluGB8Z566F90rDz32oA8uxwXjO/PUveheeeixB31wOS4Y35mn7kX3ykOPPeiDy3HB+M48dS+6
Vx567EEfXI4LxnfmqXvRvfLQYw/64HJcML4zT92L7pWHHnvQB5fjgvGdeepedK889NiDPrgcF4zvzFP3onvlocce9MHluGB8Z566
F90rDz32oA8uxwXjO/PUveheeeixB31wOS4Y35mn7kX3ykOPPeiDy3HB+M48dS+6Vx567EEfXI4LxnfmqXvRvfLQYw/64HJcML4z
T92L7pWHHnvQB5fjgvGdeepedK889NiDPrgcF4zvzFP3onvlocce9MHluGB8Z566F90rDz32oA8uxwXjO/PUveheeeixB31wOS4Y
35mn7kX3ykOPPeiDy3HB+M48dS+6Vx567EEfXI4LxnfmqXvRvfLQYw/64HJcML4zT92L7pWHHnvQB5fjgvGdeepedK889NiDPrgc
F4zvzFP3onvlocce9MHluGB8Z556tVYe0cG7p/cJv9K0PjmdGCw+06vr5PlPHncr/M6vfdL/mWuc+/BvvH1XfLQ0eLF9/vHcRf3j
G3/fcA7B9eSDkUc662DNp+7VvjOPjl9zwXnig2XNOlj3dh8ucdXXePpymPW3Z3RPq7X6s1/W5OAXe72uevBP+mie3lf4s/81ozmL
1NaZ/zUJZ808gsLMKnHyXdPpC7fK6RL1tw4PU7c+eXj9qS19Z/8z/9VZcE4SnZ/W4WHq1icPrz+1pe+cv3P+VmfBOUl0flqHh6lb
nzy8/tSWvnP+zvlbnQXnJNH5aR0epm598vD6U1v6zvk75291FpyTROendXiYuvXJw+tPbek75+/PO3/5DH2mPkef6yrOzzgafbin
c9J7yWcfv3jTNBa819xPPXvg6e2c15O+e/6uzj7er/qXx9/xL7x8cP1mYd4wDi7iZ5z6/hC7Vy7ymfXEJ98ftL3E9HaeXno+4sRn
7TpmpAuevPdoLLm95OrukceL39SnXi16MZrk/mmk/YInV9sTnh4/rZFHt1r2FaNJfva/ptXzS65OzJyy5Kl7jq1/Ey5e6MVIkp/5
X8My71Q9TzOHZ2Z+9LQ+utUydzGa5Gf+17TMMlXPM3nmlCVP3XNs/Ztw8UIvRpL8zP8aVmZo9TzNPJw8c+s5tp7HjPRi+ORn/tek
MkOr52nm4eSZW8+x9TxmpBfDJz/zvyaVGVo9TzMPJ8/ceo6t5zEjvRg++Zn/NanM0Op5mnk4eebWc2w9jxnpxfDJz/yvSWWGVs/T
zMPJM7eeY+t5zEgvhk9+5n9NKjO0ep5mHk6eufUcW89jRnoxfPI/bf6uu99H3v9qRWPJu69zs20vuV4aNe/gtLDE9pd3jEafGMyC
2S+1nA9t4tQ3F/38rNtDLx9179l+vzS3+S/d5BPm3vzuenqAsZt6vGjLWcNnbD/5ShOMp7jDGk/ea/bmwEyM3vUkZtGJsDfy2wsd
vPv1JPZqTeNyfeoZ8SJ+1o0n73132uieuOanbtbRZgXPOvvfs93NKnN64pqfullHmxU868z/nu1uVpnTE9f81M062qzgWWf+92x3
s8qcnrjmp27W0WYFzzrzv2e7m1Xm9MQ1P3WzjjYreNaZ/z3b3awypyeu+ambdbRZwbPO/O/Z7maVOT1xzU/drKPNCp515n/Pdjer
zOmJa37qZh1tVvCsM/97trtZZU5PXPNTN+tos4Jnnfnfs93NKnN64pqfullHmxU865+av+voeF3B9drXEaR1rzj6y+l+T+pV5K83
f//3X3rZr/umniYxK7yFS919eLg6mr+7f3vY1zXZB077W+Pv+Bde/YYNRwzXA5LjVx+gD4wvLS944uynFWmjywrePZ2/Cb7zfsMZ
rHvkKzxYVu9t3+D2EhtLboXv/eGr2P7he+/Uk4dFl5/Vf0ts/1Vv+ntNjf3FaJO3Lnmw/Jz9vw1hrMwnn3/PbEj+KqfG3MUIk7cu
ebD8nPl/G8JYmc+Z//szM0b0V9nnKqBzJ8Jad87fuf/O8+c8f8/3z/n+PX/++Our9K/k/Pnj/Pnr/Pnz5/786WZa/bnTnz+j6bx7
/P27+5v351v9apoZ+fjOS+y89dHu9k/P9Ore8FZrZ0+4/OT52z3pjbYxOZxXtL99/e5feD0NIIMztOgMzs1tsCIvfalxfBwM2kRc
Y+njMz0mjufVMXnzeuHeU+M4mP6phYvp815a2/iTp30TLX6p5dNjt/8Kn/N3nfab0Z5n/zN/Z+Gcv/ss5L5Y3Wdm5X5Sn/vPRK6Y
uTwtc4tGfs7fPYvM5Zy/TOFazog48XP/mcg9r/fI+6rnKD/337n/nIWclvP8ue8ZcxEx6vP8MZErZi5Py9yikZ/nzz2LzOW/cP95
D6L35TNP7aw8ff7dJ6dXTx944mqlPz9+2cQvMUu8qqvuPZrf3f80id6zPD3Jv2J/1/jb4r/9F16GngElV3cMNz+kYFk++OTpyYKp
xYv9yMMTe197BpfzEu2Fb23y1dLDY6UJ1//XLv7B9aev89Rzvdpj+qnF+MkT5fC+xnBZfU2w7rtUl9fE1WK08kQ5/OyfSVwrs8k6
87/mkFcz6XODDTZxtcgjM5361Of8ZULXyjyyzvm75pBXM0nsueAmrhbpzvk791/OxDwX5/mTO+RamU1W32ewntul+niegtOJE5v4
mb9pXrNLdeb/cSZ9brDBJq4Wo5UnyuHn/GUS18psss75u+aQVzPpc4MNNnG1yONP+PNHrrU/e9ee2Ism73G3wvW91T3y9HbOK9iT
9+RTNyZPzPJZJMrfiG8vNHqCw+iD6RNhiVY4iw7GH073r4v/5l949bDmIFMbdutmTqN/V3cfzWcwH3Rr5fHhldjaWetJ1NMHM3j3
ty55Fv1VXa+8Gvs7+ZOP93L2/zjZp7l9VO+RJ58z/+vsn/P38fw8nZuP6j3y5HPO3zl/uffO/ffx/nm6bz6q98iTz7n/zv137r/z
/DnP34/Pz6fn5kf1HnnyOc/f/9bztz/r3FOpfcbNdT5PTvdNLvXKL7h7GE/bdbAs++P0Xuz12pqJu8bGk+tp3B7NrbDu+Vfm85+4
/e6L7IHmWp7qfGB+opva9GcFp3sDRo1L7KXGN5fcb3jDz73nnrzSt+LmHvS06ZtLT2J0+cnSK8J2dfDmos+C4dUXe880czj7n/mf
83fdGe4TMah76FK8ryfXmu5tv8bP/XeeP+f5e56/5/l7PTk9J8V+Vl6K8/zt75zOzcfMxJUGdr5/zvfP+f453z//xe+fvCfPuX42
zuei8087++Dp23HRhMtKnpXa7xnegHqB/+jzd+5fln/t31hf+8RT93XjvY/UneN/W/yT/oXXakgZpoEavBh98tXSE67z1gbXL++4
69MTr10ebtcfLsteM38jv7/waC19Yu//veUtRK+HR/PJ8fLJw/X3XrBVT/elZ6c9+9+f39OMcGf+92kzkxt5n4XPzzl/5/7bnRXn
IyfnSYM7918mdS0zUc8YPj/n/ns+W87Ubp7mmPnSJt/pw2XpO/PfzyozMtPdPM0xM6VNvtOHy9J35r+fVWZkprt5mmNmSpt8pw+X
pe/Mfz+rzMhMd/M0x8yUNvlOHy5L35n/flaZkZnu5mmOmSlt8p0+XJa+M//9rDIjM+38bYDfX3ZzhuvvHjmNesa5p89K1C/C4wOb
nupXPJ3r3+l3uP5/XfxTfuFlcK8GHD4/qw/qM/+arQ+NPRP5ytu/8+a7J/jf2b+vZ/rZN96tS231nul/tXY++nYe+ibfdef8ZuQz
cfXOQ9/ku+6c34x8Jq7eeeibfNed85uRz8TVOw99k++6c34z8pm4euehb/Jdd85vRj4TV+889E2+6875zchn4uqdh77Jd905vxn5
TFy989A3+a475zcjn4mrdx76Jt915/xm5DNx9c5D3+S77pzfjHwmrt556Jt8153zm5HPxNU7D32T77pzfjPymbh656Fv8l13zm9G
PhNX7zz0Tb7rzvnNyGfi6p2Hvsl33Tm/GflMXL3z0Df5rjvnNyOfiat3Hvom33Xn/GbkM3H1zkPf5LvunN+MfCau3nnom3zXnfOb
kc/E1TsPfZPvunN+M/KZuHrnoW/yXXfOb0Y+E1fvPPRNvuvO+c3IZ+LqnYe+yXfdOb8Z+UxcvfPQN/muO+c3I5+Jq3ce+ibfdef8
ZuQzcfXOQ9/ku+6c34x8Jq7eeeibfNed85uRz8TVOw99k++6c34z8pm4euehb/Jdd85vRj4TV+889E2+vLO6JAAAD7ZJREFU6875
zchn4qnT3x7RWru+n/37d/vaO7H3dg2JNLCuO8fP2Pvh9CX6wf1xsT+QP+Hi5wfiw8i1J3cQ4KnnT7QWvdo8GufLh9Ye6kR9s0cv
Xs+secLV9P4ZY3jczGmD8wk2a1ii1Z6wjr0/3P7pxTfXeV9P8Fmf/a9pzbmYofk2nzxzO/M/58/5cF7mOek6mlmf+++a3JyLeZpv
88nP/XeeP+f5e56/ng+eF/M50XU0sz7P32tycy7mab7NJz/P3/P8Pc/f8/z1fPC8mM+JrqOZ9Y88f1vbee+d68ke/YNP/Oz+dCIP
+6ZOPvmuk3ednlnzm7haTO8fubzBP/Liv1/0/KDVYr+3+X7zAcI6T4/ah0zXfslX++xwWvFHdNFaq2vp63Tt9M2tsOb1dtQjnv1N
4o6rGWKbW2HN99z7nOhLPPPvaVz5aoZUza2w5s/872faOX8f/1CQ83PuP3fRHVf3ELa5Fdb8uf/O/ee5Izoz4rn/TOKOq3sI29wK
a/7cf+f+c9+Jzox47j+TuOPqHsI2t8KaP/ff77v/fDbOvQgXP3v+fa7d159v8N0eT9xTz9wrteuY1z2vZfbu9tnh+v+10b9o+tde
4CcuzIc5pfD+kGGJ+Wlu9qujoRNxfLpODp97pM4S49ca/vg38bcXuBg8Gr/RnvrUfqK16MS5f3QwPbCOyVf+wa0Vb1/RXv2+YHwS
8WKwlX9wa8XbV7RX+8L4JOLFYCv/4NaKt69or/aF8UnEi8FW/sGtFW9f0V7tC+OTiBeDrfyDWyvevqK92hfGJxEvBlv5B7dWvH1F
e7UvjE8iXgy28g9urXj7ivZqXxifRLwYbOUf3Frx9hXt1b4wPol4MdjKP7i14u0r2qt9YXwS8WKwlX9wa8XbV7RX+8L4JOLFYCv/
4NaKt69or/aF8UnEi8FW/sGtFW9f0V7tC+OTiBeDrfyDWyvevqK92hfGJxEvBlv5B7dWvH1Fe7UvjE8iXgy28g9urXj7ivZqXxif
RLwYbOUf3Frx9hXt1b4wPol4MdjKP7i14u0r2qt9YXwS8WKwlX9wa8XbV7RX+8L4JOLFYCv/4NaKt69or/aF8UnEi8FW/sGtFW9f
0V7tC+OTiBeDrfyDWyvevqK92hfGJxEvBlv5B7dWvH1Fe7UvjE8iXgy28g9urXj7ivZqXxifRLwYbOUf3Frx9hXt1b4wPol4MdjK
P7i14u0r2qt9YXwS8WKwlX9wa8XbV7RX+8L4JOLFYCv/4NaKt69or/aF8UnEi8FW/sGtFW9f0V7tC+OTiBeDrfyDWyvevqK92hfG
JxEvBlv5B7dWvH1Fe/FNhPFJbB4ej1d//+7e5PYV7SVGY9GoE11HOD/N68Gp09d74GF8p45388H44v+Y+Kf9b3g9DXZ+KLRPuA+O
Jj3Jg4uwxCxcchr9iXJ8Yha8+4O7huS9ondDNd76aPjxF/WoRXr8Lkbfe00dP7ha3OFn//ssmNEqnvmf83fuv9WdcWGvnjM66cTz
/DnPH2fBGVnFaM79t5rMhc0ZqkWdavHcf+f+cxackVWM5tx/q8lc2JyhWtSpFs/9d+4/Z8EZWcVo/hfuv9179P4n3zVNYn6yxKu6
a3j65dHwm1j+MZK//08utZ/2a508kUb+DXrrX+0dLqu1F/K5V/t+Tv0Pq/5Lv/Cao3safH+Y8kQ9HfH81a1xoBwg2sbl+qKBifrE
aKc+N0Lrw6fOEpPPPj3tGexH/5Vf72cP+4pz/9Rn/+szOfO/z+Y5f+f+O8+fPB0/v87z9/6eO98/17nxvSsGNRsn63z/nu9ff/Zw
Ns737/n+Pd+/npCfi7l3PGf7Pko3PDkuedZ5/v6Zz9/5Of7I37+dh8T+/N8ORGE4uD0T5eHoxGDh1YlZ3dP5xd49tPrUrZP/J+J/
+Rde8wN6+uBx/cHrxyXKm3PYgoVvD3X3rvR8u9cefYPR2Svxya95X2y9R19ftFnNp+79U1uu5Wf35yee/U3iimf+78+46Zzzd03i
3H/3c3n3PAu+e/45T+J5/pjEFc/z5zx/+hnjdJzn7zWJns15/ny8V8znPH/v8zLvIXXi+f7paZy/f5zv34/PlJyQr/r+8Xxy6r7i
/osXX/Ez1zv3jk9/p/AI3gsu4vSmnhzNK651f3z+f3/wO+gP8zNvY3WY9DXnYMA62pNGfyIdDUytRx0eRttY/FrbdfelJ6v3nzUu
OM/pQbPDf9X+7ev6Ei3X1bp5jdHS4bqWRxeeV2o5jf5wWfDWTU3rcPrs92b27UXdOlg0cHo+Z/+PszOjRHMyv67l0Zl162D4REtv
Ip1emkQ6XNfy6KZH++ITLb2tswdNIh2ua3l0Z/9rVj0nMzGfRMvsEun00iTS4bqWRzc92hefaOltnT1oEulwXcujO/ufz99Zcm6c
Cecj0XJ29Ih4ke6cv2siPQ95GLPuOcHwl8P1qjeRTu9Kh9Onh1bdOlg0cHo+Z/8zf+dknpGcFecE17U8uunR5wqfaOltnT1oEulw
XcujO/uf7z9nKefBckb6/Dgr0egR9YndL6cVo21PewXXA+sevN7WhMvqfjmPRNib+PsLvxXXupP/xybgAD29rWhWOlhHefw65z+x
rjtvfXCcGF7ecZWvtMGyVnoYPjVMxM2I756pSW2t9LBo+MBE3Ix4feGzGr+Q67Xxzmn47LjomlvlU8N74t1LE8xP6zvvvlW+0gbL
Wulh+NQwETcjvnumJrW10sOi4QMTcTPi9YXPavxCrtfGO6fhs+Oia26VTw3viXcvTTA/re+8+1b5Shssa6WH4VPDRNyM+O6ZmtTW
Sg+Lhg9MxM2I1xc+q/ELuV4b75yGz46LrrlVPjW8J969NMH8tL7z7lvlK22wrJUehk8NE3Ez4rtnalJbKz0sGj4wETcjXl/4rMYv
5HptvHMaPjsuuuZW+dTwnnj30gTz0/rOu2+Vr7TBslZ6GD41TMTNiO+eqUltrfSwaPjARNyMeH3hsxq/kOu18c5p+Oy46Jpb5VPD
e+LdSxPMT+s7775VvtIGy1rpYfjUMBE3I757pia1tdLDouEDE3Ez4vWFz2r8Qq7Xxjun4bPjomtulU8N74l3L00wP63vvPtW+Uob
LGulh+FTw0TcjPjumZrU1koPi4YPTMTNiNcXPqvxC7leG++chs+Oi665VT41vCfevTTB/LS+8+5b5SttsKyVHoZPDRNxM+K7Z2pS
Wys9LBo+MBE3I15f+KzGL+R6bbxzGj47LrrmVjmv1sLo1TOG97PigvEQp+5n61/l+7PXdfq/cAJf8SGvPGBiLlkuwrp+9dZWWljH
znnuMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3FlRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3F
lRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3FlRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD
4HRPcaWFdeyc3w6D0z3FlRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3FlRbWsXN+OwxO9xRXWljH
zvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3FlRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3F
lRbWsXN+OwxO9xRXWljHzvntMDjdU1xpYR0757fD4HRPcaWFdeyc3w6D0z3FlfYJa04uZp/On/b9Vdzv3v9Xva/j+4sn8HRwwq34
FeYydz3NyxPbq3PcxOCJq/Ur9p/XMOu+jrP/+8+0Z5N8zq7rzmlX85y63mOln/yunr68Vnh7dK6nsc6fvFbcym/qpv8rfurVs8/e
K1zPjHomrn7yWnErv6njnbjST35XT19eK7w9OtfTWOdPXitu5Td10/8VP/Xq2WfvFa5nRj0TVz95rbiV39TxTlzpJ7+rpy+vFd4e
netprPMnrxW38pu66f+Kn3r17LP3Ctczo56Jq5+8VtzKb+p4J670k9/V05fXCm+PzvU01vmT14pb+U3d9H/FT7169tl7heuZUc/E
1U9eK27lN3W8E1f6ye/q6ctrhbdH53oa6/zJa8Wt/KZu+r/ip149++y9wvXMqGfi6ievFbfymzreiSv95Hf19OW1wtujcz2Ndf7k
teJWflM3/V/xU6+effZe4Xpm1DNx9ZPXilv5TR3vxJV+8rt6+vJa4e3RuZ7GOn/yWnETi9cKs0e4J55ObG3nKx72Kq58XvUc/kzg
l09gdzCf8BW3wlz8ioOJ0e5yPjStw62wybVGLvKePWox+u5pXD4jvRheLjY289RW9N3TuHxGejG8XGxs5qmt6LuncfmM9GJ4udjY
zFNb0XdP4/IZ6cXwcrGxmae2ou+exuUz0ovh5WJjM09tRd89jctnpBfDy8XGZp7air57GpfPSC+Gl4uNzTy1FX33NC6fkV4MLxcb
m3lqK/ruaVw+I70YXi42NvPUVvTd07h8RnoxvFxsbOaprei7p3H5jPRieLnY2MxTW9F3T+PyGenF8HKxsZmntqLvnsblM9KL4eVi
YzNPbUXfPY3LZ6QXw8vFxmae2oq+exqXz0gvhpeLjc08tRV99zQun5FeDC8XG5t5aiv67mlcPiO9GF4uNjbz1Fb03dO4fEZ6Mbxc
bGzmqa3ou6dx+Yz0Yni52NjMU1vRd0/j8hnpxfBysbGZp7ai757G5TPSi+HlYmMzT21F3z2Ny2ekF8PLxcZmntqKvnsal89IL4aX
i43NPLUVffc0Lp+RXgwvFxubeWor+u5pXD4jvRheLjY289RW9N3TuHxGejG8XGxs5qmt6LuncfmM9GJ4udjYzFNb0XdP4/IZ6cXw
crGxmae2ou+exuUz0ovh5WJjM09tRd89jctnfNKvuPTv8Ol96jOBM4EvnsDu5pv4rL/qMna+E5/12f9rJrCb68Rn/TW77x/+c79Z
n/2/ZgK7uU581l+z+/n8d3Od+KzP/L9mAru5TnzWX7P7Of+7uU581mf+XzOB3VwnPuuv2f2c/91cJz7rM/+vmcBurhOf9dfsfs7/
bq4Tn/VXzX/nM/eb9a7v4GcCZwL/wxP43Q+Ks//vPXxn/mf+v3MC5/z9zunv/0D/T13V+fz/qUmv9znzX8/ln0LP/P+pSa/3OfNf
z+WfQs/8/6lJr/f53fNfX9VBzwTOBH5qAufG/qnxneYzgTOBM4EzgTOBM4EzgTOBM4EzgTOBM4EzgTOBM4Ezgf/6BM4v0P7rn/B5
f2cCZwJnAmcCZwJnAmcCZwJnAmcCZwJnAn/qBPydXfxT38d/8rr/PyufAArCO0gKAAAAAElFTkSuQmCC
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### record/zeo-app-emdash-recon-SOW-25-console-trial-review-published-with.md

<!-- ZEO-EMBED {"path": "record/zeo-app-emdash-recon-SOW-25-console-trial-review-published-with.md", "encoding": "utf-8", "bytes": 2800, "sha256": "3684a0f44268dad85e2335d8ad973121bd625ba0ef11c823bd49f7ebafd06655"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
---
sow: zeo-app-emdash-recon
n: 25
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator elder follow-up and single file evidence requirement
branch: master/zeo-console-trial-polish-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 24
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Console trial review published with desktop checkpoint held

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on unlocked actual-window evidence

The new single-file packet is published at corpus commit 57aea3b55ee6b2c187acc3c6a5d8de6cbe857ec4, path projects/zero-employee/briefs/ZEO-APP-CONSOLE-TRIAL-POLISH-SINGLE-FILE-REVIEW-2026-09-09-Rev-1.md. It contains 424,512 bytes and 24 individually reconstructed records. SHA-256 is 6a5e57df92c9574290978ad63ff0a6accc5ad6d35e7b52fb46a22328e28d2952; Git blob is 2e7d7ebb64eb194e28bf1702e16151c9414c8dc6. GitHub blob readback equals local bytes. The single included screenshot is explicitly historical; no locked-desktop attempt has been labeled a new capture.

Delivered in canonical envelope msg_accec8ba-357a-44f2-96b8-d80cfbfba16c at https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5593497432. Its body was read back and matched. Corpus PR646 is open at https://github.com/rodriveracom/org-zeroemployeeorg/pull/646. Code PR100 at https://github.com/rodriveracom/zero-employee/pull/100 is open and not draft, with exact head 795184ee7a130ff8c5ef591dbf40ea2200761baf. At this receipt macOS, Python and zeo CI passed, Go CI remains in progress, and deep governance was explicitly skipped. Full local runtime and native console gates already passed; no pending CI job is counted green.

The substantive receipt remains SOW24: Rev9 accepted by both elders; five polish notes and compact roster implemented; new full-ID native-row lookup and updated actual-window geometry remain behavior-unverified because the desktop is locked. The final v11 helper and permissions state are recorded. The Operator's unlock request remains pending and no additional capture permission is needed. Next act is make verify-operator-window from the declared code worktree after unlock, followed by actual split inspection, new screenshot and a new evidence revision. Laptop comfort and real-seat working-session acceptance remain human checkpoints; no fixture admission opens Rod's arbitrary panes. No PR was merged by this seat and no runtime actor, credentials or SSH deployment changed.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

### record/zeo-app-emdash-recon-SOW-26-selected-fixture-expiry-assertion-corrected.md

<!-- ZEO-EMBED {"path": "record/zeo-app-emdash-recon-SOW-26-selected-fixture-expiry-assertion-corrected.md", "encoding": "utf-8", "bytes": 2863, "sha256": "8cba556e9865cc5a1882b69a359a0fb52909d9e72cd8f8e7da1eab25325bc62f"} -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
---
sow: zeo-app-emdash-recon
n: 26
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator latest elder comments requiring selected-row expiry correction
branch: master/zeo-console-trial-polish-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 25
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Selected fixture expiry assertion corrected in v12

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on the unlocked desktop for actual-window evidence

Issue614 comments 5593570169 and 5593571269 accept the bounded polish at source-review scope and identify the stale renewal-copy wait in v11. The refusal at locked preflight hid a later assertion that could not pass; it was a known source defect, not merely absent native evidence. The Principal owns the missed consumer of the changed copy. No other product or architecture correction was requested.

At 8efa6bc6e51162e2b48213b9d947c880c16fcca8, v12 preserves v11 and replaces the global stale-copy wait with selected_expiry(0) after selecting the fixture and proving its rendered marker. The helper requires the selected row's exact full admission identity and fixture label, then a complete positive remaining-minutes line from that row's text. A label elsewhere in the window cannot satisfy it. Existing policy tests still own expiry calculation boundaries; the helper makes no atomic multi-query AX claim.

The private zeo-selected-expiry-regression-v1.py extracts the actual v11 predicate and v12 functions from their ASTs. Controlled accessibility responses reproduce v11 rejecting the current label. Eight literal v12 cases pass, including wrong admission, wrong row name, global-only expiry, expired row and zero minutes. It is a predicate regression, not native window evidence. Ruff checks and full make verify passed. Native app, probe, policy, renderer and runtime source are unchanged, so their prior build/component records apply to identical bytes.

The v12 actual-window preflight still returned77 with locked=true, Accessibility=true and Screen Recording=true. No new capture permission is needed and no updated screenshot or native full-ID/geometry PASS is claimed. After unlock, run make verify-operator-window on this branch, preserve actual-window evidence, inspect the split and publish a new packet/screenshot revision. Rod's laptop and real-seat working-session gates remain separate. This correction updates existing PR100; the follow-up single-file packet is a new Rev2 rather than an in-place replacement of Rev1.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
