# Setting up "Sign in with Google": correction to Part A, step A1.6 (revision b)

**For:** Rod (the operator). **Updated:** 2026-10-12. This revision corrects one step of `sign-in-apps.md` (on org main), which stays as written. Everything else in that guide is unchanged.

## What went wrong

Step A1.6 said to add `supabase.co` under **Authorized domains**. Google refuses it: "Invalid domain: must be a top private domain".

The reason: `supabase.co` is on the Public Suffix List, like `github.io`. Each Supabase project's own host is treated as a separate site, so Google's "top private domain" for ours is the project host itself: `tkidehqviltrkdyloeqi.supabase.co`.

## Step A1.6, corrected

6. In the left menu, click **Branding**. Under **Authorized domains**:
   - add `zeo.ac`;
   - add `tkidehqviltrkdyloeqi.supabase.co` (the project host, **not** `supabase.co`);
   - click **Save**.

   If Google refuses the second entry too, keep only `zeo.ac`, click **Save**, and carry on with A2. The redirect address in A2.4 is the Supabase project host either way. That is also how ProfRod's live Google sign-in redirects: to its own project host, `<its project>.supabase.co/auth/v1/callback`, with no custom auth domain.

## How ProfRod did it

Asked on 2026-10-12, profrod answered (`ans_56c74d26ad19aae3`):
- its guide lists only its own domain, `profrod.ai`, under Authorized domains, never bare `supabase.co`;
- its OAuth client's redirect URI is the plain Supabase project host;
- Supabase then returns to the site's own callback.

profrod couldn't read back the final list saved in Google's console, so the project-host entry above is the documented choice, not a copy of a verified ProfRod setting.

Sources:
- Supabase, "Login with Google": https://supabase.com/docs/guides/auth/social-login/auth-google
- Google's help on authorized domains: https://support.google.com/cloud/answer/15549049
