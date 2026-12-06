-- v2 = v1 + council N7: pg_dump writes NO MATERIALIZED VIEW DATA entry for an unpopulated materialized view (tested on PostgreSQL 17.11), so that entry is expected only when c.relispopulated. v1 is superseded.
-- zeoconnect-ops SOW-11, DB_BACKUP_PLAN_v6.md section 3.1b (table-of-contents check by mode and object kind, with identities). AUTHORED ON THE MAC MINI, NOT RUN on any production database. For council read.
-- READ ONLY (SELECT only). Run inside the held snapshot with psql -X -q -At -v mode=<a|b|c>. Output: one line per expected pg_restore --list entry, KIND|schema|name (raw names, no quoting),
-- to be compared, after LC_ALL=C sort, with the same lines parsed from the archive's table of contents. Relations that are extension members are excluded.
--   mode a: data-bearing dump of schemas public and private
--   mode b: the single table vault.secrets with its data
--   mode c: schema-only dump of schema extensions (definitions, never data and never sequence values)
\set ON_ERROR_STOP on
SET search_path = pg_catalog;

-- mode a
SELECT k.kind || '|' || n.nspname || '|' || c.relname
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
CROSS JOIN LATERAL (VALUES
  ('TABLE',                  c.relkind IN ('r', 'p')),
  ('TABLE DATA',             c.relkind = 'r'),
  ('SEQUENCE SET',           c.relkind = 'S'),
  ('VIEW',                   c.relkind = 'v'),
  ('MATERIALIZED VIEW',      c.relkind = 'm'),
  ('MATERIALIZED VIEW DATA', c.relkind = 'm' AND c.relispopulated)
) AS k(kind, applies)
WHERE :'mode' = 'a' AND k.applies
  AND n.nspname IN ('public', 'private')
  AND NOT EXISTS (SELECT 1 FROM pg_depend d WHERE d.classid = 'pg_class'::regclass AND d.objid = c.oid AND d.deptype = 'e');

-- mode b
SELECT 'TABLE|vault|secrets' WHERE :'mode' = 'b';
SELECT 'TABLE DATA|vault|secrets' WHERE :'mode' = 'b';

-- mode c (definitions only: no TABLE DATA, no SEQUENCE SET, no MATERIALIZED VIEW DATA)
SELECT k.kind || '|' || n.nspname || '|' || c.relname
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
CROSS JOIN LATERAL (VALUES
  ('TABLE',             c.relkind IN ('r', 'p')),
  ('VIEW',              c.relkind = 'v'),
  ('MATERIALIZED VIEW', c.relkind = 'm')
) AS k(kind, applies)
WHERE :'mode' = 'c' AND k.applies
  AND n.nspname = 'extensions'
  AND NOT EXISTS (SELECT 1 FROM pg_depend d WHERE d.classid = 'pg_class'::regclass AND d.objid = c.oid AND d.deptype = 'e');
