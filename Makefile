GO ?= go
CARGO ?= cargo
ZEO_LINT_PREVIEWS := --compile-and-run-only --stray-paths-only --cli-flags-only --web-values-only

.PHONY: verify format-check vet test test-bootstrap rust-verify rust-format-check rust-clippy rust-test zeo-lint
verify: format-check vet test rust-verify zeo-lint

format-check:
	@files="$$(gofmt -l cmd internal)" && test -z "$$files"

vet:
	$(GO) vet ./...

test:
	$(GO) test -race -count=1 ./...

test-bootstrap:
	$(GO) test -race -count=1 ./cmd/zeo-target-bootstrap

rust-verify: rust-format-check rust-clippy rust-test

rust-format-check:
	$(CARGO) fmt --all --check

# L3: clippy.toml disallowed-methods are errors under -D warnings.
rust-clippy:
	$(CARGO) clippy --locked --workspace --all-targets -- -D warnings

rust-test:
	$(CARGO) test --locked --workspace

# zeo-lint previews against this worktree (L1, L2, L7).
zeo-lint:
	$(CARGO) build --locked -p zeo-lint
	@bin="$$($(CARGO) metadata --format-version 1 --no-deps | sed -n 's/.*"target_directory":"\([^"]*\)".*/\1/p')/debug/zeo-lint"; \
	for preview in $(ZEO_LINT_PREVIEWS); do "$$bin" $$preview . || exit $$?; done
