# Setting up "Sign in with Google" and "Sign in with GitHub" for ZEOconnect

**For:** Rod (the operator). **Time:** about 15 minutes. **Last updated:** 2026-10-09.

There are three parts:
- **Part A, about 5 minutes:** create the Google sign-in key in Google's website.
- **Part B, about 3 minutes:** create the GitHub sign-in key in GitHub's website.
- **Part C, about 2 minutes:** paste **one block** into Terminal. It asks you for the four values from Parts A and B, and sets up Supabase for you.

Google and GitHub only let a person create these keys on their websites; neither has a command for it. Everything after that is automated.

## Three rules

1. **Never paste a "Client secret" into a chat, an issue, Slack or an email, not even to Claude.** Secrets go only into the Terminal prompt in Part C, which hides what you type and keeps it out of your shell history.
2. **Copy addresses exactly,** with `https://`, and with no space or slash at the end.
3. **In Google, be signed in as `rod@dreamhuggers.com`.**

**Values you'll paste.** None of these are secret.

| What | Value |
|---|---|
| Website | `https://connect.zeo.ac` |
| Callback address (the same for Google and GitHub) | `https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/callback` |

---

## Part A: Google (about 5 minutes)

**A1. The consent screen.** You do this once.
1. Open https://console.cloud.google.com/auth/overview?project=zeoconnect-production
2. If you see **Get started**, click it. If you see an overview page instead, the consent screen already exists: skip to step 6.
3. **App name:** `ZEOconnect`. **User support email:** `rod@dreamhuggers.com`. Click **Next**.
4. **Audience:** **Internal**. Click **Next**.
   - If **Internal** is greyed out, stop and tell Claude. Don't choose External.
5. **Contact email:** `rod@dreamhuggers.com`. Click **Next**, tick the box to agree, then click **Continue** and **Create**.
6. In the left menu click **Branding**. Under **Authorized domains**, add `zeo.ac` and `supabase.co`, then click **Save**.

**A2. The key.**
1. Open https://console.cloud.google.com/auth/clients/create?project=zeoconnect-production
2. **Application type:** `Web application`. **Name:** `ZEOconnect sign-in`.
3. Under **Authorized JavaScript origins**, click **+ Add URI** and paste `https://connect.zeo.ac`.
4. Under **Authorized redirect URIs**, click **+ Add URI** and paste `https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/callback`.
5. Click **Create**.
6. **Keep that window open.** It shows the **Client ID** and **Client secret**, which you'll paste in Part C.

## Part B: GitHub (about 3 minutes)

1. Signed in to GitHub, open https://github.com/settings/applications/new
2. Fill in exactly:
   - **Application name:** `ZEOconnect`
   - **Homepage URL:** `https://connect.zeo.ac`
   - **Authorization callback URL:** `https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/callback`
   - Leave **Enable Device Flow** unticked.
3. Click **Register application**.
4. Click **Generate a new client secret**. GitHub may ask for your password or 2FA code.
5. **Keep that page open.** You'll paste its **Client ID** and the **Client secret** in Part C. GitHub shows the secret only once.

## Part C: one paste in Terminal (about 2 minutes)

1. Open **Terminal** on this Mac.
2. Copy the **whole** grey block below, from `bash <<'ZEOCONNECT_SIGNIN'` down to the last `ZEOCONNECT_SIGNIN`, and paste it into Terminal. Press Enter if it doesn't start by itself.
3. It asks four questions. Paste each value from the open Google and GitHub windows and press Enter. **The two secrets won't show as you paste them.** That's normal.
   - If macOS asks whether `security` may use the "Supabase CLI" keychain item, click **Allow**. That's how the script reuses your Supabase sign-in.

```bash
bash <<'ZEOCONNECT_SIGNIN'
set -euo pipefail
REF=tkidehqviltrkdyloeqi
API="https://api.supabase.com/v1/projects/$REF/config/auth"

# 1. The Supabase access token: from the Supabase CLI's sign-in on this Mac,
#    or asked for once if there isn't one.
TOKEN="${SUPABASE_ACCESS_TOKEN:-}"
[ -z "$TOKEN" ] && TOKEN="$(security find-generic-password -s 'Supabase CLI' -w 2>/dev/null || true)"
TOKEN="${TOKEN#go-keyring-base64:}"
if printf '%s' "$TOKEN" | base64 -d >/dev/null 2>&1 && [ "${TOKEN#sbp_}" = "$TOKEN" ]; then
  TOKEN="$(printf '%s' "$TOKEN" | base64 -d)"
fi
[ -z "$TOKEN" ] && [ -r "$HOME/.supabase/access-token" ] && TOKEN="$(cat "$HOME/.supabase/access-token")"
if [ -z "$TOKEN" ]; then
  echo "No Supabase sign-in found. Create a token at https://supabase.com/dashboard/account/tokens"
  read -r -s -p "Paste the Supabase access token (hidden): " TOKEN </dev/tty; echo
fi

# 2. The four values from Parts A and B (the secrets are hidden as you paste).
read -r    -p "Google Client ID: "              G_ID  </dev/tty
read -r -s -p "Google Client secret (hidden): " G_SEC </dev/tty; echo
read -r    -p "GitHub Client ID: "              H_ID  </dev/tty
read -r -s -p "GitHub Client secret (hidden): " H_SEC </dev/tty; echo
case "$G_ID" in *.apps.googleusercontent.com) ;; *) echo "That Google Client ID doesn't end in .apps.googleusercontent.com. Nothing changed."; exit 1;; esac
[ -n "$G_SEC" ] && [ -n "$H_ID" ] && [ -n "$H_SEC" ] || { echo "A value was empty. Nothing changed."; exit 1; }

# 3. Configure Supabase: both providers, the website address, and WEB's callback.
BODY="$(G_ID="$G_ID" G_SEC="$G_SEC" H_ID="$H_ID" H_SEC="$H_SEC" python3 -c '
import json, os
print(json.dumps({
  "external_google_enabled": True,
  "external_google_client_id": os.environ["G_ID"],
  "external_google_secret": os.environ["G_SEC"],
  "external_github_enabled": True,
  "external_github_client_id": os.environ["H_ID"],
  "external_github_secret": os.environ["H_SEC"],
  "site_url": "https://connect.zeo.ac",
  "uri_allow_list": "https://connect.zeo.ac/auth/callback**",
}))')"
CODE="$(printf '%s' "$BODY" | curl -sS -o /tmp/zeoconnect-signin.$$ -w '%{http_code}' -X PATCH "$API" \
  -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" --data-binary @-)"
rm -f /tmp/zeoconnect-signin.$$
unset G_SEC H_SEC BODY
if [ "$CODE" != "200" ]; then
  echo "Supabase refused the change (HTTP $CODE). Nothing secret was printed. Tell Claude the number $CODE."
  exit 1
fi

# 4. Check, printing no secret.
curl -sS "$API" -H "Authorization: Bearer $TOKEN" | python3 -c '
import json, sys
c = json.load(sys.stdin)
ok = (c.get("external_google_enabled") and c.get("external_github_enabled")
      and c.get("site_url") == "https://connect.zeo.ac"
      and "https://connect.zeo.ac/auth/callback**" in (c.get("uri_allow_list") or ""))
print("Google sign-in:", "on" if c.get("external_google_enabled") else "OFF")
print("GitHub sign-in:", "on" if c.get("external_github_enabled") else "OFF")
print("Website:", c.get("site_url"))
print("DONE: tell Claude \"sign-in apps done\"" if ok else "Something is not set. Tell Claude what is shown above.")'
ZEOCONNECT_SIGNIN
```

4. When it prints **DONE**, close the Google and GitHub windows, and write **"sign-in apps done"** in the zeoconnect session, **with no keys in it**. Claude then turns Google and GitHub sign-in on in WEB, and checks `https://connect.zeo.ac/signin` once the site is live.

---

## If something goes wrong

| What you see | What it means | What to do |
|---|---|---|
| **Internal** is greyed out (A1) | The project isn't in the `dreamhuggers.com` organisation | Tell Claude. Don't choose External |
| "doesn't end in .apps.googleusercontent.com" | The wrong value was pasted as the Google Client ID | Paste the block again, and paste the **Client ID** (not the secret) at that question |
| "Supabase refused the change (HTTP 401)" | The Supabase token is missing or expired | Create a token at https://supabase.com/dashboard/account/tokens and paste the block again; it asks for the token |
| Any other HTTP number | Supabase didn't accept the change | Tell Claude the number. Nothing secret was printed |
| `redirect_uri_mismatch` later, when signing in | An address in A2 or B differs by a character | Fix the address on the Google or GitHub page so it matches the callback address above exactly |
| You closed a window before pasting the secret | It can't be shown again | Google: on the client's page, click **Add secret**. GitHub: click **Generate a new client secret**. Paste the block again |
| You pasted a secret somewhere public by mistake | Treat it as leaked | Make a new secret as above, paste the block again, delete the old secret on the Google or GitHub page, and tell Claude |

## What this does NOT set up

- **Gmail, Drive and YouTube connections.** Those use a separate Google key, made later, when the page for connecting a mailbox exists. Signing in never gives ZEOconnect access to anyone's mail or files.
- **Who may use ZEOconnect.** Signing in proves who you are. Membership of an organisation is separate.
