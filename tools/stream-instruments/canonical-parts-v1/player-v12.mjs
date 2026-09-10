// PROVES: One connected transform graph drives native frames and browser playback.
// PAID-FAILURE: Independent transforms and swapping layer order broke cuffs and hid the neck in articulated-production SOW73.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
export const identity = () => [1, 0, 0, 1, 0, 0];
export function multiply(a, b) {
  return [
    a[0] * b[0] + a[2] * b[1],
    a[1] * b[0] + a[3] * b[1],
    a[0] * b[2] + a[2] * b[3],
    a[1] * b[2] + a[3] * b[3],
    a[0] * b[4] + a[2] * b[5] + a[4],
    a[1] * b[4] + a[3] * b[5] + a[5],
  ];
}
export function point(m, p) {
  return [m[0] * p[0] + m[2] * p[1] + m[4], m[1] * p[0] + m[3] * p[1] + m[5]];
}
export function rotateAround(p, degrees) {
  const a = (degrees * Math.PI) / 180,
    c = Math.cos(a),
    s = Math.sin(a);
  return [c, s, -s, c, p[0] - c * p[0] + s * p[1], p[1] - s * p[0] - c * p[1]];
}
export const rest = {
  torso: 0,
  head: 0,
  "sleeve-r": 0,
  "sleeve-l": 0,
  "hand-r": 0,
  "hand-l": 0,
  "leg-r": 0,
  "leg-l": 0,
};
export const poses = [
  { name: "Rest", angles: { ...rest } },
  {
    name: "Explain",
    angles: {
      ...rest,
      torso: -2,
      head: 3,
      "sleeve-l": -28,
      "hand-l": 8,
      "sleeve-r": 5,
    },
  },
  {
    name: "Gesture",
    angles: {
      ...rest,
      torso: 2,
      head: -3,
      "sleeve-r": 26,
      "hand-r": -8,
      "sleeve-l": -8,
    },
  },
  {
    name: "Both hands",
    angles: {
      ...rest,
      head: 2,
      "sleeve-r": 16,
      "sleeve-l": -16,
      "hand-r": -5,
      "hand-l": 5,
    },
  },
  {
    name: "Step",
    angles: {
      ...rest,
      torso: -1,
      head: 1,
      "sleeve-r": 4,
      "sleeve-l": -4,
      "leg-l": -4,
      "leg-r": 2,
    },
  },
];
const keys = [
  { t: 0, p: 0 },
  { t: 0.8, p: 0 },
  { t: 1.3, p: 1 },
  { t: 2.3, p: 1 },
  { t: 2.8, p: 2 },
  { t: 3.8, p: 2 },
  { t: 4.3, p: 3 },
  { t: 5.3, p: 3 },
  { t: 5.8, p: 4 },
  { t: 6.3, p: 4 },
  { t: 6.8, p: 0 },
  { t: 8, p: 0 },
];
export function sample(time = 0, style = "cutout", fixedPose = null) {
  if (fixedPose !== null) return { ...poses[fixedPose], blink: false };
  let t = Math.max(0, Math.min(8, time));
  if (style === "cutout") t = Math.floor(t * 6 + 1e-8) / 6;
  let i = keys.findIndex(
    (k, j) => j < keys.length - 1 && t >= k.t && t < keys[j + 1].t,
  );
  if (i < 0) i = keys.length - 2;
  const a = keys[i],
    b = keys[i + 1],
    u0 = Math.min(1, (t - a.t) / (b.t - a.t)),
    u = u0 * u0 * (3 - 2 * u0),
    angles = {};
  for (const n of Object.keys(rest))
    angles[n] =
      poses[a.p].angles[n] + u * (poses[b.p].angles[n] - poses[a.p].angles[n]);
  return {
    name: poses[b.p].name,
    angles,
    blink: (t >= 1.9 && t < 2.1) || (t >= 4.9 && t < 5.1),
  };
}
export function resolve(kit, time = 0, style = "cutout", options = {}) {
  const pose = options.angles
    ? { angles: { ...rest, ...options.angles }, name: "Custom", blink: false }
    : sample(time, style, options.pose ?? null);
  if (options.blink !== undefined) pose.blink = options.blink;
  const nodes = [],
    map = {};
  for (const p of kit.parts) {
    const parent = p.parent ? map[p.parent] : null;
    if (p.parent && !parent) throw Error("Unresolved parent " + p.parent);
    const local = rotateAround(p.pivot, pose.angles[p.id] ?? 0),
      matrix = multiply(parent?.matrix ?? identity(), local),
      n = { part: p, matrix, anchor: point(matrix, p.pivot) };
    nodes.push(n);
    map[p.id] = n;
  }
  return { nodes, pose };
}
const esc = (s) =>
  String(s)
    .replaceAll("&", "&amp;")
    .replaceAll('"', "&quot;")
    .replaceAll("<", "&lt;");
export function partBody(kit, p, { hidden = true, blink = false } = {}) {
  const texture = hidden ? (p.paintTexture ?? p.texture) : p.observedTexture;
  if (texture)
    return (
      `<image href="${texture.data}" x="${texture.x}" y="${texture.y}" width="${texture.width}" height="${texture.height}"/>` +
      (blink && p.id === "head" ? kit.blink : "")
    );
  let s = hidden
    ? `<g clip-path="url(#hidden-${esc(p.id)})">${p.hidden ?? ""}</g>`
    : "";
  s += `<use href="#source" clip-path="url(#clip-${esc(p.id)})"/>`;
  if (blink && p.id === "head") s += kit.blink;
  return s;
}
export function definitions(kit) {
  if (kit.parts.every((p) => p.paintTexture && p.observedTexture)) return "";
  return `<defs><image id="source" href="${esc(kit.paintSource?.data ?? kit.source.data)}" x="0" y="0" width="1024" height="1024"/><clipPath id="interior"><path d="${kit.interiorPath}" shape-rendering="crispEdges"/></clipPath>${kit.parts.map((p) => `<clipPath id="clip-${esc(p.id)}"><path d="${p.path}" shape-rendering="crispEdges"/></clipPath><clipPath id="hidden-${esc(p.id)}"><path d="${p.hiddenPath ?? kit.interiorPath}" shape-rendering="crispEdges"/></clipPath>`).join("")}</defs>`;
}
export function sceneSVG(kit, time = 0, style = "cutout", options = {}) {
  const { nodes, pose } = resolve(kit, time, style, options);
  let body = options.transparent
    ? ""
    : '<rect width="1024" height="1024" fill="#f4f0e7"/>';
  if (!options.transparent)
    body +=
      '<ellipse cx="525" cy="1001" rx="190" ry="7" fill="#55513e" opacity=".12"/>';
  for (const n of [...nodes].sort((a, b) => a.part.order - b.part.order)) {
    if (options.only && options.only !== n.part.id) continue;
    if (options.hidden !== false && n.part.texture && n.part.paintTexture) {
      const t = n.part.texture;
      body += `<g data-backing="${n.part.id}" transform="matrix(${n.matrix.join(" ")})"><image href="${t.data}" x="${t.x}" y="${t.y}" width="${t.width}" height="${t.height}"/></g>`;
    }
  }
  for (const n of [...nodes].sort((a, b) => a.part.order - b.part.order)) {
    if (options.only && options.only !== n.part.id) continue;
    body += `<g data-part="${n.part.id}" transform="matrix(${n.matrix.join(" ")})">${partBody(kit, n.part, { hidden: options.hidden !== false, blink: pose.blink })}</g>`;
    if (options.joints)
      body += `<circle cx="${n.anchor[0]}" cy="${n.anchor[1]}" r="4" fill="#167a83" stroke="white" stroke-width="2"/>`;
  }
  return `<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">${definitions(kit)}${body}</svg>`;
}
export function spriteSVG(kit, p, { hidden = true } = {}) {
  const b = p.bounds,
    pad = 4;
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${b[2] - b[0] + pad * 2}" height="${b[3] - b[1] + pad * 2}" viewBox="${b[0] - pad} ${b[1] - pad} ${b[2] - b[0] + pad * 2} ${b[3] - b[1] + pad * 2}">${definitions(kit)}${hidden && p.texture ? `<image href="${p.texture.data}" x="${p.texture.x}" y="${p.texture.y}" width="${p.texture.width}" height="${p.texture.height}"/>` : partBody(kit, p, { hidden })}</svg>`;
}
