Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: (A) hubspot_conn_rev_v1 and (B) host_remove_env_backup_v1: both ADEQUATE (static). B goes to the operator ONLY after the Architect confirms the first upload succeeded.
Written 2026-10-21T13:12Z. Package matorclawson/org-zeroemployeeorg@9a504c6c91fe2d09bf8da7140506b68fc5a292cd. Hashes checked by the Council; the staged ~/zeo-sitting copies have the same sha:
- A: hubspot_conn_rev_v1.sh 7a12a8bad05815e0338738d3b59f7706804e5175ce7d07c4a1de5d48a032189d (75 lines, read in full); line e21898d6... (Mac mini, rodbot, a local cp, REPO=repo-9e8ba11d).
- B: host_remove_env_backup_v1.sh c5b5fb5ca157699e8851fb2d9bd18dfc4529a3ef8fe4fcbd9a8d0a4c87791974 (82 lines, read in full); line a49895d3... (the v3 K1 finder and sha-pinned scp).
- Both lines: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass.
- The harnesses (13 cases each) were not read and not run.
(A), read-only:
- The dbq block is the reviewed migration-readback route: db query --linked, no psql, no password, refusal of the SUPABASE_* overrides, CLI 2.116.0, project-ref pinned.
- One SELECT: pg_roles (rolsuper or rolbypassrls) for current_user, LEFT JOIN public.connections on provider, org and the fixed id. So a missing row gives status null and a FAIL, and RLS cannot hide the row silently.
- Checked against the producer at 940e1dd8:
  - status and connection_revision are columns (repository._values);
  - connector_revision, exposed_operations and granted_scopes live in "document", which is jsonb (20260905170000:12);
  - jsonb_array_elements_text applies.
- Printed names are character-checked. OK requires active, connector_revision hubspot.newsroom@3, and both template operations exposed. An empty granted_scopes is labelled unknown.
(B), one rm:
- A fixed path, /etc/zeoconnect/broker.env.before-ops-add-20261021T130059Z, with no glob and no argument.
- It refuses unless all of these hold:
  - B is a regular non-symlink file, and F is regular and not a symlink;
  - mode, owner and group are equal;
  - the files are identical apart from the allowlist line (cksum);
  - the backup names neither template operation and the live file names both;
  - the Broker is active and healthz is 200.
- Then rm -f and a check that the file is absent.
INFO:
- B's server-side CHECK-ONLY branch (:69) is unreachable, because --check exits on the iMac (:34) before sign-in. The no-argument run checks, then removes.
- Removing the backup removes the printed UNDO for the allowlist edit; a rollback would be a fresh reviewed edit. That is the Architect's choice.
- The backup holds the full Broker environment, so removing it reduces exposure. rm is not a secure erase.
- If the stamp differs from the real backup name, B stops with "not there".
