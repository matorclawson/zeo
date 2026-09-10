#!/usr/bin/env node
// PROVES: 32 unique commit-pinned exercise notebook links, viewport bounds and action sizes at 375 and 1280 pixels.
// PAID-FAILURE: Initial capture preceded late consent hydration; book-exercise-wave2-projection SOW-02 records the correction.
// proven-at: rodriveracom/profrod-site@f1f8f03f3bbfe16dbd1ef6b818115556d60d836b
/** Real-browser mobile contract: overflow, primary actions, dock, screenshots. */
import { createServer } from "node:http";
import { spawn } from "node:child_process";
import {
  existsSync,
  mkdirSync,
  mkdtempSync,
  readFileSync,
  readdirSync,
  rmSync,
  statSync,
  writeFileSync,
} from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";

const DIST = path.resolve("dist/client");
const OUT = path.resolve("tmp/book-exercise-wave2-browser-v2");
const CHAPTER_ROUTES = new Set([...readdirSync("content/book").filter(name => /^ch\d\d-/.test(name)).sort().map(name => `/book/${name}`), "/book/ch00-first-shift"]);
const RESOURCE_DOWNLOADS = new Map([["/book/ch01-classroom", 4], ["/book/always-on-educator", 34]]);
const ROUTES = ["/book/always-on-exercises"];
const REMOTE = process.env.BOOK_BROWSER_ORIGIN;
if (REMOTE && REMOTE !== "https://www.profrod.ai") throw new Error("only the existing canonical site is supported");
const WIDTHS = [375, 1280];
const CHROME = [
  process.env.CHROME_PATH,
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
  "/Applications/Chromium.app/Contents/MacOS/Chromium",
  "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge",
  "/usr/bin/google-chrome",
  "/usr/bin/chromium",
].find((candidate) => candidate && existsSync(candidate));

function fail(message) { throw new Error(message); }
function delay(ms) { return new Promise((resolve) => setTimeout(resolve, ms)); }

function serveDist() {
  const server = createServer((request, response) => {
    const pathname = decodeURIComponent(new URL(request.url ?? "/", "http://local").pathname);
    let file = path.join(DIST, pathname);
    if (!file.startsWith(DIST)) return response.writeHead(403).end();
    if (existsSync(file) && statSync(file).isDirectory()) file = path.join(file, "index.html");
    if (!existsSync(file)) return response.writeHead(404).end("not found");
    const ext = path.extname(file);
    const type = ext === ".html" ? "text/html" : ext === ".js" ? "text/javascript" : ext === ".css" ? "text/css" : "application/octet-stream";
    response.writeHead(200, { "content-type": type, "cache-control": "no-store" });
    response.end(readFileSync(file));
  });
  return new Promise((resolve) => server.listen(0, "127.0.0.1", () => resolve({ server, port: server.address().port })));
}

async function debuggerUrl(port) {
  for (let count = 0; count < 60; count += 1) {
    try {
      const response = await fetch(`http://127.0.0.1:${port}/json/version`);
      const body = await response.json();
      if (body.webSocketDebuggerUrl) return body.webSocketDebuggerUrl;
    } catch { /* Chrome is starting. */ }
    await delay(250);
  }
  fail("Chrome did not expose DevTools");
}

function connect(url) {
  const socket = new WebSocket(url);
  const pending = new Map();
  const listeners = new Set();
  let nextId = 1;
  socket.addEventListener("message", (event) => {
    const message = JSON.parse(event.data);
    if (message.id && pending.has(message.id)) {
      const promise = pending.get(message.id);
      pending.delete(message.id);
      if (message.error) promise.reject(new Error(message.error.message));
      else promise.resolve(message.result);
    } else for (const listener of listeners) listener(message);
  });
  return {
    ready: new Promise((resolve, reject) => {
      socket.addEventListener("open", resolve, { once: true });
      socket.addEventListener("error", reject, { once: true });
    }),
    on(listener) { listeners.add(listener); return () => listeners.delete(listener); },
    send(method, params = {}, sessionId) {
      const id = nextId++;
      return new Promise((resolve, reject) => {
        pending.set(id, { resolve, reject });
        socket.send(JSON.stringify({ id, method, params, sessionId }));
      });
    },
    close() { socket.close(); },
  };
}

async function waitForLoad(cdp, sessionId, url) {
  const loaded = new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error(`navigation timed out: ${url}`)), 20000);
    const off = cdp.on((message) => {
      if (message.sessionId === sessionId && message.method === "Page.loadEventFired") {
        clearTimeout(timer); off(); resolve();
      }
    });
  });
  await cdp.send("Page.navigate", { url }, sessionId);
  await loaded;
  await delay(900);
}

const PROBE = `(() => {
  const visible = (el) => {
    const style = getComputedStyle(el);
    const box = el.getBoundingClientRect();
    return style.display !== "none" && style.visibility !== "hidden" && box.width > 0 && box.height > 0;
  };
  const controls = [...document.querySelectorAll("[data-mobile-primary],a.bg-primary,button.bg-primary")]
    .filter(visible)
    .map((el) => {
      const box = el.getBoundingClientRect();
      return {
        text: (el.textContent || "").trim().slice(0, 50),
        label: el.getAttribute("aria-label") || "",
        tag: el.tagName.toLowerCase(),
        classes: [...el.classList].join(" ").slice(0, 240),
        left: box.left,
        right: box.right,
        width: box.width,
        height: box.height,
      };
    });
  const dock = document.querySelector("[data-dock-toggle]")?.getBoundingClientRect();
  const dockImage = document.querySelector("[data-dock-toggle] img")?.getBoundingClientRect();
  return {
    title: document.querySelector("h1")?.textContent.trim(),
    codeBlocks: document.querySelectorAll(".book-reading pre code").length,
    adjacentLinks: [...document.querySelectorAll('nav[aria-label="Chapter navigation"] a')].map(a => a.getAttribute("href")),
    consentVisible: Boolean(document.querySelector('[data-consent-root]:not([hidden])')),
    notebooks: [...document.querySelectorAll('.book-reading a[href$=".ipynb"]')].map(a => a.getAttribute("href")),
    downloads: [...document.querySelectorAll('.book-reading a[href^="https://gist.githubusercontent.com/"]')].map(a => a.getAttribute("href")),
    bodyWords: (document.querySelector(".book-reading")?.textContent || "").split(/\\s+/).length,
    diagramCount: document.querySelectorAll("[data-book-diagram] svg").length,
    edition: document.querySelector("[data-book-edition]")?.getAttribute("data-book-edition"),
    rawDirectives: /:::diagram|:::listing/.test(document.body.innerText),
    diagramError: Boolean(document.querySelector("[data-book-diagram-error]")),
    viewport: innerWidth,
    scrollWidth: document.documentElement.scrollWidth,
    controls,
    dock: dock && { left: dock.left, right: dock.right, width: dock.width, height: dock.height },
    dockImage: dockImage && { left: dockImage.left, right: dockImage.right, width: dockImage.width, height: dockImage.height },
    coachmark: Boolean(document.querySelector("[data-dock-coachmark]:not([hidden])")),
  };
})()`;

async function main() {
  if (!existsSync(DIST)) fail("dist/client is missing; run npm run build first");
  if (!CHROME) fail("Chrome/Chromium not found; set CHROME_PATH");
  mkdirSync(OUT, { recursive: true });
  const { server, port } = await serveDist();
  const profile = mkdtempSync(path.join(tmpdir(), "profrod-mobile-"));
  const debugPort = 9300 + Math.floor(Math.random() * 500);
  const chrome = spawn(CHROME, ["--headless=new", "--disable-gpu", "--no-first-run", "--no-default-browser-check", `--remote-debugging-port=${debugPort}`, `--user-data-dir=${profile}`, "about:blank"], { stdio: "ignore" });
  let cdp;
  const results = [];
  try {
    cdp = connect(await debuggerUrl(debugPort));
    await cdp.ready;
    const { targetId } = await cdp.send("Target.createTarget", { url: "about:blank" });
    const { sessionId } = await cdp.send("Target.attachToTarget", { targetId, flatten: true });
    await cdp.send("Page.enable", {}, sessionId);
    await cdp.send("Runtime.enable", {}, sessionId);
    for (const width of WIDTHS) {
      await cdp.send("Emulation.setDeviceMetricsOverride", { width, height: 844, deviceScaleFactor: 1, mobile: width < 768 }, sessionId);
      for (const route of ROUTES) {
        await waitForLoad(cdp, sessionId, `${REMOTE || `http://127.0.0.1:${port}`}${route}`);
        if (route === "/book" && width === WIDTHS[0]) await delay(1600);
        await delay(1800);
        await cdp.send("Runtime.evaluate", { expression: "if (document.querySelector('[data-consent-root]:not([hidden])')) {document.querySelector('[data-consent-decline]')?.click(); document.querySelector('[data-consent-close]')?.click();}" }, sessionId);
        await delay(450);
        const slug = route.split("/").at(-1);
        const manuscript = ["book", "book-legacy"].map((edition) => path.join("content", edition, slug, "README.md")).find(existsSync);
        const expectedFigures = manuscript ? [...readFileSync(manuscript, "utf8").matchAll(/^:::diagram\{title=/gm)].length : 0;
        if (CHAPTER_ROUTES.has(route)) {
          for (let attempt = 0; attempt < 50; attempt++) {
            const probe = await cdp.send("Runtime.evaluate", { expression: "document.querySelectorAll('[data-book-diagram] svg').length", returnByValue: true }, sessionId);
            if (probe.result.value === expectedFigures) break;
            await delay(200);
          }
        }
        const evaluated = await cdp.send("Runtime.evaluate", { expression: PROBE, returnByValue: true }, sessionId);
        const result = evaluated.result.value;
        const label = `${width}-${route === "/" ? "home" : route.slice(1).replaceAll("/", "-")}`;
        writeFileSync(path.join(OUT, `${label}-probe.json`), JSON.stringify(result, null, 2));
        if (!result.title) fail(`${label}: missing title after hydration`);
        if (result.consentVisible) fail("consent panel obscures the exercise capture");
        if (result.notebooks.length !== 32 || new Set(result.notebooks).size !== 32) fail("missing or duplicate notebook links");
        if (result.notebooks.some(url => !/\/blob\/[0-9a-f]{40}\//.test(url))) fail("notebook link lacks source commit");
        if (CHAPTER_ROUTES.has(route)) {
          if (result.codeBlocks < 1 || !result.adjacentLinks.length) fail(`${label}: code or adjacent navigation missing`);
          if (result.bodyWords < 1000) fail(`${label}: manuscript did not hydrate`);
          if (expectedFigures === 0 || result.diagramCount !== expectedFigures || result.diagramError || result.rawDirectives) fail(`${label}: figures or listings did not render`);
          const expectedEdition = route.endsWith("ch00-first-shift") ? "original" : "always-on";
          if (result.edition !== expectedEdition) fail(`${label}: wrong edition notice`);
        }
        if (RESOURCE_DOWNLOADS.has(route)) {
          if (result.bodyWords < 100 || result.downloads.length !== RESOURCE_DOWNLOADS.get(route)) fail(`${label}: classroom text or downloads missing`);
          if (new Set(result.downloads).size !== result.downloads.length) fail(`${label}: duplicated download target`);
          if (result.downloads.some(url => !/\/raw\/[0-9a-f]{40}\//.test(url))) fail(`${label}: download is not an immutable revision`);
        }
        results.push({ route, width, expectedFigures, ...result });
        if (result.scrollWidth > result.viewport) fail(`${label}: horizontal overflow ${result.scrollWidth}px > ${result.viewport}px`);
        for (const control of result.controls) {
          const identity = control.text || control.label || `<${control.tag}>`;
          if (control.left < -1 || control.right > result.viewport + 1) {
            fail(`${label}: primary action crosses viewport: ${identity}; bounds=${control.left.toFixed(1)}..${control.right.toFixed(1)}; classes=${control.classes}`);
          }
          if (control.height < 44) {
            fail(`${label}: primary action below 44px: ${identity}; height=${control.height.toFixed(1)}; classes=${control.classes}`);
          }
        }
        if (!result.dock || result.dock.width < 60 || result.dock.height < 60) fail(`${label}: dock is smaller than 60px`);
        if (!result.dockImage || result.dockImage.left < result.dock.left - 1 || result.dockImage.right > result.dock.right + 1) fail(`${label}: Prof Rod image escapes the dock`);
        if (route === "/" && !result.coachmark) fail(`${label}: first-visit dock coachmark is missing`);
        const shot = await cdp.send("Page.captureScreenshot", { format: "png", captureBeyondViewport: false }, sessionId);
        writeFileSync(path.join(OUT, `${label}.png`), Buffer.from(shot.data, "base64"));
        await cdp.send("Runtime.evaluate", { expression: "document.querySelector('.book-reading table')?.scrollIntoView({block:'center'})" }, sessionId);
        await delay(200);
        const tableShot = await cdp.send("Page.captureScreenshot", { format: "png", captureBeyondViewport: false }, sessionId);
        writeFileSync(path.join(OUT, `${label}-table.png`), Buffer.from(tableShot.data, "base64"));
        if (CHAPTER_ROUTES.has(route)) {
          await cdp.send("Runtime.evaluate", { expression: "document.querySelector('[data-book-diagram] svg')?.scrollIntoView({block:'center'})" }, sessionId);
          await delay(250);
          const figure = await cdp.send("Page.captureScreenshot", { format: "png", captureBeyondViewport: false }, sessionId);
          writeFileSync(path.join(OUT, `${label}-figure.png`), Buffer.from(figure.data, "base64"));
          await cdp.send("Runtime.evaluate", { expression: "document.querySelector('button[aria-label=\"Open chapter list\"]')?.click()" }, sessionId);
          await delay(250);
          const drawer = await cdp.send("Runtime.evaluate", { expression: "[...document.querySelectorAll('[role=dialog] a[href^=\"/book/ch\"]')].map(a=>a.getAttribute('href'))", returnByValue: true }, sessionId);
          const expected = result.edition === "original" ? 13 : 16;
          if (drawer.result.value?.length !== expected) fail(`${label}: drawer does not expose this edition's chapters`);
          const menu = await cdp.send("Page.captureScreenshot", { format: "png", captureBeyondViewport: false }, sessionId);
          writeFileSync(path.join(OUT, `${label}-contents.png`), Buffer.from(menu.data, "base64"));
          await cdp.send("Input.dispatchKeyEvent", { type: "keyDown", key: "Escape", code: "Escape", windowsVirtualKeyCode: 27 }, sessionId);
        }
      }
    }
    writeFileSync(path.join(OUT, "observations.json"), JSON.stringify(results, null, 2));
    process.stdout.write(`✓ book edition experience: ${ROUTES.length * WIDTHS.length} real-browser views, no overflow, 44px actions, 60px dock\n✓ screenshots: ${OUT}\n`);
  } finally {
    cdp?.close();
    if (chrome.exitCode === null && chrome.signalCode === null) {
      await new Promise((resolve) => {
        const timer = setTimeout(() => { chrome.kill("SIGKILL"); resolve(); }, 3000);
        chrome.once("exit", () => { clearTimeout(timer); resolve(); });
        chrome.kill("SIGTERM");
      });
    }
    server.close();
    try { rmSync(profile, { recursive: true, force: true, maxRetries: 5, retryDelay: 100 }); }
    catch (error) { console.error(`Browser profile cleanup: ${error.message}`); }
  }
}

main().catch((error) => {
  process.stderr.write(`✗ check-book-browser: ${error instanceof Error ? error.message : String(error)}\n`);
  process.exitCode = 1;
});
