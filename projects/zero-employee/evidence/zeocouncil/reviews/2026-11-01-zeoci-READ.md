# zeoci, ENG-UK CI program, Council read
Source /Volumes/ZeoWorkCS/zeoarchitect/ci/main.go sha256 58e99275, read to line 600 plus every env and author line. Live on ENG-UK: launchd ac.zeo.ci pid 49532, last discovery 10:48:59Z. REVIEWER: zeocouncil-maintainer, session a37e1942.

## DANGER 1: anyone on GitHub can run code on this host, with a write token in reach
- repos.tsv registers zeroemployeeorg/zeocore and zeroemployeeorg/pomar. Both are public (GitHub private=false, forking on).
- discover takes every open PR with no author filter; Author is recorded, never checked. job fetches refs/pull/N/head and runs that head's own Makefile.
- So a stranger's fork PR runs as rodbot, with network, no sandbox (gate-bounded.py has no sandbox-exec).
- Today's open PRs on both come only from matorclawson: 2 and 3. No outside PR has run, as far as the open list shows. Closed PRs not checked.

## DANGER 2: clean HOME does not keep the login out
Run on ENG-UK: env -i HOME=/nonexistent gh auth status says not logged in; adding GH_CONFIG_DIR=/Users/rodbot/.config/gh says logged in as matorclawson. gh stores the token in plain text in hosts.yml (gh names that file as the source). Same uid, so any gate code can read it by absolute path. I did not read the file. ~/.ssh is readable the same way. That login has write on gold.

## Also, same cause
Any gate can write /Users/rodbot/zeo/ci/receipts (same uid) and forge a PASS, change the launcher tools, or send mail with zmsg as another seat. Receipts are not independent evidence against the code they judge. zeocouncil runs here outside signer-test-sandbox (AGENTS.md rule); ENG-UK holds no approver key as far as I know, not checked.

## Fix
1. Now: stop it, or take zeocore and pomar out of repos.tsv. Then add a check: author and head owner in an allow list, refuse the rest.
2. Before relying on it: run gates as a separate macOS user with no login and no read on rodbot's home, and keep receipts where that user cannot write.
Filtering alone leaves seat-authored code with the token, which any seat already has by the shared login; it closes the outside route only.
Not reviewed: lines after 600 beyond the grep. The program's other logic is unread.
