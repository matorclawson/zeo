# PR 17 — the guard, alone, against `main`

head `85ea657d0558a7927c33f86db27b067619aed9e6` · base `main` `e26034e41d71611680210b2a512424a9e42016c2` · `make verify`: deploy release v2 instrument self-test passed · **no runtime behaviour changes.**

Exactly the files you listed, nothing else. `main` had 16 unguarded migrations.

1. `scripts/check_migration_receipts.py` in its R16-2 form: sha256 of the certified bytes, `label: value` parsing.
2. Guard calls in both deploy scripts, inside `main()`, after the offline `--self-test` and before any call that can reach a database.
3. `receipts` target, and `deploy` depends on it.
4. `supabase/receipts/README.md`; **no receipts**, so all 16 migrations refuse.
5. Two tests: the rule, in a tmp dir; and today's state, separately.

## Diff `e26034e41d71..85ea657d0558`

```
 CHANGELOG.md                        |  18 ++++++
 Makefile                            |   7 ++-
 scripts/check_migration_receipts.py |  87 +++++++++++++++++++++++++++
 scripts/deploy_release_v1.py        |  14 +++++
 scripts/deploy_release_v2.py        |  14 +++++
 supabase/receipts/README.md         |  27 +++++++++
 tests/test_migration_receipts.py    | 113 ++++++++++++++++++++++++++++++++++++
 7 files changed, 278 insertions(+), 2 deletions(-)
```

````diff
diff --git a/CHANGELOG.md b/CHANGELOG.md
index ba50b87..c6abf70 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,24 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Deployment refuses any migration that has never run on an authorized venue
+
+The standing label DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE was a
+discipline; it is now mechanical, and it lands on its own because `main`
+carries 16 migrations that have never run against PostgreSQL.
+
+Every migration needs a receipt under `supabase/receipts/` naming the venue,
+the date, the result, and the **sha256 of the exact bytes that ran**, so a
+migration edited after its receipt is refused again. `make deploy` and both
+deploy scripts refuse without one, each inside `main()` after the offline
+self-test and before any call that can reach a database, so neither the
+Makefile nor a direct invocation can bypass it. `make deploy-preflight` is
+covered too: it runs the same entry point, which pushes migrations before it
+reaches the production branch.
+
+**There are no receipts, so every migration is refused. That is the intended
+state** until a venue is authorized. This changes no runtime behaviour.
+
 ### Revolut Business read path: assisted enrollment service
 
 - `RevolutEnrollmentService`, service layer only, with **no routes**: it is the
diff --git a/Makefile b/Makefile
index 092e52c..68b1368 100644
--- a/Makefile
+++ b/Makefile
@@ -5,7 +5,7 @@ ifneq (,$(wildcard .env.deploy))
   export
 endif
 
-.PHONY: help install format format-check lint typecheck test verify verify-full verify-custody-live run deploy deploy-login deploy-preflight check-deploy-release
+.PHONY: help install format format-check lint typecheck test verify verify-full verify-custody-live run deploy deploy-login deploy-preflight check-deploy-release receipts
 
 help:
 	@echo "make verify  Run the complete local quality gate"
@@ -55,5 +55,8 @@ deploy-login:
 deploy-preflight: check-deploy-release
 	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py
 
-deploy: install verify-full
+receipts:
+	@uv run python scripts/check_migration_receipts.py
+
+deploy: install verify-full receipts
 	@SUPABASE_ACCESS_TOKEN="$${SUPABASE_ACCESS_TOKEN:-}" uv run python scripts/deploy_release_v2.py --production
diff --git a/scripts/check_migration_receipts.py b/scripts/check_migration_receipts.py
new file mode 100644
index 0000000..210b160
--- /dev/null
+++ b/scripts/check_migration_receipts.py
@@ -0,0 +1,87 @@
+"""Refuse to apply a migration that has never run on an authorized venue.
+
+The standing label on this work is DEFERRED UNTIL RUNTIME-READY AUTHORIZED
+VENUE. This makes it mechanical rather than remembered: every migration needs a
+receipt under ``supabase/receipts/`` recording where it ran, when, what
+happened, and **the sha256 of the exact bytes that ran**. A migration edited
+after its receipt no longer matches and is refused again, so a receipt cannot
+certify one file and let another be deployed.
+
+It proves nothing about what a receipt claims. It ensures only that a claim was
+made deliberately, about a specific file, by someone who wrote it down.
+"""
+
+from __future__ import annotations
+
+import hashlib
+import re
+import sys
+from pathlib import Path
+
+ROOT = Path(__file__).resolve().parent.parent
+MIGRATIONS = ROOT / "supabase" / "migrations"
+RECEIPTS = ROOT / "supabase" / "receipts"
+REQUIRED = ("migration", "venue", "date", "sha256", "result")
+_FIELD = re.compile(r"^\**(?P<label>[a-z0-9]+)\**\s*:\s*(?P<value>.*?)\s*$", re.I)
+
+
+def fields(text: str) -> dict[str, str]:
+    """Parse ``label: value`` lines. A label found anywhere else does not count."""
+
+    found: dict[str, str] = {}
+    for line in text.splitlines():
+        matched = _FIELD.match(line.strip().lstrip("-*").strip())
+        if matched:
+            label = matched.group("label").lower()
+            value = matched.group("value").strip().strip("`")
+            if label not in found and value:
+                found[label] = value
+    return found
+
+
+def unreceipted(migrations: Path = MIGRATIONS, receipts: Path = RECEIPTS) -> list[str]:
+    """Why each migration may not be applied. Empty means every one may."""
+
+    refused = []
+    for migration in sorted(migrations.glob("*.sql")):
+        receipt = receipts / f"{migration.name}.md"
+        if not receipt.exists():
+            refused.append(f"{migration.name}: no receipt")
+            continue
+        stated = fields(receipt.read_text())
+        absent = [name for name in REQUIRED if name not in stated]
+        if absent:
+            refused.append(f"{migration.name}: receipt omits {', '.join(absent)}")
+            continue
+        if stated["migration"] != migration.name:
+            refused.append(f"{migration.name}: receipt names {stated['migration']!r}")
+            continue
+        digest = hashlib.sha256(migration.read_bytes()).hexdigest()
+        if stated["sha256"].lower() != digest:
+            refused.append(
+                f"{migration.name}: edited since its receipt "
+                f"(is {digest[:12]}, receipt says {stated['sha256'][:12]})"
+            )
+    return refused
+
+
+def main() -> int:
+    refused = unreceipted()
+    if not refused:
+        print(f"every migration in {MIGRATIONS.name} has a matching receipt")
+        return 0
+    print("refusing to apply: migrations without a matching receipt", file=sys.stderr)
+    for line in refused:
+        print(f"  {line}", file=sys.stderr)
+    print(
+        "\nEach needs supabase/receipts/<migration>.md with migration, venue, date, "
+        "sha256 and result of an execution on an AUTHORIZED non-production "
+        "PostgreSQL.\nWhile no venue is authorized this refusal is the intended "
+        "state.",
+        file=sys.stderr,
+    )
+    return 1
+
+
+if __name__ == "__main__":
+    raise SystemExit(main())
diff --git a/scripts/deploy_release_v1.py b/scripts/deploy_release_v1.py
index af33999..ff61b55 100644
--- a/scripts/deploy_release_v1.py
+++ b/scripts/deploy_release_v1.py
@@ -221,6 +221,20 @@ def main() -> None:
     if "--self-test" in sys.argv:
         self_test()
         return
+
+    sys.path.insert(0, str(Path(__file__).resolve().parent))
+    from check_migration_receipts import unreceipted
+
+    # The freeze is mechanical, not remembered: no migration reaches any
+    # database until it has run on an authorized non-production PostgreSQL and
+    # the exact bytes were recorded. Before any network call, in every entry
+    # point, so neither the Makefile nor a direct invocation can bypass it.
+    if unreceipted():
+        raise ReleaseRefusal(
+            "migrations without a matching receipt; run "
+            "scripts/check_migration_receipts.py"
+        )
+
     project_ref = os.environ.get("DEPLOY_SUPABASE_PROJECT_REF", "")
     if not project_ref:
         raise ReleaseRefusal(
diff --git a/scripts/deploy_release_v2.py b/scripts/deploy_release_v2.py
index c828b58..3d006f2 100644
--- a/scripts/deploy_release_v2.py
+++ b/scripts/deploy_release_v2.py
@@ -433,6 +433,20 @@ def main() -> None:
     if "--self-test" in sys.argv:
         self_test()
         return
+
+    sys.path.insert(0, str(Path(__file__).resolve().parent))
+    from check_migration_receipts import unreceipted
+
+    # The freeze is mechanical, not remembered: no migration reaches any
+    # database until it has run on an authorized non-production PostgreSQL and
+    # the exact bytes were recorded. Before any network call, in every entry
+    # point, so neither the Makefile nor a direct invocation can bypass it.
+    if unreceipted():
+        raise ReleaseRefusal(
+            "migrations without a matching receipt; run "
+            "scripts/check_migration_receipts.py"
+        )
+
     commit = assert_source()
     vercel = str(ROOT / "node_modules/.bin/vercel")
     supabase = str(ROOT / "node_modules/.bin/supabase")
diff --git a/supabase/receipts/README.md b/supabase/receipts/README.md
new file mode 100644
index 0000000..1777b14
--- /dev/null
+++ b/supabase/receipts/README.md
@@ -0,0 +1,27 @@
+# Migration execution receipts
+
+A migration may not be pushed to production until it has been executed on an
+authorized non-production PostgreSQL and the result recorded here. One file per
+migration, named exactly as the migration, with a `.md` suffix:
+
+    supabase/receipts/20260921210000_runtime_identities_and_tenant_policies.sql.md
+
+Each receipt states, as `label: value` lines:
+
+- **migration:** the file name it certifies
+- **venue:** what it ran against, and who authorized that venue
+- **date:** when it ran, as YYYY-MM-DD
+- **sha256:** the digest of the exact bytes that ran
+- **result:** what happened, including anything that failed and was fixed
+
+The digest is what binds a receipt to a file. Edit a migration after its
+receipt and it is refused again, because a receipt may certify only the bytes
+that actually ran.
+
+`make deploy` refuses to run while any migration lacks one. That refusal is the
+intended state until a venue is authorized: **this directory is deliberately
+empty of receipts.** Nothing here has run against PostgreSQL.
+
+A receipt is a record of an execution that happened. Writing one for an
+execution that did not happen defeats the only guard standing between an
+unexecuted migration and production.
diff --git a/tests/test_migration_receipts.py b/tests/test_migration_receipts.py
new file mode 100644
index 0000000..e055090
--- /dev/null
+++ b/tests/test_migration_receipts.py
@@ -0,0 +1,113 @@
+"""The deployment freeze, as a rule and as today's state.
+
+Nothing here runs against PostgreSQL. These tests check that no migration can
+be applied without a receipt recording an execution on an authorized venue, and
+that no such receipt exists yet.
+"""
+
+from __future__ import annotations
+
+import hashlib
+from importlib.machinery import SourceFileLoader
+from pathlib import Path
+from typing import Any
+
+ROOT = Path(__file__).resolve().parents[1]
+MIGRATIONS = ROOT / "supabase" / "migrations"
+
+
+def _receipts_module() -> Any:
+    return SourceFileLoader(
+        "check_migration_receipts",
+        str(ROOT / "scripts" / "check_migration_receipts.py"),
+    ).load_module()
+
+
+def test_no_migration_is_deployable_today_and_every_entry_point_refuses() -> None:
+    """The state of this repository: no receipts, so every migration refuses."""
+
+    refused = _receipts_module().unreceipted()
+    assert {line.split(":")[0] for line in refused} == {
+        path.name for path in MIGRATIONS.glob("*.sql")
+    }, refused
+    assert not list((ROOT / "supabase" / "receipts").glob("*.sql.md"))
+    # Every path that can apply a migration consults it, and `make deploy`
+    # depends on the standalone check as well.
+    assert "receipts" in (ROOT / "Makefile").read_text()
+    for script in ("deploy_release_v1.py", "deploy_release_v2.py"):
+        source = (ROOT / "scripts" / script).read_text()
+        assert "unreceipted()" in source, script
+        # Before anything that could reach a database, and after the
+        # self-test short-circuit, which `make verify` runs offline.
+        # Inside main(), before any call that could reach a database.
+        body = source.split("def main(", 1)[1]
+        assert "unreceipted()" in body, script
+        reaching = [
+            body.index(call)
+            for call in ("assert_supabase(", "ensure_project(")
+            if call in body
+        ]
+        assert reaching, script
+        assert body.index("unreceipted()") < min(reaching), script
+
+
+def test_a_receipt_certifies_the_exact_bytes_that_ran(tmp_path: Path) -> None:
+    """R16-2. A migration edited after its receipt is refused again."""
+
+    module = _receipts_module()
+    migrations, receipts = tmp_path / "migrations", tmp_path / "receipts"
+    migrations.mkdir()
+    receipts.mkdir()
+    migration = migrations / "20260101000000_example.sql"
+    migration.write_text("select 1;\n")
+    digest = hashlib.sha256(migration.read_bytes()).hexdigest()
+    receipt = receipts / "20260101000000_example.sql.md"
+
+    def refused() -> list[str]:
+        return list(module.unreceipted(migrations, receipts))
+
+    assert refused() == ["20260101000000_example.sql: no receipt"]
+
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local PostgreSQL 16, authorized by the operator\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied, no error\n"
+    )
+    assert refused() == []
+
+    # The same text with one field emptied, and with a label that is only a
+    # substring of a sentence: neither is a claim.
+    receipt.write_text(receipt.read_text().replace("date: 2026-01-01", "date:"))
+    assert "omits date" in refused()[0]
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local\n"
+        "It has no date at all, though the word date appears here.\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert "omits date" in refused()[0]
+
+    # A receipt that names another migration does not certify this one.
+    receipt.write_text(
+        "migration: 20260101000000_other.sql\n"
+        "venue: local\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert "names" in refused()[0]
+
+    # And the whole point: edit the migration after its receipt.
+    receipt.write_text(
+        "migration: 20260101000000_example.sql\n"
+        "venue: local\n"
+        "date: 2026-01-01\n"
+        f"sha256: {digest}\n"
+        "result: applied\n"
+    )
+    assert refused() == []
+    migration.write_text("select 1;\ndrop table connections;\n")
+    assert "edited since its receipt" in refused()[0]
````
