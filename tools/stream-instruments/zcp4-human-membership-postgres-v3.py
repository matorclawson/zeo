# PROVES: Live migrated PostgreSQL membership RLS and actual Web repository isolation.
# PAID-FAILURE: connection-program-682 SOW04 requires actual roles beyond SQLite green.
# proven-at: rodriveracom/zeoconnect@cf1fac03447e5330c21fd4fe4216281612e2e41c
"""Run with the private service interpreter against disposable local Supabase only."""
from __future__ import annotations
import argparse
from datetime import UTC, datetime, timedelta
from pathlib import Path
import sys
from uuid import UUID, uuid4
import psycopg
from psycopg import sql
from psycopg.types.json import Jsonb
from sqlalchemy import create_engine, event, text

parser = argparse.ArgumentParser()
parser.add_argument("worktree", type=Path)
args = parser.parse_args()
sys.path.insert(0, str(args.worktree.resolve()))
from app.identity.human import VerifiedHuman
from app.identity.memberships import OrganizationMembership, SqlMembershipRepository

# Fixed disposable local endpoint; no deployed URL or caller-selected role.
DSN = "postgresql://postgres:postgres@127.0.0.1:55322/postgres"
issuer = "https://abcdefghijklmnopqrst.supabase.co/auth/v1"
subject, other = uuid4(), uuid4()
prefix = "proof-" + uuid4().hex
now = datetime.now(UTC)
records = [
    (prefix + "-a", subject, issuer, "active", None),
    (prefix + "-b", subject, issuer, "active", None),
    (prefix + "-other", other, issuer, "active", None),
    (prefix + "-issuer", subject, issuer + "/foreign", "active", None),
    (prefix + "-expired", subject, issuer, "active", now - timedelta(seconds=1)),
    (prefix + "-revoked", subject, issuer, "revoked", None),
]
engine = create_engine(
    DSN.replace("postgresql://", "postgresql+psycopg://", 1),
    pool_size=1, max_overflow=0,
 )
@event.listens_for(engine, "connect")
def restricted_connection(dbapi_connection, _record):
    with dbapi_connection.cursor() as cursor:
        cursor.execute("set role zeoconnect_web")
    dbapi_connection.commit()

try:
    with psycopg.connect(DSN) as admin:
        # Fixture setup only: login principals are provisioned separately from
        # non-login runtime roles. Restore membership after this disposable proof.
        existing_web_member = admin.execute("select pg_has_role('postgres', 'zeoconnect_web', 'member')").fetchone()[0]
        if not existing_web_member:
            admin.execute("grant zeoconnect_web to postgres")
        with admin.cursor() as cur:
            for org, sub, origin, state, expiry in records:
                member = OrganizationMembership(
                    issuer=origin, subject=sub, organization_id=org,
                    organization_name="Test organization", account_id="private-account",
                    role="member", status=state, revision=1, expires_at=expiry,
                )
                cur.execute(
                    "insert into public.organization_memberships "
                    "(issuer, subject, organization_id, status, expires_at, document) "
                    "values (%s,%s,%s,%s,%s,%s)",
                    (origin, sub, org, state, expiry, Jsonb(member.model_dump(mode="json"))),
                )
    with engine.connect() as conn:
        assert conn.scalar(text("select current_user")) == "zeoconnect_web"
        assert conn.scalar(text("select count(*) from public.organization_memberships")) == 0
    repository = SqlMembershipRepository(engine)
    human = VerifiedHuman(issuer=issuer, subject=subject, display_label="same@example.test")
    assert [m.organization_id for m in repository.list_for_human(human, now=now)] == [prefix + "-a", prefix + "-b"]
    second = VerifiedHuman(issuer=issuer, subject=other, display_label="same@example.test")
    assert [m.organization_id for m in repository.list_for_human(second, now=now)] == [prefix + "-other"]
    assert [m.organization_id for m in repository.list_for_human(human, now=now, after=prefix + "-a", limit=1)] == [prefix + "-b"]
    # A pooled connection must not retain the preceding subject outside its transaction.
    with engine.connect() as conn:
        assert conn.scalar(text("select count(*) from public.organization_memberships")) == 0
    with psycopg.connect(DSN) as admin:
        for role in ("zeoconnect_web", "zeoconnect_broker", "anon", "authenticated", "service_role"):
            with admin.transaction(force_rollback=True):
                admin.execute(sql.SQL("grant {} to postgres").format(sql.Identifier(role)))
                admin.execute(sql.SQL("set local role {}").format(sql.Identifier(role)))
                assert admin.execute("select current_user").fetchone() == (role,)
                if role != "zeoconnect_web":
                    try:
                        with admin.transaction():
                            admin.execute("select * from public.organization_memberships")
                    except psycopg.errors.InsufficientPrivilege:
                        pass
                    else:
                        raise AssertionError(role + " unexpectedly reads membership")
                try:
                    with admin.transaction():
                        admin.execute("delete from public.organization_memberships where organization_id = %s", (prefix + "-a",))
                except psycopg.errors.InsufficientPrivilege:
                    pass
                else:
                    raise AssertionError(role + " unexpectedly mutates membership")
    print("PASS: real Web SQL reader isolates issuer/subject, expiry, revocation and pagination")
    print("PASS: transaction-local identity does not leak across pooled requests")
    print("PASS: Web cannot write; Broker, anon, authenticated and service_role cannot read/write")
finally:
    engine.dispose()
    with psycopg.connect(DSN) as admin:
        admin.execute("delete from public.organization_memberships where organization_id like %s", (prefix + "%",))
        if not existing_web_member:
            admin.execute("revoke zeoconnect_web from postgres")
