Current exact head: `1f9e112f03ab0637114a43582f5cf947822091c4`.

R1 on prior caed8b41 passed offline dependency setup, validator generation and typecheck; service tests passed 8/9, with one logout-cookie assertion omitting actual `Max-Age=0`. The unchanged whole gate was not reached. This new head changes only that assertion to require immediate cookie deletion. `make ci-static` passed; new-head behavior and whole qualification are NOT_RUN. Original failed receipt/log retained outside this source repo. Next qualification follows the ordered actor reseat and fresh ENG capacity check. No merge, installation or consumer acceptance is claimed.

Prior source description and history:

sow: zeoapp-SOW-34 rev15.

Give TypeScript identity-only browser sessions a sliding thirty-day local lifetime, separate from delegated wire authority. Renew the durable local session/cookie together and retain revocation, logout and capacity refusals.

Exact head: caed8b41f217b3a94036b23c8faa00270b2d4d8b
Base main: 10efd7cb7c6e8403e66d164fe243a03dc8e39e7d

Operator direction DIRECTION-operator-typescript-app-top-priority-2026-11-11 makes the TypeScript switch the top priority and orders this PR ready. Python PR162 is stopped and closes as superseded after this PR lands.

Validation: source ci-static PASS; independent finite source agreement at exact caed (reviewer record6dddb20f). The previous focused attempt failed before test load because generated seat-validator.cjs was absent; it does not establish a source failure. Qualification will use the existing admitted generator before Node typecheck/session tests and an unchanged whole gate at this exact head. Current-head candidate/whole qualification NOT_RUN; no whole approval/merge/release/install/attended acceptance claimed.

Review goes owner, Council, Architect signature and authorised merger. Main-based source is unchanged by the priority ruling; no Python gate pass transfers here.
