"""Run every migration once on an authorized non-production PostgreSQL venue.

This is the evidence a migration receipt is written from. It never writes a
receipt itself: a receipt records an execution that happened, and a person
writes it after reading this script's result (issue 722, adviser note 7 §3).

The venue is a disposable local PostgreSQL whose major version and extension
versions match production, as recorded in ``docs/venue/production-target.json``
(a run that differs never passes), reached on loopback as its superuser. The
operator chose a local venue run under Pomar (2026-10-08). A bare PostgreSQL
lacks Supabase's platform roles; when they are absent this script creates
them and records that it did, so the result never passes for a Supabase
platform run.

Usage::

    ZEOCONNECT_VENUE_DATABASE_URL=postgresql://postgres@127.0.0.1:5432/postgres \\
        uv run python scripts/venue_qualify.py --venue "DESCRIPTION" \\
        --output venue-result.json
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
from collections.abc import Callable, Sequence
from dataclasses import dataclass, field
from datetime import UTC, datetime
from pathlib import Path
from typing import Any, Protocol
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "supabase" / "migrations"
SCHEMA = "zeoconnect.venue-result/v1"
LOOPBACK = frozenset({"127.0.0.1", "localhost", "::1"})
PLATFORM_ROLES = ("anon", "authenticated", "service_role")
#: The constraint whose drop and re-add the adviser asked to see (R16-6).
WATCHED_CONSTRAINT = ("revolut_enrollments", "revolut_enrollments_status_check")
POSTGRES_TESTS = ("tests/test_revolut_credentials_postgres.py",)
#: Production's versions, read before the venue run so the run is evidence for
#: the system that will be deployed (adviser note 9 Q4).
PRODUCTION_TARGET = ROOT / "docs" / "venue" / "production-target.json"


def production_target(path: Path = PRODUCTION_TARGET) -> dict[str, Any]:
    target: dict[str, Any] = json.loads(path.read_bytes())
    if target.get("schema") != "zeoconnect.production-target/v1":
        raise RuntimeError("the production target has an unknown schema")
    return target


def target_differences(
    target: dict[str, Any],
    server_version: str | None,
    installed: dict[str, str],
) -> list[str]:
    """What separates this venue from production; empty when it matches.

    The server's major version and every watched extension's installed version
    must be equal. A different server minor version is recorded, not fatal.
    """

    differences = []
    wanted_major = str(target["server_version"]).split(".")[0]
    actual_major = (server_version or "").split(".")[0].split(" ")[0]
    if actual_major != wanted_major:
        differences.append(
            f"server major {actual_major or 'unknown'} != production {wanted_major}"
        )
    for name in WATCHED_EXTENSIONS:
        wanted = target["extensions"].get(name)
        actual = installed.get(name)
        if actual != wanted:
            differences.append(
                f"{name} {actual or 'not installed'} != production {wanted}"
            )
    return differences


class Cursor(Protocol):
    def execute(self, query: Any, params: Any = ...) -> Any: ...

    def fetchone(self) -> tuple[Any, ...] | None: ...


@dataclass
class MigrationRun:
    name: str
    sha256: str
    status: str = "not_run"
    error: str | None = None


@dataclass
class VenueResult:
    venue: str
    started_at: str
    server_version: str | None = None
    vault_available: str | None = None
    #: Extension versions actually installed after the migrations ran. These are
    #: compared with the production project before any production migration
    #: (adviser note 8 §4).
    extensions_installed: dict[str, str] = field(default_factory=dict)
    platform_roles_created: list[str] = field(default_factory=list)
    migrations: list[MigrationRun] = field(default_factory=list)
    watched_constraint: str | None = None
    custody: dict[str, Any] = field(default_factory=dict)
    postgres_tests: dict[str, Any] = field(default_factory=dict)
    #: The production versions this run was matched against, and what differs.
    target: dict[str, Any] = field(default_factory=dict)
    target_differences: list[str] = field(default_factory=lambda: ["not compared"])

    @property
    def passed(self) -> bool:
        return (
            bool(self.migrations)
            and all(run.status == "applied" for run in self.migrations)
            and self.custody.get("passed") is True
            and self.postgres_tests.get("exit_code") == 0
            and not self.target_differences
        )

    def document(self) -> dict[str, Any]:
        return {
            "schema": SCHEMA,
            "venue": self.venue,
            "started_at": self.started_at,
            "server_version": self.server_version,
            "supabase_vault_available": self.vault_available,
            "extensions_installed": self.extensions_installed,
            "platform_roles_created": self.platform_roles_created,
            "migrations": [vars(run) for run in self.migrations],
            "watched_constraint": {
                "table": WATCHED_CONSTRAINT[0],
                "name": WATCHED_CONSTRAINT[1],
                "definition": self.watched_constraint,
            },
            "custody": self.custody,
            "postgres_tests": self.postgres_tests,
            "production_target": {
                "server_version": self.target.get("server_version"),
                "extensions": self.target.get("extensions"),
                "differences": self.target_differences,
                "matches": not self.target_differences,
            },
            "passed": self.passed,
        }


def venue_url(environ: dict[str, str]) -> str:
    """The venue must be local: this script runs DDL as a superuser."""

    value = environ.get("ZEOCONNECT_VENUE_DATABASE_URL", "")
    if urlparse(value).hostname not in LOOPBACK:
        raise RuntimeError("the migration venue must be a local loopback database")
    return value


def inventory(directory: Path = MIGRATIONS) -> list[MigrationRun]:
    """Every migration in apply order, bound to the bytes that will run."""

    return [
        MigrationRun(path.name, hashlib.sha256(path.read_bytes()).hexdigest())
        for path in sorted(directory.glob("*.sql"))
    ]


def ensure_platform_roles(cursor: Cursor) -> list[str]:
    created = []
    for role in PLATFORM_ROLES:
        cursor.execute("select 1 from pg_catalog.pg_roles where rolname = %s", (role,))
        if cursor.fetchone() is None:
            cursor.execute(f'create role "{role}" nologin')
            created.append(role)
    cursor.execute("create schema if not exists extensions")
    return created


def apply_migrations(
    runs: Sequence[MigrationRun],
    execute: Callable[[str], None],
    directory: Path = MIGRATIONS,
) -> None:
    """Apply in order and stop at the first failure; later ones stay not_run."""

    for run in runs:
        source = (directory / run.name).read_bytes()
        if hashlib.sha256(source).hexdigest() != run.sha256:
            run.status, run.error = "refused", "migration changed during the run"
            return
        try:
            execute(source.decode("utf-8"))
        except Exception as error:
            run.status = "failed"
            run.error = f"{type(error).__name__}: {error}".strip()[:2000]
            return
        run.status = "applied"


WATCHED_EXTENSIONS = ("supabase_vault", "pgcrypto")


def installed_extensions(cursor: Cursor) -> dict[str, str]:
    found = {}
    for name in WATCHED_EXTENSIONS:
        cursor.execute(
            "select extversion from pg_catalog.pg_extension where extname = %s",
            (name,),
        )
        row = cursor.fetchone()
        if row is not None:
            found[name] = str(row[0])
    return found


def watched_constraint(cursor: Cursor) -> str | None:
    cursor.execute(
        "select pg_catalog.pg_get_constraintdef(c.oid) "
        "from pg_catalog.pg_constraint c "
        "join pg_catalog.pg_class t on t.oid = c.conrelid "
        "where t.relname = %s and c.conname = %s",
        WATCHED_CONSTRAINT,
    )
    row = cursor.fetchone()
    return None if row is None else str(row[0])


def run_checked(command: Sequence[str], environ: dict[str, str]) -> dict[str, Any]:
    # Fixed argument lists only; nothing here comes from the venue or a request.
    completed = subprocess.run(
        list(command),
        cwd=ROOT,
        env=environ,
        capture_output=True,
        text=True,
        timeout=900,
        check=False,
    )
    tail = (completed.stdout + completed.stderr).strip().splitlines()[-25:]
    return {
        "command": list(command),
        "exit_code": completed.returncode,
        "output_tail": tail,
    }


def qualify(venue: str, url: str) -> VenueResult:
    import psycopg

    result = VenueResult(venue=venue, started_at=datetime.now(UTC).isoformat())
    result.target = production_target()
    result.migrations = inventory()
    with (
        psycopg.connect(url, autocommit=True) as connection,
        connection.cursor() as cursor,
    ):
        cursor.execute("show server_version")
        result.server_version = str((cursor.fetchone() or ("",))[0])
        cursor.execute(
            "select default_version from pg_catalog.pg_available_extensions "
            "where name = 'supabase_vault'"
        )
        row = cursor.fetchone()
        result.vault_available = None if row is None else str(row[0])
        result.platform_roles_created = ensure_platform_roles(cursor)

        def execute(sql: str) -> None:
            # One transaction per migration: a failure leaves nothing half-done.
            with connection.transaction():
                cursor.execute(sql)

        apply_migrations(result.migrations, execute)
        result.watched_constraint = watched_constraint(cursor)
        result.extensions_installed = installed_extensions(cursor)
    result.target_differences = target_differences(
        result.target, result.server_version, result.extensions_installed
    )
    if not all(run.status == "applied" for run in result.migrations):
        return result
    environ = dict(os.environ)
    environ["ZEOCONNECT_CUSTODY_TEST_DATABASE_URL"] = url
    environ["ZEOCONNECT_TEST_DATABASE_URL"] = url.replace(
        "postgresql://", "postgresql+psycopg://", 1
    )
    custody = run_checked([sys.executable, "scripts/verify_custody_roles.py"], environ)
    result.custody = {**custody, "passed": custody["exit_code"] == 0}
    result.postgres_tests = run_checked(
        [sys.executable, "-m", "pytest", "-v", "--no-cov", *POSTGRES_TESTS],
        environ,
    )
    return result


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--venue", required=True, help="who authorized which venue")
    parser.add_argument("--output", required=True, type=Path)
    arguments = parser.parse_args(argv)
    if arguments.output.exists():
        raise SystemExit("refusing to overwrite an existing venue result")
    result = qualify(arguments.venue, venue_url(dict(os.environ)))
    arguments.output.write_text(json.dumps(result.document(), indent=2) + "\n")
    print(("passed" if result.passed else "FAILED") + f": {arguments.output}")
    return 0 if result.passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
