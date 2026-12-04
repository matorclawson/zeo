-- v5 = v4 + connection limit 2 instead of 1 (found while designing db_backup_run_v1: ONE session must stay open holding the exported snapshot while pg_dump opens its own connection, so the role needs two; nothing else changed). v4 is superseded.
-- v4 = v3 + the council's SITTING RULE comment next to STEP 4 (comment only, no statement changed). v3 is superseded.
-- v3 = v2 + council S5 in STEP 4 (executable vault and pgsodium functions, and can_read_decrypted). v2 is superseded.
-- v2 = v1 + council S1 (wording), S2 (no role memberships readback), undo readback, and the Architect's rulings ans_7e925012dd5c1acc: (a) vault: ciphertext table only, NO decrypted_secrets, NO decrypt function; (b) extensions: definitions only, no data (usage, no select). v1 is superseded.
-- zeoconnect-ops SOW-11, Architect ans_c7ecf311a995dc11 item 2. DRAFT, NOT RUN. For council read. The operator runs it in the Supabase SQL editor in a sitting.
-- Facts it is built on (zeoconnect release e16e890a, supabase/migrations): the app's objects live in schemas public (101 objects created) and private (118); tables use row level security
-- and many are FORCED (alter table ... force row level security), so a dump role without BYPASSRLS would see only the rows its policies allow and pg_dump would refuse or dump a partial copy;
-- the schema private is owned by role zeoconnect_custody_owner; migrations create the roles zeoconnect_web, zeoconnect_broker, zeoconnect_migrator and zeoconnect_custody_owner.
-- RULED (Architect 02:19Z): the backup may carry the vault ciphertext table vault.secrets only, read WITHOUT any access to vault.decrypted_secrets or any decrypt function; plaintext secrets never enter a backup; the restore test does not restore custody. The extensions schema: definitions only, no data.
-- STEP 0 (read only, run first, send me the three results, no secret in them):
select version();
select current_setting('server_version_num');
select nspname from pg_namespace where nspname !~ '^pg_' and nspname <> 'information_schema' order by 1;
-- STEP 1: the role. No password is set here: the operator sets it in the Supabase dashboard role settings, never in SQL (the SQL editor keeps history).
create role zeoconnect_backup with login nosuperuser nocreatedb nocreaterole noinherit bypassrls connection limit 2;
alter role zeoconnect_backup set default_transaction_read_only = on;  -- a session default only: the role can set it off itself, so the CONTROL is the select-only grants and no memberships below
alter role zeoconnect_backup set statement_timeout = '30min';
-- STEP 2: read only on exactly the two schemas. No insert, update, delete, truncate, no execute on functions, no create.
grant usage on schema public to zeoconnect_backup;
grant usage on schema private to zeoconnect_backup;
grant select on all tables in schema public to zeoconnect_backup;
grant select on all tables in schema private to zeoconnect_backup;
grant select on all sequences in schema public to zeoconnect_backup;
grant select on all sequences in schema private to zeoconnect_backup;
grant usage on schema vault to zeoconnect_backup;
grant select on table vault.secrets to zeoconnect_backup;
grant usage on schema extensions to zeoconnect_backup;
-- Deliberately NOT granted: vault.decrypted_secrets, any vault function, any select on extensions objects.
-- STEP 3: tables created later by the migration roles stay readable (default privileges are per creating role; postgres is a member of both, per the migrations).
alter default privileges for role zeoconnect_migrator in schema public grant select on tables to zeoconnect_backup;
alter default privileges for role zeoconnect_migrator in schema public grant select on sequences to zeoconnect_backup;
alter default privileges for role zeoconnect_migrator in schema private grant select on tables to zeoconnect_backup;
alter default privileges for role zeoconnect_migrator in schema private grant select on sequences to zeoconnect_backup;
alter default privileges for role zeoconnect_custody_owner in schema private grant select on tables to zeoconnect_backup;
alter default privileges for role zeoconnect_custody_owner in schema private grant select on sequences to zeoconnect_backup;
-- STEP 4: checks (read only). Expect: rolcanlogin t, rolsuper f, rolbypassrls t, rolconnlimit 2; role_memberships 0 (noinherit does not stop SET ROLE, so a membership would be a way in); vault_decrypt_access 0; write_grants 0; the privilege query shows select and usage only.
select rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole, rolinherit, rolbypassrls, rolconnlimit from pg_roles where rolname = 'zeoconnect_backup';
select table_schema, privilege_type, count(*) from information_schema.role_table_grants where grantee = 'zeoconnect_backup' group by 1, 2 order by 1, 2;
select count(*) as role_memberships from pg_auth_members where member = (select oid from pg_roles where rolname = 'zeoconnect_backup');
select count(*) as vault_decrypt_access from information_schema.role_table_grants where grantee = 'zeoconnect_backup' and table_schema = 'vault' and table_name <> 'secrets';
select n.nspname, count(*) as functions_executable from pg_proc p join pg_namespace n on n.oid = p.pronamespace where n.nspname in ('vault','pgsodium') and has_function_privilege('zeoconnect_backup', p.oid, 'EXECUTE') group by 1;
-- ^ council S5: functions are executable by PUBLIC by default and role_table_grants does not show them. Must return NO row (a row means the role can run a vault or pgsodium function, e.g. a decrypt).
select has_table_privilege('zeoconnect_backup', 'vault.decrypted_secrets', 'SELECT') as can_read_decrypted;
-- ^ must be f (this also catches a grant to PUBLIC).
-- SITTING RULE (council): if the function query returns ANY row, or can_read_decrypted is t, or any other STEP 4 result is not as expected, STOP and come back; do not fix it in the sitting. Revoking a function from PUBLIC touches other roles, so it is the Architect's decision. The dump line refuses the whole backup in that case anyway.
select count(*) as write_grants from information_schema.role_table_grants where grantee = 'zeoconnect_backup' and privilege_type in ('INSERT','UPDATE','DELETE','TRUNCATE','REFERENCES','TRIGGER');
-- UNDO (only if the operator decides): 
--   drop owned by zeoconnect_backup; drop role zeoconnect_backup;
--   read back after the undo: select count(*) from pg_default_acl where defaclacl::text like '%zeoconnect_backup%';  -- must be 0; select count(*) from pg_roles where rolname = 'zeoconnect_backup';  -- must be 0
