---
design: social-connectors
project: zeocore
genre: design
created: 2026-08-31
status: OPEN
decided_into:
---

QUESTION: what shape does `integrations/core/oauth2.py` take, given that zeocore is a library with no server and no URL while every OAuth2 platform requires a pre-registered redirect URI?

APPROACHES:
- name: A — loopback listener, modelled on our own google/auth.py
  evidence: "The precedent is ALREADY IN THIS REPO and verified at the bytes: google/auth.py:111 and :119 call InstalledAppFlow.run_local_server(port=0). It solves exactly this problem for Google today, in production, in the same package. LinkedIn requires a pre-registered redirect_uri (16 references in its authorization-code-flow documentation, fetched live), and http://localhost is registrable there."
  tradeoff: "Requires the user to be at a machine with a browser, which is false for a headless server or a CI runner. Ports must be registerable in the platform's app config, and some platforms restrict localhost redirects."
- name: B — manual code paste, no listener
  evidence: "Works headless and on any machine. Postiz cannot help us here at all: it demands a fixed callback at {FRONTEND_URL}/integrations/social/{provider} BECAUSE IT IS A WEB SERVER WITH A KNOWN URL, which zeocore is not (RULING-409 s6b D)."
  tradeoff: "Every authorization is a manual copy-paste, which fails the ten-minute no-terminal install trace filed for the non-technical persona. It is the least pleasant option for exactly the user this library claims to serve."
- name: C — loopback by default, manual paste as a declared fallback
  evidence: "google/auth.py already proves the loopback half in-repo, and the paste half is the documented escape for headless contexts. RULING-409 s6b C rules that the helper's model is OUR google/auth.py rather than Postiz, which hand-rolls per provider and has no loopback problem to solve."
  tradeoff: "Two code paths to test rather than one, and the fallback must be explicitly reachable rather than an undocumented internal - otherwise it rots and the headless case silently has no answer."

NOT DECIDING HERE: whether `SocialResult` carries an `error_kind` classification (RULING-409 s6b E rules the NEED, not the shape, and cites results.py:149's ConfigResult subclass as the in-repo precedent); token refresh scheduling; whether the helper is public API or internal; and per-platform scope constants, which are per-provider rather than shared.
