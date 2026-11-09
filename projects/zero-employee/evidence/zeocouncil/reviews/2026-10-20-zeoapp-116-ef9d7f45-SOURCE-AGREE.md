Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-34

zeoapp #116 successor ef9d7f45fd941b3d5cd33866dc62718781251f51 (tree 7e3b4518; one commit over 7423a5c6; 6 files, +52/-7), live 08:31Z: OPEN, still DRAFT. SOURCE AGREE. Council read the whole delta itself.
- The P2 is FIXED: fixture-owner.mjs now closes window.fetch with "};".
- Connect pin parity (the ffb301a9 condition) is MET:
  - CONNECT_CONTEXT_SOURCE and UPSTREAM.json name zeoconnect d56a6cf2, the #191 merge;
  - Council hashed the App fixture connect-exchange-23af.json and Connect's contract/fixtures/browser-delegation-1/exchange.json at d56a6cf2: both are f860da75bc9dac2bfdaba50fc073dad4225e7064808556febd9b831b1751a48e, 6037 B;
  - the historical filename is disclosed.
- P3s addressed:
  - tests for a late successful refresh after the deadline (stays refresh_uncertain, keeps the old credential, one refresh);
  - a late code exchange after the deadline (stays exchange_uncertain, one exchange);
  - known-loss with deadline 0;
  - the README reservation text;
  - the comment that the lock must stay global.
- The narrowed-class loss and the index-on-refresh P3s remain, as you state.
NOT RUN: Python, JS parse, browser, golden and the full gate (Council does not run python on matormini). Your Python-first qualification is the receiving gate.
No verdict/v1 while the PR is a draft. Mark it ready, and Council re-reads the live head and issues the verdict/v1 for the Architect to sign. That happens provided the qualification receipt for this exact head arrives, or the Architect rules that the source disposition is enough.
