#!/usr/bin/env node
// Browser smoke: /compose/fixture/outdoor-01 must open the outdoor ProfRod
// session with the render-truth stage beneath transient tldraw handles
// (fidelity banner, density bands, handle toggle). Spins up a temporary Studio
// on an ephemeral port.
//
// Chrome alone is not enough: the stage once went completely blank (audio 404s
// tripping Remotion's media error boundary) and this smoke still passed, because
// every assertion was about the frame around the stage. So it now also fails on
// uncaught page errors and console errors, and requires the stage box to have
// painted at a real size in both hosts.

import console from "node:console";
import {createRequire} from 'node:module'; const require=createRequire("/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio/package.json"); const {parse:parseYaml}=require('yaml');
import { promises as fs } from "node:fs";
import path from "node:path";
import process from "node:process";
import { fileURLToPath, pathToFileURL } from "node:url";
import {
  compareComposeScreenshots,
  PERCEPTUAL_BLUR_SIGMA,
  PERCEPTUAL_CHANNEL_DELTA_LIMIT,
  PERCEPTUAL_PIXEL_DIFF_RATIO_LIMIT,
  RAW_CHANNEL_DELTA_LIMIT,
  RAW_PIXEL_DIFF_RATIO_LIMIT,
} from "file:///Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio/apps/studio-web/scripts/compose-screenshot-diff-v2.mjs";

import { checkWorldReview } from "file:///Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio/apps/studio-web/scripts/compose-world-review.mjs";

const here="/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio/apps/studio-web/scripts";
const pkgRoot = path.resolve(here, "..");
const repoRoot = path.resolve(pkgRoot, "..", "..");

const ROUTE = "/compose/fixture/outdoor-01";
const SOURCE_ROUTE = "/compose/900-fixture-captions-coverage/captions-frame-01";
const SOURCE_FILE = path.join(
  repoRoot,
  "content/episodes/900-fixture-captions-coverage.md",
);
const PERSIST_SLUG = "compose-persist-smoke";
const PERSIST_FILE = path.join(repoRoot, `content/episodes/${PERSIST_SLUG}.md`);
const SCREENSHOT_DIR = path.join(
  pkgRoot,
  "tests",
  "fixtures",
  "compose-screenshots",
);
const INSPECTOR_TABS = ["Scene", "Cast", "Set", "Story", "Review"];
const PORT = Number(process.env.COMPOSE_SMOKE_PORT ?? 0) || 14_201;
const VIEWPORTS = [
  { width: 1280, height: 720 },
  { width: 1440, height: 900 },
];
const NARROW_VIEWPORT = { width: 900, height: 720 };
const UPDATE_SCREENSHOTS = process.env.UPDATE_COMPOSE_SCREENSHOTS === "1";
// Screenshot comparison is two-pass. Exact/raw comparison retains Phase 9's
// measured sub-pixel tolerance; the blur-normalized pass absorbs browser-
// revision glyph rasterization while preserving material shape/color changes.
// DOM readiness below independently requires the schematic chrome, so image
// tolerance can never turn a missing control into a pass.
const CANONICAL_MATRIX = [
  {
    name: "furniture",
    route: "/compose/901-fixture-furniture-coverage/furniture-grid-01",
    tab: "Set",
    verify: async (page) => {
      const removeButtons = page.getByRole("button", { name: "Remove" });
      if ((await removeButtons.count()) !== 6) {
        throw new Error("furniture matrix row did not expose six set objects");
      }
    },
  },
  {
    name: "living-background",
    route: "/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01",
    tab: "Scene",
    verify: async (page) =>
      expectValue(
        page.getByRole("combobox", { name: "Background", exact: true }),
        "starfield",
      ),
  },
  {
    name: "world-prop",
    route: "/compose/912-fixture-world-prop-scenes-coverage/scene-office-03",
    tab: "Scene",
    verify: async (page) =>
      expectValue(
        page.getByRole("combobox", { name: "Scene", exact: true }),
        "office",
      ),
  },
];

/**
 * Console noise that is expected in a dev Studio and unrelated to the stage
 * painting. Anything else fails the smoke.
 */
const CONSOLE_ALLOWLIST = [
  /Download the React DevTools/i,
  /\[vite\]/i,
  /favicon/i,
];

async function loadPlaywright() {
  try {
    return require('playwright');
  } catch {
    console.error(
      "compose-fixture-smoke: playwright is not installed.\n" +
        "  Run: npm install && npx playwright install chromium",
    );
    process.exit(1);
  }
}

async function expectBrandFontsReady(page, label) {
  await page.waitForFunction(
    () =>
      ["true", "false"].includes(
        globalThis.document.documentElement.dataset.brandFontsReady,
      ),
    undefined,
    { timeout: 10_000 },
  );
  const ready = await page.evaluate(
    () => globalThis.document.documentElement.dataset.brandFontsReady,
  );
  if (ready !== "true") {
    throw new Error(`required brand fonts did not load @ ${label}`);
  }
}

// ── Defined ready state ──────────────────────────────────────────────
//
// ComposeWorkspace publishes <html data-compose-ready="render|schematic|false">
// (src/app/lib/compose-ready.ts): the named host once the routed moment's
// session has loaded and that host's interaction layer is mounted for it. Every
// navigation, reload, host switch and aspect change below waits for it before
// anything reads the page.
//
// A page reload the smoke didn't ask for is the failure this guards against.
// On a cold dep cache Vite used to discover deps late, log "optimized
// dependencies changed. reloading", and reload the page mid-check; host gesture
// parity then read an empty schematic. vite.config.ts now lets the dep scan
// see the whole graph, so that reload should not happen at all. If one does:
//   - during a ready wait: the old document's JS context is destroyed, so
//     waitForFunction re-evaluates in the new document. The wait covers the
//     page the checks will actually use, and the smoke logs any document load
//     it didn't request.
//   - after the ready state: the page state the check built is gone, and
//     re-running steps until they pass would hide that. The check fails and
//     names the reload (reloadSinceReady).
const READY_TIMEOUT_MS = 60_000;
/**
 * page → { loaded, accounted, readyOrigin }: main-frame documents seen, the
 * ones the smoke asked for (or already reported), and performance.timeOrigin
 * of the document that last reported ready.
 */
const pageDocuments = new WeakMap();

function trackDocuments(page) {
  const docs = { loaded: 0, accounted: 0, readyOrigin: null };
  page.on("domcontentloaded", () => {
    docs.loaded += 1;
  });
  pageDocuments.set(page, docs);
}

function documentOrigin(page) {
  return page
    .evaluate(() => globalThis.performance.timeOrigin)
    .catch(() => null);
}

async function waitForComposeReady(
  page,
  label,
  host = "render",
  { navigated = false } = {},
) {
  const docs = pageDocuments.get(page);
  if (!navigated) {
    // Same document expected: fail on a reload since the last ready state
    // before this wait's success can hide it.
    const reload = await reloadSinceReady(page);
    if (reload) throw new Error(`${reload} @ ${label}`);
  }
  const handle = await page.waitForFunction(
    (expected) => {
      const doc = globalThis.document;
      if (doc.querySelector('[data-testid="stage-error"]')) {
        return { state: "stage-error" };
      }
      if (doc.documentElement.dataset.composeReady !== expected) return false;
      return { state: "ready", origin: globalThis.performance.timeOrigin };
    },
    host,
    { timeout: READY_TIMEOUT_MS },
  );
  const result = await handle.jsonValue();
  await handle.dispose();
  if (result.state === "stage-error") {
    const message = await page.getByTestId("stage-error").innerText();
    throw new Error(
      `stage showed an error before Compose was ready @ ${label}: ${message}`,
    );
  }
  // Every document this wait could have seen has loaded by now, so any load
  // the smoke didn't ask for happened during the wait.
  const unrequested = docs.loaded - docs.accounted;
  if (unrequested > 0) {
    console.error(
      `compose-fixture-smoke: the page reloaded ${unrequested} time(s) while ` +
        `waiting for ready @ ${label}; waited for the new document`,
    );
    docs.accounted = docs.loaded;
  }
  docs.readyOrigin = result.origin;
}

/** A message if the document changed since it last reported ready, else null. */
async function reloadSinceReady(page) {
  const { readyOrigin } = pageDocuments.get(page);
  if (readyOrigin === null) return null;
  const origin = await documentOrigin(page);
  if (origin === readyOrigin) return null;
  return (
    "the page reloaded after Compose reported ready (a Vite dependency " +
    "re-optimization? see optimizeDeps in src/app/vite.config.ts); the " +
    "state this check built is gone"
  );
}

async function gotoCompose(page, url, label, host = "render") {
  pageDocuments.get(page).accounted += 1;
  const response = await page.goto(url, { waitUntil: "domcontentloaded" });
  if (!response || !response.ok()) {
    throw new Error(
      `navigation failed @ ${label}: ${response?.status() ?? "no response"}`,
    );
  }
  await waitForComposeReady(page, label, host, { navigated: true });
}

async function reloadCompose(page, label, host = "render") {
  pageDocuments.get(page).accounted += 1;
  await page.reload({ waitUntil: "domcontentloaded" });
  await waitForComposeReady(page, label, host, { navigated: true });
}

async function selectHost(page, host, label) {
  if ((await page.getByLabel("Stage host").inputValue()) === host) {
    throw new Error(`Host switch requires a transition @ ${host} ${label}`);
  }
  await page.getByLabel("Stage host").selectOption(host);
  await waitForComposeReady(page, `${host} host @ ${label}`, host);
  const before = await page.getByTestId("compose-stage").boundingBox();
  await page.evaluate(
    () =>
      new Promise((resolve) =>
        globalThis.requestAnimationFrame(() =>
          globalThis.requestAnimationFrame(resolve),
        ),
      ),
  );
  const after = await page.getByTestId("compose-stage").boundingBox();
  if (
    !before ||
    !after ||
    ["x", "y", "width", "height"].some(
      (key) => Math.abs(before[key] - after[key]) > 0.5,
    )
  ) {
    throw new Error(
      `Compose reported ready with moving stage geometry @ ${host} ${label}`,
    );
  }
}

/**
 * One browser context per check. Any error is re-thrown with the unrequested
 * reload named first, if one happened, and a check that passed still fails
 * when the page it passed on wasn't the page that reported ready.
 */
async function withComposePage(browser, contextOptions, label, run) {
  const context = await browser.newContext(contextOptions);
  const page = await context.newPage();
  page.setDefaultTimeout(60_000);
  trackDocuments(page);
  await globalThis.__catalogControl.install(page);
  try {
    try {
      await run(page);
    } catch (error) {
      globalThis.__catalogControl.release();
      await globalThis.__catalogControl.flush();
      const reload = await reloadSinceReady(page);
      if (!reload) throw error;
      throw new Error(
        `${reload} @ ${label}; the check then failed: ${error.message}`,
        {
          cause: error,
        },
      );
    }
    const reload = await reloadSinceReady(page);
    if (reload) throw new Error(`${reload} @ ${label}`);
  } finally {
    await context.close();
  }
}

async function main() {
  // Brand selection resolves content/definitions/brand from cwd/../.. —
  // same contract as `npm run -w @sa/studio-web` (cwd = apps/studio-web).
  process.chdir(pkgRoot);

  const { loadRepoEnv } = await import(
    pathToFileURL(path.join(pkgRoot, "src/server/paths.ts")).href
  );
  const { startStudioServer } = await import(
    pathToFileURL(path.join(pkgRoot, "src/server/server.ts")).href
  );
  const { buildEpisodeMarkdownShell } = await import(
    pathToFileURL(path.join(pkgRoot, "src/shared/compose-source.ts")).href
  );

  loadRepoEnv();

  const playwright = await loadPlaywright();
  await fs.writeFile(
    PERSIST_FILE,
    buildEpisodeMarkdownShell({
      slug: PERSIST_SLUG,
      title: "Compose persistence smoke",
      pillar: "architecture",
      cast: ["mator"],
      scene: "office",
      audio: { kind: "hold", duration: "1s" },
    }),
    { encoding: "utf8", flag: "wx" },
  );
  console.error(`compose-fixture-smoke: starting Studio on :${PORT}`);
  let handle;
  let browser;
  try {
    handle = await startStudioServer({
      repoRoot,
      port: PORT,
      host: "127.0.0.1",
    });
    const base = `http://127.0.0.1:${handle.port}`;
    const url = `${base}${ROUTE}`;
    browser = await playwright.chromium.launch({ headless: true });

    for (const viewport of VIEWPORTS) {
      await checkViewport({ browser, url, viewport });
    }
    await checkNarrowViewport({ browser, url });
    await checkCanonicalMatrix({ browser, base });

    await checkSourceBackedReadOnly({
      browser,
      url: `${base}${SOURCE_ROUTE}`,
    });
    await checkPersistenceFlow({
      browser,
      url: `${base}/compose/${PERSIST_SLUG}/hook-01`,
    });

    await checkWorldReview({ root: repoRoot, base, browser });

    // Fixture API is what the route loads; confirm outdoor-01 is present.
    const context = await browser.newContext();
    const probe = await context.newPage();
    const fixtureRes = await probe.request.get(
      `${base}/api/composition/fixture`,
    );
    if (!fixtureRes.ok()) {
      throw new Error(`fixture ${fixtureRes.status()}`);
    }
    const fixture = await fixtureRes.json();
    const moments = fixture?.episode?.moments ?? [];
    if (!moments.some((m) => m.id === "outdoor-01")) {
      throw new Error("fixture episode missing moment outdoor-01");
    }
    await context.close();

    console.error("compose-fixture-smoke: ok");
  } finally {
    await browser?.close().catch(() => undefined);
    await handle?.stop().catch(() => undefined);
    await fs.rm(PERSIST_FILE, { force: true });
  }
}

async function checkViewport({ browser, url, viewport }) {
  const label = `${viewport.width}x${viewport.height}`;
  await withComposePage(browser, { viewport }, label, (page) =>
    checkViewportPage({ page, url, viewport, label }),
  );
}

async function checkViewportPage({ page, url, viewport, label }) {
  await page.addInitScript(() => {
    if (globalThis.sessionStorage.getItem("compose-smoke-initialized")) return;
    globalThis.localStorage.clear();
    globalThis.sessionStorage.setItem("compose-smoke-initialized", "1");
  });

  const failures = [];
  let failNextStill = false;
  page.on("pageerror", (err) => failures.push(`pageerror: ${err.message}`));
  page.on("console", (msg) => {
    if (msg.type() !== "error") return;
    const text = msg.text();
    if (CONSOLE_ALLOWLIST.some((re) => re.test(text))) return;
    failures.push(`console.error: ${text}`);
  });
  await page.route("**/api/composition/still", async (route) => {
    if (failNextStill) {
      failNextStill = false;
      await route.fulfill({
        contentType: "application/json",
        body: JSON.stringify({
          ok: false,
          outFile: null,
          frame: null,
          error: "deliberate still smoke failure",
          scratchIrPath: null,
        }),
      });
      return;
    }
    await route.fulfill({
      contentType: "application/json",
      body: JSON.stringify({
        ok: true,
        outFile: ".studio/composition-smoke.png",
        frame: 12,
        error: null,
        scratchIrPath: ".studio/composition-smoke.ir.json",
      }),
    });
  });
  await page.route("**/api/composition/still-file?**", async (route) => {
    await route.fulfill({
      contentType: "image/svg+xml",
      body:
        '<svg xmlns="http://www.w3.org/2000/svg" width="360" height="640">' +
        '<rect width="360" height="640" fill="#171717"/>' +
        '<circle cx="180" cy="320" r="80" fill="#f97316"/></svg>',
    });
  });

  console.error(`compose-fixture-smoke: GET ${url} @ ${label}`);
  await gotoCompose(page, url, label);
  await expectBrandFontsReady(page, label);

  await page.getByRole("heading", { name: "Compose", exact: true }).waitFor();
  await page.getByText("layout preview — not render truth").waitFor();
  await page
    .getByRole("banner")
    .getByText("outdoor-01", { exact: true })
    .waitFor();
  await page.getByRole("button", { name: /handles/i }).waitFor();
  await page.getByTestId("compose-tldraw-layer").waitFor();
  await expectInspectorTabs(page);
  if ((await page.getByRole("button", { name: "New moment" }).count()) !== 0) {
    throw new Error(`fixture exposed source-backed New moment @ ${label}`);
  }
  await page.getByRole("tab", { name: "Set", exact: true }).click();
  await page.getByText("anchored", { exact: true }).waitFor();
  await page.getByRole("tab", { name: "Review", exact: true }).click();
  await expectDisabled(
    page.getByRole("button", { name: "Preview Save", exact: true }),
    "fixture Preview Save",
  );
  await expectDisabled(
    page.getByRole("button", { name: "Save", exact: true }),
    "fixture Save",
  );

  const host = page.getByLabel("Stage host");
  await expectValue(host, "render");

  await expectStagePainted(page, `render @ ${label}`);

  await selectHost(page, "schematic", label);
  await expectStagePainted(page, `schematic @ ${label}`);
  await expectSchematicChromeReady(page, label);
  if (viewport.width === VIEWPORTS[0].width) {
    await assertComposeScreenshot(
      page,
      "desktop-schematic-1280x720",
      page.locator('[data-compose-layout="desktop"]'),
    );
  }

  await selectHost(page, "render", label);

  // Collapsing the inspector must hand the stage the freed width, not zero
  // the pane out. The canvas is height-bound at these viewports, so measure
  // the viewport container rather than the fitted canvas box.
  const pane = page.getByTestId("compose-stage-viewport");
  const before = await pane.boundingBox();
  await page.getByRole("button", { name: "Hide inspector" }).click();
  await expectStagePainted(page, `inspector collapsed @ ${label}`);
  const after = await pane.boundingBox();
  if (after.width <= before.width) {
    throw new Error(
      `collapsing the inspector did not widen the stage pane @ ${label}: ` +
        `${before.width} -> ${after.width}`,
    );
  }
  if (viewport.width === VIEWPORTS[0].width) {
    await selectHost(page, "schematic", `${label} inspector collapsed`);
    await expectSchematicChromeReady(page, `${label} inspector collapsed`);
    await assertComposeScreenshot(
      page,
      "desktop-inspector-collapsed-1280x720",
      page.locator('[data-compose-layout="desktop"]'),
    );
    await selectHost(page, "render", `${label} inspector collapsed`);
  }
  await page.getByRole("button", { name: "Show inspector" }).click();

  if (viewport.width === VIEWPORTS[0].width) {
    const inspectorSeparator = page
      .locator('[role="separator"][aria-orientation="vertical"]')
      .nth(1);
    await inspectorSeparator.press("ArrowLeft");
    const persistedRatio = await page.evaluate(() =>
      globalThis.localStorage.getItem("sa.split.compose-stage-inspector"),
    );
    if (!persistedRatio) {
      throw new Error("inspector split did not persist after keyboard resize");
    }
    await reloadCompose(page, `${label} reload`);
    await expectBrandFontsReady(page, `${label} reload`);
    await page.getByRole("heading", { name: "Compose", exact: true }).waitFor();
    const reloadedRatio = await page.evaluate(() =>
      globalThis.localStorage.getItem("sa.split.compose-stage-inspector"),
    );
    if (reloadedRatio !== persistedRatio) {
      throw new Error(
        `inspector split did not survive reload: ${persistedRatio} -> ${reloadedRatio}`,
      );
    }
  }

  await page.getByRole("button", { name: "Show still compare" }).click();
  const compare = page.getByTestId("compose-still-compare");
  await compare.waitFor();
  const beforeRender = await pane.boundingBox();
  await page.getByRole("button", { name: "Render still" }).click();
  await page
    .getByRole("img", {
      name: "Production Remotion still for the current moment",
    })
    .waitFor();
  const compareBox = await compare.boundingBox();
  const stageBox = await pane.boundingBox();
  if (
    !compareBox ||
    !stageBox ||
    stageBox.y + stageBox.height > compareBox.y + 2
  ) {
    throw new Error(`still compare overlaps the stage @ ${label}`);
  }
  if (
    !beforeRender ||
    Math.abs(beforeRender.width - stageBox.width) > 2 ||
    Math.abs(beforeRender.height - stageBox.height) > 2
  ) {
    throw new Error(`still generation shifted the stage layout @ ${label}`);
  }
  if (viewport.width === VIEWPORTS[0].width) {
    await selectHost(page, "schematic", `${label} still docked`);
    await expectSchematicChromeReady(page, `${label} still docked`);
    await assertComposeScreenshot(
      page,
      "desktop-still-docked-1280x720",
      page.locator('[data-compose-layout="desktop"]'),
    );
    await selectHost(page, "render", `${label} still docked`);
  }

  const stillImage = page.getByRole("img", {
    name: "Production Remotion still for the current moment",
  });
  const stillAtFit = await stillImage.boundingBox();
  await page.getByRole("button", { name: "Zoom in still" }).click();
  const stillZoomed = await stillImage.boundingBox();
  if (!stillAtFit || !stillZoomed || stillZoomed.width <= stillAtFit.width) {
    throw new Error(`still zoom did not enlarge the image @ ${label}`);
  }
  await page.getByRole("button", { name: "Fit still to pane" }).click();

  failNextStill = true;
  await page.getByRole("button", { name: "Refresh" }).click();
  await page.getByRole("alert").getByText("Still render failed").waitFor();
  await page.getByText("deliberate still smoke failure").waitFor();
  await page.getByRole("button", { name: "Retry render" }).click();
  await stillImage.waitFor();

  await page.getByRole("button", { name: "Hide still compare" }).click();

  // Zooming past fit must actually grow the canvas.
  const stage = page.getByTestId("compose-stage");
  const atFit = await stage.boundingBox();
  await page.getByRole("button", { name: "Zoom in" }).first().click();
  await page.getByRole("button", { name: "Zoom in" }).first().click();
  const zoomed = await stage.boundingBox();
  if (zoomed.width <= atFit.width) {
    throw new Error(
      `zoom in did not grow the canvas @ ${label}: ` +
        `${atFit.width} -> ${zoomed.width}`,
    );
  }
  await page.getByRole("button", { name: "Fit to pane" }).first().click();

  if (viewport.width === VIEWPORTS[0].width) {
    await selectHost(page, "schematic", `aspect matrix @ ${label}`);
    const aspect = page.getByLabel("Aspect ratio");
    for (const ratio of ["1x1", "4x5"]) {
      await aspect.selectOption(ratio);
      await page.waitForURL(new RegExp(`ratio=${ratio.replace("x", "x")}`));
      await waitForComposeReady(page, `${ratio} @ ${label}`, "schematic");
      await expectStagePainted(page, `${ratio} schematic @ ${label}`);
      await expectSchematicChromeReady(page, `${ratio} @ ${label}`);
      await assertComposeScreenshot(
        page,
        `aspect-${ratio}-schematic-1280x720`,
        page.locator('[data-compose-layout="desktop"]'),
      );
    }
  }

  if (failures.length > 0) {
    throw new Error(`browser errors @ ${label}:\n  ${failures.join("\n  ")}`);
  }
}

async function checkNarrowViewport({ browser, url }) {
  await withComposePage(
    browser,
    { viewport: NARROW_VIEWPORT },
    "narrow",
    async (page) => {
      await page.addInitScript(() => {
        if (globalThis.sessionStorage.getItem("compose-smoke-initialized"))
          return;
        globalThis.localStorage.clear();
        globalThis.sessionStorage.setItem("compose-smoke-initialized", "1");
      });
      console.error(`compose-fixture-smoke: GET ${url} @ narrow`);
      await gotoCompose(page, url, "narrow");
      await expectBrandFontsReady(page, "narrow");
      await page.locator('[data-compose-layout="compact"]').waitFor();
      await page.getByRole("tab", { name: "Stage", exact: true }).waitFor();
      await page.getByRole("tab", { name: "Moments", exact: true }).waitFor();
      await page.getByRole("tab", { name: "Inspector", exact: true }).click();
      await expectInspectorTabs(page);
      const panel = await page
        .locator('[data-compose-layout="compact"] > [role="tabpanel"]')
        .boundingBox();
      if (
        !panel ||
        panel.x < 0 ||
        panel.y < 0 ||
        panel.x + panel.width > NARROW_VIEWPORT.width ||
        panel.y + panel.height > NARROW_VIEWPORT.height
      ) {
        throw new Error(
          "compact Compose panel bleeds outside the narrow viewport",
        );
      }
      await assertComposeScreenshot(
        page,
        "compact-inspector-900x720",
        page.locator('[data-compose-layout="compact"]'),
      );
    },
  );
}

async function checkCanonicalMatrix({ browser, base }) {
  for (const fixture of CANONICAL_MATRIX) {
    const label = `${fixture.name} matrix`;
    await withComposePage(
      browser,
      { viewport: VIEWPORTS[0] },
      label,
      async (page) => {
        const url = `${base}${fixture.route}`;
        console.error(`compose-fixture-smoke: GET ${url} (${fixture.name})`);
        await gotoCompose(page, url, label);
        await expectBrandFontsReady(page, fixture.name);
        await page
          .getByRole("heading", { name: "Compose", exact: true })
          .waitFor();
        await page.getByRole("tab", { name: fixture.tab, exact: true }).click();
        // Stage readiness covers the routed layout, not the asynchronous
        // inspector vocabulary. Its disabled select has no options until
        // this existing loading state clears; reading it earlier sees "".
        await page
          .getByRole("status", { name: "Loading scene catalog" })
          .waitFor({ state: "hidden" });
        await fixture.verify(page);
        await expectStagePainted(page, label);
        const screenshot = await page
          .locator('[data-compose-layout="desktop"]')
          .screenshot({ animations: "disabled", caret: "hide" });
        if (screenshot.length < 1_000) {
          throw new Error(`${fixture.name} matrix screenshot was empty`);
        }
      },
    );
  }
}

async function checkSourceBackedReadOnly({ browser, url }) {
  const before = await fs.readFile(SOURCE_FILE);
  let applyAttempts = 0;
  const label = "source-backed read-only";
  await withComposePage(
    browser,
    { viewport: VIEWPORTS[0] },
    label,
    async (page) => {
      let holdNextCompile = false;
      let compileWasHeld = false;
      let signalCompileHeld;
      let releaseHeldCompile;
      let signalCompileFulfilled;
      const compileHeld = new Promise((resolve) => {
        signalCompileHeld = resolve;
      });
      const compileRelease = new Promise((resolve) => {
        releaseHeldCompile = resolve;
      });
      const compileFulfilled = new Promise((resolve) => {
        signalCompileFulfilled = resolve;
      });
      await page.route("**/api/compose/source/apply", async (route) => {
        applyAttempts += 1;
        await route.abort();
      });
      await page.route(
        "**/api/episodes/900-fixture-captions-coverage/compile",
        async (route) => {
          if (!holdNextCompile) return route.continue();
          holdNextCompile = false;
          const response = await route.fetch();
          compileWasHeld = true;
          signalCompileHeld();
          try {
            await compileRelease;
            await route.fulfill({ response });
          } finally {
            signalCompileFulfilled();
          }
        },
      );

      try {
        console.error(
          `compose-fixture-smoke: GET ${url} (source-backed read-only)`,
        );
        await gotoCompose(page, url, label);
        await expectBrandFontsReady(page, label);
        await page
          .getByRole("heading", { name: "Compose", exact: true })
          .waitFor();
        await expectInspectorTabs(page);
        await globalThis.__catalogControl.beforePicker(page);
        if (globalThis.__catalogControl.mode !== 'baseline') {
          await page.getByRole('status', {name:'Loading scene catalog'}).waitFor({state:'hidden'});
        }
        await expectEnabled(
          page.getByRole("combobox", { name: "Scene", exact: true }),
          "source-backed Scene picker",
        );
        await globalThis.__catalogControl.afterPicker(page);
        await page.getByRole("button", { name: "New moment" }).waitFor();
        await page.getByRole("tab", { name: "Review", exact: true }).click();
        await expectEnabled(
          page.getByRole("button", { name: "Preview Save", exact: true }),
          "source-backed Preview Save",
        );
        await expectDisabled(
          page.getByRole("button", { name: "Save", exact: true }),
          "unchanged source-backed Save",
        );

        holdNextCompile = true;
        await Promise.all([
          page.waitForURL(/\/captions-location-01(?:\?|$)/),
          page
            .getByRole("button", { name: /^02 captions-location-01/ })
            .click(),
        ]);
        let interceptionTimer;
        await Promise.race([
          compileHeld,
          new Promise((_, reject) => {
            interceptionTimer = globalThis.setTimeout(
              () =>
                reject(
                  new Error(
                    "source-backed moment-02 compile was not intercepted",
                  ),
                ),
              5_000,
            );
          }),
        ]);
        globalThis.clearTimeout(interceptionTimer);
        await page.getByTestId("compose-tldraw-layer").waitFor();
        await expectStagePainted(page, "after moment switch");
        try {
          await Promise.all([
            page.waitForURL(/\/captions-frame-01(?:\?|$)/, { timeout: 5_000 }),
            page.getByRole("button", { name: /^01 captions-frame-01/ }).click(),
          ]);
        } finally {
          releaseHeldCompile();
          await compileFulfilled;
        }
      } finally {
        releaseHeldCompile();
        if (compileWasHeld) await compileFulfilled;
      }
    },
  );

  const after = await fs.readFile(SOURCE_FILE);
  if (!before.equals(after)) {
    throw new Error("source-backed smoke modified its repository fixture");
  }
  if (applyAttempts !== 0) {
    throw new Error(
      `source-backed smoke attempted ${applyAttempts} source write(s)`,
    );
  }
}

async function checkPersistenceFlow({ browser, url }) {
  const label = "persistence flow";
  await withComposePage(
    browser,
    { viewport: VIEWPORTS[0] },
    label,
    async (page) => {
      console.error(`compose-fixture-smoke: GET ${url} (persistence flow)`);
      await gotoCompose(page, url, label);
      await expectBrandFontsReady(page, label);
      await page
        .getByRole("heading", { name: "Compose", exact: true })
        .waitFor();

      const characterHandle = page.locator(
        '[data-interaction-handle="character:mator"]',
      );
      await dragBy(page, characterHandle, 140, 0);
      await page.getByRole("tab", { name: "Cast", exact: true }).click();
      await page
        .getByRole("button", { name: "mator", exact: true })
        .last()
        .click();
      const position = page
        .locator('label:has-text("Position") select')
        .first();
      // Stage readiness does not imply that the catalog-backed inspector has
      // loaded its choices. A disabled select otherwise reads an empty value.
      await page.waitForFunction(
        (select) => select && !select.disabled && select.options.length > 1,
        await position.elementHandle(),
      );
      const renderPosition = await position.inputValue();
      await page.getByRole("button", { name: "Undo scene edit" }).click();
      await selectHost(page, "schematic", `gesture parity @ ${label}`);
      await dragBy(page, characterHandle, 140, 0);
      const schematicPosition = await position.inputValue();
      if (schematicPosition !== renderPosition) {
        throw new Error(
          `host gesture parity failed: render=${renderPosition}, schematic=${schematicPosition}`,
        );
      }
      await page.getByRole("tab", { name: "Story", exact: true }).click();
      const duration = page.getByRole("textbox", {
        name: "Duration",
        exact: true,
      });
      await duration.fill("1.1s");
      await page.getByText("unsaved source edits", { exact: true }).waitFor();
      await page.getByRole("button", { name: "Undo scene edit" }).click();
      await expectValue(duration, "1s");
      await page.getByRole("button", { name: "Redo scene edit" }).click();
      await expectValue(duration, "1.1s");

      await page.getByRole("tab", { name: /^Review/ }).click();
      await page
        .getByRole("button", { name: "Preview Save", exact: true })
        .click();
      await page.getByText("ready", { exact: true }).waitFor();
      await expectEnabled(
        page.getByRole("button", { name: "Save", exact: true }),
        "previewed source Save",
      );

      const propHandle = await firstVisiblePropHandle(page);
      await dispatchDragTo(propHandle, -1_000, -1_000);
      await page.getByText(/^Save blocked:/).waitFor();
      await expectDisabled(
        page.getByRole("button", { name: "Save", exact: true }),
        "constraint-blocked Save",
      );
      await page.getByRole("button", { name: /Problems/ }).click();
      await page.getByText(/prop-out-of-bounds/).waitFor();

      // Directly dispatched out-of-viewport pointer events do not exercise
      // Chromium's native pointer-capture cleanup. The parity check left us in
      // schematic: switch to render to remount the transient host, proving
      // there is no canvas state to recover, then make a legal prop move.
      await selectHost(page, "render", `host remount @ ${label}`);
      const recoveredPropHandle = await firstVisiblePropHandle(page);
      await recoveredPropHandle.waitFor({ state: "visible" });
      // Perform one native drag. A forced click immediately followed by a
      // second pointer-down can be interpreted as a double-click by tldraw,
      // leaving the previous rejection without a new translation gesture.
      // Ground objects retain their lane; an explicit horizontal drag must not
      // create another legacy pixel pin or silently snap an unsafe point.
      await dragHorizontallyTowardStageCenter(page, recoveredPropHandle, 8);
      try {
        await page.getByText(/^Save blocked:/).waitFor({ state: "hidden" });
      } catch (error) {
        console.error(
          "Recovery drag remained held:\n" +
            (await page.locator("body").innerText()),
        );
        throw error;
      }
      await page
        .getByRole("button", { name: "Preview Save", exact: true })
        .click();
      await page.getByText("ready", { exact: true }).waitFor();
      await expectEnabled(
        page.getByRole("button", { name: "Save", exact: true }),
        "constraint-recovered Save",
      );
      const saveResponse = page.waitForResponse(
        (response) =>
          response.url().endsWith("/api/compose/source/apply") &&
          response.request().method() === "POST",
      );
      await page.getByRole("button", { name: "Save", exact: true }).click();
      const applied = await saveResponse;
      if (!applied.ok()) {
        const refusal = await applied.json();
        if (
          applied.status() !== 422 ||
          refusal.error !== "spatial_admission_refused" ||
          !refusal.details.some(
            (problem) =>
              problem.ratio === "1x1" &&
              problem.conflicts.some(
                (conflict) =>
                  conflict.key === "AtomicLamp#0" &&
                  conflict.code.startsWith("WORLD_OBJECT_CAST_CONFLICT:"),
              ),
          )
        ) {
          throw new Error(
            `Unexpected persistence Save refusal: ${JSON.stringify(refusal)}`,
          );
        }
        // Keep the original 9:16-pass/1:1-cast-conflict as a real server regression.
        // Repair that ratio explicitly; never weaken admission to save it.
        await page.getByLabel("Aspect ratio").selectOption("1x1");
        await waitForComposeReady(page, "square spatial repair");
        const lamp = page.locator(
          '[data-interaction-handle="prop:AtomicLamp#0"]',
        );
        const lampBox = await lamp.boundingBox();
        const stageBox = await page.getByTestId("compose-stage").boundingBox();
        if (!lampBox || !stageBox)
          throw new Error("Missing square lamp repair geometry");
        // tldraw hit-tests its own shapes; HTMLContainer deliberately has
        // pointer-events:none. Verify native picking through the resulting
        // source declarations instead of mistaking a DOM hit for its target.
        const beforeRepair = parseYaml(
          applied
            .request()
            .postDataJSON()
            .source.match(/```yaml moments\n([\s\S]*?)\n```/)[1],
        );
        // Focus and interaction feedback can change the viewport's screen
        // position/scale. Keep a horizontal move in scene coordinates, using
        // the current stage mapping throughout the native pointer gesture.
        const repairPrecision = await dragHorizontallyWithinStage(
          page,
          lamp,
          0.12,
        );
        await waitForComposeReady(page, "square lamp repair complete");
        await page.getByLabel("Aspect ratio").selectOption("9x16");
        await waitForComposeReady(page, "repaired portrait projection");
        try {
          await page
            .getByText(/^Save blocked:/)
            .waitFor({ state: "hidden", timeout: 5000 });
        } catch (error) {
          const diagnosticDir = path.join(
            repoRoot,
            ".studio",
            `compose-square-repair-${process.pid}`,
          );
          await fs.mkdir(diagnosticDir);
          const body = await page.locator("body").innerText();
          await fs.writeFile(path.join(diagnosticDir, "held.txt"), body, {
            flag: "wx",
          });
          await page.screenshot({
            path: path.join(diagnosticDir, "held.png"),
            fullPage: true,
          });
          console.error("Square repair remains held:\n" + body);
          throw error;
        }
        const [repairedPreviewResponse] = await Promise.all([
          page.waitForResponse(
            (response) =>
              response.url().endsWith("/api/compose/source/preview") &&
              response.request().method() === "POST",
          ),
          page
            .getByRole("button", { name: "Preview Save", exact: true })
            .click(),
        ]);
        const repairedPreview = await repairedPreviewResponse.json();
        const afterRepair = parseYaml(
          repairedPreview.afterSource.match(
            /```yaml moments\n([\s\S]*?)\n```/,
          )[1],
        );
        const lampDeclaration = (moments) =>
          moments[0].visual.worldProps.spatial.objects.find(
            (object) => object.key === "AtomicLamp#0",
          );
        const beforeLamp = lampDeclaration(beforeRepair);
        const afterLamp = lampDeclaration(afterRepair);
        // Native mouse coordinates have CSS-pixel precision. The declaration
        // must reach the intended x and retain its lane/ground offset within
        // that sampling precision; production admission bounds are unchanged.
        if (
          Math.abs(afterLamp.placement.x - 0.12) > repairPrecision.x ||
          afterLamp.placement.lane !== beforeLamp.placement.lane ||
          Math.abs(
            (afterLamp.placement.groundOffsetFraction ?? 0) -
              (beforeLamp.placement.groundOffsetFraction ?? 0),
          ) > repairPrecision.y
        )
          throw new Error(
            "Square repair changed its requested ground placement",
          );
        if (
          JSON.stringify(beforeRepair[0].characters) !==
            JSON.stringify(afterRepair[0].characters) ||
          lampDeclaration(beforeRepair).placement.x ===
            lampDeclaration(afterRepair).placement.x
        )
          throw new Error(
            "Square repair must move the lamp declaration and preserve the actor",
          );
        console.error(
          "compose-fixture-smoke: square lamp repair preserved ground placement and actor",
        );
        await page.getByText("ready", { exact: true }).waitFor();
        const repairedResponse = page.waitForResponse(
          (response) =>
            response.url().endsWith("/api/compose/source/apply") &&
            response.request().method() === "POST",
        );
        await page.getByRole("button", { name: "Save", exact: true }).click();
        const repaired = await repairedResponse;
        if (!repaired.ok())
          throw new Error(
            `Repaired persistence Save refused: ${await repaired.text()}`,
          );
      }
      await page.getByText("saved", { exact: true }).waitFor();
      const persisted = await fs.readFile(PERSIST_FILE, "utf8");
      if (/tldraw|\.tldr|getSnapshot/i.test(persisted)) {
        throw new Error(
          "saved episode source contains a tldraw persistence artifact",
        );
      }

      if (
        !/spatial:/.test(persisted) ||
        !/neutral-standing-character/.test(persisted) ||
        /\n\s+pins:/.test(persisted)
      ) {
        throw new Error(
          "paper-world drag did not save a complete spatial declaration without live legacy pins",
        );
      }
      await reloadCompose(page, "persistence reload");
      await expectBrandFontsReady(page, "persistence reload");
      await page
        .getByRole("heading", { name: "Compose", exact: true })
        .waitFor();
      await page.getByTestId("compose-tldraw-layer").waitFor();
      await page.getByRole("tab", { name: "Story", exact: true }).click();
      await expectValue(duration, "1.1s");
      const tldrawStorageKeys = await page.evaluate(() =>
        Object.keys(globalThis.localStorage).filter(
          (key) => /tldraw|tldr/i.test(key) && key !== "TLDRAW_USER_DATA_v3",
        ),
      );
      if (tldrawStorageKeys.length > 0) {
        throw new Error(
          `tldraw persisted canvas state: ${tldrawStorageKeys.join(", ")}`,
        );
      }
      const userPreferences = await page.evaluate(() =>
        globalThis.localStorage.getItem("TLDRAW_USER_DATA_v3"),
      );
      if (
        userPreferences &&
        /shape:|hook-01|compose-persist-smoke/.test(userPreferences)
      ) {
        throw new Error("tldraw user preferences contain canvas document data");
      }

      await duration.fill("1.2s");
      await page.getByRole("tab", { name: /^Review/ }).click();
      await page
        .getByRole("button", { name: "Preview Save", exact: true })
        .click();
      await page.getByText("ready", { exact: true }).waitFor();
      await fs.appendFile(
        PERSIST_FILE,
        "\n<!-- concurrent editor -->\n",
        "utf8",
      );
      await page.getByRole("button", { name: "Save", exact: true }).click();
      await page.getByText("conflict", { exact: true }).waitFor();
    },
  );
}

async function expectInspectorTabs(page) {
  for (const label of INSPECTOR_TABS) {
    await page.getByRole("tab", { name: label, exact: true }).waitFor();
  }
}

async function dragBy(page, locator, dx, dy) {
  const box = await locator.boundingBox();
  if (!box) throw new Error("interaction handle has no bounding box");
  await dragTo(
    page,
    locator,
    box.x + box.width / 2 + dx,
    box.y + box.height / 2 + dy,
  );
}

async function firstVisiblePropHandle(page) {
  const migration = page.getByRole("button", {
    name: "Spatial migration preview",
    exact: true,
  });
  if (await migration.isVisible()) {
    await migration.click();
    await waitForComposeReady(
      page,
      "explicit spatial migration preview",
      await page.getByLabel("Stage host").inputValue(),
    );
  }
  const stage = await page.getByTestId("compose-stage").boundingBox();
  if (!stage) throw new Error("compose stage has no bounding box");
  const handles = page.locator('[data-interaction-handle^="prop:"]');
  const count = await handles.count();
  for (let index = 0; index < count; index += 1) {
    const candidate = handles.nth(index);
    const box = await candidate.boundingBox();
    if (
      box &&
      box.x + box.width / 2 >= stage.x &&
      box.x + box.width / 2 <= stage.x + stage.width &&
      box.y + box.height / 2 >= stage.y &&
      box.y + box.height / 2 <= stage.y + stage.height
    ) {
      return candidate;
    }
  }
  throw new Error("no visible prop interaction handle is inside the stage");
}

async function dragHorizontallyTowardStageCenter(page, locator, distance) {
  const stage = await page.getByTestId("compose-stage").boundingBox();
  const handle = await locator.boundingBox();
  if (!stage || !handle) throw new Error("stage or prop handle has no bounds");
  const from = {
    x: handle.x + handle.width / 2,
    y: handle.y + handle.height / 2,
  };
  const center = {
    x: stage.x + stage.width / 2,
    y: stage.y + stage.height / 2,
  };
  const vx = center.x - from.x;

  await dragTo(page, locator, from.x + Math.sign(vx) * distance, from.y);
}

/** Move horizontally to an explicit scene x while the host may reflow.
 * Native events still reach tldraw: no source edit, snapping or Save retry. */
async function dragHorizontallyWithinStage(page, locator, xFraction) {
  const box = await locator.boundingBox();
  if (!box) throw new Error("interaction handle has no bounding box");
  const nextPaint = () =>
    page.evaluate(
      () =>
        new Promise((resolve) =>
          globalThis.requestAnimationFrame(() =>
            globalThis.requestAnimationFrame(resolve),
          ),
        ),
    );
  const stageBounds = async () => {
    const stage = await page.getByTestId("compose-stage").boundingBox();
    if (!stage) throw new Error("compose stage has no bounding box");
    return stage;
  };
  await page.mouse.move(box.x + box.width / 2, box.y + box.height / 2);
  await page.mouse.down();
  try {
    await nextPaint();
    const stage = await stageBounds();
    const focused = await locator.boundingBox();
    if (!focused) throw new Error("focused interaction handle has no bounds");
    const from = {
      x: (focused.x + focused.width / 2 - stage.x) / stage.width,
      y: (focused.y + focused.height / 2 - stage.y) / stage.height,
    };
    for (let step = 1; step <= 6; step += 1) {
      await nextPaint();
      const current = await stageBounds();
      const x = from.x + ((xFraction - from.x) * step) / 6;
      await page.mouse.move(
        current.x + x * current.width,
        current.y + from.y * current.height,
      );
    }
    // Reflow caused by the last preview must not change the semantic endpoint.
    await nextPaint();
    const current = await stageBounds();
    await page.mouse.move(
      current.x + xFraction * current.width,
      current.y + from.y * current.height,
    );
    return { x: 1 / current.width, y: 1 / current.height };
  } finally {
    await page.mouse.up();
  }
}

async function dragTo(page, locator, x, y) {
  const box = await locator.boundingBox();
  if (!box) throw new Error("interaction handle has no bounding box");
  await page.mouse.move(box.x + box.width / 2, box.y + box.height / 2);
  await page.mouse.down();
  await page.mouse.move(x, y, { steps: 6 });
  await page.mouse.up();
}

async function dispatchDragTo(locator, x, y) {
  const box = await locator.boundingBox();
  if (!box) throw new Error("interaction handle has no bounding box");
  const pointerId = 41;
  await locator.dispatchEvent("pointerdown", {
    pointerId,
    pointerType: "mouse",
    buttons: 1,
    clientX: box.x + box.width / 2,
    clientY: box.y + box.height / 2,
  });
  const svg = locator.locator("xpath=../..");
  await svg.dispatchEvent("pointermove", {
    pointerId,
    pointerType: "mouse",
    buttons: 1,
    clientX: x,
    clientY: y,
  });
  await svg.dispatchEvent("pointerup", {
    pointerId,
    pointerType: "mouse",
    buttons: 0,
    clientX: x,
    clientY: y,
  });
}

/** The stage must have real pixels and no error fallback. */
async function expectStagePainted(page, what) {
  const stage = page.getByTestId("compose-stage");
  await stage.waitFor();
  const box = await stage.boundingBox();
  if (!box || box.width < 80 || box.height < 80) {
    throw new Error(
      `stage did not paint (${what}): ${
        box ? `${box.width}x${box.height}` : "no box"
      }`,
    );
  }
  if ((await page.getByTestId("stage-error").count()) > 0) {
    const message = await page.getByTestId("stage-error").innerText();
    throw new Error(`stage showed an error (${what}): ${message}`);
  }
}

async function expectSchematicChromeReady(page, label) {
  const schematic = page.getByText("schematic", { exact: true });
  const zoomOut = page.getByRole("button", { name: "Zoom out", exact: true });
  const zoomIn = page.getByRole("button", { name: "Zoom in", exact: true });
  const fit = page.getByRole("button", { name: "Fit to pane", exact: true });
  await Promise.all([
    schematic.waitFor(),
    zoomOut.waitFor(),
    zoomIn.waitFor(),
    fit.waitFor(),
  ]);

  const state = await schematic.evaluate((node) => {
    const controls = node.nextElementSibling;
    const group = node.parentElement;
    if (!controls || !group) return null;
    const nodeStyle = globalThis.getComputedStyle(node);
    const controlsStyle = globalThis.getComputedStyle(controls);
    const groupRect = group.getBoundingClientRect();
    const layoutRect = group
      .closest('[data-compose-layout="desktop"]')
      ?.getBoundingClientRect();
    return {
      nodeBorder: nodeStyle.borderStyle,
      nodeBackground: nodeStyle.backgroundColor,
      controlsBorder: controlsStyle.borderStyle,
      controlsBackground: controlsStyle.backgroundColor,
      svgCount: controls.querySelectorAll("svg").length,
      groupRect: {
        left: groupRect.left,
        top: groupRect.top,
        right: groupRect.right,
        bottom: groupRect.bottom,
      },
      layoutRect: layoutRect
        ? {
            left: layoutRect.left,
            top: layoutRect.top,
            right: layoutRect.right,
            bottom: layoutRect.bottom,
          }
        : null,
    };
  });
  if (
    !state ||
    state.nodeBorder === "none" ||
    state.nodeBackground === "rgba(0, 0, 0, 0)" ||
    state.controlsBorder === "none" ||
    state.controlsBackground === "rgba(0, 0, 0, 0)" ||
    state.svgCount !== 3 ||
    !state.layoutRect ||
    state.groupRect.left < state.layoutRect.left ||
    state.groupRect.top < state.layoutRect.top ||
    state.groupRect.right > state.layoutRect.right ||
    state.groupRect.bottom > state.layoutRect.bottom
  ) {
    throw new Error(
      `schematic chrome was not capture-ready @ ${label}: ${JSON.stringify(state)}`,
    );
  }
}

async function expectDisabled(locator, what) {
  await locator.waitFor();
  if (!(await locator.isDisabled())) {
    throw new Error(`${what} must be disabled`);
  }
}

async function expectEnabled(locator, what) {
  await locator.waitFor();
  if (await locator.isDisabled()) {
    throw new Error(`${what} must be enabled`);
  }
}

async function expectValue(locator, value) {
  const actual = await locator.inputValue();
  if (actual !== value) {
    throw new Error(`expected select value "${value}", got "${actual}"`);
  }
}

async function assertComposeScreenshot(page, name, locator) {
  await fs.mkdir(SCREENSHOT_DIR, { recursive: true });
  const actual = await locator.screenshot({
    animations: "disabled",
    caret: "hide",
  });
  if (actual.length < 1_000) {
    throw new Error(`${name} screenshot was empty`);
  }

  const baselinePath = path.join(SCREENSHOT_DIR, `${name}.png`);
  if (UPDATE_SCREENSHOTS) {
    await fs.writeFile(baselinePath, actual);
    return;
  }

  let expected;
  try {
    expected = await fs.readFile(baselinePath);
  } catch (error) {
    if (error?.code === "ENOENT") {
      throw new Error(
        `missing Compose screenshot baseline ${baselinePath}; ` +
          "run UPDATE_COMPOSE_SCREENSHOTS=1 make composition-compose-smoke",
      );
    }
    throw error;
  }
  if (actual.equals(expected)) {
    return;
  }

  const diff = await compareComposeScreenshots(actual, expected);
  if (diff.withinTolerance) {
    return;
  }

  const diffDir = path.join(repoRoot, ".studio", "compose-screenshot-diffs");
  await fs.mkdir(diffDir, { recursive: true });
  const actualPath = path.join(diffDir, `${name}.actual-${process.pid}.png`);
  await fs.writeFile(actualPath, actual);
  throw new Error(
    `Compose screenshot changed: ${name}\n` +
      `  expected: ${baselinePath}\n` +
      `  actual:   ${actualPath}\n` +
      `  raw diff: ${diff.raw.diffPixelCount}/${diff.raw.totalPixels} pixels ` +
      `(${(diff.raw.diffPixelRatio * 100).toFixed(4)}%) exceeded a channel ` +
      `delta of ${RAW_CHANNEL_DELTA_LIMIT} (limit ` +
      `${(RAW_PIXEL_DIFF_RATIO_LIMIT * 100).toFixed(2)}%); max channel delta ` +
      `observed: ${diff.raw.maxChannelDelta}\n` +
      (diff.perceptual
        ? `  perceptual diff: ${diff.perceptual.diffPixelCount}/` +
          `${diff.perceptual.totalPixels} pixels ` +
          `(${(diff.perceptual.diffPixelRatio * 100).toFixed(4)}%) after ` +
          `sigma ${PERCEPTUAL_BLUR_SIGMA} blur exceeded a channel delta of ` +
          `${PERCEPTUAL_CHANNEL_DELTA_LIMIT} (limit ` +
          `${(PERCEPTUAL_PIXEL_DIFF_RATIO_LIMIT * 100).toFixed(2)}%); max ` +
          `channel delta observed: ${diff.perceptual.maxChannelDelta}\n`
        : "") +
      "Review the images, then regenerate with UPDATE_COMPOSE_SCREENSHOTS=1.",
  );
}


export {checkSourceBackedReadOnly};
