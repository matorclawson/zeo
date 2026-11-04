import nativeFS, {writeFileSync} from 'node:fs';
// packages/studio/tests/unit/postiz-watcher.test.ts
//
// The chokidar directory watcher (D2-B, commit 3b). The correctness-
// critical logic (validate, completeness) is already proven pure and
// deterministic elsewhere (postiz-manifest.test.ts, postiz-completeness.
// test.ts) — this test exercises the THIN plumbing layer: does dropping a
// real manifest file into a real tmpdir actually produce a 'ready' event
// with the right folder + manifest, does an incomplete drop produce
// 'error' instead, and does the ASK1 write-stability rider actually wait
// for the manifest to stop changing before reading it.
//
// House pattern (watcher.test.ts): real filesystem, waitForX helper with a
// generous timeout, settleMs kept small so the suite stays fast.
// Wait for chokidar startup before writing: a short event timeout cannot
// compensate for a write racing the initial directory scan on macOS.

import { describe, it, expect, beforeEach, afterEach, afterAll, vi } from "vitest";
import { EventEmitter } from "node:events";
import chokidar from "chokidar";
import { promises as fs, mkdtempSync } from "node:fs";
import path from "node:path";
import os from "node:os";
import {
  PostizWatcher,
  MANIFEST_FILENAME,
  type DayFolderReadyEvent,
  type DayFolderErrorEvent,
} from "@sa/studio";

let inboundRoot: string;
let watcher: PostizWatcher | null;

beforeEach(() => {
  inboundRoot = mkdtempSync(path.join(os.tmpdir(), "postiz-watcher-"));
  watcher = null;
});

afterEach(async () => {
  await watcher?.stop();
  await fs.rm(inboundRoot, { recursive: true, force: true });
});

const SETTLE_MS = 60; // small + deterministic, mirrors house pattern (20-80ms across the suite)

// Fixture literals — named so each assertion says what it means rather
// than repeating a magic string (mirrors postiz-completeness.test.ts).
const DAY_1 = "2026-08-17";
const DAY_2 = "2026-08-18";
const CLIP_1 = "clip-01.mp4";
const MISSING_VIDEO = "missing-video";
const COMPLETE_VIDEO = "complete-video";

describe("PostizWatcher — one-shot reconciliation without file notifications", () => {
  it("coalesces duplicate revision outcomes but revalidates completeness and real re-drops", async () => {
    const folder = path.join(inboundRoot, DAY_1);
    const manifestPath = path.join(folder, MANIFEST_FILENAME);
    const clipPath = path.join(folder, CLIP_1);
    await fs.mkdir(folder, { recursive: true });
    await fs.writeFile(clipPath, COMPLETE_VIDEO);
    await fs.writeFile(manifestPath, manifestJson());
    const silent = Object.assign(new EventEmitter(), {
      close: () => Promise.resolve(),
    });
    const watch = vi
      .spyOn(chokidar, "watch")
      .mockReturnValue(silent as unknown as ReturnType<typeof chokidar.watch>);
    try {
      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      const outcomes: string[] = [];
      watcher.on("ready", () => outcomes.push("ready"));
      watcher.on("error", () => outcomes.push("error"));
      watcher.start();
      // Drive the actual asynchronous trigger to completion without depending
      // on a native callback or a sleep to tell us that a duplicate was handled.
      const trigger = (
        watcher as unknown as {
          handleManifestAppeared: (file: string) => Promise<void>;
        }
      ).handleManifestAppeared.bind(watcher);
      await trigger(manifestPath);
      await trigger(manifestPath);
      expect(outcomes).toEqual(["ready"]);

      // Same manifest revision, changed dependent files: validation still runs.
      await fs.unlink(clipPath);
      await trigger(manifestPath);
      await trigger(manifestPath);
      expect(outcomes).toEqual(["ready", "error"]);
      await fs.writeFile(clipPath, "recovered-video");
      await trigger(manifestPath);
      expect(outcomes).toEqual(["ready", "error", "ready"]);

      // Identical bytes at a genuinely replaced inode are a new re-drop.
      const replacement = path.join(folder, "replacement.json");
      await fs.writeFile(replacement, manifestJson());
      await fs.rename(replacement, manifestPath);
      await trigger(manifestPath);
      expect(outcomes).toEqual(["ready", "error", "ready", "ready"]);
      await watcher.stop();
      watcher.start();
      await trigger(manifestPath);
      expect(outcomes).toEqual(["ready", "error", "ready", "ready", "ready"]);
    } finally {
      await watcher?.stop();
      watcher = null;
      watch.mockRestore();
    }
  });

  it.each([
    { notification: "ready", content: "valid", outcome: "ready" },
    { notification: "ready", content: MISSING_VIDEO, outcome: "error" },
    { notification: "ready", content: "malformed", outcome: "error" },
    { notification: "addDir", content: "valid", outcome: "ready" },
    { notification: "addDir", content: MISSING_VIDEO, outcome: "error" },
    { notification: "addDir", content: "malformed", outcome: "error" },
  ] as const)(
    "$notification reconciles $content through validation",
    async ({ notification, content, outcome }) => {
      const folder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(folder, { recursive: true });
      if (content !== MISSING_VIDEO) {
        await fs.writeFile(path.join(folder, CLIP_1), COMPLETE_VIDEO);
      }
      await fs.writeFile(
        path.join(folder, MANIFEST_FILENAME),
        content === "malformed" ? "not valid JSON" : manifestJson(),
      );
      // No file add/change/unlink callback is delivered by this controlled backend.
      const silent = Object.assign(new EventEmitter(), {
        close: () => Promise.resolve(),
      });
      const watch = vi
        .spyOn(chokidar, "watch")
        .mockReturnValue(
          silent as unknown as ReturnType<typeof chokidar.watch>,
        );
      try {
        watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
        const event = waitForEvent<DayFolderReadyEvent | DayFolderErrorEvent>(
          watcher,
          outcome,
        );
        watcher.start();
        silent.emit(notification, folder);
        const result = await event;
        expect(result.folder).toBe(folder);
        if ("manifest" in result) expect(result.manifest.date).toBe(DAY_1);
        else expect(result.err).toBeInstanceOf(Error);
      } finally {
        await watcher?.stop();
        watcher = null;
        watch.mockRestore();
      }
    },
  );
});

function manifestJson(overrides: Record<string, unknown> = {}): string {
  return JSON.stringify({
    manifestVersion: 1,
    date: DAY_1,
    brand: "sa",
    videos: [CLIP_1],
    channels: { x: { text: "hello", videoRefs: [CLIP_1] } },
    ...overrides,
  });
}

function waitForEvent<T>(
  emitter: PostizWatcher,
  event: "ready" | "error" | "watching",
  timeoutMs = 3000,
  phase: string = event,
): Promise<T> {
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => {
      reject(
        new Error(
          `postiz watcher: no '${event}' event within ${timeoutMs}ms (${phase})`,
        ),
      );
    }, timeoutMs);
    timer.unref?.();
    emitter.once(event, (payload: T) => {
      clearTimeout(timer);
      resolve(payload);
    });
  });
}

// Architect ans_71745fb9618685c2 (2026-11-04): native parent callbacks
// measured8.154s/8.234s on unchanged macOS source. This does not change
// initial-scan, deterministic validation, or mocked-backend deadlines.
// Evidence: postiz-recreation-observation.jsonl and postiz-canonical-root-observation.jsonl
// under /Volumes/ZeoWorkCS/zeo-evidence/ducktyper/thought-native-20261104/.
const NATIVE_CALLBACK_DEADLINE_MS = 15_000;
const NATIVE_CASE_BUDGET_MS = 19_000; // unchanged3s startup +15s callback + setup
function waitForNativeEvent<T>(
  emitter: PostizWatcher,
  event: "ready" | "error",
  phase: string = event,
): Promise<T> {
  return waitForEvent<T>(emitter, event, NATIVE_CALLBACK_DEADLINE_MS, phase);
}

describe("PostizWatcher — happy path", () => {
  it(
    "emits 'ready' with the folder + validated manifest once a complete drop settles",
    async () => {
      const dayFolder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(dayFolder, { recursive: true });
      await fs.writeFile(path.join(dayFolder, CLIP_1), "fake-video-bytes");

      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      const watching = waitForEvent<void>(watcher, "watching");
      watcher.start();
      await watching;
      const readyPromise = waitForNativeEvent<DayFolderReadyEvent>(
        watcher,
        "ready",
      );

      // Manifest written LAST (the producer's contract) — after the video.
      await fs.writeFile(
        path.join(dayFolder, MANIFEST_FILENAME),
        manifestJson(),
      );

      const evt = await readyPromise;
      expect(evt.folder).toBe(dayFolder);
      expect(evt.manifest.date).toBe(DAY_1);
      expect(evt.manifest.channels.x.text).toBe("hello");
    },
    NATIVE_CASE_BUDGET_MS,
  );
});

describe("PostizWatcher — initial scan", () => {
  it("still validates manifests present before watching starts", async () => {
    const dayFolder = path.join(inboundRoot, DAY_1);
    await fs.mkdir(dayFolder, { recursive: true });
    await fs.writeFile(path.join(dayFolder, CLIP_1), "bytes");
    await fs.writeFile(path.join(dayFolder, MANIFEST_FILENAME), manifestJson());

    watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
    const watching = waitForEvent<void>(watcher, "watching");
    const ready = waitForEvent<DayFolderReadyEvent>(watcher, "ready");
    watcher.start();
    await watching;
    expect((await ready).folder).toBe(dayFolder);
  });
});

describe("PostizWatcher — broken drop (Master 4.d)", () => {
  it(
    "emits 'error' naming the missing file when the manifest enumerates an absent video",
    async () => {
      const dayFolder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(dayFolder, { recursive: true });
      // clip-01.mp4 never arrives — manifest references it anyway.

      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      const watching = waitForEvent<void>(watcher, "watching");
      watcher.start();
      await watching;
      const errorPromise = waitForNativeEvent<DayFolderErrorEvent>(
        watcher,
        "error",
      );

      await fs.writeFile(
        path.join(dayFolder, MANIFEST_FILENAME),
        manifestJson(),
      );

      const evt = await errorPromise;
      expect(evt.folder).toBe(dayFolder);
      expect(evt.err.message).toMatch(/clip-01\.mp4/);
    },
    NATIVE_CASE_BUDGET_MS,
  );
});

describe("PostizWatcher — malformed manifest (fail-closed)", () => {
  it(
    "emits 'error' for an unknown manifestVersion, never 'ready'",
    async () => {
      const dayFolder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(dayFolder, { recursive: true });
      await fs.writeFile(path.join(dayFolder, CLIP_1), "bytes");

      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      const watching = waitForEvent<void>(watcher, "watching");
      watcher.start();
      await watching;
      const errorPromise = waitForNativeEvent<DayFolderErrorEvent>(
        watcher,
        "error",
      );

      await fs.writeFile(
        path.join(dayFolder, MANIFEST_FILENAME),
        manifestJson({ manifestVersion: 99 }),
      );

      const evt = await errorPromise;
      expect(evt.err.message).toMatch(/manifestVersion/);
    },
    NATIVE_CASE_BUDGET_MS,
  );
});

describe("PostizWatcher — ASK1 rider: manifest write-stability", () => {
  it(
    "waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)",
    async () => {
      const dayFolder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(dayFolder, { recursive: true });
      await fs.writeFile(path.join(dayFolder, CLIP_1), "bytes");

      watcher = new PostizWatcher(inboundRoot, { settleMs: 120 });
      const watching = waitForEvent<void>(watcher, "watching");
      watcher.start();
      await watching;
      const readyPromise = waitForNativeEvent<DayFolderReadyEvent>(
        watcher,
        "ready",
      );

      const manifestPath = path.join(dayFolder, MANIFEST_FILENAME);
      // Write a TRUNCATED/invalid manifest first (simulating a partial
      // write mid-copy), then complete it shortly after. If the watcher
      // read on first-byte-landed rather than settled, it would emit
      // 'error' for the truncated JSON before the real write ever lands.
      await fs.writeFile(manifestPath, '{"manifestVersion": 1, "date"');
      await new Promise((r) => setTimeout(r, 40));
      await fs.writeFile(manifestPath, manifestJson());

      const evt = await readyPromise;
      expect(evt.manifest.date).toBe(DAY_1);
    },
    NATIVE_CASE_BUDGET_MS,
  );
});

describe("PostizWatcher — independent folders", () => {
  it(
    "a broken drop in one folder does not block or affect a good drop in another",
    async () => {
      const goodFolder = path.join(inboundRoot, DAY_2);
      const badFolder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(goodFolder, { recursive: true });
      await fs.mkdir(badFolder, { recursive: true });
      await fs.writeFile(path.join(goodFolder, CLIP_1), "bytes");
      // bad folder's clip never arrives

      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      const watching = waitForEvent<void>(watcher, "watching");
      watcher.start();
      await watching;

      const readyPromise = waitForNativeEvent<DayFolderReadyEvent>(
        watcher,
        "ready",
      );
      const errorPromise = waitForNativeEvent<DayFolderErrorEvent>(
        watcher,
        "error",
      );

      trace("outcomes-armed",{readyMs:15000,errorMs:15000});
      await fs.writeFile(
        path.join(badFolder, MANIFEST_FILENAME),
        manifestJson({ date: DAY_1 }),
      );
      await fs.writeFile(
        path.join(goodFolder, MANIFEST_FILENAME),
        manifestJson({ date: DAY_2 }),
      );

      const [ready, error] = await Promise.all([readyPromise, errorPromise]).catch(error=>{trace("original-15s-failure",{error:String(error)});throw error;});
      expect(ready.folder).toBe(goodFolder);
      expect(error.folder).toBe(badFolder);
    },
    NATIVE_CASE_BUDGET_MS,
  );
});

describe("PostizWatcher — same-path replacement and re-drop", () => {
  it("revalidates atomic replacements, invalidates removal, and accepts a complete re-drop", async () => {
    const folder = path.join(inboundRoot, DAY_1);
    const manifestPath = path.join(folder, MANIFEST_FILENAME);
    await fs.mkdir(folder, { recursive: true });
    await fs.writeFile(path.join(folder, CLIP_1), COMPLETE_VIDEO);
    watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
    const watching = waitForEvent<void>(watcher, "watching");
    watcher.start();
    await watching;

    const first = waitForNativeEvent<DayFolderReadyEvent>(
      watcher,
      "ready",
      "initial-manifest",
    );
    await fs.writeFile(manifestPath, manifestJson());
    expect((await first).folder).toBe(folder);

    const invalid = waitForNativeEvent<DayFolderErrorEvent>(
      watcher,
      "error",
      "atomic-invalid-replacement",
    );
    const replacement = path.join(folder, "replacement.json");
    await fs.writeFile(replacement, "not valid JSON");
    await fs.rename(replacement, manifestPath);
    expect((await invalid).folder).toBe(folder);

    const recovered = waitForNativeEvent<DayFolderReadyEvent>(
      watcher,
      "ready",
      "atomic-valid-replacement",
    );
    await fs.writeFile(replacement, manifestJson());
    await fs.rename(replacement, manifestPath);
    expect((await recovered).manifest.date).toBe(DAY_1);

    const removed = waitForNativeEvent<DayFolderErrorEvent>(
      watcher,
      "error",
      "manifest-unlink",
    );
    await fs.unlink(manifestPath);
    expect((await removed).folder).toBe(folder);

    const redropped = waitForNativeEvent<DayFolderReadyEvent>(
      watcher,
      "ready",
      "manifest-recreation",
    );
    await fs.writeFile(manifestPath, manifestJson());
    expect((await redropped).folder).toBe(folder);

    const quickRedrop = waitForNativeEvent<DayFolderReadyEvent>(
      watcher,
      "ready",
      "quick-unlink-readd",
    );
    await fs.unlink(manifestPath);
    await fs.writeFile(manifestPath, manifestJson());
    expect((await quickRedrop).folder).toBe(folder);
    // Six native transitions at15s plus the unchanged3s startup, with setup.
  }, 94_000);
});

describe("native callback deadline remains bounded", () => {
  it.each([
    { phase: "complete-drop", event: "ready" },
    { phase: "missing-file", event: "error" },
    { phase: "malformed-version", event: "error" },
    { phase: "write-stability", event: "ready" },
    { phase: "independent-good-folder", event: "ready" },
    { phase: "independent-broken-folder", event: "error" },
    { phase: "initial-manifest", event: "ready" },
    { phase: "atomic-invalid-replacement", event: "error" },
    { phase: "atomic-valid-replacement", event: "ready" },
    { phase: "manifest-unlink", event: "error" },
    { phase: "manifest-recreation", event: "ready" },
    { phase: "quick-unlink-readd", event: "ready" },
  ] as const)(
    "$phase rejects its backend outcome after15s",
    async ({ phase, event }) => {
      const folder = path.join(inboundRoot, DAY_1);
      await fs.mkdir(folder, { recursive: true });
      watcher = new PostizWatcher(inboundRoot, { settleMs: SETTLE_MS });
      vi.useFakeTimers();
      try {
        const outcome = waitForNativeEvent<unknown>(watcher, event, phase);
        const failed = expect(outcome).rejects.toThrow(
          `no '${event}' event within 15000ms`,
        );
        await vi.advanceTimersByTimeAsync(15_001);
        await fs.writeFile(
          path.join(folder, MANIFEST_FILENAME),
          manifestJson(),
        );
        // A valid late backend result cannot turn an expired wait into PASS.
        watcher.emit(
          event,
          event === "ready"
            ? { folder, manifest: JSON.parse(manifestJson()) }
            : { folder, err: new Error("late broken drop") },
        );
        await failed;
        expect(watcher.listenerCount(event)).toBe(0);
      } finally {
        vi.useRealTimers();
      }
    },
  );
});

// PROPOSED bounded observation only; no extra watcher/timer/reads/retries.
const traceRows: unknown[]=[];let droppedRows=0;let traceStart=0;let traceTest="";let traceActive=false;
function trace(phase:string,details:Record<string,unknown>={}) {
 if(!traceActive)return;
 if(traceRows.length>=5000){droppedRows++;return;}
 traceRows.push({ms:performance.now()-traceStart,utc:new Date().toISOString(),test:traceTest,phase,elu:performance.eventLoopUtilization(),...details});
}
beforeEach(()=>{
 traceStart=performance.now();traceTest=expect.getState().currentTestName??"";
 traceActive=traceTest.includes("independent folders");if(!traceActive)return;
 trace("case",{root:inboundRoot,node:process.version});
 const realNativeWatch=nativeFS.watch;
 vi.spyOn(nativeFS,"watch").mockImplementation(function(this:any,...args:any[]){
  const callbackIndex=args.findLastIndex(a=>typeof a==="function");
  if(callbackIndex>=0){const callback=args[callbackIndex];args[callbackIndex]=function(this:any,...event:any[]){trace("native-fs-watch-callback",{watchedPath:String(args[0]),event:event.map(String)});return callback.apply(this,event);};}
  return realNativeWatch.apply(this,args as any);
 });
 const realWatch=chokidar.watch.bind(chokidar);
 vi.spyOn(chokidar,"watch").mockImplementation((...args:any[])=>{
  trace("watch-called",{paths:args[0],options:args[1]});const w=realWatch(...args as [any,any]);
  w.on("raw",(event:string,file:string,details:unknown)=>trace("chokidar-raw",{event,file,details}));
  w.on("all",(event:string,file:string)=>trace("normalized",{event,file}));w.on("ready",()=>trace("backend-ready"));return w;
 });
 const proto=PostizWatcher.prototype as any;const realHandle=proto.handleManifestAppeared;
 vi.spyOn(proto,"handleManifestAppeared").mockImplementation(function(this:any,file:any){
  trace("handler-enter",{file,inFlight:[...this.inFlight],pending:[...this.pending]});const promise=realHandle.call(this,file);
  promise.then(()=>trace("handler-settled",{file,inFlight:[...this.inFlight],pending:[...this.pending]}),(error:any)=>trace("handler-rejected",{file,error:String(error)}));return promise;
 });
 const realShouldEmit=proto.shouldEmitOutcome;
 vi.spyOn(proto,"shouldEmitOutcome").mockImplementation(function(this:any,...args:any[]){const result=realShouldEmit.apply(this,args);trace("outcome-decision",{file:args[0],outcome:args[2],result,pending:[...this.pending]});return result;});
 const realEmit=proto.emit;
 vi.spyOn(proto,"emit").mockImplementation(function(this:any,event:any,...args:any[]){if(["watching","ready","error"].includes(event))trace("public-"+event,{folder:args[0]?.folder,error:args[0]?.err?.message});return realEmit.call(this,event,...args);});
 const realWrite=fs.writeFile.bind(fs);
 vi.spyOn(fs,"writeFile").mockImplementation((...args:any[])=>{trace("write-begin",{file:String(args[0])});const promise=realWrite(...args as [any,any]);promise.then(()=>trace("write-end",{file:String(args[0])}),error=>trace("write-failed",{file:String(args[0]),error:String(error)}));return promise;});
 const realReadDir=fs.readdir.bind(fs);
 vi.spyOn(fs,"readdir").mockImplementation((...args:any[])=>{trace("scan-enter",{file:String(args[0])});const promise=realReadDir(...args as [any]);promise.then(entries=>trace("scan-result",{file:String(args[0]),entries:entries.map((x:any)=>typeof x==="string"?x:x.name)}),error=>trace("scan-failed",{file:String(args[0]),error:String(error)}));return promise;});
});
afterEach(()=>{if(traceActive){trace("case-assertions-finished");vi.restoreAllMocks();traceActive=false;}});
afterAll(()=>{writeFileSync(process.env.TASK_POSTIZ_TRACE_FILE!,traceRows.map(x=>JSON.stringify(x)).join("\n")+"\n"+JSON.stringify({phase:"trace-summary",rows:traceRows.length,droppedRows})+"\n");});
