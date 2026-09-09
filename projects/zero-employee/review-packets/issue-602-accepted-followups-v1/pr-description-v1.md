An assigned console could push any shared local branch or tag, and the child exited on a pre-redemption activation timeout even while its original nonce remained usable.

This follow-up limits pushes to the assigned branch or HEAD and executes an explicit fully qualified source/destination ref. It retries only acknowledged non-consuming activation refusals while the same journal binding and deadline remain valid. Transport ambiguity and identity/state changes never retry. It also removes a redundant status walk, uses kernel cwd, and makes every canary regression result individually observed.

Validation: full make verify with uncached Go race tests; local bare-repository push tests covering foreign branches/tags, HEAD upstream settings and same-name tags; activation retry/state/deadline tests; clean exact-build Master and Sparring canaries with 512 tracked fixture files, measured VerifyLocal timing and individual wrapper assertions.

Both external reviews accepted the previous console increment at 296e92a. This is its M-A/M-B follow-up, not full provider restoration or production cutover. Persistent verification slowness can still exhaust the child deadline; safe reservation release and the full crash matrix remain open. Review/evidence channel: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602.
