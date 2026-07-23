// PROVES: whether EP-01's shipped compiled IR violates the merged artifact-layer density
//         budgets — the RULING-033 §1 step 6 cold lint, graded against the three readings
//         pre-registered at editorial-recon rev-q and frozen at rev-r.
// PAID-FAILURE: (a) the rebuilt-instrument class (CLAUDE.md Rev 15, repo-hygiene diary
//         2026-07-21) — so this harness INVOKES the already-merged densityReport and
//         re-implements no rule; (b) the stale-artifact class (editorial-recon rev-n → rev-p)
//         — so the verdict is bound to the target's sha256; (c) NEW, paid at ED-COLDLINT-21:
//         v1 used top-level await, which esbuild refuses under the cjs output format when the
//         script lives outside a "type":"module" package. It crashed with exit 1 — the SAME
//         code v1 used to mean "the rule fired". A crash was indistinguishable from a verdict.
//         v2 removes top-level await AND prints a sentinel that only a completed run emits,
//         so the exit code is never the sole carrier of the finding.
// proven-at: sovereignagents/ducktyper@49cb56e7
//
// REFERENCE-AT-USE: lives outside the work repo, imports the rule and the target by
// absolute path. Writes nothing into the work tree.
//
// Usage:
//   npx tsx <this> <abs/path/to/densityReport.ts> <abs/path/to/episode.ir.json> [expected-sha256]
//
// Exit codes: 0 ran/no findings · 1 ran/findings · 2 usage · 3 sha mismatch · 4 rule not exported
// A run that did NOT print "COLD-LINT-COMPLETE" did not happen, whatever the exit code says.

import { readFileSync } from "node:fs";
import { createHash } from "node:crypto";
import { pathToFileURL } from "node:url";

function line(s = ""): void {
  console.log(s);
}

async function main(): Promise<number> {
  const [, , rulePath, irPath, expectedSha] = process.argv;

  if (!rulePath || !irPath) {
    console.error("usage: tsx harness.mts <densityReport.ts> <episode.ir.json> [expected-sha256]");
    return 2;
  }

  line("=== EP-01 COLD LINT — RULING-033 §1 step 6 ===");
  line(`rule:   ${rulePath}`);
  line(`target: ${irPath}`);

  // ---- 1. Bind the verdict to the exact artifact (stale-artifact guard) ----
  const raw = readFileSync(irPath);
  const sha = createHash("sha256").update(raw).digest("hex");
  line(`target sha256: ${sha}`);
  line(`target bytes:  ${raw.length}`);

  if (expectedSha && expectedSha !== sha) {
    line("");
    line(`*** ABORT: sha256 MISMATCH. expected ${expectedSha}`);
    line("*** The artifact on disk is not the one this lint was authorized against.");
    return 3;
  }
  if (expectedSha) line("sha256 MATCHES the authorized artifact");

  // ---- 2. Load the IR ----
  const ir = JSON.parse(raw.toString("utf8"));
  line("");
  line("=== IR SHAPE ===");
  line(`schemaVersion: ${ir.schemaVersion}`);
  line(`meta.id:       ${ir.meta?.id}`);
  line(`meta.slug:     ${ir.meta?.slug}`);
  line(`meta.title:    ${ir.meta?.title}`);
  line(`moments:       ${Array.isArray(ir.moments) ? ir.moments.length : "ABSENT"}`);

  // ---- 3. Invoke the MERGED rule. Nothing is re-implemented here. ----
  const mod: any = await import(pathToFileURL(rulePath).href);
  const { densityReport, densityGateExitCode, DENSITY_BUDGETS } = mod;

  if (typeof densityReport !== "function") {
    line("*** ABORT: densityReport not exported from the rule path given.");
    return 4;
  }

  line("");
  line("=== BUDGETS IN FORCE (read off the merged rule, not from memory) ===");
  line(JSON.stringify(DENSITY_BUDGETS, null, 2));

  // ---- 4. What the rule can even SEE in this episode ----
  const moments: any[] = Array.isArray(ir.moments) ? ir.moments : [];
  const withTextLayout = moments.filter((m) => m?.textLayout);
  const withDiagram = moments.filter((m) => m?.diagram);
  const lintable = moments.filter(
    (m) => m?.textLayout?.kind === "bullet-reveal" || m?.diagram,
  );

  line("");
  line("=== SURFACE: what the rule can see ===");
  line(`moments total:             ${moments.length}`);
  line(`moments with textLayout:   ${withTextLayout.length}`);
  line(`moments with diagram:      ${withDiagram.length}`);
  line(`moments the rule inspects: ${lintable.length}`);

  const kinds = new Map<string, number>();
  for (const m of moments) {
    const k = m?.textLayout?.kind;
    if (k) kinds.set(k, (kinds.get(k) ?? 0) + 1);
    const d = m?.diagram?.kind;
    if (d) kinds.set(`diagram:${d}`, (kinds.get(`diagram:${d}`) ?? 0) + 1);
  }
  line("shape kinds present:");
  if (kinds.size === 0) {
    line("  (none — no textLayout or diagram anywhere in this episode)");
  } else {
    for (const [k, n] of [...kinds.entries()].sort((a, b) => b[1] - a[1])) {
      line(`  ${k}: ${n}`);
    }
  }

  // ---- 5. THE LINT ----
  const report = densityReport(ir);
  const exitCode = densityGateExitCode(report);

  line("");
  line("=== THE COLD LINT VERDICT ===");
  line(`momentsChecked: ${report.summary.momentsChecked}`);
  line(`findingCount:   ${report.summary.findingCount}`);
  line(`gate exit code: ${exitCode}   (0 = would pass, 1 = would fire)`);

  if (report.findings.length === 0) {
    line("");
    line("NO FINDINGS — the gate would NOT fire on EP-01.");
  } else {
    line("");
    line("FINDINGS:");
    for (const f of report.findings) {
      line(`  [${f.code}] moment=${f.momentId} severity=${f.severity}`);
      line(`      ${f.detail}`);
    }
  }

  // ---- 6. Map to the PRE-REGISTERED readings. No fourth is offered. ----
  line("");
  line("=== THE THREE FROZEN READINGS (rev-q pre-registered, rev-r frozen) ===");
  line("  1 FIRES on content that reads fine     -> budgets are WRONG; tune against the render");
  line("  2 FIRES on genuinely cluttered content -> the rule works; gate-CLI's first honest proof");
  line("  3 DOES NOT FIRE under ambitious authoring -> budgets unreachable; tighten toward good content");
  line("");
  if (report.findings.length > 0) {
    line("MECHANICAL RESULT: the rule FIRED -> reading 1 or 2.");
    line("WHICH ONE IS NOT MECHANICAL: it depends on whether the flagged moments read");
    line("as cluttered in the RENDER. That is an operator eye-judgment (§8 checkpoint 1),");
    line("not a verdict this harness may issue.");
  } else {
    line("MECHANICAL RESULT: the rule DID NOT FIRE -> reading 3.");
    line("Budgets were not reached even by the golden episode, authored budget-blind for");
    line("teaching quality. Per the frozen reading, that argues budgets tighten toward what");
    line("good content actually uses. The re-pricing decision is Master's, not this harness's.");
  }

  line("");
  line(`gate exit code ${exitCode}`);
  line("COLD-LINT-COMPLETE");
  line("ED-COLDLINT-HARNESS-v2");
  return exitCode;
}

main().then(
  (code) => process.exit(code),
  (err) => {
    console.error("*** HARNESS CRASHED — this is NOT a lint verdict:");
    console.error(err);
    process.exit(9);
  },
);
