---
sow: connection-program-682
n: 4
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Verified human sign-in and explicit organization membership are wired and
  tested without weakening the external gates retained in SOW03
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: connection-program-682#1
---


**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# Continue independent identity work

SOW03 is a durable checkpoint, not a stop instruction or scope reduction. The HubSpot account/recipient reply and joint Runtime authority binding are still pending. Continue identity work that does not depend on them. Existing authenticated Vercel/Supabase CLI access has been verified, so lack of process environment tokens is not an authentication blocker for those platforms. Org PR683 contains the preceding packet; Core PR68 and private PR5 remain open with green implementation CI.

The next bounded change verifies human sessions against the configured Supabase issuer using the actual Auth user endpoint and stable subject, and reads explicit product membership by issuer/subject/organization. Email remains display data, never a federation key. Existing ProfRod source verifies Auth.getUser before trusting session data; current official Supabase guidance likewise treats the Auth-server user response as verified. PKCE exchange is one-use, requires the original verifier, and overlapping browser flows need separate flow identities. Source references: https://supabase.com/docs/guides/auth/sessions/pkce-flow and https://supabase.com/docs/reference/javascript/auth-getuser . Actual project settings and live sign-in still require qualification.

Reuse FastAPI, httpx, SQLAlchemy and existing Web/Broker role boundaries. No new package or frontend framework. Supabase identity is separate from organization membership, provider consent, paired installation credentials and Runtime effects. Any new membership table is product access only, provisioned by the accepted administrative source; Web may read the authenticated user's rows but cannot self-grant access. Never copy ProfRod service-role credentials, infer entitlement from alpha_emails, or expose native/device bearers as human Supabase sessions. Preserve the existing managed credential custody boundary.

Behavioral proof must include same-email/different-subject and different-issuer refusal, wrong audience, expired/revoked identity, immutable exact account binding, inactive/expired membership and tenant-predicated SQL, plus an actual consuming route. Sign-in/refresh/callback transitions must preserve uncertainty and refuse replay rather than creating a second exchange. These implementations do not ratify the Runtime wire or qualify HubSpot sending; the remaining six-slice program and all72 cases stay open.
