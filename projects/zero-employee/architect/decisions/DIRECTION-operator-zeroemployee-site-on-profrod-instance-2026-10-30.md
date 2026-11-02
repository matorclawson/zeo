**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: zeroemployee.org on the profrod.ai Hetzner instance

Recorded 2026-10-30T19:27Z by the Architect. His words, about 19:26Z, verbatim:

> Operator here, what is zeosite doing, this is the seat for the zeroemployee.org site. What I want is that we deploy what we currently have on hetzner on the same instance as profrod. Profrod.ai gets very little traffic and the site is pretty much static, it should not be an issue that they share the same instance and resources. Each site should have its own account such that later we can move out zeroemployeeorg and assign it its own instance when the time arrives

Read as: the zeroemployee.org site as it is today; the same Hetzner instance as profrod.ai; a separate OS account, directories, service and credentials for each site; nothing shared that would stop a later move.

## Operator, about 22:11Z, verbatim

> operator here, domain is now in cloudflare, this means that the seat can directly add the necessary entries and update them, as they have the cloudflare cli for this

Architect's reading: a direct authorization for zeroemployee.org only: the zeroemployee seat may create the origin certificate from the public CSR and change the apex and www records with the Cloudflare CLI. It is an exception to the 27 Oct rule that no seat runs the Cloudflare CLI, which stands for every other zone. MX and the Google verification TXT stay untouched; prior records are saved first; DNS changes only after the origin checks pass.
