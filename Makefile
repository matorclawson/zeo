# ZEO distribution development entry point. See make help and docs/development.md.
.DEFAULT_GOAL := help
GO ?= go
export GO

.PHONY: help help-all doctor setup hooks verify lint format-check vet test test-bootstrap build run release-candidate release clean builder-check

help: ## First-time guide and five starting commands
	@printf '%s\n' 'ZEO: candidate tools for assembling a Linux agent-organization platform.' 'An integrated installer and qualified distribution are not available yet.' '' 'Start here:' '  make doctor    Check development prerequisites without changing anything' '  make setup     Check prerequisites and install the lightweight Git guard' '  make verify    Run the complete source gate on an admitted Linux builder' '  make build     Build candidate CLI binaries on an admitted Linux builder' '  make run       Show the release-preflight CLI usage from an existing build' '' 'make help-all lists every target; docs/development.md explains scope and fixes.' 'Builds/tests run through zeoconnect on production-03/04, never on this Mac.'

help-all: ## List every target and its purpose
	@awk 'BEGIN { FS = ":.*## " } /^[a-zA-Z0-9_-]+:.*## / { printf "  %-18s %s\n", $$1, $$2 }' Makefile

doctor: ## Read-only development checks; never certifies an installed platform
	@sh scripts/doctor.sh

setup: ## Install hooks and check prerequisites; no downloads or builds
	@$(MAKE) hooks
	@$(MAKE) doctor

hooks: ## Install the pre-push main guard without overwriting another hook
	@sh scripts/hooks.sh install

builder-check: ## Refuse builds/tests outside the admitted non-root Linux builders
	@sh scripts/builder-check.sh

verify: ## Complete source gate: formatting, shell lint, Go vet/types and race tests
	@$(MAKE) builder-check
	@$(MAKE) lint
	@$(MAKE) vet
	@$(MAKE) test

lint: ## Check Go formatting and POSIX shell syntax without changing files
	@$(MAKE) format-check
	@for file in scripts/*.sh scripts/pre-push; do sh -n "$$file" || exit; done

format-check: ## Reject unformatted Go source; report the files needing gofmt
	@sh scripts/builder-check.sh
	@root="$$(GOTOOLCHAIN=local $(GO) env GOROOT)" && files="$$("$$root/bin/gofmt" -l cmd internal)" && { test -z "$$files" || { printf '%s\n' "$$files"; exit 1; }; }

vet: ## Check Go compiler/type and vet diagnostics across all packages
	@sh scripts/builder-check.sh
	GOTOOLCHAIN=local $(GO) vet ./...

test: ## Run every Go test with race detection and without cached results
	@sh scripts/builder-check.sh
	GOTOOLCHAIN=local CGO_ENABLED=1 $(GO) test -race -count=1 ./...

test-bootstrap: ## Run the focused unprivileged bootstrap fixture tests
	@sh scripts/builder-check.sh
	GOTOOLCHAIN=local CGO_ENABLED=1 $(GO) test -race -count=1 ./cmd/zeo-target-bootstrap

build: ## Build all candidate CLI binaries into build/bin on an admitted builder
	@sh scripts/builder-check.sh
	@mkdir -p build/bin
	GOTOOLCHAIN=local $(GO) build -trimpath -o build/bin/ ./cmd/...

run: ## Print existing release-preflight binary usage; never builds or installs
	@test -x build/bin/zeo-release || { printf '%s\n' 'FIX: obtain a verified builder-produced build/bin/zeo-release first'; exit 1; }
	@build/bin/zeo-release --help

release-candidate: ## Explain candidate prerequisites; refuse an unqualified upload
	@printf '%s\n' 'HELD: no qualified distribution candidate packager/upload route exists.' 'Candidates require an exact commit, Linux gate, version vX.Y.Z-rc.N and checksums.' 'The merger promotes the same approved candidate bytes; no seat publishes or rebuilds a release.'
	@exit 1

release: ## Explain the held distribution release; refuse to publish a candidate
	@printf '%s\n' 'HELD: no qualified integrated ZEO distribution or release publisher exists.' 'Use the candidate zeo-release preflight via make run; it does not install or authorize a release.' 'See REQUIREMENTS.md and docs/one-line-install.md for acceptance requirements.'
	@exit 1

clean: ## Remove only this Makefile build directory, refusing a symlink
	@test ! -L build || { printf '%s\n' 'FIX: build is a symlink; refusing cleanup'; exit 1; }
	@rm -rf -- build
