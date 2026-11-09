Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOCOUNCIL-SOW-002
Record: a weakness in zeocouncil's own mutation gate, found 16:20Z while adding the conditions mutations.
Finding: scripts/mutate.sh counts ANY test failure as a kill, including a mutant that does not compile. In Go, a mutation that removes the only use of a variable or import ("declared and not used", "imported and not used") fails to build. The gate then reports it killed, although no test ever ran. So every guard whose mutation is of that shape has never been shown to be watched by an assertion. This is Council's own repo, and its own rule (mutation kills must be assertions) was not enforced by its own gate.
How found: two case-fold mutations (verdict.go, register.go) had been "killed" only because the fold was the file's only use of strings. When the conditions code added a second use, the verdict one compiled and SURVIVED. A stricter mutate.sh, which compiles each mutant with go test -run '^$' first and fails the gate if it does not compile, was then run at 3ebd90bd. It was stopped at mutation 96 of 391, and had already found these mutations (index: target):
- M28: internal/lane/lane.go|s/if !inConsultation && !delegate \{/if false {/
- M44: internal/lane/lane.go|s/if strings.EqualFold\(login, a\) && l.Cfg.Phase == PhaseInterim \{/if false {/
- M56: internal/lane/lane.go|s/\t\t\tif _, err := l.checkPR\(pr, v0\); err != nil \{\n\t\t\t\treturn Result\{\}, err\n\t\t\t\}\n\t\t\treturn Result\{Disposition: Approved/\t\t\treturn Result{Dispositi
- M58: internal/verdict/verdict.go|s/if r > 0x7f \{/if false {/
- M59: internal/register/register.go|s/if r > 0x7f \{/if false {/
- M64: internal/lane/lane.go|s/\t\t\t\tif s.v.Verdict == verdict.RequestChanges \{\n\t\t\t\t\treturn Result\{Disposition: Held, RegisterWrote/\t\t\t\tif false {\n\t\t\t\t\treturn Result{Disposition: H
- M65: internal/lane/lane.go|s/if !found \|\| cur.State != "failure" \|\| cur.CreatorID != l.Cfg.ApproverUserID \{/if false {/
- M69: internal/verdict/verdict.go|s/if err := exactFields\(it, inner, nil\); err != nil \{/if false {/
- M78: internal/lane/policy.go|s/\t\t\t\tif r > 0x7f \{/\t\t\t\tif false {/
- M79: internal/lane/policy.go|s/if !repoScope.MatchString\(scope\) \{/if false {/
- M81: internal/lane/lane.go|s/if strings.EqualFold\(scope, repo\) && matchPath\(pat, file\) \{/if matchPath(pat, file) {/
- M84: internal/lane/lane.go|s{errs = append\(errs, err\)}{return err}
- M92: internal/custody/custody.go|s{ds\.Uid != uid \|\|}{}
- M96: internal/custody/custody.go|s{ps\.Uid != trustedParentUID \|\|}{}
Not yet scanned: mutations 97-391.
Status:
- The conditions PR (zeocouncil/approval-conditions-v1, f0b14da2) keeps main's mutate.sh, so its gate is comparable to main's. Each mutation it ADDS (43 conditions mutations, the two case-fold rewrites as strings.TrimSpace(k), and the replay line) was checked separately: it applies, it compiles, and an assertion kills it.
- Follow-up PR, owner zeocouncil-maintainer: the stricter mutate.sh; every invalid mutation rewritten in a compile-preserving form (e.g. "if false && <guard> {", or "== \"never\"" for a range variable); and a test for each guard that then survives.
- Until that lands, Council's earlier "N mutations, all killed" receipts for zeocouncil mean all failed to pass the tests, not all were killed by assertions.
