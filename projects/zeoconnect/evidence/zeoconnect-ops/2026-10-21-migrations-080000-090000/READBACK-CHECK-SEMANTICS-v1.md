sow: zeoconnect-ops-SOW-11

# Readback checks: the real-catalog semantics each one relies on (council item 2 after incident 090000-14; FOR COUNCIL REVIEW)

Scripts: migration_apply_080000_090000_100000_v4.sh (3 targets, pin 34466b5c) and migration_apply_080000_090000_100000_110000_v3.sh (4 targets, pin 9e8ba11d). One line per check. "Rendering" is how PostgreSQL turns the value into the text the script compares; "visibility" is what ownership, RLS or the identity change about what is read. The identity is the API's postgres role (checked first to be superuser or BYPASSRLS); catalog views (pg_*) and the has_*_privilege functions are not subject to row security, and no check reads an application table's rows.

Preflight
- identity: (rolsuper or rolbypassrls)::text from pg_roles. Rendering: boolean cast to text gives true/false. Visibility: pg_roles is world-readable.
- applied versions: select version from supabase_migrations.schema_migrations. Rendering: text, 14 digits. Visibility: readable by postgres (passed on production at 068 versions).
- pre-existence (only for migrations still pending): count(*)::text from pg_proc / pg_roles; to_regclass(...) is not null cast to text. Rendering: count text, boolean true/false.

080000
- 080000-1 function present, owner, security definer, search_path empty: pg_proc by regprocedure (a missing function raises an error, read as failure), pg_get_userbyid, prosecdef counted, proconfig element search_path="" (proconfig stores the setting spelled exactly so; the 070000 check relies on the same spelling and passed). Version note: none.
- 080000-2 EXECUTE per role: has_function_privilege(role, fn, 'EXECUTE')::text. Rendering true/false. Visibility: includes inheritance and PUBLIC, which is intended (the effective privilege).
- 080000-3 PUBLIC and CREATE: aclexplode(coalesce(proacl, acldefault('f', proowner))) grantee 0 is PUBLIC (a NULL proacl means the owner default, handled by coalesce); has_schema_privilege(...,'CREATE')::text.
- 080000-4 body: pg_get_functiondef(oid) like '%...%' on four substrings (public.device_pairings, approved_by_subject, zeoconnect.session_digest, limit 20). Rendering: the stored body text, case as written; the substrings are copied from the migration.

090000
- 090000-1 roles: pg_roles flags rolcanlogin, rolinherit, rolsuper, rolbypassrls, rolcreatedb, rolcreaterole, rolreplication, all booleans in a where clause (count). NOINHERIT is rolinherit false.
- 090000-2 table: pg_class relowner via pg_get_userbyid, relrowsecurity and relforcerowsecurity ::text, relkind "char" ::text gives r.
- 090000-3 no leftover CREATE: has_schema_privilege(role,'public' or 'private','CREATE')::text for five roles.
- 090000-4 no other holder: has_table_privilege and has_any_column_privilege with keyword lists (any listed privilege returns true); PUBLIC via aclexplode(relacl) grantee 0 (NULL relacl gives zero rows). Visibility: the Supabase default privileges for anon, authenticated, service_role are removed by the migration's revoke and are what this proves.
- 090000-5 exact table privileges: has_table_privilege and has_column_privilege per role, the value cast x.v::text (the incident 090000-5 fix). Rendering without the cast would be t/f.
- 090000-6 policies: string_agg(polname::text, ',' order by polname) from pg_policy. Ordering follows the database collation; the six names differ at an early letter (b, m, w) so C and en_US collations order them the same. Visibility: pg_policy is readable.
- 090000-7 two policies on other tables: pg_policy by regclass and name.
- 090000-8 triggers: concat(tgname::text, '=', tgenabled::text) with tgenabled "char" giving O for enabled; tgisinternal excluded (internal constraint triggers are not ours).
- 090000-9 six functions: values joined to pg_proc by regprocedure; owner, prosecdef, proconfig search_path="". A wrong signature raises an error, read as failure.
- 090000-10 guard function: owner and prosecdef (false) ::text.
- 090000-11 EXECUTE matrix: has_function_privilege()::text for five roles by six functions; 'norole' if a role does not exist.
- 090000-12 PUBLIC: aclexplode as in 080000-3.
- 090000-13 old broker_begin_move: has_function_privilege for broker (false), move definer (true), web (false). Inheritance note: the move definer inherits the Broker's privileges by the earlier migration, the Broker does not inherit the definer's.
- 090000-14 memberships (incident 090000-14 fix): the security check is "rows whose member is not postgres = 0 on the four move roles" and "postgres is a member of each of the three new roles" (count of distinct roles). No row count and no grantor are asserted: PostgreSQL 16 and later add the creator's own admin-only membership besides the migration's grant, and which role bootstrapped the cluster varies. The rows (role, member, grantor, admin, inherit, set options) are printed every run; the option columns exist from PostgreSQL 16, and if they are missing the listing is skipped, the check is not.
- 090000-15 column grants: has_column_privilege(role, table, column, 'SELECT') for seven and six columns named in the migration (a missing column raises an error, read as failure) and any INSERT, UPDATE, REFERENCES, DELETE or TRUNCATE for the same role on the two tables (false).
- 090000-16 index: pg_indexes.indexdef like CREATE UNIQUE INDEX, (source_connection_id), requested and running. Rendering varies by version only in whitespace and casts; the substrings avoid both.

100000 and 110000 (final state in the 4-target script: 14 rows; the 3-target script expects 13)
- owner list function: prosecdef ::text, provolatile "char" ::text (i = immutable), proconfig search_path="".
- rows: count(*), count(*) filter (operation_id, provider, effect_class) and count(distinct operation_id) from public.owner_allowable_operations(), a function over a VALUES list: it needs EXECUTE for the identity (postgres owns it) and reads no table, so RLS is not involved.
- owner and ACL: pg_get_userbyid and coalesce(proacl::text, 'default') compared with the values saved before the push; not compared on a readback-only run.
- EXECUTE: has_function_privilege()::text for seven roles, expected true only for zeoconnect_grant_owner and zeoconnect_grant_approver.
