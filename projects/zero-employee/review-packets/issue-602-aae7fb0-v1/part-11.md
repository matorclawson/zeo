## Self-contained implementation packet — Part 11/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S060 — `Makefile` — lines 1–250, segment 1/2

Full-file SHA-256: `4eee1e4a32ecb87a12316502de8f817e5e9abe4600c7b49262a5f636d12a7326`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```text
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
```

### S060 — `Makefile` — lines 251–350, segment 2/2

Full-file SHA-256: `4eee1e4a32ecb87a12316502de8f817e5e9abe4600c7b49262a5f636d12a7326`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```text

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
	@go test -race ./...
	@echo "${GREEN}=== make verify-go GREEN ===${RESET}"

.PHONY: go-unit1-gate
go-unit1-gate: verify-go ## Portable Unit 1 gate

.PHONY: go-unit1-gate-macos
go-unit1-gate-macos: build-go ## Real macOS launchd, UDS, permission, restart, and fencing gate
	@test "$$(uname -s)" = "Darwin" || (echo "${RED}go-unit1-gate-macos requires macOS${RESET}"; exit 1)
	@ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY="$(REPO_ROOT)/bin/zeo" go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke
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
```

### S061 — `docs/console-action-boundary-20260907.md` — lines 1–38, segment 1/1

Full-file SHA-256: `b79118f17bcbd5ebbd39066d649567b1479805bdb0143ea7ebbda0a4805ecbcd`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Console action identity — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. Continues operator-console-launch-20260907.md;
full TMUX-ID-A restoration acceptance and legacy cutover remain open.

The runtime installs private per-console git and gh entry points before provider
exec. Each invocation requires an activated live provider ancestor, the recorded
spec/profile and the assigned checkout. Branch and filesystem identities remain
fixed while normal edits and commits may change HEAD and status. Spec v2 pins a
separate digest of repository and worktree remote configuration. Remote mutation
requires explicit replanning; automatic upstream configuration from a normal push
does not change that remote digest. Earlier v1 specs are refused, not upgraded by
inference. Existing providers are never stopped by a failed tool check.

Every invocation reconstructs its environment from the verified profile. Network
Git and gh operations refresh actual API and SSH account observations, then repeat
local checks before executing the pinned tool. HTTPS Git uses the explicitly
selected gh credential helper; a separate real transport test is still required.
The entry point rejects global Git -c/-C/config-env and alternate worktree selectors,
auth overrides, arbitrary aliases, different command-line remotes, force push,
branch/worktree mutation, hook bypass and author override. Fetch/push address the
pinned origin with explicit refs. Commit amend requires reset-author. Git signing
configuration has no approved profile contract yet and refuses when enabled; this
is not a claim of signed commits. Existing project hooks remain enabled.

This is a cooperative action boundary for ordinary tool calls, not a sandbox.
A same-UID process can invoke another executable by absolute path, rewrite its own
files or credentials, or alter shell configuration. The runtime does not claim
those paths are contained or that authenticated tools confer organizational
permission. Seat authority, repository permission and approval remain separate.
Private entry points preserve access to the installed toolchain for normal work;
pinning every development tool is outside this identity increment.

The live fixture now runs a compiled disposable console probe, checks actual Git
author identity and a commit through the entry point, and attempts a command-scope
identity override that must fail. It also checks that activation nonce and inherited
token variables did not reach the provider. Real coding-provider, GitHub transport,
launchd context and the full crash/cutover matrix remain separately required.
```

### S062 — `docs/operator-console-launch-20260907.md` — lines 1–63, segment 1/1

Full-file SHA-256: `1825812a162edde4eb0c9c2eb68d32c1e77dfde1c7c851689e722590271d35bc`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Operator console launch — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. This increments terminal restoration; it does
not close TMUX-ID-A SOW-01 or authorize legacy bridge retirement. It implements
the Operator's attach-first product direction without bypassing managed admission.
The full restoration acceptance remains outstanding until the host canary,
action-time Git controls and effective transport matrix have been evidenced.

An operator console provides a live terminal with a configured credential profile.
Its status always reports authority NONE. It creates no ActorEndpoint, binding,
incarnation, production admission or work acceptance record. The current Principal
and inherited tmux server are outside its launch targets. The initial console
launcher uses a dedicated runtime socket and only creates new sessions; collisions
or ambiguous creation never authorize respawn, send-keys, kill or worktree cleanup.

## State and challenge

INTENDED -> TARGET_RESERVED -> CHILD_STARTED -> ACTIVATED -> PROVIDER_STARTED.
The first two transitions are durable before tmux is invoked. Child binding comes
from tmux server/pane metadata and kernel process birth, executable, UID and parent.
The authenticated child obtains its random challenge exactly once via the runtime
Unix socket. Raw nonce bytes never enter tmux argv, pane_start_command, environment
or the journal. They exist transiently in coordinator/child memory and socket data.
A lost challenge reply or coordinator death before delivery prevents activation;
there is no reconstructed challenge or blind re-launch. Redemption is single-use
and atomic. The receipt binds profile, spec, runtime revision and process identity.
The child validates the receipt and final workspace identity, enters its directory
through a checked descriptor, and execs the provider without passing the nonce.

Activation is not proof that exec completed. Status observes the same process birth
with the pinned provider image before recording PROVIDER_STARTED, including after
a coordinator restart. This observation can occur after launch expiry: the earlier
activation had to be timely, and reconciliation cannot execute anything. Provider
absence or replacement is displayed separately. Credential evidence expires; a
running process never refreshes account evidence by itself. A reserved intent with
no conclusively recorded child remains unresolved and cannot automatically respawn.

## Interface

`zeo terminal prepare-console` requires explicit profile, workspace, branch,
provider, tmux, launch ID, session and new output path. It checks clean Git state,
registered worktree/common-directory filesystem identities and actual API/SSH
accounts before writing a private spec. Trailing arguments configure the provider.
`zeo terminal launch --runtime-root ROOT --spec FILE` requests the coordinator.
`zeo terminal console-status --runtime-root ROOT --id ID` reconciles and reports
process, credential and authority evidence separately. A repeated launch of the
same spec returns recorded status; a different spec for the ID is refused.

A closed client leaves tmux-backed execution running. A lost tmux server or machine
does not have that guarantee. Automatic replacement and bridge cutover are absent.

## Trust and remaining acceptance

Private host manifests reference existing provider-owned stores without copying
secrets into the organization corpus. API account and SSH greeting are verified;
HTTPS Git transport, repository permissions, push-time checks, signing and reviewer
independence require their own proof. Provider execution is not an OS sandbox.
Same-UID writers with access to these private resources remain in the host trust
boundary; path/hash checks do not make mutable files immutable against that actor.
An organizational authority boundary requires existing managed admission and stronger
credential custody, not a terminal receipt. No VERIFIED_ACTIVE authority label is
issued. Production bridge retirement and unattended actor restoration remain gated
by the full charter's separate parity and ownership-transfer proof.
```

### S063 — `docs/seat-profile-verification.md` — lines 1–53, segment 1/1

Full-file SHA-256: `f6d69aea41537fd030a56ccea6e02b96e2aec7a3adb234c087ff3dfa6b7b1f2b`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Host credential profile verification

`zeo terminal profile-check --profile /canonical/private/profile.json` loads a
host-owned manifest and checks its pinned files, GitHub API numeric/login identity
and SSH greeting. Optional `--workspace /canonical/worktree --branch branch/name
--head <commit>` also verifies a clean checkout and Git author/committer identities.
This operation never launches a provider or grants organizational authority.

The manifest schema is `zeo.seat-profile/v1`. Its fields are `id`, `seat`,
`enabled`, `account`, `account_id`, `home`, `gh_directory`, `gh_files`, `gh`, `git`,
`ssh`, `ssh_key`, `known_hosts`, `ssh_remote_host`, `author_name`, `author_email`
and `maximum_age_seconds` (1–300). File references contain `path` and `sha256`.
`gh_files` pins both `hosts.yml` and `config.yml` in the provider-owned directory.
The host manifest includes private reference paths: keep it outside the corpus.
Do not paste it into an issue, prompt or receipt. Product constants contain no
operator account or private paths. A disabled profile fails before credentials
are used. No enabled Steward profile is provisioned by this feature.

Paths must be absolute, canonical and nonsymlinked through every ancestor.
Owners must be the current UID or root; group/other-writable ancestors are refused
except root-owned sticky temporary directories. The manifest, credential files
and provider directory additionally require private modes and the current UID.
Executables require execute bits and matching SHA-256 bytes. Homebrew installations
under a group-writable prefix therefore require a separately accepted installation
path; a matching executable digest alone does not waive the ancestor policy.
SSH key/known-host paths containing whitespace, expansion tokens or quoting syntax
are refused because OpenSSH interprets these paths after command argument parsing.

The fresh child environment omits ambient tokens, SSH-agent sockets, proxy values,
dynamic-loader controls, shell startup overrides and Git configuration variables.
It explicitly selects the provider-owned gh directory, fixed GitHub host, SSH key,
strict host-key checking and noninteractive behavior. System/global Git config is
excluded. Local and worktree configuration is inspected before status can invoke
fsmonitor; credential overrides, includes, URL rewrites, HTTP overrides and unsafe
remotes are refused. The checkout's expected branch and optional commit are checked.
No global account selection or repository configuration is modified.

Git's environment configuration still yields to explicit `git -c` arguments, and
an arbitrary program running as the same OS user can read that user's files. This
package is a launch/configuration verification boundary, not OS sandboxing or a
complete action authorization system. Wiring per-action enforcement, managed
admission, child activation, process fencing and revocation remains required before
the complete restoration charter can pass. Provider credentials stay in the existing
provider-owned store; verification does not establish Keychain custody.

The output contains only profile identity/digest, account identity, timestamps and
separate checks. API and SSH success leave HTTPS `UNVERIFIED`; Git identity checks
do not prove provider-side commit attribution or repository push permission. Every
receipt keeps authority `NONE`. Failed subprocess output is suppressed and a failed
authentication is not retried. Credential/configuration/executable drift fails closed.

Reference semantics: [Git configuration](https://git-scm.com/docs/git-config) and
[OpenSSH client configuration](https://man.openbsd.org/ssh_config).
```

### S064 — `docs/terminal-activation-journal.md` — lines 1–45, segment 1/1

Full-file SHA-256: `63e7e2002360e121a6709a87a32e80c5f6ef8d1cb71cafb2ea69d5f13c7b4bd4`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Launcher activation journal

`internal/terminalactivation` owns an append-only local activation journal, separate
from lifecycle endpoints and organization bindings. Every record fixes authority
to `NONE`. It is not a provider startup or admission API on its own.

An intent reserves a target and workspace identity exclusively across store instances.
Its spec/profile digests and nonce hash are immutable. The raw nonce is returned to
the caller once and is never journaled. Each transition creates a new canonical file
linked to the previous record's SHA-256. A process-shared flock covers inspection and
append; single-use redemption and the resulting state are one record commit.

The journal directory must already exist, be canonical, private and owned by the
current user. Files are accessed through an open directory handle, with no-follow
reads and private-mode checks. A renamed/replaced root is refused. New records use
exclusive temporary files, file fsync, an exclusive hard link and directory fsync.
Existing event bytes are never replaced. Missing or altered chain records fail closed.

Transitions are INTENDED → TARGET_RESERVED → CHILD_STARTED → ACTIVATED →
PROVIDER_STARTED. The reservation must precede external creation. The exact
server/pane/child binding is recorded before redemption. Unresolved creation may
transition to RECOVERY_REQUIRED and cannot automatically return to a spawnable state.
STOPPED also does not release the reservation for reuse: explicit resource transfer
and release remains a separate operation.

Redemption requires the nonce, pinned profile digest, current controller-observed
target binding and a kernel-authenticated Unix-socket peer matching the recorded
child. Neither peer nor current binding is accepted from client JSON. Replay is
refused even by the same peer after a coordinator restart. If the acknowledgement
is lost after commit, that child must not interpret a refused retry as permission to
exec; the outcome must be reconciled.

`internal/processidentity` reads Darwin kernel process birth with microsecond
precision and boot-session UUID, or Linux start ticks with boot ID. It observes the
kernel executable path and UID and authenticates the Unix peer via LOCAL_PEERPID /
LOCAL_PEERCRED on Darwin or SO_PEERCRED on Linux. This is distinct from the
second-precision, non-authoritative ps evidence used for inherited terminal inventory.
Unsupported platforms fail closed. Darwin behavior has real process/socket tests;
Linux uses the same tests in Linux CI.

The API wiring must independently revalidate profile/workspace, current terminal
generation, kernel process identity and any required organizational binding before
redeeming. It must scrub the nonce before exec, establish provider startup separately
from activation, and use the existing admission/incarnation contracts for authority.
These requirements are not satisfied merely by importing this store.
```

### S065 — `docs/terminal-adoption.md` — lines 1–90, segment 1/1

Full-file SHA-256: `5a045ca09d001c93ac204ddfc60d7885bc653c3be9eb6b0c170ccaa2c83e6c4c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Provider-free terminal observation and adoption planning

`internal/terminal` is the read-only boundary for inventorying an inherited
tmux topology before the runtime has provider, credential, or lifecycle proof.
It deliberately does not import or write lifecycle or organization state.

The production inspector receives a runner and one canonical tmux socket. It
prefixes every invocation with `tmux -S <socket>`, derives the server PID and
server start time from that same server, and obtains its clean runtime release
SHA through `internal/buildidentity.ExecutableSource` (with a test-injectable
source). It never accepts a caller-asserted PID or arbitrary SHA as inspection
truth. Pure parsing and journal replay still accept and validate historical
identity fields; that syntax-validation path is not a live inspection.
The inspector invokes only read-only `display-message`, `list-sessions`, and
`list-panes` commands. The resulting
`zeo.terminal-observation/v2` record binds session, window, and pane identifiers
and the window name to the pane PID, OS process start time, terminal, current command,
and current working directory. tmux does not expose the `pane_created` format
assumed by the original v1 inspector. The v2 inspector obtains each pane process's
start time from the OS through `/bin/ps`, with a fixed UTC locale, and repeats both
the tmux snapshot and process observations to reject changes during collection.
The timestamp has second precision and is observation evidence, not an activation
or authority fence. The v1 schemas/fixtures remain archived; existing v1 records
are preserved and must be re-observed as v2 before current planning. No historical
timestamp is silently relabeled as OS evidence.

`zeo.terminal-adoption-plan/v2` compares a fresh observation with an expected
session and four-role topology. Every expected slot receives exactly one of:

- `ADOPT`: one live pane has observable PID and pane-start identity;
- `CREATE_REQUIRED`: a fresh observation has no pane for the expected slot;
- `CONFLICT`: duplicated, reused, extra, or unexpected identity was observed;
- `UNVERIFIABLE`: the observation is stale or the pane is dead/incomplete.

An observed `@zeo_seat` value is marked `OBSERVED_METADATA`; it is never a seat
binding. Every plan fixes the inherited process disposition to `PRESERVE` and
both credential and control knowledge to `UNKNOWN`.

Each expected session must contain its four tagged roles in exactly one shared
window named `team`. Repeating that window ID across the four panes is normal.
A fresh expected session with no panes, whether absent from the session list or
observed pane-less, produces four `CREATE_REQUIRED` entries; when the same
observation is stale those entries are `UNVERIFIABLE`.
A window ID crossing session identity is rejected by `Observation.Validate`, so
no observation or plan is produced. In an otherwise valid observation, multiple
`team` window IDs, an unexpected window name, or an untagged/extra pane is
retained and yields `CONFLICT`; empty metadata is never trimmed out of the
protocol.

The store writes canonical, content-addressed records only below
`<root>/terminal/observations` and `<root>/terminal/adoption-plans`. Identical
replay is idempotent, changed bytes cannot replace an identity, and a plan is
accepted only after its exact observation is already durable. Inspecting or
persisting these records cannot create an actor endpoint, endpoint-run claim,
binding, allocation, assignment, credential claim, or authority.

JSON Schema validates the structural wire format. Cross-record uniqueness,
cross-session window identity conflicts, pane/process alias refusal, canonical
ordering, filename/content ID equality, continuity, and current-state freshness
are semantic checks enforced by the Go validator and store.

The repository has no shared portable UID/owner validation contract for these
journals. This increment therefore enforces canonical nonsymlink paths and
private modes on newly created directories/files, but does not invent a
platform-specific owner rule. Establishing such a policy remains an explicit
store-hardening follow-on.

The Go CLI exposes `terminal inspect --socket <canonical absolute socket>`.
Add `--runtime-root <canonical absolute root>` to persist the observation.
`terminal plan --socket <socket> --runtime-root <root> --sessions <name,name>`
observes fresh state and persists its observation and plan before printing the
plan. `--max-age 30s` sets the whole-second observation freshness window.
`terminal status --socket <socket> --runtime-root <root> --plan <plan_id>`
validates a recorded plan against another live observation before printing it.
All operations require a clean executable build identity; use a built binary
from a clean commit. There is no implicit socket, inferred session list, or
coordinator registration. These commands never mutate tmux. Promotion into
managed lifecycle state remains a separate admission with its own provider,
credential, binding, and control evidence.

Continuity validation rejects both pane-ID reuse with a changed PID/start
identity and disappearance of any previously observed pane. Reading current
status requires a caller-supplied fresh observation and validation time, and
refuses server generation, runtime provenance, pane liveness, seat tag, TTY,
command, path, identity, or topology drift. Canonical session lists are also
continuity evidence: adding, removing, or remapping even a pane-less session
is refused. Historical plans cannot remain
`ADOPT` merely because their journal bytes are valid. This does not
change first-observation planning: a desired slot absent from a fresh initial
observation remains `CREATE_REQUIRED`.
```

### S066 — `docs/terminal-restoration-design-20260907.md` — lines 1–57, segment 1/1

Full-file SHA-256: `8fb4609583a42da2271cc817d9e43c487f4f7564ba9cfcb73e39d8262527151f`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Terminal restoration design — 2026-09-07

Status: ACTIVE. Operator authorization: implement, test, publish for external review,
and restore Master and Sparring. This is an implementation sequence within the full
TMUX seat identity charter, not a replacement for its acceptance criteria.

## Ground

Runtime main is 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Its recovered
internal/terminal package observes an explicitly selected tmux server and persists
immutable plans but has no CLI. docs/terminal-adoption.md documents this limitation.
internal/lifecycle/controller.go RegisterEndpoint refuses unmanaged interactive
endpoints and verifies organization bindings for active managed endpoints.
The installed production daemon returned an empty endpoint list on 2026-09-07.
An empty endpoint list is not evidence of empty historical bindings or reservations.
The inherited Master and Sparring panes were idle shells; Principal is live and must
be preserved. Pane metadata supplies no account or organizational authority.

## Implementation sequence

1. Expose inspect, plan, and status using the existing terminal package. Require an
explicit canonical socket and store root. Obtain provenance from the executable.
Never register a lifecycle endpoint, mutate tmux, or upgrade UNKNOWN credentials.
2. Maintain host-configured credential profiles with explicit account, provider,
workspace and executable references. Construct a child environment from a bounded
allowlist. Validate ownership, modes, symlinks and executable digests. Verify GitHub
API, SSH, HTTPS and authorship separately; suppress secret-bearing error output.
3. Add durable launch intent, nonce-bound child activation and idempotent recovery.
Bind socket/server generation, pane/process identity, profile and workspace before
provider startup. Refuse occupied or changed targets. Preserve unknown resources.
Closing or disconnecting the terminal client must leave the actor running.
4. Integrate managed provider launch with existing admission, binding and incarnation
fences. A verified terminal activation is never an organizational admission. Preserve
current Principal until a separately evidenced checkpoint and cutover.
5. Run fault tests and a dedicated real tmux canary, then restore the intended seats.
Retire the local bridge only after parity and rollback evidence. External review and
GitHub branch protection remain real gates; implementation may continue during review.

## Review requests

- Is the separation between terminal evidence and managed actor authority preserved
at every operation? Can a tag, stale nonce, or restarted process bypass admission?
- Can interrupted provisioning duplicate a provider process or reclaim an unowned
pane? Does every mutation have prior durable intent and an unambiguous recovery state?
- Can inherited Git configuration, credential helpers, URL rewrites, executable or
filesystem drift change the effective account? Are each transport and authorship
checked independently without printing secrets?
- Are worktree and seat mappings explicit and recoverable, including occupied,
dirty, detached and moved worktrees? Are account observations kept separate from
repository permission and independent review evidence?

## Acceptance

The full original charter remains open until all automated gates, real canary,
transport/attribution receipts, controlled cutover and bridge rollback criteria pass.
No independent approval is inferred from the implementer reviewing their own code.
No test push uses a production repository; credentials remain in approved host stores.
```

