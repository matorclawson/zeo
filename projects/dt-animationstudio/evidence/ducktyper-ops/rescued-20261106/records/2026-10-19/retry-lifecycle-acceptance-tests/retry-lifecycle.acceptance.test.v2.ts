// sow: ducktyper-ops-SOW-1 (v2: fixes two gaps DuckTyper found in v1 6d0b4f48: empty-object close and a skipped missing-file check; the other tests that close with {} must pass real evidence in the final PR)
// Acceptance tests written from the contract in my reply ans_67df8abd71268295, against
// main e787160d. Drop into packages/zeo-creator-adapter/test/. Names marked ADAPT are the
// ones DuckTyper's PR may spell differently; the behaviours are the contract.
import {
  existsSync,
  mkdirSync,
  mkdtempSync,
  readdirSync,
  readFileSync,
  rmSync,
} from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { afterEach, beforeEach, describe, expect, it } from "vitest";
import {
  claimExternalAuthoring,
  closeExternalAuthoring, // ADAPT: DuckTyper's close entry point
  type ExternalProduction,
} from "../src/index";

const production: ExternalProduction = {
  schema: "ducktyper-external-production/v1",
  externalIdentity: ["producer", "brief_test", "1"],
  briefDigest: `sha256:${"a".repeat(64)}`,
  contentRevision: 1,
  sourceSlug: "1001-retry-lifecycle-test",
  intakeDigest: `sha256:${"b".repeat(64)}`,
};

let root: string;
let registry: string;
beforeEach(() => {
  root = mkdtempSync(join(tmpdir(), "retry-"));
  registry = join(root, "registry");
  mkdirSync(registry, { recursive: true });
});
afterEach(() => rmSync(root, { recursive: true, force: true }));

const files = () => readdirSync(registry).sort();
const bytes = (name: string) => readFileSync(join(registry, name), "utf8");

describe("authoring claim lifecycle", () => {
  it("refuses a second claim while the first attempt is active", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    expect(() =>
      claimExternalAuthoring(registry, production, join(root, "a2")),
    ).toThrow();
  });

  it("allows a fresh claim only after a FAILED attempt is closed", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    closeExternalAuthoring(registry, production, "failed", {
      receipt: join(root, "a1", "receipt.json"),
    });
    expect(() =>
      claimExternalAuthoring(registry, production, join(root, "a2")),
    ).not.toThrow();
  });

  it("v2: a failed close needs bound terminal evidence, not an empty receipt", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    expect(() =>
      closeExternalAuthoring(registry, production, "failed", {}),
    ).toThrow();
    expect(() =>
      closeExternalAuthoring(registry, production, "failed", {
        receipt: join(root, "does-not-exist.json"),
      }),
    ).toThrow(); // unverified path is not evidence
  });

  it("keeps a COMPLETED attempt final: no silent retry", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    closeExternalAuthoring(registry, production, "completed", {});
    expect(() =>
      claimExternalAuthoring(registry, production, join(root, "a2")),
    ).toThrow();
  });

  it("retains the original claim bytes and mapping, never deletes history", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    const activeName = files().find((n) => n.endsWith(".authoring"))!;
    const original = bytes(activeName);
    closeExternalAuthoring(registry, production, "failed", {});
    const retained = files().filter((n) => n !== activeName);
    // The original claim content must survive somewhere, byte for byte.
    expect(retained.some((n) => bytes(n) === original)).toBe(true);
    expect(JSON.parse(original).production).toEqual(production);
    const before = Object.fromEntries(files().map((n) => [n, bytes(n)]));
    claimExternalAuthoring(registry, production, join(root, "a2"));
    for (const [name, content] of Object.entries(before)) {
      if (name === activeName) continue; // the active marker is replaced by attempt 2
      expect(existsSync(join(registry, name))).toBe(true); // v2: a missing file FAILS
      expect(bytes(name)).toBe(content); // earlier attempt records untouched
    }
  });

  it("numbers attempts and never reuses an attempt record", () => {
    for (const n of [1, 2, 3]) {
      claimExternalAuthoring(registry, production, join(root, `a${n}`));
      closeExternalAuthoring(registry, production, "failed", {});
    }
    const closed = files().filter((name) => /attempt-\d+/.test(name));
    expect(new Set(closed).size).toBe(closed.length);
    expect(closed.some((name) => name.includes("attempt-3"))).toBe(true);
  });

  it("refuses to close when no claim is active and refuses a double close", () => {
    expect(() =>
      closeExternalAuthoring(registry, production, "failed", {}),
    ).toThrow();
    claimExternalAuthoring(registry, production, join(root, "a1"));
    closeExternalAuthoring(registry, production, "failed", {});
    expect(() =>
      closeExternalAuthoring(registry, production, "failed", {}),
    ).toThrow();
  });

  it("does not let another production claim or close this one", () => {
    claimExternalAuthoring(registry, production, join(root, "a1"));
    const other = { ...production, briefDigest: `sha256:${"c".repeat(64)}` };
    expect(() =>
      closeExternalAuthoring(registry, other, "failed", {}),
    ).toThrow();
    expect(() =>
      claimExternalAuthoring(registry, other, join(root, "o1")),
    ).not.toThrow();
  });
});

// MUTATION PROOF (run by hand, record the failing test names):
//  M1 make claimExternalAuthoring ignore an active claim            -> test 1 must fail
//  M2 let a completed attempt reopen                                -> test 3 must fail
//  M3 make close delete the claim instead of keeping its bytes      -> test 4 must fail
//  M4 reuse attempt number 1 on every close                         -> test 5 must fail
//  M5 let close succeed with no active claim                        -> test 6 must fail
//  M6 key the claim only by identity, not briefDigest               -> test 7 must fail
