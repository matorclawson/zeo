.DEFAULT_GOAL := help

ifneq (,$(wildcard .env.deploy))
  include .env.deploy
  export
endif

.PHONY: help install format format-check lint typecheck test verify verify-full verify-custody-live venue-qualify venue-packet run deploy deploy-login deploy-preflight check-deploy-release receipts

help:
	@echo "make verify  Run the complete local quality gate"
	@echo "make run     Start the development HTTP service"
	@echo "make verify-custody-live  Prove roles against disposable local Supabase"
	@echo "make venue-qualify  Run every migration on the authorized local venue (VENUE=..., OUTPUT=...)"
	@echo "make venue-packet  Print the frozen venue input (source, lock, migrations, checks) from a clean tree"
	@echo "make deploy  Verify, migrate Supabase, deploy Vercel, and smoke production"

install:
	uv sync --frozen
	npm ci
	@npm audit --audit-level=critical >/dev/null || { npm audit --audit-level=critical; exit 1; }

format:
	uv run ruff format app tests scripts

format-check:
	uv run ruff format --check app tests scripts

lint:
	uv run ruff check app tests scripts

typecheck:
	uv run mypy

test:
	uv run pytest --cov=app --cov-report=term-missing --cov-fail-under=90

check-deploy-release:
	uv run python scripts/deploy_release_v2.py --self-test

verify: format-check lint typecheck test check-deploy-release

verify-full:
	uv sync --frozen
	$(MAKE) --no-print-directory verify

verify-custody-live:
	@ZEOCONNECT_CUSTODY_TEST_DATABASE_URL="$${ZEOCONNECT_CUSTODY_TEST_DATABASE_URL:-postgresql://postgres:postgres@127.0.0.1:55322/postgres}" uv run python scripts/verify_custody_roles.py

# The evidence a migration receipt is written from; it writes no receipt itself.
venue-qualify:
	@test -n "$(VENUE)" || { echo "VENUE= must say who authorized which venue"; exit 2; }
	@test -n "$(OUTPUT)" || { echo "OUTPUT= must name a new result file"; exit 2; }
	uv run python scripts/venue_qualify.py --venue "$(VENUE)" --output "$(OUTPUT)"

# The frozen input Pomar runs; refuses a dirty tree (docs/venue/receipt-policy.md).
venue-packet:
	@uv run python scripts/venue_packet.py

run:
	uv run uvicorn app.main:app --reload

deploy-login:
	node_modules/.bin/vercel login
	node_modules/.bin/supabase login

deploy-preflight: check-deploy-release
	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py

receipts:
	@uv run python scripts/check_migration_receipts.py

deploy: install verify-full receipts
	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py --production
