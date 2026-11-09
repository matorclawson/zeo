# Records carry validation

sow: zeo-rt-review-SOW-02

- Installed zeo0.13.0, release3c94130e040815751ba9b0d261235c905c6d1a90: brief-check passed with six reconciled historical collision warnings.
- Supplemental full corpus check exited1 on inherited ruling-number collisions, including RULING-472 and RULING-476. No ruling or SOW path is changed against base2b9283b2b942c1145957b040349a28932060f74f. This result is preserved as a failure, not relabelled green.
- All144 source records read back byte-equal; JSON files parsed; credential-pattern scan found no credential tokens/private-key blocks in carried bytes. MANIFEST.json lists full SHA256/length for each record. This scan is not a claim that historical statements are current.
- Ordinary committed-range Go governance pre-push remains the publication gate, without hook or policy changes. Its actual terminal determines whether the branch can be published. No make/code build or behavioral test is claimed for these inert historical records.

- git diff --check flagged CRLF as trailing whitespace in the original LOCALONLY-20261108-verdicts.tsv. The TSV is carried byte-for-byte under its manifest hash; no line-ending rewrite or whitespace-policy exemption was introduced. That supplemental check is not claimed green.
