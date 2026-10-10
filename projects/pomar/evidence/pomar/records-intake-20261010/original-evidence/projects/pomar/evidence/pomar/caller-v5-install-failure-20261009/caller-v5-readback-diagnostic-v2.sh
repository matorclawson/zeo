#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
cd /
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || exit 1
stage=/private/var/tmp/pomar-caller-stage.EOOpXq
expected=5354fd044dd3101e424ade63ee9ccbf87cdb2fb65f5220ead2cf0eeff88b6301
[ ! -L "$stage" ] && [ "$(stat -f '%u:%g %Lp' "$stage")" = '0:0 700' ] || exit 1
cd "$stage"
[ ! -L SHA256SUMS ] && [ "$(stat -f '%u %l %HT' SHA256SUMS)" = '0 1 Regular File' ] || exit 1
[ "$(shasum -a 256 SHA256SUMS | awk '{print $1}')" = "$expected" ] || exit 1
shasum -a 256 -c SHA256SUMS >/dev/null
for path in /usr/local/libexec/pomar/pomar-ci-caller /usr/local/etc/pomar/callers/65020.json /private/etc/sudoers.d/pomar-profrod-caller; do
  if [ -e "$path" ] || [ -L "$path" ]; then
    stat -f '%u:%g %Lp %N' "$path"
    shasum -a 256 "$path"
  else printf 'ABSENT %s
' "$path"; fi
done
seen=0
for history in "$stage"/history.*; do
  [ -e "$history" ] || continue
  [ ! -L "$history" ] && [ "$(stat -f '%u %l %HT' "$history")" = '0 1 Regular File' ] || exit 1
  [ "$(stat -f '%z' "$history")" -le 94371840 ] || exit 1
  seen=$((seen+1))
  printf '
RETAINED RESPONSE %s
' "$(basename "$history")"
  for field in caller_uid http_status outcome transport_outcome response_available cached; do
    printf '%s=' "$field"
    plutil -extract "$field" raw -o - "$history" 2>/dev/null || printf '<missing-or-invalid>
'
    printf '
'
  done
  decoded=$(mktemp "$stage/diagnostic-body.XXXXXX")
  if ! plutil -extract body raw -o - "$history" 2>/dev/null | base64 -D > "$decoded"; then
    echo 'body_base64=INVALID'; continue
  fi
  printf 'body_bytes=%s
' "$(stat -f '%z' "$decoded")"
  printf 'body_sha256=%s
' "$(shasum -a 256 "$decoded" | awk '{print $1}')"
  printf 'body_first_token='
  awk 'match($0,/[^[:space:]]/) {print substr($0,RSTART,1); exit}' "$decoded"
  i=0; matching=0; other=0; missing=0
  while [ "$i" -lt 10000 ] && plutil -type "$i" "$decoded" >/dev/null 2>&1; do
    if name=$(plutil -extract "$i.class.name" raw -o - "$decoded" 2>/dev/null); then
      if [ "$name" = ci-profrod-site ]; then matching=$((matching+1)); else other=$((other+1)); fi
    else missing=$((missing+1)); fi
    i=$((i+1))
  done
  printf 'history_entries_scanned=%s expected_class=%s other_class=%s missing_class=%s
' "$i" "$matching" "$other" "$missing"
  echo 'Raw response and decoded body remain private in the retained root stage.'
done
[ "$seen" -gt 0 ] || { echo 'STOP: no retained history response found.'; exit 1; }
echo 'DIAGNOSTIC COMPLETE: no caller request, grant, job or service change.'
