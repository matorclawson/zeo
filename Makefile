GO ?= go
CARGO ?= cargo
ZEO_LINT_PREVIEWS := --compile-and-run-only --stray-paths-only --build-hygiene-only --release-profile-only --go-paths-only --cli-flags-only --web-values-only

# L6: reproducible release. One codegen unit (Cargo.toml), source paths remapped, and
# SOURCE_DATE_EPOCH from the commit time, so two clean builds of one commit match byte for byte.
SOURCE_DATE_EPOCH ?= $(shell git log -1 --format=%ct)
CARGO_HOME ?= $(HOME)/.cargo
RELEASE_RUSTFLAGS := --remap-path-prefix=$(CURDIR)=/zeo --remap-path-prefix=$(CARGO_HOME)=/cargo

# L5: every repository offers make build, make verify and make clean.
.PHONY: build clean release verify format-check vet test test-bootstrap rust-verify rust-format-check rust-clippy rust-test zeo-lint
build:
	$(GO) build ./...
	$(CARGO) build --locked --workspace

release:
	SOURCE_DATE_EPOCH=$(SOURCE_DATE_EPOCH) RUSTFLAGS="$(RELEASE_RUSTFLAGS)" $(CARGO) build --release --locked --workspace

verify: format-check vet test rust-verify zeo-lint

# Removes this workspace's Cargo build output; Go's shared build cache is left alone.
clean:
	$(CARGO) clean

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

# zeo-lint previews against this worktree (L1, L2, L4, L5, L6, L7).
zeo-lint:
	$(CARGO) build --locked -p zeo-lint
	@bin="$$($(CARGO) metadata --format-version 1 --no-deps | sed -n 's/.*"target_directory":"\([^"]*\)".*/\1/p')/debug/zeo-lint"; \
	for preview in $(ZEO_LINT_PREVIEWS); do "$$bin" $$preview . || exit $$?; done
