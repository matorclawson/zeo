-- v2 = v1 with a wider R record (finding of the first restore test run: ALTER DEFAULT PRIVILEGES named a role that no relation owner or relation ACL mentioned, so the baseline did not create it). Every other record is unchanged. v1 is superseded.
-- zeoconnect-ops SOW-11, DB_BACKUP_PLAN_v6.md section 3.2 (canonical inventory, frozen encoding). AUTHORED ON THE MAC MINI, NOT RUN on any production database. For council read.
-- READ ONLY: only SELECT statements and session settings. The SAME file, byte for byte (its sha256 is pinned in the driver and in db_backup_restore_test_v1.sh), is run on the source (inside the held
-- snapshot) and on the restored cluster; the two outputs, each passed through LC_ALL=C sort, must be byte-identical.
-- Output: one record per line, fields separated by |, every variable string as the lowercase hex of its UTF-8 bytes, numbers as decimal digits, fixed ASCII words otherwise. Run with psql -X -q -At.
\set ON_ERROR_STOP on
SET client_encoding = 'UTF8';
SET datestyle = 'ISO, MDY';
SET intervalstyle = 'postgres';
SET bytea_output = 'hex';
SET extra_float_digits = 1;
SET timezone = 'UTC';
SET search_path = pg_catalog;

-- B: server version, from server_version_num (major = num / 10000, minor = num % 10000 for PostgreSQL 10 and later)
SELECT 'B|' || (current_setting('server_version_num')::int / 10000)::text || '|' || (current_setting('server_version_num')::int % 10000)::text;

-- X: every installed extension, its version and its schema (pg_dump omits extensions under -n, so the restore recreates them from these records with CREATE EXTENSION ... VERSION ... SCHEMA ...)
SELECT 'X|' || encode(convert_to(e.extname, 'UTF8'), 'hex') || '|' || encode(convert_to(e.extversion, 'UTF8'), 'hex') || '|' || encode(convert_to(n.nspname, 'UTF8'), 'hex')
FROM pg_extension e JOIN pg_namespace n ON n.oid = e.extnamespace;

-- R (v2): role names referenced anywhere a restore needs them, in the included schemas public and private plus the schema extensions for ownership and ACLs (the stand-in schema vault is not compared: its owner in the source is Supabase's and it is not restored): relation owners and ACLs (also column ACLs), schema owners and ACLs, function and type owners and ACLs, default privileges (owner role and grantees; schema-less default privileges are included), and the roles named by row-level security policies. Extension members are skipped everywhere (their owner is whoever ran CREATE EXTENSION, which the restore does itself). Names only; PUBLIC (0) is skipped.
SELECT DISTINCT 'R|' || encode(convert_to(r, 'UTF8'), 'hex')
FROM (
  SELECT pg_get_userbyid(c.relowner)::text AS r
  FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE n.nspname IN ('public', 'private') AND c.relkind IN ('r', 'p', 'v', 'm', 'S') AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_class'::regclass AND x.objid = c.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
  CROSS JOIN LATERAL aclexplode(c.relacl) a
  WHERE n.nspname IN ('public', 'private') AND c.relkind IN ('r', 'p', 'v', 'm', 'S') AND a.grantee <> 0 AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_class'::regclass AND x.objid = c.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_attribute t JOIN pg_class c ON c.oid = t.attrelid JOIN pg_namespace n ON n.oid = c.relnamespace
  CROSS JOIN LATERAL aclexplode(t.attacl) a
  WHERE n.nspname IN ('public', 'private') AND t.attacl IS NOT NULL AND a.grantee <> 0 AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_class'::regclass AND x.objid = c.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(n.nspowner)::text FROM pg_namespace n WHERE n.nspname IN ('public', 'private', 'extensions')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_namespace n CROSS JOIN LATERAL aclexplode(n.nspacl) a
  WHERE n.nspname IN ('public', 'private', 'extensions') AND a.grantee <> 0
  UNION
  SELECT pg_get_userbyid(p.proowner)::text
  FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace WHERE n.nspname IN ('public', 'private') AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_proc'::regclass AND x.objid = p.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace CROSS JOIN LATERAL aclexplode(p.proacl) a
  WHERE n.nspname IN ('public', 'private') AND a.grantee <> 0 AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_proc'::regclass AND x.objid = p.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(t.typowner)::text
  FROM pg_type t JOIN pg_namespace n ON n.oid = t.typnamespace WHERE n.nspname IN ('public', 'private') AND t.typtype IN ('d', 'e', 'r', 'm') AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_type'::regclass AND x.objid = t.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_type t JOIN pg_namespace n ON n.oid = t.typnamespace CROSS JOIN LATERAL aclexplode(t.typacl) a
  WHERE n.nspname IN ('public', 'private') AND a.grantee <> 0 AND NOT EXISTS (SELECT 1 FROM pg_depend x WHERE x.classid = 'pg_type'::regclass AND x.objid = t.oid AND x.deptype = 'e')
  UNION
  SELECT pg_get_userbyid(d.defaclrole)::text
  FROM pg_default_acl d LEFT JOIN pg_namespace n ON n.oid = d.defaclnamespace
  WHERE d.defaclnamespace = 0 OR n.nspname IN ('public', 'private', 'extensions')
  UNION
  SELECT pg_get_userbyid(a.grantee)::text
  FROM pg_default_acl d LEFT JOIN pg_namespace n ON n.oid = d.defaclnamespace
  CROSS JOIN LATERAL aclexplode(d.defaclacl) a
  WHERE (d.defaclnamespace = 0 OR n.nspname IN ('public', 'private', 'extensions')) AND a.grantee <> 0
  UNION
  SELECT pg_get_userbyid(u.rid)::text
  FROM pg_policy pol JOIN pg_class c ON c.oid = pol.polrelid JOIN pg_namespace n ON n.oid = c.relnamespace
  CROSS JOIN LATERAL unnest(pol.polroles) AS u(rid)
  WHERE n.nspname IN ('public', 'private') AND u.rid <> 0
) q;

-- D: external dependencies of relations and functions in public and private (objects outside pg_catalog, information_schema, public, private and pg_toast)
SELECT DISTINCT 'D|' || encode(convert_to(i.type, 'UTF8'), 'hex') || '|' || encode(convert_to(coalesce(i.schema, ''), 'UTF8'), 'hex') || '|' || encode(convert_to(coalesce(i.name, ''), 'UTF8'), 'hex')
FROM pg_depend d
CROSS JOIN LATERAL pg_identify_object(d.refclassid, d.refobjid, d.refobjsubid) i
WHERE d.deptype IN ('n', 'a')
  AND i.schema IS NOT NULL AND i.schema NOT IN ('pg_catalog', 'information_schema', 'public', 'private', 'pg_toast')
  AND (
    (d.classid = 'pg_class'::regclass AND EXISTS (SELECT 1 FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace WHERE c.oid = d.objid AND n.nspname IN ('public', 'private')))
    OR (d.classid = 'pg_proc'::regclass AND EXISTS (SELECT 1 FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace WHERE p.oid = d.objid AND n.nspname IN ('public', 'private')))
  );

-- S: per included schema, object counts (relations that are extension members are excluded everywhere)
WITH rels AS (
  SELECT c.oid, c.relkind, n.nspname
  FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE n.nspname IN ('public', 'private')
    AND NOT EXISTS (SELECT 1 FROM pg_depend d WHERE d.classid = 'pg_class'::regclass AND d.objid = c.oid AND d.deptype = 'e')
)
SELECT 'S|' || encode(convert_to(s.nspname, 'UTF8'), 'hex')
  || '|tables=' || (SELECT count(*) FROM rels r WHERE r.nspname = s.nspname AND r.relkind IN ('r', 'p'))::text
  || '|views=' || (SELECT count(*) FROM rels r WHERE r.nspname = s.nspname AND r.relkind = 'v')::text
  || '|matviews=' || (SELECT count(*) FROM rels r WHERE r.nspname = s.nspname AND r.relkind = 'm')::text
  || '|indexes=' || (SELECT count(*) FROM pg_index i JOIN rels r ON r.oid = i.indrelid WHERE r.nspname = s.nspname)::text
  || '|constraints=' || (SELECT count(*) FROM pg_constraint k JOIN rels r ON r.oid = k.conrelid WHERE r.nspname = s.nspname)::text
  || '|sequences=' || (SELECT count(*) FROM rels r WHERE r.nspname = s.nspname AND r.relkind = 'S')::text
  || '|policies=' || (SELECT count(*) FROM pg_policy p JOIN rels r ON r.oid = p.polrelid WHERE r.nspname = s.nspname)::text
FROM (VALUES ('public'), ('private')) AS s(nspname);

-- T: per included table (relkind r and p, extension members excluded, plus vault.secrets): rows, primary key column count, pk100.
-- The statements are generated and run by \gexec; each yields exactly one line.
SELECT format(
  $f$SELECT %L || (SELECT count(*) FROM %I.%I)::text || %L || %s$f$,
  'T|' || encode(convert_to(t.nspname, 'UTF8'), 'hex') || '|' || encode(convert_to(t.relname, 'UTF8'), 'hex') || '|rows=',
  t.nspname, t.relname,
  '|pkcols=' || t.k::text || '|pk100=',
  CASE WHEN t.k = 0 THEN quote_literal('none')
  ELSE format(
    $p$(SELECT md5(coalesce(string_agg(h, E'\n' ORDER BY kk COLLATE "C"), '')) FROM (SELECT encode(convert_to(x::text, 'UTF8'), 'hex') AS h, ROW(%s)::text AS kk FROM %I.%I AS x ORDER BY ROW(%s)::text COLLATE "C" LIMIT 100) AS z)$p$,
    t.cols, t.nspname, t.relname, t.cols)
  END)
FROM (
  SELECT n.nspname::text AS nspname, c.relname::text AS relname,
    coalesce((SELECT array_length(i.indkey::int2[], 1) FROM pg_index i WHERE i.indrelid = c.oid AND i.indisprimary), 0) AS k,
    coalesce((SELECT string_agg(quote_ident(a.attname), ',' ORDER BY u.ord)
              FROM pg_index i CROSS JOIN LATERAL unnest(i.indkey::int2[]) WITH ORDINALITY AS u(attnum, ord)
              JOIN pg_attribute a ON a.attrelid = i.indrelid AND a.attnum = u.attnum
              WHERE i.indrelid = c.oid AND i.indisprimary), '') AS cols
  FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE c.relkind IN ('r', 'p')
    AND ((n.nspname IN ('public', 'private')
          AND NOT EXISTS (SELECT 1 FROM pg_depend d WHERE d.classid = 'pg_class'::regclass AND d.objid = c.oid AND d.deptype = 'e'))
         OR (n.nspname = 'vault' AND c.relname = 'secrets'))
) t
\gexec
