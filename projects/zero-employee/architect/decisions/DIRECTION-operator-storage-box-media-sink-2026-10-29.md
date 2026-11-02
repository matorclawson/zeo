**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** `ACTIVE`

# Operator direction: the 1 TB Hetzner Storage Box is also the temporary sink for social media uploads

Received in chat at about 21:57 UTC, answering "Decide 1" on his page (Storage Box or Object Storage). Verbatim:

> i am talking about: zeo-backup-fsn1-01 / u694405.your-storagebox.de ... as our 1tb storage box, we will use part of it as a temporary sink to upload social media content and then push it into the social media platforms

## What it means (Architect, for the owners)

- **The box:** zeo-backup-fsn1-01 (FSN1), the same Storage Box that holds backups. Today it shows 0 B used, 1 of 10 snapshots, and 2 of 100 subaccounts.
- **Separation from backups:** a dedicated subaccount (working name media-sink) restricted to its own directory, so publishing never sees or touches backups. Its credential lives in ZEOconnect only, never in a file or a message. The council reads the credential step.
- **Flow:** the studio stages finished files into media-sink, one way. The server job on the zeo-rt host reads them and PUSHES to each platform through ZEOconnect (YouTube upload and the others that accept a direct upload). Files are temporary: deleted after the platform confirms, with a fixed retention (proposal: 7 days).
- **Platforms that only fetch from a web link (likely Instagram and Threads):** the Storage Box gives no public link. The server job serves each file over a short-lived signed HTTPS link from its own host, for that one fetch. The operator's choice of the box stands; this is how those platforms are reached.
- **Owners:** zeoconnect-ops creates the subaccount with the hcloud CLI already signed in on the Mac mini and puts the credential into ZEOconnect; zbs changes its staging target; zeo-rt runs the server job; zeointegrations covers the link-fetch platforms.
- **Dates:** subaccount and credential plan to the council by Fri 30 Oct 10:00Z; zbs staging against it in its Friday PRs.
