sow: zeoconnect-ops-SOW-11

# Incident zeoconnect-016-rollback: CLOSE-OUT with functional evidence through the public origin (2026-10-18 20:06Z)
Requested by the Architect (directive v5 item 10). Incident reports v1-v3 in this directory stay the narrative; the council closed the incident on report v3. This record adds FUNCTIONAL evidence only.

## Probe
public_probe_v1.py (read-only, signed-out, curl; no credential, no cookie value, no body beyond the sign-in forms hidden fields), run 2026-10-18T20:06:42Z from the Mac mini. Full output:

    UTC 2026-10-18T20:06:42Z
    GET /
        HTTP/2 200
        cache-control: no-store
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /healthz
        HTTP/2 200
        cache-control: no-store
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /signin
        HTTP/2 200
        cache-control: no-store
        set-cookie: __Host-zeo-browser=<withheld>
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /connections
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /devices
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /device
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /applications
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /connections/new/google
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /connections/google/callback
        HTTP/2 303
        cache-control: no-store
        location: /signin
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /v1/connections
        HTTP/2 404
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /about
        HTTP/2 404
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    GET /privacy
        HTTP/2 404
        zeoconnect-release: 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4
        cf-cache-status: DYNAMIC
    sign-in start from a fresh /signin, the google form -> HTTP/2 303 https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/authorize
    sign-in start from a fresh /signin, the github form -> HTTP/2 303 https://tkidehqviltrkdyloeqi.supabase.co/auth/v1/authorize

## Reading
- RELEASE: every path answers zeoconnect-release 0.1.7+5038c8a9d472f8167beeacafeca1733e594cf5d4 (the current main build).
- CACHE: / , /healthz , /signin and every signed-out redirect answer cache-control: no-store; cf-cache-status DYNAMIC (not cached at the edge) on every path.
- SIGN-IN STARTS: from a fresh /signin, the google form and the github form each POST to a 303 to the Supabase auth authorize endpoint (host and path only recorded).
- /connections, /devices, /device, /applications, /connections/new/google and /connections/google/callback: 303 to /signin when signed out (as designed); /v1/connections and the Broker paths are 404 on the public origin (as designed).
- BROKER HEALTH: not observable from the public origin (its paths are 404 by design). From the operator-run env_google_v16 (G17, about 19:27Z, relayed by the Architect, record 2026-10-18-g17-env-google): Broker active on 0.1.7+5038c8a9 after the restart and the intake run succeeded. That is operator-run evidence, not a probe of mine.
- /about and /privacy: 404 (zeoconnect #162 not merged); not part of the incident; needed before the Google Branding step.

## UNKNOWN, kept
Proxy-level impact of the 0.1.6 window (no proxy logs exist). Not estimated.

## Not shown
Any authenticated page (a signed-in look is the operator step). The count of real visitors affected: UNKNOWN.
