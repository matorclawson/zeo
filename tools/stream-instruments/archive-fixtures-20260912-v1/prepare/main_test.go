// PROVES: Qualification cannot pass through an empty, skipped, partial or malformed test log.
// PAID-FAILURE: A package summary alone is not evidence that affected fixture predicates executed.
// proven-at: UNQUALIFIED - isolated execution pending.
package main

import (
	"strings"
	"testing"
)

func TestLogRequiresActualMandatoryRunPassAndPackagePass(t *testing.T) {
	q := qualification{Overlays: []overlay{{Package: "fixture/package", Tests: []string{"TestArchiveNeutralFixture"}}}}
	run := `{"Action":"run","Package":"fixture/package","Test":"TestArchiveNeutralFixture"}` + "\n"
	pass := `{"Action":"pass","Package":"fixture/package","Test":"TestArchiveNeutralFixture"}` + "\n"
	pkg := `{"Action":"pass","Package":"fixture/package"}` + "\n"
	if e := verifyLog(strings.NewReader(run+pass+pkg), q); e != nil {
		t.Fatal(e)
	}
	for name, log := range map[string]string{"empty": "", "cached summary": pkg, "missing run": pass + pkg, "missing test pass": run + pkg, "missing package pass": run + pass, "duplicate run": run + run + pass + pkg, "duplicate pass": run + pass + pass + pkg, "skip": run + `{"Action":"skip","Package":"fixture/package"}` + "\n" + pass + pkg, "build failure": run + pass + pkg + `{"Action":"build-fail"}` + "\n", "malformed": run + pass + pkg + "truncated", "unexpected test": run + pass + pkg + `{"Action":"run","Package":"fixture/package","Test":"TestArchiveNeutralUnexpected"}` + "\n"} {
		t.Run(name, func(t *testing.T) {
			if verifyLog(strings.NewReader(log), q) == nil {
				t.Fatal("incomplete or failed qualification accepted")
			}
		})
	}
}
