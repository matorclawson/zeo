import json, os, sqlite3, sys, tempfile, time
sys.path.insert(0, os.getcwd())
import agent_runner, decision, run
from agent_session import AgentSession
from fake_agents import FakeAgentsClient, FakeJev, _Obj
from fake_messenger import FakeMessenger

ANSWER = {"answer": 0.9, "ask_owner": 0.08, "refuse": 0.02}
OWNERQ = {"answer": 0.1, "ask_owner": 0.85, "refuse": 0.05}
def cfg(folder, owner=5005, code="ICE42"):
    return dict(owner_telegram_id=owner, join_code=code, welcome="hi", morning_check="08:00", model="m", instructions="i",
                database=os.path.join(folder, "agent.db"), enrolled=os.path.join(folder, "enrolled.db"), sessions=os.path.join(folder, "sessions.db"))
def build(c, bot, jev, script=lambda t: ("say", "ok"), now=None):
    out = run.build(c, bot, FakeAgentsClient(script), jev, time.time() if now is None else now, make_question=lambda: {})
    out[4].sleep = lambda s: None
    return out
def rounds(c, b, n, now=None):
    db, queue, enrollment, wrapped, agent = b
    for _ in range(n):
        run.one_round(c, db, queue, enrollment, wrapped, now=now)

def A():
    print("== A: run.py --fake, then the real run in the same folder (real account 777, owner 5005)")
    d = tempfile.mkdtemp(dir=os.environ["TMPDIR"])
    fake = FakeMessenger()
    cf = cfg(d, owner=1001, code="CHANGE-ME")
    bf = build(cf, fake, FakeJev(lambda t: ANSWER))
    fake.push(2002, "/start CHANGE-ME"); rounds(cf, bf, 1)
    fake.push(2002, "hello"); rounds(cf, bf, 2)
    bf[4].close(); bf[2].close(); bf[0].connection.close()
    real = FakeMessenger(account="777")
    cr = cfg(d)
    br = build(cr, real, FakeJev(lambda t: ANSWER))
    future = time.time() + 2 * 86400
    rounds(cr, br, 3, now=future)
    db = br[0]
    print("job row:", [tuple(r) for r in db.connection.execute("SELECT id, channel, recipient FROM wake_jobs")])
    print("customers carried:", sorted(br[2].customers()))
    print("open work:", [tuple(r) for r in db.connection.execute("SELECT w.work_id, w.session_id, w.state, c.channel, c.recipient FROM work w JOIN channel_routes c ON c.work_id=w.work_id WHERE w.state IN ('pending','running')")])
    print("sent to real account:", real.sent)
    for day in range(3, 16):
        rounds(cr, br, 1, now=time.time() + day * 86400)
    print("open work after 15 days:", db.connection.execute("SELECT COUNT(*) FROM work WHERE state IN ('pending','running')").fetchone()[0], "capacity", br[1].capacity)
    real.push(5005, "hello after the wait")
    rounds(cr, br, 2, now=time.time() + 16 * 86400)
    print("owner gets:", real.sent[-1:] )

def B():
    print("== B: owner's own message and the morning job when Jev says ask_owner")
    d = tempfile.mkdtemp(dir=os.environ["TMPDIR"])
    bot = FakeMessenger(account="777")
    c = cfg(d)
    b = build(c, bot, FakeJev(lambda t: OWNERQ))
    bot.push(5005, "What should we order today?")
    rounds(c, b, 3)
    for m in bot.sent: print(m["chat_id"], "<-", m["text"])
    n = len(bot.sent)
    rounds(c, b, 3, now=time.time() + 2 * 86400)
    print("-- morning")
    for m in bot.sent[n:]: print(m["chat_id"], "<-", m["text"])

def C():
    print("== C: main() when one getUpdates fails")
    d = tempfile.mkdtemp(dir=os.environ["TMPDIR"])
    toml = os.path.join(d, "b.toml")
    with open(toml, "w") as f:
        f.write('owner_telegram_id = 5005\njoin_code = "ICE42"\nwelcome = "hi"\nmorning_check = "08:00"\nmodel = "m"\ninstructions = "i"\n')
        f.write('database = "%s/a.db"\nenrolled = "%s/e.db"\nsessions = "%s/s.db"\n' % (d, d, d))
    class Flaky(FakeMessenger):
        calls = 0
        def call(self, method, data):
            if method == "getUpdates":
                Flaky.calls += 1
                if Flaky.calls == 3:
                    raise OSError("Telegram request failed; inspect connectivity and credentials")
                if Flaky.calls > 6:
                    raise SystemExit("still running after the failure")
            return super().call(method, data)
    run.CHANNEL["Telegram"] = lambda token: Flaky(account="777")
    run.real_clients = lambda: (FakeAgentsClient(lambda t: ("say", "ok")), FakeJev(lambda t: ANSWER))
    os.environ["TELEGRAM_BOT_TOKEN"] = "1:x"
    argv, sl = sys.argv, run.time.sleep
    sys.argv = ["run.py", "--config", toml]
    run.time.sleep = lambda s: None
    try:
        run.main()
    except BaseException as e:
        print("main ended:", type(e).__name__, e, "after getUpdates calls", Flaky.calls)
    sys.argv, run.time.sleep = argv, sl
    # restore a clean Telegram entry is not needed afterwards

def D():
    print("== D: a batch holding only /start")
    d = tempfile.mkdtemp(dir=os.environ["TMPDIR"])
    bot = FakeMessenger(account="777")
    c = cfg(d)
    b = build(c, bot, FakeJev(lambda t: ANSWER))
    bot.push(2002, "/start ICE42"); rounds(c, b, 3)
    print("cursor:", [tuple(r) for r in b[0].connection.execute("SELECT * FROM channel_cursor")], "customers", sorted(b[2].customers()), "sent", len(bot.sent))
    b[2].remove(2002); rounds(c, b, 1)
    print("after remove and one more round, customers:", sorted(b[2].customers()), "sent", len(bot.sent))

def E():
    print("== E: a conversation past 100 items, with the vendor's page limit honoured")
    d = tempfile.mkdtemp(dir=os.environ["TMPDIR"])
    client = FakeAgentsClient(lambda t: ("say", "answer to " + t))
    s = client.beta.agents.sessions
    def limited(sid, *, order="desc", limit=20, **kw):
        items = list(s.data[sid]["items"])
        items = items if order == "asc" else items[::-1]
        return _Obj(data=items[:limit])
    s.items = _Obj(list=limited)
    sleeps = []
    a = AgentSession(client, os.path.join(d, "s.db"), model="m", instructions="i", tools=[], handlers={}, sleep=sleeps.append)
    n = 0
    try:
        for n in range(1, 104):
            before = len(sleeps)
            answer = a.reply("c", "turn %d" % n)
            if n >= 99 and n <= 101: print("turn", n, "->", answer, "polls", len(sleeps) - before)
    except Exception as e:
        print("turn", n, "raised", type(e).__name__, e, "seconds blocked", sum(sleeps[before:]))

def F():
    print("== F: the event sent when place_order is refused")
    a = AgentSession(FakeAgentsClient(lambda t: ("say", "x")), ":memory:", model="m", instructions="i", tools=[], handlers={}, ask_first=["place_order"])
    print(json.dumps(a._result({"name": "place_order", "arguments": {}, "turn_id": "t", "call_id": "c"})))

for f in (A, B, D, E, F, C):
    try:
        f()
    except BaseException as e:
        print("PROBE", f.__name__, "failed:", type(e).__name__, e)
