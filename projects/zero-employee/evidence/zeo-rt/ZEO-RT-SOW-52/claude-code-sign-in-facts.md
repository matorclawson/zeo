# Claude Code sign-in: facts gathered for R-38 §3.4 (2026-09-26)

A research agent read Claude Code's own documentation, and ZEO-RT summarised it here. Items the docs don't state are marked **not documented**. ZEO-RT has not tested any of this in a second macOS account; the tests are in SOW-52 §4.

1. **Ways to sign in:**
   - `/login`: browser OAuth, for a claude.ai subscription, Teams/Enterprise or the Console;
   - `claude setup-token`: a one-year OAuth token for CI, printed to the terminal and not saved;
   - environment variables: `CLAUDE_CODE_OAUTH_TOKEN`, `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`;
   - the `apiKeyHelper` setting;
   - Bedrock, Vertex or Foundry.

   Source: https://code.claude.com/docs/en/authentication.md
2. **Where the credential is kept on macOS.**
   - It goes in the login keychain first.
   - It falls back to `~/.claude/.credentials.json` (mode 0600) when the keychain is locked or refuses, as in an SSH session or an account that never signed in graphically.
   - The keychain item's name is **not documented**.

   Sources: authentication.md ("Credential management"); troubleshoot-install.md
3. **`/login` works without a browser on the same machine.** Over SSH or tmux it prints a URL. The operator opens it in any browser and pastes the code back at "Paste code here if prompted". Source: troubleshoot-install.md ("OAuth login fails in WSL2, SSH, or containers")
4. **`setup-token` tokens:**
   - they last one year, and are not documented as tied to a machine or an OS user;
   - holding several at once is **not documented** as limited;
   - revoking one specific token is **not documented**;
   - `/logout` removes the stored credential.

   Source: authentication.md ("Generate a long-lived token")
5. **`apiKeyHelper`:**
   - it is a command that prints an API key;
   - it is re-run every 5 minutes by default (`CLAUDE_CODE_API_KEY_HELPER_TTL_MS`), and again after a failure;
   - it applies to the CLI and the Agent SDK.

   Source: authentication.md ("Custom credential scripts")
6. **Running one credential per OS user** is **not documented** as a pattern. Nothing documented blocks it either.
