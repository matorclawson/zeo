# Public sign-in page

sow: zeoapp-SOW-34 rev15. Scope: Architect
`msg-architect-architect-signin-page-20261109225132`.

The signed-out page follows **CONNECT-SIGNIN-VISUAL-a99f8b12**, supplied as
written values by zeoconnect-ui in `ans_105e3341b5414323`. It imports no Connect
component, stylesheet, provider form or new dependency. The source reference is
Connect main `a99f8b12addd5d56e60b98b044e77898daa0e661`; these are effective
tracked-source values, not a claim of a measured production screenshot.

- Page `#f6f6f3`, white card, ink `#1f1d1a`, muted `#6b6560`, border `#e7e5e0`.
- Wordmark/action `#b74716`, hover `#99390f`, white action label.
- Display stack: Space Grotesk, then system fonts. Body uses system fonts.
  Space Grotesk is used when already available; no font is fetched or installed.
- Fluid single-column card, maximum34rem, padding1.5rem, radius.8rem,
  border1px, shadow `0 2px 3px #24282103`; top2rem, phone top1.5rem.
- Heading clamp1.8rem/3vw/2.7rem, line-height1.16, tracking-.045em.
  Wordmark weight700/tracking.02em. Primary action fills its form, padding.8/1rem.
- Failure/cancel feedback: fixed plain text, `role=status`, `#fbf3e4` panel
  with4px `#e0b252` left border. Focus is3px `#b74716`, offset4px.
- Text scales and wraps to320px. Reduced-motion preference removes motion.

The public entry renders before identity verification and while signed out,
expired or rejected. The workspace controller, local personal-state loading,
private feed queries, keyboard shortcuts and cockpit mount only after the
existing read-only identity lease is verified. Losing the lease unmounts that
workspace and clears private query caches, without deleting device notes.

The one primary form navigates to the existing same-origin `/auth/start`.
Failed/cancelled auth start or callback returns to `/#signin=failed`, with a
fixed retry message and expired login-state cookie. Raw errors, callbacks,
tokens and arbitrary return locations are never rendered. Successful callback
and API401 behavior are unchanged. This is UI/privacy work, not a new login
authority or a claim that provider feeds are installed.

Pinned visual sources:

- [Effective CSS](https://github.com/rodriveracom/zeoconnect/blob/a99f8b12addd5d56e60b98b044e77898daa0e661/app/web/static/zeo.css)
- [Public frame](https://github.com/rodriveracom/zeoconnect/blob/a99f8b12addd5d56e60b98b044e77898daa0e661/app/web/templates/base.html)
- [Sign-in content and states](https://github.com/rodriveracom/zeoconnect/blob/a99f8b12addd5d56e60b98b044e77898daa0e661/app/web/templates/human_account.html)
