sow: zeoapp-SOW-34 rev15.

Keep identity-only browser sessions for a sliding thirty days without extending delegated wire authority. Expired legacy identity sessions refuse before upgrade; durable local renewal is bounded hourly, with matching cookie deadlines and logout/expiry/capacity coverage.

Exact head: b41712888ee9467fc73c31eeb7e42bb8eae893a8
Base main: 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d

The latest one-file delta from cc54 repairs the read-only identity test adapter to the new cookie_age session port, using the production method with a deterministic fixture clock and checking the lifecycle cookie header. Production auth files are unchanged by that delta.

Validation: source ci-static and AST parse PASS at b417; candidate tests and whole gate at b417 NOT_RUN. Prior exact cc54 R1 focused session tests21PASS, but make verify EXIT2: Python396 tests reported2failures/7errors due to the missing fixture method; TypeScript/browser stages were not reached. Failure originals retained, worktree clean, owned processes/listeners gone. No passing qualification transfers to this head.

Per Architect ans_3e4d89ab7b27986c: short delta reads by both readers, then one fresh whole gate at the next actual admitted ENG boundary. Draft until qualification/reviews; no merge, release, deployment or attended usability acceptance claimed.
