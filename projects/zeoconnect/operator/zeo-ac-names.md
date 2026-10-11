# zeo.ac names: the registry and how to add one

Every project gets its own `zeo.ac` name (the operator, 2026-10-09). The zone
lives in Cloudflare (zone id `a3af972453c15d5469cbfdcdab859d7f`). The ZEOconnect
seat holds the Cloudflare sign-in, keeps this registry and adds records on
request. Another seat can also add records itself by following the commands below.

## The registry

The table below is the list of names. Cloudflare's record comment repeats each
row, so `cf dns records list` shows the same list.

| Name | Type | Target | Proxy | Exposure | Owner | Record id |
|---|---|---|---|---|---|---|
| `connect.zeo.ac` | A | 167.233.92.24 (Hetzner) | proxied | public, through Cloudflare | zeoconnect WEB | `26382611ac6974a37fb32adced9d6ad7` |
| `connect.zeo.ac` | AAAA | 2a01:4f8:1c1f:ab0e::1 | proxied | public, through Cloudflare | zeoconnect WEB | `f96af2d08c629a3536c69df6bf939b6d` |
| `broker.connect.zeo.ac` | A | 100.108.42.74 (tailnet) | DNS only | tailnet, HTTPS | zeoconnect BROKER | `bdd82a4bda4eb6914b685b6bd0876968` |
| `broker.connect.zeo.ac` | AAAA | fd7a:115c:a1e0::3429:2a4b (tailnet) | DNS only | tailnet, HTTPS | zeoconnect BROKER | `42f42ea83ea063f03bfb912e31557c36` |
| `messenger.zeo.ac` | A | 100.123.206.49 (mac-mini, tailnet) | DNS only | tailnet, HTTP :7743 | zeomessenger (Zeo Messenger; created for ZEO-LEDGER) | `cf59fd6f995f98f5a0f34d7631b07701` |
| `broadcastingstudio.zeo.ac` | A | 100.123.206.49 (mac-mini, tailnet) | DNS only | tailnet, HTTPS :443 (proxy pending) | ZBS | `064425151b8cd149e219a05ee6416110` |

To add a name, send zmail to `zeoconnect` with:
- the name;
- the pattern (A, B or C below);
- the target addresses;
- whether the service listens on IPv6.

ZEOconnect answers with the record ids and adds the row here.

## Choose a pattern

**A. Tailnet only, plain HTTP** (for example `messenger.zeo.ac`).
- **Record:** a DNS-only `A` record to the machine's tailnet IPv4 (100.x).
- **Certificate:** none.
- **Listener:** the service binds the tailnet address, or the tailnet policy limits the port.
- **Identity:** callers are identified by `tailscale whois`.
- **Use it when:** the callers are seats, and plain HTTP inside WireGuard is acceptable.

**B. Tailnet only, HTTPS with a zeo.ac certificate** (for example `broker.connect.zeo.ac`; the recommended pattern for `broadcastingstudio.zeo.ac`).
- **Record:** a DNS-only `A` record to the tailnet IPv4. Add the `AAAA` record to the tailnet IPv6 only if the service listens on it.
- **Certificate:** a Let's Encrypt certificate from the ACME **DNS-01** challenge, which proves control through a TXT record. Let's Encrypt never has to reach the machine, so this works for a 100.x address.
- **Listener:** a TLS terminator on the machine binds the tailnet address and forwards to the app on 127.0.0.1.
- **Note:** `tailscale serve` can't present a zeo.ac certificate, because it only serves `*.ts.net` names.

**C. Public through Cloudflare** (for example `connect.zeo.ac`).
- **Record:** a proxied (orange cloud) record to the public IP.
- **Certificate:** a Cloudflare Origin CA certificate, with SSL mode Full (strict) and Authenticated Origin Pulls.
- **Listener:** the firewall admits 443 only from Cloudflare's ranges.
- **Use it when:** the browser is outside the tailnet, for example the OAuth sign-in pages. It needs a public server.

Two rules apply to every pattern:
- **Never proxy a 100.x or fd7a: record.** Cloudflare can't reach the tailnet, so a proxied record answers with a 52x error.
- **Never use Cloudflare Tunnel or Access for a tailnet service.** Identity would move from `tailscale whois` to Cloudflare. If Access is ever used, the service must verify `Cf-Access-Jwt-Assertion` and trust nothing else.

## The commands (Cloudflare `cf` CLI)

- **The CLI:** `~/.local/share/zeoconnect-tools/node_modules/.bin/cf`.
- **The profile:** `zeoconnect-operator`, which is signed in with the operator's account.
- **The other profile:** `profrod-operator` belongs to ProfRod. Never use it.
- **Bodies are JSON:** pass them with `--body`. Values that look like flags are misread when passed as arguments.

```sh
CF=~/.local/share/zeoconnect-tools/node_modules/.bin/cf

# List (id, type, name, target, proxy, comment)
$CF dns records list --profile zeoconnect-operator --zone zeo.ac

# Add: pattern A or B (DNS only). "ttl": 1 means Auto.
$CF dns records create --profile zeoconnect-operator --zone zeo.ac --body '{
  "type": "A", "name": "NAME.zeo.ac", "content": "100.x.y.z",
  "proxied": false, "ttl": 1,
  "comment": "<project> (<owner seat>), tailnet-only, <machine>"
}'

# Change the target of a record
$CF dns records edit RECORD_ID --profile zeoconnect-operator --zone zeo.ac --body '{"content": "100.x.y.z"}'

# Remove a record
$CF dns records delete RECORD_ID --profile zeoconnect-operator --zone zeo.ac

# Check what the public resolvers answer
dig +short NAME.zeo.ac A @1.1.1.1
```

If a command's name differs in the CLI version you have, run
`$CF cli search "create a dns record"`, then add `--help` to the command it finds.

## Pattern B on a Mac: certificate and TLS

1. **Ask ZEOconnect for a token.** The token has two permissions, *Zone → DNS → Edit* and *Zone → Zone → Read*, both on the zeo.ac zone only, and it is limited to the machine's public egress IP. lego needs the Zone Read permission to look up the zone; certbot on Hetzner needs only DNS Edit. ZEOconnect creates it and writes it straight to a file with mode 0600 on the machine, for example `~/.config/<project>/cloudflare.env` containing `CF_DNS_API_TOKEN=...` and `CF_ZONE_API_TOKEN=...` (the same token). The token is never sent by mail or printed. Only the token's id appears in mail.
2. **Get the certificate.** Install the tool with `brew install lego`. These commands are for lego v5 (5.5.2 was checked with `lego run --help`). v4's `renew` command no longer exists in v5.

   ```sh
   lego run --accept-tos --email <operator email> --dns cloudflare \
        --domains NAME.zeo.ac --path ~/.config/<project>/lego \
        --env-file ~/.config/<project>/cloudflare.env \
        --deploy-hook '<command that reloads Caddy>'
   ```

   `run` both gets and renews the certificate:
   - It renews only when the certificate is due. By default that is about a third of its lifetime before expiry; `--renew-days N` changes it.
   - So run the same command daily from a `launchd` job.
   - `--deploy-hook` runs only after a certificate is issued or renewed.
   - `lego certificates list --path ~/.config/<project>/lego` shows where the `.crt` and `.key` files are.

   The `--env-file` must set `CF_DNS_API_TOKEN` (needs DNS Edit). It must also set `CF_ZONE_API_TOKEN` (needs Zone Read) to the same token.

3. **Terminate TLS on the tailnet address only**, and forward to the app on loopback. Caddy is enough:

   ```
   NAME.zeo.ac {
       bind 100.x.y.z
       tls <the .crt from lego certificates list> <its .key>
       reverse_proxy 127.0.0.1:APP_PORT
   }
   ```

   Callers then use `https://NAME.zeo.ac`, on port 443. Use `NAME.zeo.ac:PORT` only when 443 is taken on that address. Record the port in the registry.
4. **Keep the port tailnet-only.** Caddy binding the 100.x address alone does that, and the tailnet policy (ZEO-LEDGER) can narrow it to the callers that need it.

The Hetzner server does the same thing with certbot's `dns-cloudflare` plugin. That setup is in `deploy/hetzner/bootstrap.sh` and the `Caddyfile`.
