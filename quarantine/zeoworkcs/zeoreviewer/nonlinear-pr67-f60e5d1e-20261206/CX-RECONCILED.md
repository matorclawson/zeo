# Nonlinear #67 f60e5d1e paired source REQUEST CHANGES

**H0 M0 L2** at f60e5d1ea776f5375e972e70b73ddee609eeee8c. This supersedes the CX source approval at that head.

1. Case 010 step 6 supplies Architect-App[BOT] and expects an interim architect_own refusal. login_ok strips only the lowercase literal [bot]. It rejects the uppercase suffix before the case-insensitive identity comparison. The driver returns invalid for this fixture. Normalize the ASCII suffix case before validating so the Go comparison and fixture agree.
2. With commit attribution unread, the overall verdict remains unread, but an incomplete interim architect_own arm still reports ok in case 011. Preserve known branch-arm refusals and report the unobserved remainder separately in the rule outcome.
