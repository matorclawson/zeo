// PROVES: Fixed canonical appearance, actual textured joint contact and delivery wiring.
// PAID-FAILURE: Exact rest extraction and plausible transforms did not prove usable moving parts in SOW73 and SOW75.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import { readFile, writeFile, stat } from "node:fs/promises";
import { createRequire } from "node:module";
import { createHash } from "node:crypto";
import { createServer } from "node:http";
import { resolve as pathResolve, extname } from "node:path";
import { pathToFileURL } from "node:url";
import { execFileSync } from "node:child_process";
import { sceneSVG, resolve, point, sample } from "./player-v12.mjs";
const [code, build, delivery, reportFile] = process.argv.slice(2);
if (!reportFile)
  throw Error("Usage: verify-v1.mjs PRODUCT BUILD DELIVERY NEW_REPORT_JSON");
const require = createRequire(code + "/package.json"),
  sharp = require("sharp"),
  { chromium } = require("playwright");
const kit = JSON.parse(await readFile(build + "/kit.json")),
  checks = [];
function check(name, passed, detail) {
  checks.push({ name, passed, detail });
  console.log(`${passed ? "PASS" : "FAIL"} ${name}`);
}
const sha = (b) => createHash("sha256").update(b).digest("hex");
const reference = await readFile(build + "/reference.png");
check(
  "Immutable independently pinned canonical source",
  sha(reference) ===
    "319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070" &&
    sha(reference) === kit.source.sha256,
  { sha256: sha(reference) },
);
const raster = async (k, time = 0, style = "cutout", options = {}) =>
  sharp(
    Buffer.from(sceneSVG(k, time, style, { transparent: true, ...options })),
  )
    .ensureAlpha()
    .raw()
    .toBuffer();
const probeMask = Buffer.alloc(25);
probeMask[12] = 255;
const probePng = await sharp(probeMask, {
  raw: { width: 5, height: 5, channels: 1 },
})
  .png()
  .toBuffer();
const expanded = await sharp(probePng)
  .erode(1)
  .extractChannel(0)
  .raw()
  .toBuffer();
check(
  "Backing mask polarity is proven on a known 5 by 5 fixture",
  [...expanded].filter((v) => v === 255).length === 9,
  { opaqueAfterExpansion: [...expanded].filter((v) => v === 255).length },
);
let wrongRefRefused = false;
const wrongOutput = delivery + "/must-not-exist";
try {
  execFileSync(
    process.execPath,
    [
      new URL("./build-v12.mjs", import.meta.url).pathname,
      code,
      delivery + "/neutral.png",
      wrongOutput,
    ],
    { stdio: ["ignore", "pipe", "pipe"] },
  );
} catch (e) {
  wrongRefRefused = String(e.stderr).includes("Source does not match");
}
let wrongOutputExists = true;
try {
  await stat(wrongOutput);
} catch {
  wrongOutputExists = false;
}
check(
  "Wrong canonical image is refused before writing",
  wrongRefRefused && !wrongOutputExists,
  { refused: wrongRefRefused, outputExists: wrongOutputExists },
);
const beforeKit = sha(await readFile(build + "/kit.json"));
let overwriteRefused = false;
try {
  execFileSync(
    process.execPath,
    [
      new URL("./build-v12.mjs", import.meta.url).pathname,
      code,
      build + "/reference.png",
      build,
    ],
    { stdio: ["ignore", "pipe", "pipe"] },
  );
} catch (e) {
  overwriteRefused = String(e.stderr).includes("EEXIST");
}
check(
  "Re-running into an existing build preserves it",
  overwriteRefused && beforeKit === sha(await readFile(build + "/kit.json")),
  { overwriteRefused },
);
const raw = await sharp(reference).ensureAlpha().raw().toBuffer(),
  neutral = await raster(kit),
  paint = await sharp(Buffer.from(kit.paintSource.data.split(",")[1], "base64"))
    .ensureAlpha()
    .raw()
    .toBuffer();
const background = [244, 240, 231];
let intersection = 0,
  union = 0,
  matteError = 0,
  paintError = 0,
  paintCount = 0,
  originalCount = 0;
for (let i = 0; i < 1024 * 1024; i++) {
  const a = raw[i * 4 + 3] / 255,
    b = neutral[i * 4 + 3] / 255;
  if (a > 0.5 || b > 0.5) union++;
  if (a > 0.5 && b > 0.5) intersection++;
  if (a > 0.98) originalCount++;
  for (let c = 0; c < 3; c++) {
    matteError += Math.abs(
      raw[i * 4 + c] * a +
        background[c] * (1 - a) -
        neutral[i * 4 + c] * b -
        background[c] * (1 - b),
    );
    if (paint[i * 4 + 3] > 250)
      paintError += Math.abs(raw[i * 4 + c] - neutral[i * 4 + c]);
  }
  if (paint[i * 4 + 3] > 250) paintCount++;
}
check(
  "Full canonical comparison including backing",
  intersection / union >= 0.95 && matteError / (1024 * 1024 * 3) <= 1,
  {
    alphaIoU: intersection / union,
    matteMeanAbsoluteByteError: matteError / (1024 * 1024 * 3),
    limits: { alphaIoUMin: 0.95, matteByteErrorMax: 1 },
  },
);
check(
  "Retained opaque paint is unchanged",
  paintCount / originalCount > 0.8 && paintError === 0,
  {
    pixels: paintCount,
    sourceOpaqueCoverage: paintCount / originalCount,
    absoluteByteError: paintError,
    limitation:
      "Paint selection is derived; independent fixed regions below prevent an empty-mask pass.",
  },
);
for (const [name, x, y, w, h] of [
  ["Face", 440, 160, 200, 265],
  ["Lettering", 440, 550, 185, 100],
  ["Left trouser paint", 420, 775, 60, 120],
  ["Right trouser paint", 550, 775, 75, 120],
]) {
  let error = 0,
    alphaError = 0;
  for (let Y = y; Y < y + h; Y++)
    for (let X = x; X < x + w; X++) {
      const q = (Y * 1024 + X) * 4;
      for (let c = 0; c < 3; c++)
        error += Math.abs(
          (raw[q + c] * raw[q + 3]) / 255 -
            (neutral[q + c] * neutral[q + 3]) / 255,
        );
      alphaError += Math.abs(raw[q + 3] - neutral[q + 3]);
    }
  check(
    "Independent fixed canonical region: " + name,
    error / (w * h * 3) < 0.1 && alphaError / (w * h) < 0.1,
    {
      rect: [x, y, w, h],
      meanAbsoluteByteError: error / (w * h * 3),
      meanAlphaByteError: alphaError / (w * h),
    },
  );
}
const noSource = structuredClone(kit);
noSource.source.data = "";
noSource.paintSource.data = "";
check(
  "Playback cannot fall back to a whole reference",
  sha(await raster(noSource)) === sha(neutral),
  {
    method:
      "Remove both embedded whole images after baking; rendered output must remain identical.",
  },
);
const empty = structuredClone(kit);
empty.parts = [];
const emptyPixels = await raster(empty);
let emptyAlpha = 0;
for (let q = 3; q < emptyPixels.length; q += 4) emptyAlpha += emptyPixels[q];
check("No hidden full-character layer", emptyAlpha === 0, {
  alphaWithoutParts: emptyAlpha,
});
const noHead = structuredClone(kit);
noHead.parts = noHead.parts.filter((p) => p.id !== "head");
const headRemoved = await raster(noHead);
let missing = 0;
for (let y = 160; y < 425; y++)
  for (let x = 440; x < 640; x++)
    if (headRemoved[(y * 1024 + x) * 4 + 3] === 0) missing++;
check("Head removal changes the actual output", missing / (200 * 265) > 0.99, {
  missingFaceFraction: missing / (200 * 265),
});
const expectedParents = {
  pelvis: null,
  torso: "pelvis",
  head: "torso",
  "sleeve-r": "torso",
  "hand-r": "sleeve-r",
  "sleeve-l": "torso",
  "hand-l": "sleeve-l",
  "leg-r": "pelvis",
  "leg-l": "pelvis",
};
check(
  "Whole sleeves and attached wrists",
  kit.parts.length === 9 &&
    kit.parts.every(
      (p) =>
        Object.hasOwn(expectedParents, p.id) &&
        expectedParents[p.id] === p.parent,
    ),
  expectedParents,
);
const texture = {};
for (const p of kit.parts)
  texture[p.id] = await sharp(
    Buffer.from(p.paintTexture.data.split(",")[1], "base64"),
  )
    .ensureAlpha()
    .raw()
    .toBuffer();
function inverse(m, p) {
  const x = p[0] - m[4],
    y = p[1] - m[5],
    d = m[0] * m[3] - m[1] * m[2];
  return [(m[3] * x - m[2] * y) / d, (-m[1] * x + m[0] * y) / d];
}
function alpha(id, m, world) {
  const p = inverse(m, world),
    x = Math.round(p[0]),
    y = Math.round(p[1]);
  return x >= 0 && x < 1024 && y >= 0 && y < 1024
    ? texture[id][(y * 1024 + x) * 4 + 3]
    : 0;
}
let minContact = Infinity,
  maxAnchorError = 0,
  boundsInside = true;
const contact = {},
  unique = { cutout: new Set(), natural: new Set() };
for (const style of ["cutout", "natural"])
  for (let f = 0; f <= 192; f++) {
    const state = resolve(kit, f / 24, style),
      nodes = Object.fromEntries(state.nodes.map((n) => [n.part.id, n]));
    unique[style].add(
      JSON.stringify({
        m: state.nodes.map((n) => n.matrix),
        blink: state.pose.blink,
      }),
    );
    for (const n of state.nodes) {
      const b = n.part.bounds;
      for (const corner of [
        [b[0], b[1]],
        [b[2], b[1]],
        [b[0], b[3]],
        [b[2], b[3]],
      ]) {
        const p = point(n.matrix, corner);
        if (p.some((v) => v < 0 || v > 1024)) boundsInside = false;
      }
      if (!n.part.parent) continue;
      const parent = nodes[n.part.parent],
        world = point(parent.matrix, n.part.pivot);
      maxAnchorError = Math.max(
        maxAnchorError,
        Math.hypot(world[0] - n.anchor[0], world[1] - n.anchor[1]),
      );
      let pixels = 0;
      for (let y = -5; y <= 5; y++)
        for (let x = -5; x <= 5; x++)
          if (
            x * x + y * y <= 25 &&
            alpha(n.part.id, n.matrix, [world[0] + x, world[1] + y]) > 200 &&
            alpha(parent.part.id, parent.matrix, [world[0] + x, world[1] + y]) >
              200
          )
            pixels++;
      minContact = Math.min(minContact, pixels);
      contact[n.part.id] = Math.min(contact[n.part.id] ?? Infinity, pixels);
    }
  }
check(
  "Actual painted joint contact over 386 poses",
  minContact >= 20 && maxAnchorError < 1e-8,
  {
    minimumOverlappingOpaquePixelsInJointDisk: minContact,
    perJointMinimum: contact,
    maxAnchorError,
    limitation:
      "Tests attachment disks, not the aesthetic quality of every exposed seam.",
  },
);
check("All posed part bounds stay inside frame", boundsInside, {
  sampledFramesPerStyle: 193,
});
check(
  "Stepped and natural timing differ",
  unique.natural.size > unique.cutout.size * 2,
  {
    distinctCutoutPoses: unique.cutout.size,
    distinctNaturalPoses: unique.natural.size,
  },
);
check(
  "Whole cutout pose holds between steps",
  JSON.stringify(sample(1.34, "cutout")) ===
    JSON.stringify(sample(1.45, "cutout")),
  { times: [1.34, 1.45] },
);
check(
  "Fixed hand and cuff paint order",
  kit.parts
    .filter((p) => p.id.startsWith("hand"))
    .every((p) => p.order < kit.parts.find((a) => a.id === p.parent).order),
  {
    order: kit.parts
      .slice()
      .sort((a, b) => a.order - b.order)
      .map((p) => p.id),
  },
);
const blink = await raster(kit, 0, "cutout", { blink: true });
let outsideBlinkChanges = 0,
  insideBlinkChanges = 0;
for (let y = 0; y < 1024; y++)
  for (let x = 0; x < 1024; x++) {
    const q = (y * 1024 + x) * 4;
    if (!neutral.subarray(q, q + 4).equals(blink.subarray(q, q + 4))) {
      if (
        (x >= 460 && x <= 530 && y >= 225 && y <= 313) ||
        (x >= 579 && x <= 649 && y >= 219 && y <= 312)
      )
        insideBlinkChanges++;
      else outsideBlinkChanges++;
    }
  }
check(
  "Blink is confined to the authored eye regions",
  outsideBlinkChanges === 0 && insideBlinkChanges > 1500,
  { insideBlinkChanges, outsideBlinkChanges },
);
for (const file of [
  "profrod-cutout-8s.mp4",
  "profrod-natural-8s.mp4",
  "profrod-comparison-8s.mp4",
]) {
  const result = JSON.parse(
    execFileSync(
      "/opt/homebrew/bin/ffprobe",
      [
        "-v",
        "error",
        "-show_entries",
        "stream=codec_name,width,height,nb_frames,r_frame_rate:format=duration",
        "-of",
        "json",
        delivery + "/" + file,
      ],
      { encoding: "utf8" },
    ),
  );
  let decoded = false;
  try {
    execFileSync(
      "/opt/homebrew/bin/ffmpeg",
      ["-v", "error", "-i", delivery + "/" + file, "-f", "null", "-"],
      { stdio: ["ignore", "ignore", "pipe"] },
    );
    decoded = true;
  } catch {}
  check("Decode every video frame: " + file, decoded, { frames: 192 });
  const s = result.streams[0];
  check(
    "Playable full duration video: " + file,
    s.codec_name === "h264" &&
      Math.abs(Number(result.format.duration) - 8) < 0.05 &&
      Number(s.nb_frames) === 192,
    { ...result },
  );
}
const contentTypes = {
  ".html": "text/html",
  ".png": "image/png",
  ".svg": "image/svg+xml",
  ".mjs": "text/javascript",
  ".json": "application/json",
  ".mp4": "video/mp4",
};
const root = pathResolve(delivery);
const server = createServer(async (req, res) => {
  try {
    const file = pathResolve(
      root,
      "." + decodeURIComponent(new URL(req.url, "http://localhost").pathname),
    );
    if (!file.startsWith(root + "/")) throw Error("Outside root");
    res.setHeader(
      "Content-Type",
      contentTypes[extname(file)] ?? "application/octet-stream",
    );
    res.end(await readFile(file));
  } catch {
    res.statusCode = 404;
    res.end("Not found");
  }
});
await new Promise((r) => server.listen(0, "127.0.0.1", r));
const browser = await chromium.launch({ headless: true });
try {
  const page = await browser.newPage({
      viewport: { width: 1500, height: 1100 },
    }),
    errors = [];
  page.on("pageerror", (e) => errors.push(e.message));
  await page.goto(`http://127.0.0.1:${server.address().port}/index.html`);
  await page.waitForFunction(() => window.__review?.getTime() > 0);
  await page.evaluate(() => window.__review.setTime(0));
  await page.screenshot({
    path: delivery + "/review-desktop-v3.png",
    fullPage: true,
  });
  check(
    "Browser mounts nine actual movable parts",
    (await page.locator("#cutout [data-part]").count()) === 9 &&
      (await page.locator("#natural [data-part]").count()) === 9,
    { pageErrors: errors },
  );
  await page.addStyleTag({
    content:
      ".gallery{grid-template-columns:repeat(3,1024px)}main{max-width:none;width:3136px}",
  });
  await page.setViewportSize({ width: 3200, height: 1250 });
  for (const t of [0, 1.1, 2, 2.6, 2.85, 4.1, 4.6, 6.19, 6.5]) {
    await page.evaluate((t) => window.__review.setTime(t), t);
    for (const style of ["cutout", "natural"]) {
      await page.evaluate((style) => {
        for (const id of ["cutout", "natural"]) {
          const svg = document.querySelector("#" + id + " svg");
          Object.assign(svg.style, {
            position: "fixed",
            left: "0px",
            top: "0px",
            width: "1024px",
            height: "1024px",
            zIndex: "999",
            visibility: id === style ? "visible" : "hidden",
          });
        }
      }, style);
      const screenshot = await page.screenshot({
          clip: { x: 0, y: 0, width: 1024, height: 1024 },
        }),
        { data, info } = await sharp(screenshot)
          .ensureAlpha()
          .raw()
          .toBuffer({ resolveWithObject: true });
      const expected = await sharp(Buffer.from(sceneSVG(kit, t, style)))
        .ensureAlpha()
        .raw()
        .toBuffer();
      let error = 0;
      if (data.length !== expected.length) error = Infinity;
      else
        for (let i = 0; i < expected.length; i++)
          error += Math.abs(data[i] - expected[i]);
      check(
        `Browser/native raster parity ${style} at ${t}s`,
        info.width === 1024 &&
          info.height === 1024 &&
          error / expected.length < 1.5,
        {
          meanAbsoluteByteError: error / expected.length,
          width: info.width,
          height: info.height,
        },
      );
    }
  }
  await page.evaluate(() => {
    window.__review.setTime(3);
    document.querySelector("#cutout svg").style.visibility = "visible";
    document.querySelector("#natural svg").style.visibility = "hidden";
  });
  await page
    .locator("#cutout svg")
    .screenshot({ path: delivery + "/browser-gesture-v3.png" });
  check("Browser JavaScript has no uncaught errors", errors.length === 0, {
    errors,
  });
  const offline = await browser.newPage({
    viewport: { width: 390, height: 844 },
  });
  const offlineErrors = [];
  offline.on("pageerror", (e) => offlineErrors.push(e.message));
  await offline.goto(pathToFileURL(delivery + "/index.html").href);
  await offline.waitForFunction(() => window.__review);
  await offline.evaluate(() => window.__review.setTime(1.5));
  await offline.screenshot({
    path: delivery + "/review-mobile-v3.png",
    fullPage: true,
  });
  const layout = await offline.evaluate(() => ({
    width: innerWidth,
    scrollWidth: document.documentElement.scrollWidth,
  }));
  check(
    "Self-contained file playback and mobile layout",
    offlineErrors.length === 0 && layout.scrollWidth <= layout.width,
    { errors: offlineErrors, ...layout },
  );
  const links = await offline
    .locator("a[download]")
    .evaluateAll((nodes) => nodes.map((n) => n.getAttribute("href")));
  const missingLinks = [];
  for (const file of links)
    try {
      if (!(await stat(delivery + "/" + file)).size) missingLinks.push(file);
    } catch {
      missingLinks.push(file);
    }
  check(
    "Every download resolves to a nonempty local artifact",
    missingLinks.length === 0,
    { count: links.length, missing: missingLinks },
  );
} finally {
  await browser.close();
  await new Promise((r) => server.close(r));
}
const result = {
  schema: "canonical-part-verification/1",
  runtime: {
    node: process.version,
    sharp: sharp.versions,
    playwright: require("playwright/package.json").version,
    productHead: execFileSync("git", ["-C", code, "rev-parse", "HEAD"], {
      encoding: "utf8",
    }).trim(),
    productTreeClean:
      execFileSync("git", ["-C", code, "status", "--porcelain"], {
        encoding: "utf8",
      }).trim() === "",
  },
  created: new Date().toISOString(),
  sourceSha256: sha(reference),
  kitSha256: sha(await readFile(build + "/kit.json")),
  passed: checks.every((c) => c.passed),
  checks,
  visualVerdict:
    "PENDING_OPERATOR; instrument passes do not confer aesthetic approval",
};
await writeFile(reportFile, JSON.stringify(result, null, 2) + "\n", {
  flag: "wx",
});
console.log(
  JSON.stringify({ passed: result.passed, checks: checks.length, reportFile }),
);
if (!result.passed) process.exitCode = 1;
