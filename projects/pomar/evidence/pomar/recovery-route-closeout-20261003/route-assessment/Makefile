# ============================================================
# zero-employee — Go runtime and Swift application gates
# ============================================================

GREEN  := $(shell tput -Txterm setaf 2 2>/dev/null || echo "")
YELLOW := $(shell tput -Txterm setaf 3 2>/dev/null || echo "")
WHITE  := $(shell tput -Txterm setaf 7 2>/dev/null || echo "")
BLUE   := $(shell tput -Txterm setaf 4 2>/dev/null || echo "")
RED    := $(shell tput -Txterm setaf 1 2>/dev/null || echo "")
RESET  := $(shell tput -Txterm sgr0 2>/dev/null || echo "")

SHELL := /bin/bash

REPO_ROOT := $(shell pwd)
GO ?= go
ZEO ?= $(REPO_ROOT)/bin/zeo
RELEASE_BASE ?= origin/main
CORPUS_ROOT ?= ../org
.SHELLFLAGS := -eu -o pipefail -c

# Every recipe relies on .SHELLFLAGS above: a failing step must stop its
# recipe. .SHELLFLAGS exists only from GNU Make 3.82; 3.81 (macOS /usr/bin/make)
# silently ignores it, so a failure inside a multi-command recipe line would be
# masked and a gate could pass by accident. Refuse any make before 3.82: major
# 0-2, or major 3 with a minor other than 82 (3.82 was the last 3.x release;
# its 4.0 pre-releases read 3.82.90). `or`/`and` exist in 3.81, so this check
# itself parses there.
MAKE_VERSION_PARTS := $(subst ., ,$(MAKE_VERSION))
MAKE_TOO_OLD := $(or $(if $(MAKE_VERSION),,unknown),$(filter 0 1 2,$(word 1,$(MAKE_VERSION_PARTS))),$(and $(filter 3,$(word 1,$(MAKE_VERSION_PARTS))),$(filter-out 82,$(word 2,$(MAKE_VERSION_PARTS)))))
ifneq (,$(MAKE_TOO_OLD))
$(error GNU Make 3.82 or later is required: $(MAKE_VERSION) ignores .SHELLFLAGS, so a failing step would not stop the recipe (on macOS: brew install make, then use gmake))
endif

# APP-V0 never reads a secret from Make. The transaction contains only
# non-secret identifiers and governed receipts; the private key stays in the
# macOS Keychain. Use an absolute path so a wrong checkout cannot select an
# unintended file.
APP_V0_TRANSACTION ?=
APP_V0_CONFIRM ?=
CI_USAGE_ROOT ?= $(HOME)/.local/share/zeo
CI_USAGE_SNAPSHOT ?=
CI_USAGE_DATE ?=

.DEFAULT_GOAL := help

.PHONY: help env install
help: ## Show available development and governance commands
	@echo "zero-employee — Go runtime and Swift application"
	@echo "Run candidate builds and behavioral gates only in an approved isolated worker."
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_.-]+:.*## / {printf "  %-27s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

env: check-env ## Verify the Go toolchain

install: install-tool ## Install the Go runtime and its sow-lint alias

.PHONY: hooks
hooks: ## Activate the tracked git hooks in .githooks (survives a fresh clone)
	@echo "${BLUE}Activating tracked git hooks...${RESET}"
	@git config core.hooksPath .githooks
	@chmod +x .githooks/* 2>/dev/null || true
	@echo "${GREEN}✓ core.hooksPath = .githooks (pre-commit: static index and Go format checks; pre-push: direct publication refused; isolated receipt required)${RESET}"

.PHONY: setup
setup: check-env ## Resolve locked Go modules and activate tracked hooks
	@$(GO) mod download
	@$(MAKE) --no-print-directory hooks

.PHONY: check-env
check-env: ## Verify the Go toolchain and module metadata
	@$(GO) version
	@test -f go.mod && test -f go.sum

.PHONY: verify
verify: verify-projects verify-runtime ## Umbrella verification gate: topology + every ACTIVE project
	@echo ""
	@echo "${GREEN}=== make verify GREEN (registry + active projects) ===${RESET}"

.PHONY: verify-projects
verify-projects: build-go ## Validate projection-only project manifests and path ownership
	@"$(ZEO)" check projects --root "$(REPO_ROOT)"

.PHONY: verify-runtime
verify-runtime: verify-go verify-release-fragment check-test-host-safety verify-no-python verify-large-files ## Complete Go runtime and repository gate

.PHONY: verify-app
verify-app: app-test app-build ## Build and test the frontend-only ZEO voice POC
	@echo "${GREEN}=== make verify-app GREEN ===${RESET}"

.PHONY: app-build app-test app-local-voice app-local-voice-models app-local-summary-model app-local-summary-test app-local-voice-test app-recording-transcriber-test app-live-speech-test protocol-check
app-build: ## Build the native ZEO app without launching it
	@NO_LAUNCH=1 ./app/ZEOPlayground/build-playground.sh

app-test: ## Run deterministic voice-command and architecture checks
	@./app/ZEOPlayground/test-playground-v14.sh

app-local-voice: ## Build pinned llama.cpp and the native NeuCodec decoder
	@./app/ZEOPlayground/build-local-voice.sh

app-local-voice-models: ## Fetch gated NeuTTS weights and verify upstream digests
	@./app/ZEOPlayground/prepare-local-voice.sh

app-local-summary-model: ## Fetch the pinned local meeting-summary model
	@./app/ZEOPlayground/prepare-local-summary.sh

app-local-summary-test: ## Exercise llama.cpp summary generation against a grounded meeting fixture
	@./app/ZEOPlayground/test-local-summary-v3.sh

app-local-voice-test: ## Verify native binaries, linkage, refusal and installed model digests
	@./app/ZEOPlayground/test-local-voice-v2.sh

app-recording-transcriber-test: ## Exercise macOS 26 long-form transcription on a local audio fixture
	@./app/ZEOPlayground/test-recording-transcriber-v3.sh

app-live-speech-test: ## Stream audio buffers through the macOS 26 long-form transcription channel
	@./app/ZEOPlayground/test-live-speech-transcriber-v2.sh

protocol-check: ## Frontend POC has no runtime protocol adapter
	@! rg -n 'URLSession|zeo\.surface-spec|zeo\.surface-moment' app/ZEOPlayground

.PHONY: verify-release-fragment verify-no-python verify-large-files
verify-release-fragment: build-go ## Require a release fragment for changed public runtime behavior
	@"$(ZEO)" check release-fragment --root "$(REPO_ROOT)" --base "$(RELEASE_BASE)"

verify-no-python: build-go ## Reject retired source and interpreter dependencies throughout the tracked tree
	@"$(ZEO)" check no-python --root "$(REPO_ROOT)"

verify-large-files: build-go ## Refuse tracked files over 4 MiB and any compiled executable (r4 §2)
	@"$(ZEO)" check large-files --root "$(REPO_ROOT)"

.PHONY: build-go
build-go: ## Build the Go runtime with embedded source identity
	@mkdir -p bin
	@$(GO) build -buildvcs=true -o "$(ZEO)" ./cmd/zeo

.PHONY: build-release-support
build-release-support: ## Build the release verifier in the approved isolated worker, before signer admission
	@mkdir -p bin
	@$(GO) build -buildvcs=true -o bin/zeo-release-support ./cmd/zeo-release-support
	@echo "Retain the exact artifact digest and isolated qualification receipt before supplying ZEO_RELEASE_SUPPORT to a signer."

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
	@./bin/zeo delivery validate --file "$(APP_V0_TRANSACTION)"
	@./bin/zeo check app-v0-transaction --file "$(APP_V0_TRANSACTION)"
	@./bin/zeo daemon status | ./bin/zeo check daemon-ready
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
	@go test -count=1 -race -timeout 20m ./...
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

.PHONY: format format-check lint typecheck test
format: ## Format Go source
	@gofmt -w cmd contracts internal

format-check: ## Check Go formatting
	@test -z "$$(gofmt -l cmd contracts internal)" || (gofmt -l cmd contracts internal; exit 1)

lint: ## Run Go static analysis
	@$(GO) vet ./...

typecheck: ## Compile all Go packages without publishing binaries
	@$(GO) build ./...

test: ## Run all Go tests with the race detector in an isolated worker
	@$(GO) test -count=1 -race ./...

.PHONY: dogfood
dogfood: build-go ## Validate the configured governance corpus
	@test -d "$(CORPUS_ROOT)" || (echo "Missing CORPUS_ROOT: $(CORPUS_ROOT)" >&2; exit 1)
	@"$(ZEO)" "$(CORPUS_ROOT)"

.PHONY: check-base-fresh
check-base-fresh: build-go ## Refuse a branch whose merge-base is behind origin/main
	@"$(ZEO)" check-base-fresh .

.PHONY: install-tool
install-tool: ## Install zeo and the owned sow-lint alias to Go's binary directory
	@zeo_install_bin="$$("$(GO)" env GOBIN)"; \
	if [[ -z "$$zeo_install_bin" ]]; then \
		zeo_install_gopath="$$("$(GO)" env GOPATH)"; \
		zeo_install_bin="$${zeo_install_gopath%%:*}/bin"; \
	fi; \
	case "$$zeo_install_bin" in /*) ;; *) echo "Go binary directory must be absolute" >&2; exit 1 ;; esac; \
	zeo_install_alias="$$zeo_install_bin/sow-lint"; \
	if [[ -L "$$zeo_install_alias" ]]; then \
		[[ "$$(readlink "$$zeo_install_alias")" == zeo ]] || { echo "Refusing unrelated sow-lint symlink: $$zeo_install_alias" >&2; exit 1; }; \
	elif [[ -e "$$zeo_install_alias" ]]; then \
		echo "Refusing existing sow-lint path: $$zeo_install_alias" >&2; exit 1; \
	fi; \
	GOBIN="$$zeo_install_bin" "$(GO)" install -buildvcs=true ./cmd/zeo; \
	[[ -f "$$zeo_install_bin/zeo" ]] || { echo "Go install produced no zeo binary" >&2; exit 1; }; \
	if [[ ! -L "$$zeo_install_alias" ]]; then ln -s zeo "$$zeo_install_alias"; fi; \
	[[ -L "$$zeo_install_alias" && "$$(readlink "$$zeo_install_alias")" == zeo ]] || { echo "sow-lint alias verification failed" >&2; exit 1; }

.PHONY: clean-caches
clean-caches: ## Clear Go test and build caches
	@$(GO) clean -cache -testcache

.PHONY: clean
clean: clean-caches ## Remove generated build artifacts
	@rm -rf build/ dist/ bin/

.PHONY: clean-all
clean-all: clean ## Remove generated artifacts and cached build results

.PHONY: verify-console
verify-console: ## Opt-in native Operator console feasibility and isolated real tmux proof
	@ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consoleview ./internal/consolegeometry ./internal/service
	@./app/ZEOPlayground/build-operator-console-v2.sh
	@swift test --package-path app/ConsoleRenderer -c release --disable-automatic-resolution
	@./app/ZEOPlayground/test-console-policy-v1.sh
	@./app/ZEOPlayground/test-operator-console-v2.sh

.PHONY: verify-operator-window
verify-operator-window: verify-console ## Actual signed app controls and screenshots; unlocked authorized desktop required
	@mkdir -p build/console-window-20260908
	@go build -o build/console-window-20260908/zeo ./cmd/zeo
	@swiftc app/ZEOPlaygroundTests/ConsoleDiagnosticWindowProbeV1.swift -o build/console-window-20260908/window-probe
	@$(GO) build -buildvcs=true -o build/console-window-20260908/zeo-app-support ./cmd/zeo-app-support
	@ZEO_REQUIRE_WINDOW_SCREENSHOTS=1 build/console-window-20260908/zeo-app-support window

.PHONY: verify-work-study
verify-work-study: ## Build the separate synthetic native work study; no product acceptance implied
	@bash app/DesignStudies/build-unified-work-study-v2.sh

.PHONY: verify-operator-shell
verify-operator-shell: ## Native client recovery checks and signed unified Operator build
	@bash app/Operator/test-summary-insertion-v3.sh
	@bash app/Operator/test-writing-dictation-v2.sh
	@bash app/Operator/test-legacy-writing-v2.sh
	@swiftc -warnings-as-errors -o build/operator-client/voice-lifecycle-tests app/ZEOPlayground/Voice/VoiceState.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift
	@build/operator-client/voice-lifecycle-tests
	@mkdir -p build/operator-client
	@swiftc -warnings-as-errors -o build/operator-client/tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorRuntimeObservation.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/OperatorTests/OperatorClientTests.swift
	@build/operator-client/tests
	@swiftc -warnings-as-errors -o build/operator-client/capture-tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/Operator/OperatorCapturedSource.swift app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift app/OperatorTests/OperatorCaptureTests.swift
	@build/operator-client/capture-tests
	@swiftc -warnings-as-errors -o build/operator-client/meeting-session-tests app/Operator/OperatorModels.swift app/Operator/OperatorMeetingSession.swift app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift app/ZEOPlayground/Meeting/MeetingAudioArchive.swift app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift app/ZEOPlayground/Meeting/MeetingFinalization.swift app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift app/OperatorTests/OperatorMeetingSessionTests.swift
	@build/operator-client/meeting-session-tests
	@swiftc -warnings-as-errors -o build/operator-client/meeting-audio-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingAudioArchive.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift
	@build/operator-client/meeting-audio-tests
	@swiftc -warnings-as-errors -o build/operator-client/meeting-playback-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingAudioArchive.swift app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift
	@build/operator-client/meeting-playback-tests
	@swiftc -warnings-as-errors -o build/operator-client/meeting-transcript-writer-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift
	@build/operator-client/meeting-transcript-writer-tests
	@swiftc -warnings-as-errors -o build/operator-client/meeting-transcript-version-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift app/ZEOPlayground/Meeting/MeetingSummary.swift app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift
	@build/operator-client/meeting-transcript-version-tests
	@swiftc -warnings-as-errors -o build/operator-client/archived-audio-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingAudioArchive.swift app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift
	@build/operator-client/archived-audio-tests
	@swiftc -warnings-as-errors -o build/operator-client/transcription-job-tests app/ZEOPlayground/Meeting/MeetingRecord.swift app/ZEOPlayground/Meeting/MeetingStore.swift app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift app/ZEOPlayground/Meeting/MeetingAudioArchive.swift app/ZEOPlayground/Meeting/MeetingFinalization.swift app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift
	@build/operator-client/transcription-job-tests
	@swiftc -warnings-as-errors -o build/operator-client/transcript-correction-field-tests app/Operator/OperatorTranscriptCorrectionField.swift app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift
	@build/operator-client/transcript-correction-field-tests
	@swiftc -warnings-as-errors -o build/operator-client/component-tests app/ZEOPlayground/LocalComponents.swift app/OperatorTests/LocalComponentTests.swift
	@build/operator-client/component-tests
	@swiftc -warnings-as-errors -o build/operator-client/money-tests app/Operator/OperatorModels.swift app/Operator/OperatorGateway.swift app/Operator/OperatorMoneyStore.swift app/OperatorTests/OperatorMoneyTests.swift
	@build/operator-client/money-tests
	@swiftc -warnings-as-errors -o build/operator-client/document-tests app/Operator/OperatorPromotionPreview.swift app/Operator/OperatorPromotionExecutor.swift app/Operator/OperatorPromotionPlan.swift app/Operator/OperatorPromotionBodies.swift app/Operator/OperatorWritingPromotion.swift app/Operator/OperatorTaskLinks.swift app/Operator/OperatorSourceResolution.swift app/Operator/OperatorSourceActions.swift app/Operator/OperatorSourceSelection.swift app/Operator/OperatorWritingSource.swift app/Operator/OperatorDocument.swift app/Operator/OperatorWritingSync.swift app/Operator/OperatorDocumentStore.swift app/Operator/OperatorDocumentExport.swift app/Operator/OperatorDocumentAssets.swift app/Operator/OperatorRichEditor.swift app/Operator/OperatorRichTable.swift app/Operator/OperatorRichAttachments.swift app/Operator/OperatorWritingClipboard.swift app/Operator/OperatorWritingHTML.swift app/OperatorTests/OperatorPromotionTests.swift app/OperatorTests/OperatorSourceTests.swift app/OperatorTests/OperatorWritingSyncTests.swift app/OperatorTests/OperatorClipboardTests.swift app/OperatorTests/OperatorDocumentTests.swift app/Operator/OperatorModels.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/Operator/OperatorWritingCapture.swift app/Operator/OperatorPromotionUndo.swift app/Operator/OperatorPromotionUndoUI.swift app/Operator/OperatorPromotionNativeHistory.swift app/Operator/OperatorWritingDictation.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlayground/Voice/VoiceState.swift
	@build/operator-client/document-tests
	@swiftc -warnings-as-errors -o build/operator-client/writing-capture-tests app/Operator/OperatorModels.swift app/Operator/OperatorPromotionPreview.swift app/Operator/OperatorPromotionExecutor.swift app/Operator/OperatorPromotionPlan.swift app/Operator/OperatorPromotionBodies.swift app/Operator/OperatorWritingPromotion.swift app/Operator/OperatorTaskLinks.swift app/Operator/OperatorSourceResolution.swift app/Operator/OperatorSourceActions.swift app/Operator/OperatorSourceSelection.swift app/Operator/OperatorWritingSource.swift app/Operator/OperatorDocument.swift app/Operator/OperatorWritingSync.swift app/Operator/OperatorDocumentStore.swift app/Operator/OperatorDocumentExport.swift app/Operator/OperatorDocumentAssets.swift app/Operator/OperatorRichEditor.swift app/Operator/OperatorRichTable.swift app/Operator/OperatorRichAttachments.swift app/Operator/OperatorWritingClipboard.swift app/Operator/OperatorWritingHTML.swift app/Operator/OperatorWritingCapture.swift app/OperatorTests/OperatorWritingCaptureTests.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/Operator/OperatorPromotionUndo.swift app/Operator/OperatorPromotionUndoUI.swift app/Operator/OperatorPromotionNativeHistory.swift app/Operator/OperatorWritingDictation.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlayground/Voice/VoiceState.swift
	@build/operator-client/writing-capture-tests
	@swiftc -warnings-as-errors -o build/operator-client/source-gateway-tests app/Operator/OperatorModels.swift app/Operator/OperatorPromotionPreview.swift app/Operator/OperatorPromotionExecutor.swift app/Operator/OperatorPromotionPlan.swift app/Operator/OperatorPromotionBodies.swift app/Operator/OperatorWritingPromotion.swift app/Operator/OperatorTaskLinks.swift app/Operator/OperatorSourceResolution.swift app/Operator/OperatorSourceActions.swift app/Operator/OperatorSourceSelection.swift app/Operator/OperatorWritingSource.swift app/Operator/OperatorDocument.swift app/Operator/OperatorWritingSync.swift app/Operator/OperatorDocumentStore.swift app/Operator/OperatorDocumentExport.swift app/Operator/OperatorDocumentAssets.swift app/Operator/OperatorRichEditor.swift app/Operator/OperatorRichTable.swift app/Operator/OperatorRichAttachments.swift app/Operator/OperatorWritingClipboard.swift app/Operator/OperatorWritingHTML.swift app/Operator/OperatorWritingCapture.swift app/Operator/OperatorGateway.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/Operator/OperatorWritingTransfer.swift app/Operator/OperatorWritingGateway.swift app/Operator/OperatorSourceGateway.swift app/OperatorTests/OperatorSourceGatewayTests.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/Operator/OperatorPromotionUndo.swift app/Operator/OperatorPromotionUndoUI.swift app/Operator/OperatorPromotionNativeHistory.swift app/Operator/OperatorWritingDictation.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlayground/Voice/VoiceState.swift
	@build/operator-client/source-gateway-tests
	@swiftc -warnings-as-errors -o build/operator-client/promotion-tests app/Operator/OperatorModels.swift app/Operator/OperatorPromotionPreview.swift app/Operator/OperatorPromotionExecutor.swift app/Operator/OperatorPromotionPlan.swift app/Operator/OperatorPromotionBodies.swift app/Operator/OperatorWritingPromotion.swift app/Operator/OperatorTaskLinks.swift app/Operator/OperatorSourceResolution.swift app/Operator/OperatorSourceActions.swift app/Operator/OperatorSourceSelection.swift app/Operator/OperatorWritingSource.swift app/Operator/OperatorDocument.swift app/Operator/OperatorWritingSync.swift app/Operator/OperatorDocumentStore.swift app/Operator/OperatorDocumentExport.swift app/Operator/OperatorDocumentAssets.swift app/Operator/OperatorRichEditor.swift app/Operator/OperatorRichTable.swift app/Operator/OperatorRichAttachments.swift app/Operator/OperatorWritingClipboard.swift app/Operator/OperatorWritingHTML.swift app/Operator/OperatorWritingCapture.swift app/Operator/OperatorGateway.swift app/Operator/OperatorAvailability.swift app/Operator/OperatorReviewScenario.swift app/Operator/OperatorStore.swift app/Operator/OperatorWritingTransfer.swift app/Operator/OperatorWritingGateway.swift app/Operator/OperatorSourceGateway.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/Operator/OperatorPromotionGateway.swift app/Operator/OperatorPromotionUndo.swift app/Operator/OperatorPromotionUndoUI.swift app/OperatorTests/OperatorPromotionIntegrationTests.swift app/Operator/OperatorPromotionNativeHistory.swift app/Operator/OperatorWritingDictation.swift app/ZEOPlayground/Voice/VoiceCapture.swift app/ZEOPlayground/Voice/VoiceState.swift
	@build/operator-client/promotion-tests
	@swiftc -warnings-as-errors -o build/operator-client/workspace-tests app/Operator/OperatorModels.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/OperatorTests/OperatorWorkspaceTests.swift
	@build/operator-client/workspace-tests
	@swiftc -O -whole-module-optimization -warnings-as-errors -o build/operator-client/workspace-migration-tests app/Operator/OperatorModels.swift app/Operator/OperatorWorkspace.swift app/Operator/OperatorWorkspaceMigration.swift app/OperatorTests/OperatorWorkspaceMigrationTests.swift
	@build/operator-client/workspace-migration-tests
	@bash app/Operator/build-operator-shell-v3.sh

.PHONY: native-ci-unit native-ci-bootstrap build-bootstrap
build-bootstrap: ## Build the Go bootstrap tool in the approved isolated worker
	@mkdir -p bin
	@$(GO) build -buildvcs=true -o bin/zeo-bootstrap ./cmd/zeo-bootstrap

native-ci-unit: ## internal/nativeci unit tests only (RULING-429/430 native macOS CI adapter)
	@go build ./internal/nativeci/... ./cmd/zeo/...
	@go vet ./internal/nativeci/...
	@go test -count=1 -race ./internal/nativeci/...

native-ci-bootstrap: build-bootstrap ## Prepare pinned native artifacts and an unsealed plan in the approved isolated macOS worker
	@test -n "$(NATIVE_CI_ROOT)" || (echo "${RED}Set NATIVE_CI_ROOT to a private runtime root${RESET}"; exit 1)
	@test -n "$(NATIVE_TART_ARCHIVE)" || (echo "${RED}Set NATIVE_TART_ARCHIVE to the pinned tart binary/archive${RESET}"; exit 1)
	@test -n "$(NATIVE_WOODPECKER_ARCHIVE)" || (echo "${RED}Set NATIVE_WOODPECKER_ARCHIVE to the pinned darwin/arm64 woodpecker-cli archive or binary${RESET}"; exit 1)
	@test -n "$(NATIVE_GO_ARCHIVE)" || (echo "${RED}Set NATIVE_GO_ARCHIVE to the pinned go1.27.0 darwin/arm64 archive${RESET}"; exit 1)
	@./bin/zeo-bootstrap native-worker --root "$(NATIVE_CI_ROOT)" --tart "$(NATIVE_TART_ARCHIVE)" --woodpecker "$(NATIVE_WOODPECKER_ARCHIVE)" --go-archive "$(NATIVE_GO_ARCHIVE)" --apply
	@echo "Native artifacts prepared; the plan remains unsealed. No VM has been created or started."

# RULING-435: inspect source without executing the tests being inspected.
# Building the checker remains an isolated-worker action. Host publication uses
# the separately qualified trusted binary selected by the publisher.
.PHONY: check-test-host-safety
check-test-host-safety: build-go ## Static guard against destructive host commands in tests
	@"$(ZEO)" check test-host-safety --root "$(REPO_ROOT)"

.PHONY: verify-publish verify-changed-secrets
# R-40 amendment 1 §1: the gate a publish receipt needs. Every content gate RULING-437 names, then format, build, vet and
# the race tests of the Go packages the change touches. It also builds and vets for macOS (darwin/arm64), where zeo runs
# and which the server's Linux `make verify` never compiles (elders' note r15 §2.2). The full `make verify` is the
# server's verdict on the PR's head.
# This list is reviewed like code and never shortened for convenience.
verify-publish: verify-projects verify-release-fragment check-test-host-safety verify-no-python verify-large-files verify-changed-secrets ## R-40a1: content gates, format, build, vet, and the changed packages' tests
	@test -z "$$(gofmt -l cmd contracts internal)" || (echo "${RED}Go files require gofmt${RESET}"; gofmt -l cmd contracts internal; exit 1)
	@go build ./...
	@go vet ./...
	@CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build ./...
	@CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go vet ./...
	@pkgs="$$(git -C "$(REPO_ROOT)" diff --name-only --diff-filter=AMR "$(RELEASE_BASE)"...HEAD -- '*.go' | while read -r f; do dirname "$$f"; done | sort -u | while read -r d; do if ls "$$d"/*.go >/dev/null 2>&1; then echo "./$$d"; fi; done)"; \
	if [ -n "$$pkgs" ]; then echo "tests of the changed packages:" $$pkgs; go test -count=1 -race -timeout 20m $$pkgs; else echo "no Go package changed"; fi
	@echo "${GREEN}=== make verify-publish GREEN ===${RESET}"

verify-changed-secrets: build-go ## Refuse a change that adds a credential-shaped string to any file it adds or modifies
	@git -C "$(REPO_ROOT)" diff --name-only --diff-filter=AMR "$(RELEASE_BASE)"...HEAD | while read -r f; do \
	  [ -f "$$f" ] || continue; \
	  "$(ZEO)" check secrets --file "$$f" >/dev/null 2>&1 || { echo "${RED}$$f:${RESET}"; "$(ZEO)" check secrets --file "$$f"; exit 1; }; \
	done
