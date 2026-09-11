// PROVES: Source-pinned observed-paint parts are independently compositable.
// PAID-FAILURE: Shared sticker borders and skin misclassification exposed seams in SOW75.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import { readFile, writeFile, mkdir } from "node:fs/promises";
import { createRequire } from "node:module";
import { createHash } from "node:crypto";
import { sceneSVG, spriteSVG } from "./player-v12.mjs";
const [code, reference, out] = process.argv.slice(2),
  sharp = createRequire(code + "/package.json")("sharp");
const png = await readFile(reference),
  { data, info } = await sharp(png)
    .ensureAlpha()
    .raw()
    .toBuffer({ resolveWithObject: true });
if (info.width !== 1024 || info.height !== 1024)
  throw Error("Canonical coordinate contract requires 1024 square");
if (
  createHash("sha256").update(png).digest("hex") !==
  "319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070"
)
  throw Error("Source does not match the authored ProfRod canonical SHA256");
await mkdir(out);
await mkdir(out + "/parts");
// Separate the exterior backing from enclosed lettering and eye whites.
const backing = new Uint8Array(1024 * 1024),
  queue = [];
const isBacking = (i) =>
  data[i * 4 + 3] < 32 ||
  (data[i * 4] > 125 &&
    data[i * 4 + 1] > 95 &&
    data[i * 4 + 2] > 95 &&
    Math.max(data[i * 4], data[i * 4 + 1], data[i * 4 + 2]) -
      Math.min(data[i * 4], data[i * 4 + 1], data[i * 4 + 2]) <
      135);
for (let i = 0; i < backing.length; i++)
  if (data[i * 4 + 3] === 0) {
    backing[i] = 1;
    queue.push(i);
  }
for (let j = 0; j < queue.length; j++) {
  const i = queue[j],
    x = i % 1024,
    y = Math.floor(i / 1024);
  for (const [dx, dy] of [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1],
  ]) {
    const X = x + dx,
      Y = y + dy,
      q = Y * 1024 + X;
    if (
      X >= 0 &&
      X < 1024 &&
      Y >= 0 &&
      Y < 1024 &&
      !backing[q] &&
      isBacking(q)
    ) {
      backing[q] = 1;
      queue.push(q);
    }
  }
}
const originalAlpha = new Uint8Array(backing.length);
for (let i = 0; i < backing.length; i++) {
  originalAlpha[i] = data[i * 4 + 3];
  if (
    backing[i] ||
    (data[i * 4] > 80 &&
      data[i * 4 + 2] > 80 &&
      data[i * 4 + 2] > 1.2 * data[i * 4 + 1])
  )
    data[i * 4 + 3] = 0;
}
// Disconnected remnants of the old exterior fringe are backing, not painted anatomy.
const exteriorSeen = new Uint8Array(backing.length);
let fringePixels = 0;
for (let seed = 0; seed < backing.length; seed++) {
  if (exteriorSeen[seed] || data[seed * 4 + 3] < 32) continue;
  const component = [seed];
  exteriorSeen[seed] = 1;
  for (let j = 0; j < component.length; j++) {
    const i = component[j],
      x = i % 1024,
      y = Math.floor(i / 1024);
    for (const [dx, dy] of [
      [-1, 0],
      [1, 0],
      [0, -1],
      [0, 1],
      [-1, -1],
      [1, -1],
      [-1, 1],
      [1, 1],
    ]) {
      const X = x + dx,
        Y = y + dy,
        q = Y * 1024 + X;
      if (
        X >= 0 &&
        X < 1024 &&
        Y >= 0 &&
        Y < 1024 &&
        !exteriorSeen[q] &&
        data[q * 4 + 3] >= 32
      ) {
        exteriorSeen[q] = 1;
        component.push(q);
      }
    }
  }
  if (component.length < 500)
    for (const i of component) {
      data[i * 4 + 3] = 0;
      fringePixels++;
    }
}
const paintedSource = await sharp(data, { raw: info }).png().toBuffer();
const lerp = (x, points) => {
  if (x <= points[0][0]) return points[0][1];
  for (let i = 1; i < points.length; i++)
    if (x <= points[i][0]) {
      const a = points[i - 1],
        b = points[i];
      return a[1] + ((x - a[0]) / (b[0] - a[0])) * (b[1] - a[1]);
    }
  return points.at(-1)[1];
};
const ids = [
    "pelvis",
    "torso",
    "head",
    "sleeve-r",
    "hand-r",
    "sleeve-l",
    "hand-l",
    "leg-r",
    "leg-l",
  ],
  masks = ids.map(() => new Uint8Array(1024 * 1024)),
  interior = new Uint8Array(1024 * 1024),
  ownership = new Uint8Array(1024 * 1024),
  headCut = [];
for (let x = 0; x < 1024; x++) {
  let cut = 450;
  if (x >= 420 && x <= 605) {
    cut = 500;
    for (let y = 425; y < 515; y++) {
      const q = (y * 1024 + x) * 4;
      if (
        data[q] > 60 &&
        data[q] > 1.9 * data[q + 1] &&
        data[q] > 2 * data[q + 2] &&
        data[q + 3] > 200
      ) {
        cut = y;
        break;
      }
    }
  }
  headCut[x] = cut;
}
const rawCut = [...headCut];
for (let x = 424; x < 602; x++)
  headCut[x] = rawCut.slice(x - 3, x + 4).sort((a, b) => a - b)[3];
const left = (y) =>
    lerp(y, [
      [450, 425],
      [530, 417],
      [560, 397],
      [710, 376],
      [750, 374],
    ]),
  right = (y) =>
    lerp(y, [
      [450, 609],
      [530, 638],
      [560, 653],
      [710, 675],
      [755, 674],
    ]),
  hem = (x) =>
    lerp(x, [
      [370, 735],
      [430, 746],
      [520, 755],
      [590, 752],
      [675, 736],
    ]),
  cuffL = (x) =>
    lerp(x, [
      [250, 734],
      [280, 741],
      [320, 746],
      [380, 747],
    ]),
  cuffR = (x) =>
    lerp(x, [
      [650, 750],
      [690, 751],
      [720, 746],
      [750, 735],
    ]);
function inside(x, y, points) {
  let c = false;
  for (let i = 0, j = points.length - 1; i < points.length; j = i++) {
    const a = points[i],
      b = points[j];
    if (
      a[1] > y !== b[1] > y &&
      x < ((b[0] - a[0]) * (y - a[1])) / (b[1] - a[1]) + a[0]
    )
      c = !c;
  }
  return c;
}
const handR = [
    [250, 730],
    [377, 741],
    [395, 768],
    [398, 794],
    [383, 809],
    [373, 832],
    [350, 850],
    [250, 850],
  ],
  handL = [
    [657, 744],
    [745, 736],
    [768, 847],
    [690, 850],
    [662, 832],
    [650, 807],
    [657, 778],
  ];
for (let y = 0; y < 1024; y++)
  for (let x = 0; x < 1024; x++) {
    const i = y * 1024 + x;
    let n;
    if (y < headCut[x]) n = "head";
    else if (
      (inside(x, y, handR) || (x < 368 && y < 854)) &&
      y > cuffL(x) &&
      y < 834 &&
      (y < 811 ||
        x <
          lerp(y, [
            [811, 390],
            [820, 376],
            [829, 364],
            [834, 364],
          ]))
    )
      n = "hand-r";
    else if (
      (inside(x, y, handL) || (x > 670 && y < 855)) &&
      y > cuffR(x) &&
      y < 835 &&
      x >= 663
    )
      n = "hand-l";
    else if (y >= 518 && y < 755 && x < left(y)) n = "sleeve-r";
    else if (y >= 518 && y < 755 && x > right(y)) n = "sleeve-l";
    else if (y <= hem(x) + 8) n = "torso";
    else if (y < 814) n = "pelvis";
    else
      n =
        x <
        lerp(y, [
          [814, 514],
          [930, 515],
          [1024, 520],
        ])
          ? "leg-r"
          : "leg-l";
    const q = i * 4;
    if (
      n.startsWith("hand") &&
      data[q] > 50 &&
      data[q] < 180 &&
      data[q + 1] > 45 &&
      data[q + 2] < 80
    )
      n = "pelvis";
    const k = ids.indexOf(n);
    masks[k][i] = 1;
    ownership[i] = k;
    let solid = data[i * 4 + 3] === 255;
    if (solid && x > 1 && x < 1022 && y > 1 && y < 1022) {
      for (const d of [-1025, -1024, -1023, -1, 1, 1023, 1024, 1025])
        if (data[(i + d) * 4 + 3] !== 255) solid = false;
    } else solid = false;
    interior[i] = solid ? 1 : 0;
  }
// Reassign disconnected ownership islands; no source alpha or color is removed.
const mainOwner = new Int16Array(1024 * 1024).fill(-1),
  islands = [];
for (let k = 0; k < ids.length; k++) {
  const seen = new Uint8Array(1024 * 1024),
    components = [];
  for (let seed = 0; seed < ownership.length; seed++) {
    if (seen[seed] || ownership[seed] !== k || data[seed * 4 + 3] < 32)
      continue;
    const pixels = [seed];
    seen[seed] = 1;
    for (let j = 0; j < pixels.length; j++) {
      const i = pixels[j],
        x = i % 1024,
        y = Math.floor(i / 1024);
      for (const [dx, dy] of [
        [-1, 0],
        [1, 0],
        [0, -1],
        [0, 1],
        [-1, -1],
        [1, -1],
        [-1, 1],
        [1, 1],
      ]) {
        const X = x + dx,
          Y = y + dy,
          q = Y * 1024 + X;
        if (
          X >= 0 &&
          X < 1024 &&
          Y >= 0 &&
          Y < 1024 &&
          !seen[q] &&
          ownership[q] === k &&
          data[q * 4 + 3] >= 32
        ) {
          seen[q] = 1;
          pixels.push(q);
        }
      }
    }
    components.push(pixels);
  }
  components.sort((a, b) => b.length - a.length);
  for (const i of components[0] ?? []) mainOwner[i] = k;
  for (const c of components.slice(1)) islands.push({ k, pixels: c });
}
let reassigned = 0;
for (const island of islands)
  for (const i of island.pixels) {
    const x = i % 1024,
      y = Math.floor(i / 1024);
    let found = -1;
    for (let radius = 1; radius < 100 && found < 0; radius++) {
      for (let d = -radius; d <= radius && found < 0; d++)
        for (const [dx, dy] of [
          [d, -radius],
          [d, radius],
          [-radius, d],
          [radius, d],
        ]) {
          const X = x + dx,
            Y = y + dy,
            q = Y * 1024 + X;
          if (X >= 0 && X < 1024 && Y >= 0 && Y < 1024 && mainOwner[q] >= 0) {
            found = mainOwner[q];
            break;
          }
        }
    }
    if (found >= 0) {
      ownership[i] = found;
      reassigned++;
    }
  }
for (let k = 0; k < ids.length; k++)
  for (let i = 0; i < ownership.length; i++)
    masks[k][i] = ownership[i] === k ? 1 : 0;
const circles = [
  ["torso", "sleeve-r", 391, 529, 42],
  ["torso", "sleeve-l", 650, 531, 41],
  ["pelvis", "leg-r", 434, 805, 48],
  ["pelvis", "leg-l", 591, 805, 46],
];
for (let y = 787; y < 839; y++)
  for (let x = 350; x < 680; x++) {
    const i = y * 1024 + x,
      k = ownership[i];
    if (interior[i] && ["pelvis", "leg-r", "leg-l"].includes(ids[k])) {
      masks[ids.indexOf("pelvis")][i] = 1;
      masks[ids.indexOf(x < 514 ? "leg-r" : "leg-l")][i] = 1;
    }
  }

for (const [a, b, cx, cy, r] of circles)
  for (let y = Math.floor(cy - r); y <= cy + r; y++)
    for (let x = Math.floor(cx - r); x <= cx + r; x++) {
      const i = y * 1024 + x;
      if (
        (x - cx) ** 2 + (y - cy) ** 2 <= r * r &&
        interior[i] &&
        (ownership[i] === ids.indexOf(a) || ownership[i] === ids.indexOf(b))
      ) {
        masks[ids.indexOf(a)][i] = 1;
        masks[ids.indexOf(b)][i] = 1;
      }
    }
// Each side retains the original black inner-sleeve contour, concealed in overlap at rest.
for (let y = 560; y < 741; y++)
  for (const [arm, cx] of [
    ["sleeve-r", left(y)],
    ["sleeve-l", right(y)],
  ])
    for (let x = Math.floor(cx - 9); x <= cx + 9; x++) {
      const i = y * 1024 + x,
        q = i * 4;
      if (interior[i] && data[q] < 60 && data[q + 1] < 50 && data[q + 2] < 40) {
        masks[ids.indexOf(arm)][i] = 1;
        masks[ids.indexOf("torso")][i] = 1;
      }
    }
function path(mask) {
  let d = "";
  for (let y = 0; y < 1024; y++) {
    let x = 0;
    while (x < 1024) {
      while (x < 1024 && !mask[y * 1024 + x]) x++;
      const a = x;
      while (x < 1024 && mask[y * 1024 + x]) x++;
      if (x > a) d += `M${a} ${y}h${x - a}v1H${a}z`;
    }
  }
  return d;
}
const spec = {
  pelvis: {
    parent: null,
    pivot: [520, 782],
    order: 0,
    hidden:
      '<path d="M375 733Q369 785 369 842L489 842L515 805L548 842L657 842L657 733Z" fill="#937136"/><path d="M375 737Q369 785 369 842L393 842L411 746Z" fill="#684f1a"/><path d="M375 737Q369 785 369 842M657 737L657 842" fill="none" stroke="#170f04" stroke-width="10"/>',
  },
  torso: { parent: "pelvis", pivot: [520, 744], order: 8 },
  head: {
    parent: "torso",
    pivot: [520, 500],
    order: 7,
    hidden: '<ellipse cx="520" cy="480" rx="72" ry="35" fill="#d69960"/>',
  },
  "sleeve-r": {
    parent: "torso",
    pivot: [391, 529],
    order: 5,
    hidden:
      '<ellipse cx="380" cy="533" rx="49" ry="46" fill="#c82b1d" stroke="#170f04" stroke-width="10"/>',
  },
  "sleeve-l": {
    parent: "torso",
    pivot: [650, 531],
    order: 6,
    hidden:
      '<ellipse cx="641" cy="548" rx="36" ry="38" fill="#c82b1d" stroke="#170f04" stroke-width="10"/>',
  },
  "hand-r": {
    parent: "sleeve-r",
    pivot: [327, 741],
    order: 3,
    hidden:
      '<ellipse cx="325" cy="747" rx="49" ry="37" fill="#f3b66b" stroke="#170f04" stroke-width="8"/>',
  },
  "hand-l": {
    parent: "sleeve-l",
    pivot: [698, 747],
    order: 4,
    hidden:
      '<ellipse cx="700" cy="749" rx="39" ry="34" fill="#edb270" stroke="#170f04" stroke-width="8"/>',
  },
  "leg-r": { parent: "pelvis", pivot: [434, 805], order: 1 },
  "leg-l": { parent: "pelvis", pivot: [591, 805], order: 2 },
};
const parts = ids.map((id, k) => {
  let x0 = 1024,
    y0 = 1024,
    x1 = 0,
    y1 = 0,
    count = 0;
  for (let y = 0; y < 1024; y++)
    for (let x = 0; x < 1024; x++)
      if (masks[k][y * 1024 + x] && data[(y * 1024 + x) * 4 + 3]) {
        x0 = Math.min(x0, x);
        y0 = Math.min(y0, y);
        x1 = Math.max(x1, x + 1);
        y1 = Math.max(y1, y + 1);
        count++;
      }
  const hiddenMask = new Uint8Array(interior.length);
  for (let i = 0; i < interior.length; i++)
    hiddenMask[i] =
      interior[i] &&
      (spec[ids[ownership[i]]].order >= spec[id].order || masks[k][i])
        ? 1
        : 0;
  return {
    id,
    ...spec[id],
    bounds: [x0, y0, x1, y1],
    sourcePixels: count,
    path: path(masks[k]),
    hiddenPath: id.startsWith("hand") ? path(hiddenMask) : "M0 0H1024V1024H0Z",
    file: "parts/" + id + ".svg",
    hiddenProvenance: spec[id].hidden
      ? "Authored SVG continuation behind observed paint; independent derived paper backing"
      : "Overlapping observed canonical material only",
  };
});
const kit = {
  schema: "canonical-cutout/1",
  character: "profrod",
  created: new Date().toISOString(),
  source: {
    file: "reference.png",
    sha256: createHash("sha256").update(png).digest("hex"),
    width: 1024,
    height: 1024,
    data: "data:image/png;base64," + png.toString("base64"),
  },
  paintSource: {
    data: "data:image/png;base64," + paintedSource.toString("base64"),
    sha256: createHash("sha256").update(paintedSource).digest("hex"),
    derivation:
      "Exterior connected cream and purple fringe removed; observed interior paint retained",
    removedFringePixels: fringePixels,
  },
  interiorPath: path(interior),
  parts,
  blink:
    '<g data-expression="blink"><path d="M463 272C460 216 528 218 529 271C530 312 464 313 463 272Z" fill="#f4b76d"/><path d="M472 268Q491 289 513 268" fill="none" stroke="#110d04" stroke-width="7" stroke-linecap="round"/><path d="M583 270C578 203 648 205 647 270C646 310 584 311 583 270Z" fill="#f4b76d"/><path d="M598 266Q616 284 633 266" fill="none" stroke="#110d04" stroke-width="7" stroke-linecap="round"/></g>',
  contract: {
    neutral:
      "Observed canonical paint, completed concealed surfaces and new paper backing. Rest differences are measured; pixel identity is not claimed.",
    motion: "Authored planar pose envelope, uncalibrated hidden anatomy.",
    layerOrder:
      "Fixed; hands remain behind cuffs; torso conceals shoulder overlap.",
    cutout:
      "Whole-pose sampling at 6Hz with held poses and short stepped transitions.",
  },
};
// Bake the native SVG clips once; transformed textures avoid scanline edge cracks.
for (const p of parts) {
  for (const hidden of [false, true]) {
    const svg = sceneSVG(kit, 0, "cutout", {
        pose: 0,
        transparent: true,
        only: p.id,
        hidden,
      }),
      file = await sharp(Buffer.from(svg)).png().toBuffer();
    const { data: d } = await sharp(file)
      .ensureAlpha()
      .raw()
      .toBuffer({ resolveWithObject: true });
    let x0 = 1024,
      y0 = 1024,
      x1 = 0,
      y1 = 0;
    for (let y = 0; y < 1024; y++)
      for (let x = 0; x < 1024; x++)
        if (d[(y * 1024 + x) * 4 + 3]) {
          x0 = Math.min(x0, x);
          y0 = Math.min(y0, y);
          x1 = Math.max(x1, x + 1);
          y1 = Math.max(y1, y + 1);
        }
    let completed = file;
    if (hidden) {
      p.paintTexture = {
        x: 0,
        y: 0,
        width: 1024,
        height: 1024,
        data: "data:image/png;base64," + file.toString("base64"),
      };
      const alphaImage = await sharp(file).extractChannel(3).png().toBuffer();
      const alpha = await sharp(alphaImage).erode(9).blur(0.5).png().toBuffer();
      const paper = await sharp({
        create: {
          width: 1024,
          height: 1024,
          channels: 3,
          background: "#f0eadb",
        },
      })
        .joinChannel(alpha)
        .png()
        .toBuffer();
      completed = await sharp(paper)
        .composite([{ input: file }])
        .png()
        .toBuffer();
      x0 = Math.max(0, x0 - 12);
      y0 = Math.max(0, y0 - 12);
      x1 = Math.min(1024, x1 + 12);
      y1 = Math.min(1024, y1 + 12);
    }
    const image = await sharp(completed)
        .extract({ left: x0, top: y0, width: x1 - x0, height: y1 - y0 })
        .png()
        .toBuffer(),
      texture = {
        x: x0,
        y: y0,
        width: x1 - x0,
        height: y1 - y0,
        data: "data:image/png;base64," + image.toString("base64"),
        sha256: createHash("sha256").update(image).digest("hex"),
      };
    if (hidden) {
      p.texture = texture;
      p.bounds = [x0, y0, x1, y1];
    } else p.observedTexture = texture;
  }
}
kit.motionEnvelope = {
  head: [-3, 3],
  torso: [-2, 2],
  sleeveRight: [-8, 26],
  sleeveLeft: [-28, 5],
  wristRight: [-8, 0],
  wristLeft: [0, 8],
  legRight: [0, 2],
  legLeft: [-4, 0],
};
kit.ownershipRepair = {
  reassignedPixels: reassigned,
  islands: islands.length,
  canonicalFileChanged: false,
};
await writeFile(out + "/reference.png", png, { flag: "wx" });
await writeFile(out + "/kit.json", JSON.stringify(kit) + "\n", { flag: "wx" });
await writeFile(out + "/ownership.bin", ownership, { flag: "wx" });
for (const p of parts) {
  await writeFile(out + "/" + p.file, spriteSVG(kit, p), { flag: "wx" });
  await sharp(Buffer.from(spriteSVG(kit, p)))
    .png()
    .toFile(out + "/parts/" + p.id + ".png");
}
for (let i = 0; i < 5; i++) {
  const svg = sceneSVG(kit, 0, "cutout", { pose: i, transparent: false });
  await writeFile(out + "/pose-" + i + ".svg", svg, { flag: "wx" });
  await sharp(Buffer.from(svg))
    .png()
    .toFile(out + "/pose-" + i + ".png");
}
await sharp(
  Buffer.from(
    sceneSVG(kit, 0, "cutout", { pose: 1, blink: true, transparent: true }),
  ),
)
  .png()
  .toFile(out + "/blink.png");
console.log(
  JSON.stringify({
    out,
    parts: parts.map((p) => ({
      id: p.id,
      bounds: p.bounds,
      pixels: p.sourcePixels,
    })),
    source: kit.source.sha256,
  }),
);
