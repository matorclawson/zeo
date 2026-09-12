#!/usr/bin/env bash
# PROVES: actual received Go helper behind inactive pre-push v6 and exact Git rows.
# PAID-FAILURE: an upstream-derived range can miss a pushed earlier invalid commit.
# proven-at: PENDING isolated execution; no behavior claim from syntax inspection.
set -euo pipefail
umask 077
test "$#" -eq 5
hook=$1
artifact=$2
artifact_sha=$3
artifact_revision=$4
output=$5
test "$(uname -s)" = Linux
test -f /.dockerenv
test -z "${SSH_AUTH_SOCK:-}${GH_TOKEN:-}${GITHUB_TOKEN:-}"
[[ "$artifact_sha" =~ ^[a-f0-9]{64}$ && "$artifact_revision" =~ ^[a-f0-9]{40}$ ]]
for file in "$hook" "$artifact"; do test -f "$file" && test ! -L "$file"; done
test "$(sha256sum "$artifact" | cut -d ' ' -f1)" = "$artifact_sha"
case "$output" in /*) ;; *) exit 2;; esac
test "$(cd "$(dirname "$output")" && pwd -P)/$(basename "$output")" = "$output"
mkdir -m 700 "$output"
zero=0000000000000000000000000000000000000000

fixture_git() {
  env -i HOME="$fixture_home" PATH=/usr/bin:/bin LC_ALL=C \
    GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 \
    GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0 \
    GIT_AUTHOR_NAME=Qualification GIT_AUTHOR_EMAIL=qualification@example.invalid \
    GIT_COMMITTER_NAME=Qualification GIT_COMMITTER_EMAIL=qualification@example.invalid \
    /usr/bin/git -C "$fixture_repo" -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"
}
commit_fixture() {
  fixture_git add --all
  fixture_git commit --allow-empty -m 'qualification fixture' > /dev/null
  fixture_git rev-parse HEAD
}
write_ruling() {
  mkdir -p "$fixture_repo/ruling"
  printf '%s\n' '---' 'genre: ruling' "ruling: '301'" 'status: ACTIVE' "landing_commit: '$1'" 'requested_by: operator fixture 2026-09-12' '---' > "$fixture_repo/ruling/RULING-301-example.md"
}

cases=(valid existing-remote-range base-debt candidate-debt git-replace-base brief-collision deletion rename dirty missing-pin wrong-pin new-branch multi-ref non-head malformed unterminated)
for scenario in "${cases[@]}"; do
  case_root="$output/$scenario"
  mkdir -m 700 "$case_root"
  fixture_home="$case_root/home"
  fixture_repo="$case_root/repo"
  mkdir -m 700 "$fixture_home" "$fixture_repo"
  fixture_git init -b main > /dev/null
  mkdir -p "$fixture_repo/claude-md" "$fixture_repo/.github"
  printf '# CLAUDE.md (Rev 17)\n' > "$fixture_repo/claude-md/CLAUDE.md"
  if test "$scenario" = base-debt; then
    printf 'ruling/RULING-301-example.md\n' > "$fixture_repo/.github/zeo-ci-known-debt-ruling366.txt"
  fi
  if test "$scenario" = deletion || test "$scenario" = rename; then write_ruling self; fi
  base=$(commit_fixture)
  write_ruling self
  expected=0
  wanted='Required governance passed'
  case "$scenario" in
    existing-remote-range)
      write_ruling ''
      intermediate=$(commit_fixture)
      # A misleading updated tracking ref must not hide the earlier invalid
      # commit when Git says the receiver still has the original base.
      fixture_git update-ref refs/remotes/origin/main "$intermediate"
      fixture_git config branch.main.remote origin
      fixture_git config branch.main.merge refs/heads/main
      expected=1; wanted='ruling-unlanded';;
    base-debt) write_ruling ''; wanted='Required governance passed for 0 changed artifacts';;
    candidate-debt|git-replace-base)
      write_ruling ''
      printf 'ruling/RULING-301-example.md\n' > "$fixture_repo/.github/zeo-ci-known-debt-ruling366.txt"
      expected=1; wanted='ruling-unlanded';;
    brief-collision)
      mkdir -p "$fixture_repo/projects/p/briefs"
      printf first > "$fixture_repo/projects/p/briefs/1-one.md"
      printf second > "$fixture_repo/projects/p/briefs/01-two.md"
      expected=1; wanted='UNRESOLVED brief-number collision p/1';;
    deletion)
      fixture_git rm ruling/RULING-301-example.md > /dev/null
      expected=1; wanted='append-only governance deletion or rename';;
    rename)
      mkdir -p "$fixture_repo/docs"
      fixture_git mv ruling/RULING-301-example.md docs/moved.md
      expected=1; wanted='append-only governance deletion or rename';;
    dirty) expected=1; wanted='clean checkout required';;
    missing-pin) expected=1; wanted='reviewed helper pin root absent';;
    wrong-pin) expected=1; wanted='received helper digest changed';;
    non-head) expected=1; wanted='pushed ref differs from checked-out committed HEAD';;
    malformed) expected=1; wanted='malformed pre-push ref record';;
    unterminated) expected=1; wanted='unterminated pre-push ref record';;
  esac
  head=$(commit_fixture)
  if test "$scenario" = git-replace-base; then
    # Substitution would make the apparent integration base have the candidate
    # tree/debt. Original object identity must win for both diff and exemption.
    replacement_tree=$(fixture_git rev-parse "$head^{tree}")
    replacement=$(printf "%s\n" "replacement fixture" | fixture_git commit-tree "$replacement_tree")
    fixture_git replace "$base" "$replacement"
  fi
  if test "$scenario" = dirty; then printf 'uncommitted\n' >> "$fixture_repo/claude-md/CLAUDE.md"; fi

  if test "$scenario" != missing-pin; then
    pin_root="$fixture_home/.local/share/zeo/org-governance-hook-v1"
    mkdir -p -m 700 "$pin_root/bin"
    cp "$artifact" "$pin_root/bin/zeo-org-governance"
    chmod 700 "$pin_root/bin/zeo-org-governance"
    pinned_sha=$artifact_sha
    if test "$scenario" = wrong-pin; then pinned_sha=$(printf '%064d' 0); fi
    printf '%s\n' zeo.org-governance-hook/v1 "$pin_root/bin/zeo-org-governance" "$pinned_sha" "$artifact_revision" "$base" > "$pin_root/pin-v1.txt"
    chmod 600 "$pin_root/pin-v1.txt"
  fi
  local_oid=$head
  remote_oid=$base
  if test "$scenario" = new-branch; then remote_oid=$zero; fi
  if test "$scenario" = non-head; then local_oid=$base; fi
  printf 'refs/heads/main %s refs/heads/main %s\n' "$local_oid" "$remote_oid" > "$case_root/input"
  case "$scenario" in
    multi-ref) printf 'refs/heads/main %s refs/heads/second %s\n' "$head" "$base" >> "$case_root/input";;
    malformed) printf 'incomplete\n' > "$case_root/input";;
    unterminated) printf 'refs/heads/main %s refs/heads/main %s' "$head" "$base" > "$case_root/input";;
  esac
  set +e
  (cd "$fixture_repo" && env -i HOME="$fixture_home" PATH=/usr/bin:/bin LC_ALL=C /bin/bash "$hook" origin qualification.invalid < "$case_root/input") > "$case_root/output.log" 2>&1
  result=$?
  set -e
  printf '%s\n' "$result" > "$case_root/exit-code"
  test "$result" -eq "$expected"
  grep -F "$wanted" "$case_root/output.log" > /dev/null
  if test "$scenario" = multi-ref; then grep -F 'passed for 2 branch update(s)' "$case_root/output.log" > /dev/null; fi
  test "$(fixture_git rev-parse HEAD)" = "$head"
  printf 'PASS %s exit=%s\n' "$scenario" "$result"
done
printf 'QUALIFIED %s actual wrapper and received-helper cases\n' "${#cases[@]}"
