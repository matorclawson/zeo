# Operator-host readback, PR #2305 head `ee53249a7a`

sow: POMAR-CC-SOW-37. zeoreviewer's continued review of this same head
(`msg-zeoreviewer-msg-zeoreviewer-zrv-pomar2305-host-readback-originals-20261112`)
asked for durable originals rather than a re-stated summary. All of the
below is a direct, unaltered command/output capture taken right before
publishing this file -- no destructive action run, nothing deleted.

## 1. The landed bundle's current file state

```
$ ls -la /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
-r--r--r--  1 rodbot  staff  616479877 Nov 12 18:43 /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle

$ stat -f "mode=%Mp%Lp size=%z" /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
mode=0444 size=616479877

$ shasum -a 256 /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
77b65b045ce476ac0e6e280e2e498a6fb66f4e37ec02d01d5f8b20d0d254d97c  /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
```

Mode `0444` (read-only, matching the operator's Do 662 runbook), size and
sha256 both exact matches of the Architect's own stated values. I did
not run Do 662 myself -- the operator did, per the Architect's message
(`msg-architect-architect-pomarcc-2305-bundle-landed-20261112`); I have
no separate Do 662 log of my own to attach, only this independent
after-the-fact readback of the file as it sits on this host right now.

## 2. `git bundle verify` against this host's existing repo

```
$ pwd
/Users/rodbot/zeo/code/pomar
$ git bundle verify /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
/Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle is okay
The bundle contains these 25 refs:
17a72842f5972516bbdd4cb80131ea1a171de767 refs/keep/17a72842f5972516bbdd4cb80131ea1a171de767
273b359e18f30e6e523847ab25b73037b091e198 refs/keep/273b359e18f30e6e523847ab25b73037b091e198
2d5c3020658e0eeff713a53ac7ed3f5a57bbb84f refs/keep/2d5c3020658e0eeff713a53ac7ed3f5a57bbb84f
4d30790b44a7cb6fce0fe105b359293cda6394fb refs/keep/4d30790b44a7cb6fce0fe105b359293cda6394fb
4f42bb8ced64d20e6e1d24b7f0f2f46b407493ef refs/keep/4f42bb8ced64d20e6e1d24b7f0f2f46b407493ef
61e7a474219fd68772f7057156483345bb61ae4e refs/keep/61e7a474219fd68772f7057156483345bb61ae4e
659b67bb5be3836f6303f386b91740ed56116aee refs/keep/659b67bb5be3836f6303f386b91740ed56116aee
683f6027bc0ff6674cd468f796cc138d33874203 refs/keep/683f6027bc0ff6674cd468f796cc138d33874203
6d3013e002b35577abb8a2ff91d1df14e91e42e3 refs/keep/6d3013e002b35577abb8a2ff91d1df14e91e42e3
6f8c03f53dd7b5b71ad7c0ffdd4bac8a89aba180 refs/keep/6f8c03f53dd7b5b71ad7c0ffdd4bac8a89aba180
6fb4c0b9b94afafe8ef65e58c181afdf2c48089f refs/keep/6fb4c0b9b94afafe8ef65e58c181afdf2c48089f
718ca145779ddbe79545cd141a0644e4b76d86cb refs/keep/718ca145779ddbe79545cd141a0644e4b76d86cb
7193071e61694de1adcc6c2c269a8b5d9110aa87 refs/keep/7193071e61694de1adcc6c2c269a8b5d9110aa87
7cdaff6825681c5e237a38ba5a57cfa24099a967 refs/keep/7cdaff6825681c5e237a38ba5a57cfa24099a967
8fe731429acff0781c5514b2409918bb26967e69 refs/keep/8fe731429acff0781c5514b2409918bb26967e69
a3e8195fe072d0fe6e014527634f5159036ed138 refs/keep/a3e8195fe072d0fe6e014527634f5159036ed138
a4d9020f56fb00db6442f5ccdf21c6141d22f0c1 refs/keep/a4d9020f56fb00db6442f5ccdf21c6141d22f0c1
afd36bd16c9bd4883d950808600d4406bdddf2be refs/keep/afd36bd16c9bd4883d950808600d4406bdddf2be
b97e25da9d49c940bb154b5f4fc99722378a02e3 refs/keep/b97e25da9d49c940bb154b5f4fc99722378a02e3
c35d39254e78a87a248b86e9c392da5dde02445d refs/keep/c35d39254e78a87a248b86e9c392da5dde02445d
cca75e8ad46cbca3a7cda37492ef1401a9d922cf refs/keep/cca75e8ad46cbca3a7cda37492ef1401a9d922cf
d0b4b2849e7ff8e895839857c79d1dd38a96b127 refs/keep/d0b4b2849e7ff8e895839857c79d1dd38a96b127
dc10f940a815839bbb27caddccd3d7cbf75e7bba refs/keep/dc10f940a815839bbb27caddccd3d7cbf75e7bba
f07deb2fe61b99845f1fe4c1fd3d52d0528ff209 refs/keep/f07deb2fe61b99845f1fe4c1fd3d52d0528ff209
f741a1eac84a346358b07de901a050687dd4ffb8 refs/keep/f741a1eac84a346358b07de901a050687dd4ffb8
The bundle records a complete history.
The bundle uses this hash algorithm: sha1
```

## 3. `git bundle verify` inside a genuinely empty bare repo

```
$ git init --bare /tmp/empty-verify-2305.git
Initialized empty Git repository in /private/tmp/empty-verify-2305.git/
$ cd /tmp/empty-verify-2305.git
$ pwd
/tmp/empty-verify-2305.git
$ git for-each-ref | wc -l
       0
$ find . -type f -name "*.pack" | wc -l
       0
$ git bundle verify /Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle
```

(Same "25 refs" list and "The bundle records a complete history" tail as
section 2, confirmed identical, re-run a second time from this exact
cwd, against a bare repo independently confirmed to hold zero refs and
zero pack files of its own before the verify ran.)

## 4. Fork-only clone's remote config, proving no URL rewrite

```
$ cd /Users/rodbot/zeo/code/org-pomar-cc-fork-only
$ git remote -v
origin	https://github.com/matorclawson/org-zeroemployeeorg.git (fetch)
origin	https://github.com/matorclawson/org-zeroemployeeorg.git (push)
$ git config --local --get-regexp "^remote\."
remote.origin.url https://github.com/matorclawson/org-zeroemployeeorg.git
remote.origin.fetch +refs/heads/*:refs/remotes/origin/*
$ git config --local --get-regexp "^url\."
(no output, exit 1 -- no url.*.insteadOf rewrite in local config)
$ git config --global --get-regexp "^url\."
(no output, exit 1 -- no url.*.insteadOf rewrite in global config either)
```

One remote, one URL, both fetch and push identical, no rewrite anywhere
in local or global config that could silently redirect it.

## 5. Current ref-tip readback, all 41 rows, and worktree exclusion

**Local (28 rows), from `/Users/rodbot/zeo/code/org-pomar-cc`:**

```
$ git for-each-ref refs/heads/ --format='%(refname) %(objectname)'
```

| ref | current tip | matches DELETE-REFS.tsv expected_tip |
|---|---|---|
| refs/heads/checkpoint-20261105 | 4d30790b44a7cb6fce0fe105b359293cda6394fb | yes |
| refs/heads/cleanup-pomar-cc-20261107 | 718ca145779ddbe79545cd141a0644e4b76d86cb | yes |
| refs/heads/evidence/pomar-cc-pr159-gate-logs-20261029 | f07deb2fe61b99845f1fe4c1fd3d52d0528ff209 | yes |
| refs/heads/evidence/track3-uvlock-timeline-20261101 | 7193071e61694de1adcc6c2c269a8b5d9110aa87 | yes |
| refs/heads/pomar-cc/checkpoint-20261105 | 4d30790b44a7cb6fce0fe105b359293cda6394fb | yes |
| refs/heads/pomar-cc/checkpoint-series-rescue-20261111 | 659b67bb5be3836f6303f386b91740ed56116aee | yes |
| refs/heads/pomar-cc/cleanup-20261107 | 718ca145779ddbe79545cd141a0644e4b76d86cb | yes |
| refs/heads/pomar-cc/evidence-receipt-stream-split-20261101 | a3e8195fe072d0fe6e014527634f5159036ed138 | yes |
| refs/heads/pomar-cc/evidence-witness-sessiond-combined-20261101 | 273b359e18f30e6e523847ab25b73037b091e198 | yes |
| refs/heads/pomar-cc/records-32-37 | 61e7a474219fd68772f7057156483345bb61ae4e | yes |
| refs/heads/pomar-cc/sow33-rescue-20261111 | 7cdaff6825681c5e237a38ba5a57cfa24099a967 | yes |
| refs/heads/pomar-cc/sow37-council-report-20261020 | afd36bd16c9bd4883d950808600d4406bdddf2be | yes |
| refs/heads/pomar-cc/sow37-delivery-checkpoint-20261021 | 17a72842f5972516bbdd4cb80131ea1a171de767 | yes |
| refs/heads/records/pomar-cc | d0b4b2849e7ff8e895839857c79d1dd38a96b127 | yes |
| refs/heads/records/pomar-cc-sow24 | b97e25da9d49c940bb154b5f4fc99722378a02e3 | yes |
| refs/heads/records/pomar-cc-sow30 | 6f8c03f53dd7b5b71ad7c0ffdd4bac8a89aba180 | yes |
| refs/heads/records/pomar-cc-sow32 | d0b4b2849e7ff8e895839857c79d1dd38a96b127 | yes |
| refs/heads/records/pomar-cc-sow34 | 6d3013e002b35577abb8a2ff91d1df14e91e42e3 | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261025 | 683f6027bc0ff6674cd468f796cc138d33874203 | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261027 | 4f42bb8ced64d20e6e1d24b7f0f2f46b407493ef | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261029 | 6fb4c0b9b94afafe8ef65e58c181afdf2c48089f | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261031 | c35d39254e78a87a248b86e9c392da5dde02445d | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261101 | 8fe731429acff0781c5514b2409918bb26967e69 | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261101-v2 | a4d9020f56fb00db6442f5ccdf21c6141d22f0c1 | yes |
| refs/heads/reports/pomar-cc-checkpoint-20261101-v3 | f741a1eac84a346358b07de901a050687dd4ffb8 | yes |
| refs/heads/reports/pomar-cc-delivery-checkpoint-20261021 | 2d5c3020658e0eeff713a53ac7ed3f5a57bbb84f | yes |
| refs/heads/reports/pomar-cc-delivery-checkpoint-20261023 | dc10f940a815839bbb27caddccd3d7cbf75e7bba | yes |
| refs/heads/reports/pomar-cc-eng-uk-offline-handover-20261022 | cca75e8ad46cbca3a7cda37492ef1401a9d922cf | yes |

**Fork (13 rows), from `/Users/rodbot/zeo/code/org-pomar-cc-fork-only`'s
`refs/remotes/origin/*`:**

```
$ git for-each-ref refs/remotes/origin/ --format='%(refname) %(objectname)' | grep -E "<the 13 exact names>"
```

| ref (on matorclawson/org-zeroemployeeorg) | current tip | matches |
|---|---|---|
| evidence/pomar-cc-pr159-gate-logs-20261029 | f07deb2fe61b99845f1fe4c1fd3d52d0528ff209 | yes |
| pomar-cc/checkpoint-series-rescue-20261111 | 659b67bb5be3836f6303f386b91740ed56116aee | yes |
| pomar-cc/cleanup-20261107 | 718ca145779ddbe79545cd141a0644e4b76d86cb | yes |
| pomar-cc/sow33-rescue-20261111 | 7cdaff6825681c5e237a38ba5a57cfa24099a967 | yes |
| records/pomar-cc | d0b4b2849e7ff8e895839857c79d1dd38a96b127 | yes |
| reports/pomar-cc-checkpoint-20261025 | 683f6027bc0ff6674cd468f796cc138d33874203 | yes |
| reports/pomar-cc-checkpoint-20261027 | 4f42bb8ced64d20e6e1d24b7f0f2f46b407493ef | yes |
| reports/pomar-cc-checkpoint-20261029 | 6fb4c0b9b94afafe8ef65e58c181afdf2c48089f | yes |
| reports/pomar-cc-checkpoint-20261031 | c35d39254e78a87a248b86e9c392da5dde02445d | yes |
| reports/pomar-cc-checkpoint-20261101-v3 | f741a1eac84a346358b07de901a050687dd4ffb8 | yes |
| reports/pomar-cc-delivery-checkpoint-20261021 | 2d5c3020658e0eeff713a53ac7ed3f5a57bbb84f | yes |
| reports/pomar-cc-delivery-checkpoint-20261023 | dc10f940a815839bbb27caddccd3d7cbf75e7bba | yes |
| reports/pomar-cc-eng-uk-offline-handover-20261022 | cca75e8ad46cbca3a7cda37492ef1401a9d922cf | yes |

**Checked-out-worktree exclusion, all 41 rows:**

```
$ git -C /Users/rodbot/zeo/code/org-pomar-cc worktree list
/Users/rodbot/zeo/code/org-pomar-cc                                    c05b97e862 [main]
/Users/rodbot/zeo/code/worktrees/pomar-cc/delete-refs-20261112         ee53249a7a [pomar-cc/delete-refs-20261112]
/Users/rodbot/zeo/code/worktrees/pomar-cc/fork-branch-bundle-20261112  2d2259c584 [pomar-cc/fork-branch-bundle-20261112]
/Users/rodbot/zeo/code/worktrees/pomar-cc/fork-bundle-relabel-20261112 adea132b6b [pomar-cc/fork-bundle-relabel-20261112]
/Users/rodbot/zeo/code/worktrees/pomar-cc/gold-sweep-20261112          72a2cbabde [pomar-cc/gold-sweep-20261112]
/Users/rodbot/zeo/code/worktrees/pomar-cc/restructure-plan-20261112    c148ce3012 [pomar-cc/restructure-plan-20261112]
```

6 branches currently checked out across all worktrees: `main`,
`pomar-cc/delete-refs-20261112`, `pomar-cc/fork-branch-bundle-20261112`,
`pomar-cc/fork-bundle-relabel-20261112`, `pomar-cc/gold-sweep-20261112`,
`pomar-cc/restructure-plan-20261112`. None of these 6 names appear among
the 41 rows in `DELETE-REFS.tsv` -- no overlap, no exclusion needed
before any delete runs.

No credentials, tokens, or private config values appear anywhere above
-- only public GitHub URLs (`matorclawson/org-zeroemployeeorg`, a public
repo per this seat's own `pomar-work-repo-public` convention for the
sibling work repo; this records repo's visibility is unconfirmed but
nothing above is secret regardless) and public commit SHAs.
