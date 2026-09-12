#!/usr/bin/env bash
# PROVES: actual Go committed-input admission and range grading behind inactive pre-push v7.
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

cases=(valid existing-remote-range base-debt candidate-debt git-replace-base brief-collision deletion rename dirty missing-pin wrong-pin new-branch multi-ref non-head malformed unterminated root-links assume-unchanged skip-worktree governed-symlink ignored-markdown ignored-brief-directory ignored-b2-directory ignored-disposition included-filter nested-corpus sparse-config)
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
    dirty) expected=1; wanted='working bytes differ from committed object';;
    missing-pin) expected=1; wanted='reviewed helper pin root absent';;
    wrong-pin) expected=1; wanted='received helper digest changed';;
    non-head) expected=1; wanted='pushed ref differs from checked-out committed HEAD';;
    malformed) expected=1; wanted='malformed pre-push ref record';;
    unterminated) expected=1; wanted='unterminated pre-push ref record';;
    root-links)
      for name in .cursorrules AGENTS.md CLAUDE.md GEMINI.md; do
        ln -s claude-md/CLAUDE.md "$fixture_repo/$name"
      done;;
    assume-unchanged|skip-worktree)
      write_ruling ''
      expected=1; wanted='hidden or sparse index flags';;
    governed-symlink)
      mkdir -p "$case_root/external/claude-md" "$case_root/external/ruling"
      cp "$fixture_repo/claude-md/CLAUDE.md" "$case_root/external/claude-md/CLAUDE.md"
      cp "$fixture_repo/ruling/RULING-301-example.md" "$case_root/external/ruling/RULING-301-example.md"
      rm "$fixture_repo/ruling/RULING-301-example.md"
      ln -s "$case_root/external/ruling/RULING-301-example.md" "$fixture_repo/ruling/RULING-301-example.md"
      expected=1; wanted='symlink input is not admitted';;
    ignored-markdown)
      printf 'cache/\n' > "$fixture_repo/.gitignore"
      expected=1; wanted='untracked or nonregular consumed input';;
    ignored-brief-directory)
      printf 'projects/\n' > "$fixture_repo/.gitignore"
      expected=1; wanted='symlink input is not admitted';;
    ignored-b2-directory)
      printf 'projects/\n' > "$fixture_repo/.gitignore"
      mkdir -p "$fixture_repo/tools/doctrine"
      printf 'freeze_date = "2020-01-01"\n[areas]\nruling = "projects/p"\n' > "$fixture_repo/tools/doctrine/grandfather_manifest.toml"
      printf '%s\n' '---' 'genre: ruling' "ruling: '301'" 'status: ACTIVE' "landing_commit: 'self'" 'requested_by: operator fixture 2026-09-12' "created: '2026-09-12'" '---' > "$fixture_repo/ruling/RULING-301-example.md"
      expected=1; wanted='directory predicate differs from committed tree';;
    ignored-disposition)
      printf 'approvals/\n' > "$fixture_repo/.gitignore"
      mkdir -p "$fixture_repo/projects/p/briefs" "$fixture_repo/tools/brief-registry"
      printf first > "$fixture_repo/projects/p/briefs/1-one.md"
      printf second > "$fixture_repo/projects/p/briefs/01-two.md"
      printf '%s\n' '{"reconciled_collisions":{"p/1":{"paths":["projects/p/briefs/1-one.md","projects/p/briefs/01-two.md"],"disposition":"approvals/collision.txt"}}}' > "$fixture_repo/tools/brief-registry/known-collisions.json"
      expected=1; wanted='untracked or nonregular consumed input';;
    included-filter)
      printf '*.md filter=qualification\n' > "$fixture_repo/.gitattributes"
      expected=1; wanted='Git filter, sparse or partial-clone configuration';;
    nested-corpus)
      mkdir -p "$fixture_repo/projects/p/claude-md" "$fixture_repo/projects/p/ruling"
      cp "$fixture_repo/claude-md/CLAUDE.md" "$fixture_repo/projects/p/claude-md/CLAUDE.md"
      cp "$fixture_repo/ruling/RULING-301-example.md" "$fixture_repo/projects/p/ruling/RULING-301-example.md"
      expected=1; wanted='nested canonical corpus';;
    sparse-config) expected=1; wanted='Git filter, sparse or partial-clone configuration';;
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
  case "$scenario" in
    assume-unchanged|skip-worktree)
      fixture_git update-index "--$scenario" ruling/RULING-301-example.md
      write_ruling self;;
    ignored-markdown)
      mkdir "$fixture_repo/cache"
      printf 'ignored corpus input\n' > "$fixture_repo/cache/hidden.md";;
    ignored-brief-directory)
      mkdir -p "$fixture_repo/projects" "$case_root/external/briefs"
      printf first > "$case_root/external/briefs/1-one.md"
      printf second > "$case_root/external/briefs/01-two.md"
      ln -s "$case_root/external" "$fixture_repo/projects/ghost";;
    ignored-b2-directory) mkdir -p "$fixture_repo/projects/p/sow";;
    ignored-disposition)
      mkdir "$fixture_repo/approvals"
      printf 'ignored apparent disposition\n' > "$fixture_repo/approvals/collision.txt";;
    included-filter)
      printf '#!/bin/sh\nprintf touched > "%s"\ncat\n' "$case_root/filter-ran" > "$case_root/filter.sh"
      chmod 700 "$case_root/filter.sh"
      printf '[filter "qualification"]\nclean = /bin/sh %s\n' "$case_root/filter.sh" > "$case_root/filter.config"
      fixture_git config include.path "$case_root/filter.config"
      printf 'changed input triggers a filter-capable status\n' >> "$fixture_repo/claude-md/CLAUDE.md";;
    sparse-config) fixture_git config core.sparseCheckout true;;
  esac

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
  index_file=$(fixture_git rev-parse --git-path index)
  case "$index_file" in /*) ;; *) index_file="$fixture_repo/$index_file";; esac
  test -f "$index_file" && test ! -L "$index_file"
  printf '%s\n' "$index_file" > "$case_root/index-path"
  sha256sum "$index_file" > "$case_root/index-before.sha256"
  set +e
  (cd "$fixture_repo" && env -i HOME="$fixture_home" PATH=/usr/bin:/bin LC_ALL=C /bin/bash "$hook" origin qualification.invalid < "$case_root/input") > "$case_root/output.log" 2>&1
  result=$?
  set -e
  printf '%s\n' "$result" > "$case_root/exit-code"
  test -f "$index_file" && test ! -L "$index_file"
  sha256sum "$index_file" > "$case_root/index-after.sha256"
  cmp "$case_root/index-before.sha256" "$case_root/index-after.sha256"
  test "$result" -eq "$expected"
  grep -F "$wanted" "$case_root/output.log" > /dev/null
  if test "$scenario" = multi-ref; then grep -F 'passed for 2 branch update(s)' "$case_root/output.log" > /dev/null; fi
  if test "$scenario" = included-filter; then test ! -e "$case_root/filter-ran"; fi
  test "$(fixture_git rev-parse HEAD)" = "$head"
  index_sha=$(cut -d ' ' -f1 "$case_root/index-after.sha256")
  printf 'PASS %s exit=%s index=%s\n' "$scenario" "$result" "$index_sha"
done
printf 'QUALIFIED %s actual wrapper and received-helper cases\n' "${#cases[@]}"
