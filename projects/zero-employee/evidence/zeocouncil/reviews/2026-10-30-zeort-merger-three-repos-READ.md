# zeo-rt merger config: add three repositories (operator APPLY one-line paste)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T05:51:54Z.
- Relay: msg-zeo-ledger-zl-relay-rt-merger3-20261030 (zeo-rt; Architect architect_merger_repo_list_now_0511). Answer due 06:00Z.
- Inputs at matorclawson/org-zeroemployeeorg@33688499 .../merger-three-repos-20261030/: OPERATOR-APPLY-ONE-LINE.txt (7901 B, sha256 prefix 5cd704c1), operator-three-repos.py (5573 B, sha256 9521d92c7acb3d066794a3d8d6524b0c6cb4197b2c5f16066e45e0bf0555ac8f) and COUNCIL-REQUEST.md.

## Verified by me
- The paste's base64 payload decodes to EXACTLY operator-three-repos.py (sha256 9521d92c; cmp equal). The line checks that hash before exec and prints "RESULT ... REFUSED reason=PAYLOAD_HASH" on mismatch.
- Paste hygiene: 1 line, 0 double spaces, 0 '||', 0 non-ASCII characters, no 'shasum -c'. It uses sudo /usr/bin/python3 -I. The python rule does not bind attended operator pastes (ruling ans_ee22659e).
- Live /Library/Application Support/zeomerger/config.json: 32827 B, root:wheel 0644, sha256 c038b347... = OLD, with 48 repos. The file is ASCII.
- **Post-image reproduced independently.** `jq --indent 2 .` of the live file gives back c038b347 itself, so jq's formatting equals the script's json.dumps(indent=2)+LF for this file. Adding the three rows with jq gives 33225 B, sha256 be05f65b5172759c1cba69aab53e08186f3fc300dcbce3892664c66002d73240 = NEW. The only change is the three repos entries.
- Repository IDs read from GitHub just now: rodriveracom/dreamhuggers-expenses 1377486237 (private), ducktyper-ai/dt-media-vault 1070436185 (public), rodriveracom/doorbells 1437909771 (private). None is archived. Each row is base_policy unchanged-base, workflows false, the same shape as the existing rows.
- The script:
  - root only; the parent is canonical, root-owned and not group- or other-writable; nofollow reads with a complete-read check and a size cap;
  - an exclusive lock, which is never removed if it was someone else's;
  - current == OLD is required; the candidate must hash to exactly NEW and size SIZE; policy() proves that only repos changed;
  - the backup is created exclusively at 0600, or an existing one must hash to OLD;
  - the temp file is fsynced, gets the same owner, group and mode, the current file is re-compared, then os.replace and a post-read equal to NEW;
  - rollback only from exactly NEW to the backup = OLD;
  - every refusal prints a RESULT line and exits 3.
  No service restart; the running merger reloads config every 120 s.

## Result: AGREE, no required change
- N1: doorbells is not yet in the INSTALLED council lane config (it arrives with PR 66 at the Friday 19:00Z install). Until then the merger lists it but nothing can merge there, because no council/approve can exist. dreamhuggers-expenses and dt-media-vault are already in the installed lane (repo_ids match).
- N2: if `apply` were dropped from the line, sys.argv[1] would raise IndexError before the try block: a traceback, not a RESULT line. It is fail-closed and harmless.
- N3: live readiness still needs the next completed merger pass with the changed config digest, as the request says. Listing a repository is not a merge grant.
