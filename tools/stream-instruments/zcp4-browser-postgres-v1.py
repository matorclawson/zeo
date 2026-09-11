# PROVES: Browser claims, refresh, logout ordering and RLS on actual local PostgreSQL.
# PAID-FAILURE: SOW06 logout review found callback completion could outlive sign-out.
# proven-at: rodriveracom/zeoconnect@67335bc20c6775702127b066c88f1c68c20b346c
"""Run with the private service interpreter; fixed disposable local DB only."""
from __future__ import annotations
import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import UTC, datetime, timedelta
from pathlib import Path
import secrets
import sys
from threading import Barrier
from uuid import uuid4
import psycopg
from psycopg import sql
from sqlalchemy import create_engine, event, text
from pydantic import SecretStr

parser = argparse.ArgumentParser()
parser.add_argument("worktree", type=Path)
args = parser.parse_args()
sys.path.insert(0, str(args.worktree.resolve()))
from app.identity.browser_auth import HumanTokens
from app.identity.browser_store import BrowserStateError, SqlBrowserStore, digest
from app.identity.human import VerifiedHuman

DSN = "postgresql://postgres:postgres@127.0.0.1:55322/postgres"
now = datetime.now(UTC)
human = VerifiedHuman(issuer="https://abcdefghijklmnopqrst.supabase.co/auth/v1", subject=uuid4(), display_label="Local fixture")
browser, verifier, session = [SecretStr(secrets.token_urlsafe(48)) for _ in range(3)]
tokens = HumanTokens(human=human, access_token=SecretStr(secrets.token_urlsafe(48)), refresh_token=SecretStr(secrets.token_urlsafe(48)), access_expires_at=now + timedelta(hours=1))
rotated = HumanTokens(human=human, access_token=SecretStr(secrets.token_urlsafe(48)), refresh_token=SecretStr(secrets.token_urlsafe(48)), access_expires_at=now + timedelta(hours=1))
flow_ids = []
session_hashes = [digest(session)]
engine = create_engine(DSN.replace("postgresql://", "postgresql+psycopg://", 1), pool_size=3)
@event.listens_for(engine, "connect")
def restricted(connection, _record):
    with connection.cursor() as cursor:
        cursor.execute("set role zeoconnect_web")
    connection.commit()

def pending():
    flow = uuid4(); flow_ids.append(flow)
    store.start(flow_id=flow, browser=browser, verifier=verifier, issuer=human.issuer, now=now)
    return flow

def concurrent(action):
    barrier = Barrier(2)
    def run():
        barrier.wait()
        try:
            action(); return "winner"
        except BrowserStateError:
            return "refused"
    with ThreadPoolExecutor(max_workers=2) as pool:
        futures = [pool.submit(run) for _ in range(2)]
        assert sorted(f.result(timeout=10) for f in futures) == ["refused", "winner"]

existing_set = True
try:
    with psycopg.connect(DSN) as admin:
        existing_set = admin.execute("select pg_has_role('postgres','zeoconnect_web','set')").fetchone()[0]
        if not existing_set:
            admin.execute("grant zeoconnect_web to postgres")
    store = SqlBrowserStore(engine)
    with engine.connect() as conn:
        assert conn.scalar(text("select current_user")) == "zeoconnect_web"
        for table in ("human_login_flows", "human_browser_sessions"):
            assert conn.scalar(text("select count(*) from public." + table)) == 0
    flow = pending()
    concurrent(lambda: store.claim(flow_id=flow, browser=browser, verifier=verifier, issuer=human.issuer, now=now))
    store.finish(flow_id=flow, browser=browser, session=session, tokens=tokens, now=now)
    assert store.identity(session=session, access=tokens.access_token, now=now).subject == human.subject
    concurrent(lambda: store.claim_refresh(session=session, refresh=tokens.refresh_token, now=now))
    store.finish_refresh(session=session, previous_refresh=tokens.refresh_token, tokens=rotated, now=now)
    try:
        store.claim_refresh(session=session, refresh=tokens.refresh_token, now=now)
    except BrowserStateError:
        pass
    else:
        raise AssertionError("old refresh was reused")
    for complete_first in (False, True):
        flow = pending()
        store.claim(flow_id=flow, browser=browser, verifier=verifier, issuer=human.issuer, now=now)
        later = SecretStr(secrets.token_urlsafe(48)); session_hashes.append(digest(later))
        if complete_first:
            store.finish(flow_id=flow, browser=browser, session=later, tokens=tokens, now=now)
        store.revoke(session=session, browser=browser)
        if not complete_first:
            try:
                store.finish(flow_id=flow, browser=browser, session=later, tokens=tokens, now=now)
            except BrowserStateError:
                pass
            else:
                raise AssertionError("callback survived earlier logout")
        try:
            store.identity(session=later, access=tokens.access_token, now=now)
        except BrowserStateError:
            pass
        else:
            raise AssertionError("logout left a usable browser session")
    with engine.connect() as conn:
        assert conn.scalar(text("select count(*) from public.human_browser_sessions")) == 0
    with psycopg.connect(DSN) as admin:
        for role in ("zeoconnect_broker", "anon", "authenticated", "service_role"):
            with admin.transaction(force_rollback=True):
                admin.execute(sql.SQL("grant {} to postgres").format(sql.Identifier(role)))
                admin.execute(sql.SQL("set local role {}").format(sql.Identifier(role)))
                for table in ("human_login_flows", "human_browser_sessions"):
                    try:
                        with admin.transaction():
                            admin.execute(sql.SQL("select * from public.{}").format(sql.Identifier(table)))
                    except psycopg.errors.InsufficientPrivilege:
                        pass
                    else:
                        raise AssertionError(role + " can read browser state")
        try:
            with admin.transaction():
                admin.execute("update public.human_browser_sessions set browser_digest=null,status='active' where session_digest=%s", (digest(session),))
        except psycopg.errors.CheckViolation:
            pass
        else:
            raise AssertionError("active session accepted an unbound browser")
    print("PASS: actual Web role; exactly one of two SQL callback and refresh claimants wins")
    print("PASS: refresh rotation refuses its prior credential; both logout/callback orderings refuse later use")
    print("PASS: RLS context resets; Broker/public roles cannot read either browser table; NULL active binding refuses")
finally:
    engine.dispose()
    with psycopg.connect(DSN) as admin:
        admin.execute("delete from public.human_browser_sessions where session_digest=any(%s)", (session_hashes,))
        admin.execute("delete from public.human_login_flows where flow_id=any(%s)", (flow_ids,))
        if not existing_set:
            admin.execute("revoke zeoconnect_web from postgres")
