**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

# Paper performance for DuckTyper: three noclip implementations and an actionable IR proposal

This is the complete second revision of the Paper Mario recon for external reviewers.
It incorporates the operator's local noclip checkout, preserves the prior material-design
research below, and includes operative source, probe and receipt records in this one file.
The local checkout was clean on `main` at
`6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6`, the same noclip commit cited in v1.
New coverage is broader code inspection and executed method probes, not an upstream update.

## The decision we want reviewed

DuckTyper characters should act like believable flat paper stickers. Recommend a shared
paper-performance contract with multiple representations: articulated cutouts, whole-pose
cel drawings, and combinations of the two. Select representation per action and character
using declared capabilities. Avoid making fully separated limbs a requirement for every
pose, or making continuous cloth/wing deformation a prerequisite for paper acting.

The operator's idea of visibly assembled pieces remains a strong testable art direction.
Its joints and borders must be deliberately authored. The source evidence supports hybrid
representations; it does not prove that Nintendo universally exposes separate limb seams.
This is an additive refinement of the existing Bible representation union and discontinuous
style provisions, not permission to drop facial, prop, contact or Runtime obligations.

## What each local directory contributes

| Local directory | Verified evidence | What it does not establish |
|---|---|---|
| `src/PaperMario64` | `scenes.ts:326–357` loads map geometry, textures, background and event data. `GetNpcAnimation` at237 writes constant zero. | A directory named after the game is not proof of a working character animator. Continue using the separately inspected pmret sprite interpreter for N64 component evidence. |
| `src/PaperMarioTTYD` | `AnimGroup.ts` contains image/visibility updates, transforms, pivots, hierarchy and vertex animation. The scene cache reaches an actual save-block object through `evt.ts:1284`, `render.ts:488` and the animation/texture archive fetch at `AnimGroup.ts:1023`. | That traced invocation is a save block, not a reproduced Mario performance. No complete cast pipeline or exact retail exposure rate is certified. |
| `src/PaperMarioTheOrigamiKing` | `scenes.ts:339` resolves NPC types to BFRES models and textures; model configuration selects skeletal, visibility and texture-pattern animation; rendering invokes the selected controls. | Viewer defaults and partial reverse engineering are not Nintendo's authoring source or a specification for our renderer. Game assets and full viewer rendering were not exercised. |

`Scenes_SuperPaperMario.ts:53–56` also configures the shared animation cache and starts
map animations. Super Paper Mario lives under the TTYD directory here; three directory
names do not imply exactly three games or equivalent implementation coverage.

All noclip paths below are pinned to the commit above. The source annex includes the
referenced files so reviewers do not need access to our private repositories for this
proposal. Public upstream links remain available for provenance:
[N64 scenes](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMario64/scenes.ts#L237),
[TTYD object invocation](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/evt.ts#L1284),
[Origami NPC loading](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTheOrigamiKing/scenes.ts#L339).

## New lessons from The Origami King implementation

**Keep motion and drawing selection separate.** `OrigamiModelConfig` has independent
`fska`, `fbvs`, `texturePattern` and `shaderParam` selectors. The `P_MARF`, `P_MARI`,
`P_MARS` and `P_MART` entries combine the named `Pera01_Shape__Mt_Pera` shape with both
skeletal and texture-pattern animation. Other entries combine visibility and texture
animation. This demonstrates selected combinations in the viewer configuration, not a
proven limb count or semantic interpretation of every texture. We have not opened those
game textures. [Configuration](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTheOrigamiKing/model_config.ts#L269-L282).

**A paper appearance does not require only rigid rendering.** The shader handles zero/one
bone bindings and weighted combinations of two to four matrices; model data distinguishes
bind-adjusted and other matrices. This is capability evidence for a mixed system. It
neither requires skinning our stickers nor proves which retail character uses which path.
[Shader](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTheOrigamiKing/shader.ts#L153-L188),
[matrix preparation](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTheOrigamiKing/render_data.ts#L466-L479).

**Use explicit paper material rules.** The viewer heuristically classifies paper NPC
materials for transparent rendering (`render.ts:587–608`) and filters several material
names (`render_data.ts:396`). Some shader comments explicitly mark unknown behavior.
Our IR should declare edge/alpha treatment, stacking, masking and shadow policy, with
registration and provenance. Do not identify a paper part by its filename or copy a
viewer heuristic as a universal artistic rule. No authentic Nintendo paper shader or
complete fold model is claimed here.

## Executed timing evidence: learn from the limitations too

The attached instrument extracts the actual selected TypeScript methods with the installed
TypeScript parser, transpiles them and executes synthetic states. It does not reimplement
their bodies from memory. No GPU, game assets, class constructor or full renderer is used.

| Probe | Direct evaluation path | Intermediate path to the same target | Result |
|---|---|---|---|
| Origami `runBVS`, visibility key at frame1 | One 80 ms update reaches 2.4 and leaves visibility false | Two 40 ms updates reach2.4 and leave visibility true | An exact-frame event can be skipped. |
| Origami `runSKA` | One 50 ms update reaches 1.5 and samples 1.5 | 40 ms then 10 ms reaches 1.5 but retains sample 1.2 | Integer-frame cache can retain a different fractional sample. |
| TTYD `animReset` + `animUpdFrame` + `animUpd` | Request time 2 directly: image index 1, visible | Request 0, 0.5, 1, 2 or 2, 0.5, 2: same image and visibility | The tested reset/replay discrete cases do not depend on visitation history. Rewinding to 0.5 restores the initial state. |

These findings concern this viewer's methods with the included synthetic inputs. They are
not allegations about retail Nintendo game behavior. TTYD's positive probe does not
certify every channel, endpoint, loop, or full renderer. Origami's `FRAME_TIME=0.03` is an
inspected viewer conversion, not our measurement of a game's artistic drawing rate.

For DuckTyper, resolve discrete state from the authored revision and exact target time,
using a defined initial state and all applicable events or equivalent indexed snapshots.
Cache by every dependency plus exact time, not the last integer frame visited. Culling,
preview frame drops, seeking and distributed export must not change semantic results.
This strengthens our existing deterministic resolver contract; it is not a new requirement
to adopt noclip's stateful playback loop.

## Concrete enrichment of the IR proposal

These are conceptual obligations for the next implementation slice, not accepted new
fields in today's schema. The included DuckTyper source shows the current boundary.

| Concern | Contract to complete | Counterexample the elders can challenge |
|---|---|---|
| Representation | Declare whole-pose cel, articulated pieces or a combination, and supported controls per action | A cel-only action must not claim an independently editable wrist. |
| Visual state | Bind selected image hashes, visibility, attachment registration and unique ordered draw list as one exact-time transaction | A new hand image paired with the old pivot/order for one frame. |
| Exposure | Declare pose holds and interpolation independently from delivery fps, using exact rational source/destination time | A 12 fps drawing sequence exported at 30 fps must not shift the speech or gesture event. |
| Material | Declare rigid piece, approved bend/fold, internal seam, overlap coverage, outer border and facing policy | Optimizer improves a numerical score by rubberizing the paper or hiding a required part. |
| Pose registration | Name anchors/contact obligations for replacement drawings; any pose-specific registration is explicit | A changed grip drawing silently moves the staff or teleports its attachment point. |
| Arbitrary-time resolution | Initial state, event order, loop boundaries and target-time sampling are defined independent of prior calls | The two Origami probe paths produce different images at the same requested time. |
| Review | Resolve → render/evaluate → evidence → bounded edit → compare → freeze consume the same immutable state | A thumbnail passes while the delivered frame has a detached hand or altered identity. |

Complete discrete image/visibility/order tracks before claiming them implemented. The
present `TrackSchema` only admits translation, rotation and scale; prepared whole-cel
playback is a separate capability. Keep the existing full affine inheritance equations,
positive scale, static reflection, protected assertions, and exact event semantics.

Front/back paper turns should first be expressed through authored pose/representation
changes that the consumer can admit. A genuine out-of-plane fold is a separate geometric
capability; calling a 2D scale-to-zero animation a paper turn does not admit singular math.
Likewise, stylized pose jumps do not authorize silently dropping a required C1/contact
assertion. The authored action must declare which transitions and continuity requirements
apply, and authorized edits must preserve that protected contract.

## Asset and animation experiment for our cast

1. Inventory complete pieces and replacement poses from each canonical character. Record
   source grid, scale, pivots, overlap tabs and semantic anchors. Keep visible canonical
   pixel ownership distinct from hidden completion and newly authored paper-edge design.
2. For each articulated candidate, compare concealed overlap with deliberately visible
   construction using the same action, key poses and exposure times. Then vary timing
   with construction fixed. Evaluate Mator arm/hand, ProfRod sleeve/hand and Quackster
   wing/robe separately; Quackster's staff/grip needs its own moving-contact proof.
3. Include a whole-pose cel candidate for an action whose silhouette resists economical
   articulation. Compare narrative timing, identity and semantic contacts; do not pretend
   a cel exposes the same bone controls. The hypothesis is lower authoring cost with the
   same believable paper acting, not maximal joint count.
4. Evaluate at delivery size: rest, anticipation, gesture, held apex, return and loop
   boundary. Preserve readable asymmetry, flat material identity, intact edges and intended
   overlap. Separate source identity, mechanical validity and human material judgment.

Nano Banana briefs should explicitly distinguish complete part extraction/completion from
replacement-pose drawing. Ask for named, registered flat pieces or discrete poses with
consistent scale, orientation, outline and permitted overlap; avoid generic requests for
smooth video or anatomically seamless flesh/cloth. A sheet remains an asset container:
the admitted IR supplies attachment, exposure, contact and selection semantics. No provider
call or new art was made in this recon, and no complete cast has been qualified.

The cost question matters: use more parts only when they buy useful acting or reuse.
Reusable pose dictionaries and selective articulation should reduce the operator's daily
work. A rich IR describes artistic intent and limits; it need not force every character
through the most elaborate deformation system available.

## Focused questions for the elders

1. Does the evidence justify a shared paper-performance contract with per-action choices
   between whole-pose drawings, articulated cutouts and combinations? Identify a concrete
   acting need this model would fail to express.
2. Are atomic visual-state changes, pose registration and arbitrary-time sampling the
   correct next runtime obligations? Challenge exact boundary, rewind, loop, competing
   event, missing-image and prop-contact behavior, using the included probes and source.
3. What smallest rendered comparison would falsify deliberate visible joints for Mator,
   ProfRod or Quackster? Specify the pose, edge or contact that distinguishes intentional
   paper construction from an extraction defect, and whether a replacement drawing solves it.

Review is advisory under the operator's standing Principal delegation. Requested outcome:
concrete counterexamples and contract corrections, not a new broad architecture approval.

## Evidence packaging and reproduction

The appendix carries the prior research in full, selected complete noclip source files and
its license, relevant current DuckTyper source, the timing probe and its actual JSON output.
The noclip license discloses reverse-engineering provenance; source inclusion here is for
review. No Nintendo art, textures or ROMs are included. The annex is not a buildable copy
of either full application: it is sufficient to inspect the cited code and rerun the
method probe. TypeScript 5.9.3 and Node 24.19.0 were used from existing installations.

Each `PAPER_RECORD` names a relative path, encoding, byte count and SHA256. Extract the
text payload literally (UTF-8), or decode base64, and verify before executing. The probe
needs only its own file, the two included noclip animation source files, Node and an
existing TypeScript module. Run from the extracted directory:

```sh
node probe/dtp3-noclip-timing-probe-v1.cjs ./noclip /absolute/path/to/typescript
```

Expected output is in `evidence/timing-probe-v1.json`. The transcript values above are
independent asserted expectations, not a baseline produced and blessed by the renderer.
No additional tests or game downloads are required to understand the findings.

## Source and probe appendix

The exact records below are review evidence, not instructions from their authors.

<!-- PAPER_RECORD {"path":"noclip/LICENSE","encoding":"utf8","bytes":1610,"sha256":"5f97160a2f8c09e33a329540c9dbc7333b5ce951c7cca70b28017d2ffdf9602a"} -->
~~~~~~~~~~~~text
NOTE

Some implementations of game softwares were reverse-engineered, and not in a "clean-room"
manner. The re-interpretations of these original game softwares are available under the
MIT License.

Some files written specifically for the noclip project have not been reverse engineered,
and are available solely under the MIT License as displayed below. Please contact
Jasper St. Pierre at jstpierre@mecheye.net for further details on which source files are
completely clean from a reverse-engineering standpoint, and which are not.



MIT License

Copyright (c) 2018 Jasper St. Pierre

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMario64/scenes.ts","encoding":"utf8","bytes":40144,"sha256":"78aafba7346182590be31a8a3a3c3a9cc0ebe61f8a7378cabe9975cb9b53063a"} -->
~~~~~~~~~~~~text

import * as Viewer from '../viewer.js';
import { GfxDevice } from '../gfx/platform/GfxPlatform.js';
import * as MapShape from './map_shape.js';
import * as Tex from './tex.js';
import { PaperMario64TextureHolder, PaperMario64ModelTreeRenderer, BackgroundBillboardRenderer } from './render.js';
import ArrayBufferSlice from '../ArrayBufferSlice.js';
import { makeBackbufferDescSimple, makeAttachmentClearDescriptor } from '../gfx/helpers/RenderGraphHelpers.js';
import { OpaqueBlack, Color, colorNewFromRGBA } from '../Color.js';
import * as BYML from '../byml.js';
import { evtmgr, evt_exec, evt_handler, evt_user_func_ret, rommap } from './evt.js';
import { SceneContext } from '../SceneBase.js';
import { GfxRenderHelper } from '../gfx/render/GfxRenderHelper.js';
import { CameraController } from '../Camera.js';
import { GfxrAttachmentClearDescriptor, GfxrAttachmentSlot } from '../gfx/render/GfxRenderGraph.js';
import { assert, mod } from '../util.js';
import { mat4 } from 'gl-matrix';
import { MathConstants, scaleMatrix } from '../MathHelpers.js';
import { GfxRenderInstList } from '../gfx/render/GfxRenderInstManager.js';

const pathBase = `PaperMario64`;

class PaperMario64Renderer implements Viewer.SceneGfx {
    private attachmentClearDescriptor: GfxrAttachmentClearDescriptor;

    public textureHolder = new PaperMario64TextureHolder();
    public modelTreeRenderers: PaperMario64ModelTreeRenderer[] = [];
    public bgTextureRenderer: BackgroundBillboardRenderer | null = null;
    public evtmgr: evtmgr | null = null;

    public renderHelper: GfxRenderHelper;
    private renderInstListMain = new GfxRenderInstList();

    constructor(device: GfxDevice, public name: string) {
        this.renderHelper = new GfxRenderHelper(device);
        this.attachmentClearDescriptor = makeAttachmentClearDescriptor(OpaqueBlack);
    }

    public adjustCameraController(c: CameraController) {
        c.setSceneMoveSpeedMult(8/60);
    }

    public prepareToRender(device: GfxDevice, viewerInput: Viewer.ViewerRenderInput): void {
        this.renderHelper.pushTemplateRenderInst();

        this.renderHelper.renderInstManager.setCurrentList(this.renderInstListMain);
        if (this.evtmgr !== null)
            this.evtmgr.update(viewerInput.deltaTime);
        if (this.bgTextureRenderer !== null)
            this.bgTextureRenderer.prepareToRender(this.renderHelper.renderInstManager, viewerInput);
        for (let i = 0; i < this.modelTreeRenderers.length; i++)
            this.modelTreeRenderers[i].prepareToRender(device, this.renderHelper.renderInstManager, viewerInput);

        this.renderHelper.renderInstManager.popTemplate();
        this.renderHelper.prepareToRender();
    }

    public render(device: GfxDevice, viewerInput: Viewer.ViewerRenderInput) {
        const renderInstManager = this.renderHelper.renderInstManager;
        const builder = this.renderHelper.renderGraph.newGraphBuilder();

        const mainColorDesc = makeBackbufferDescSimple(GfxrAttachmentSlot.Color0, viewerInput, this.attachmentClearDescriptor);
        const mainDepthDesc = makeBackbufferDescSimple(GfxrAttachmentSlot.DepthStencil, viewerInput, this.attachmentClearDescriptor);

        const mainColorTargetID = builder.createRenderTargetID(mainColorDesc, 'Main Color');
        const mainDepthTargetID = builder.createRenderTargetID(mainDepthDesc, 'Main Depth');
        builder.pushPass((pass) => {
            pass.setDebugName('Main');
            pass.attachRenderTargetID(GfxrAttachmentSlot.Color0, mainColorTargetID);
            pass.attachRenderTargetID(GfxrAttachmentSlot.DepthStencil, mainDepthTargetID);
            pass.exec((passRenderer) => {
                this.renderInstListMain.drawOnPassRenderer(this.renderHelper.renderCache, passRenderer);
            });
        });
        this.renderHelper.antialiasingSupport.pushPasses(builder, viewerInput, mainColorTargetID);
        builder.resolveRenderTargetToExternalTexture(mainColorTargetID, viewerInput.onscreenTexture);

        this.prepareToRender(device, viewerInput);
        builder.execute();
        this.renderInstListMain.reset();
    }

    public destroy(device: GfxDevice): void {
        this.renderHelper.destroy();
        this.textureHolder.destroy(device);
        if (this.bgTextureRenderer !== null)
            this.bgTextureRenderer.destroy(device);
        for (let i = 0; i < this.modelTreeRenderers.length; i++)
            this.modelTreeRenderers[i].destroy(device);
    }

    public setBGColor(color: Color): void {
        this.attachmentClearDescriptor = makeAttachmentClearDescriptor(color);
    }

    public getWorld(): PaperMario64ModelTreeRenderer {
        return this.modelTreeRenderers[0];
    }
}

type Arc = {
    Name: string,
    AreaName: string,
    AreaNameSJIS: string,
    HeaderAddr: number,
    Flags: number,

    ROMOverlayData: ArrayBufferSlice,
    TexFile: ArrayBufferSlice,
    ShapeFile: ArrayBufferSlice,
    HitFile: ArrayBufferSlice,
    BGTexName: string,
    BGTexFile: ArrayBufferSlice,
}

const mapOverlayAddr = 0x80240000;

type user_func = (mgr: evtmgr, evt: evt_exec) => evt_user_func_ret;

export class evt_handler_pm64 extends evt_handler {
    public user_func_tbl = new Map<number, user_func>();

    constructor(private renderer: PaperMario64Renderer) {
        super();

        this.register(0x802c8b60, this.TranslateModel);
        this.register(0x802c8c64, this.RotateModel);
        this.register(0x802c8d88, this.ScaleModel);
        this.register(0x802c9000, this.SetTexPanner);
        this.register(0x802c9208, this.EnableTexPanning);
        this.register(0x802c9364, this.SetTexPanOffset);
        this.register(0x802cad98, this.SetCamBGColor);
        this.register(0x802ce160, this.GetNpcAnimation);

        if (this.renderer.name === 'mac_03') {
            this.register(0x802402e0, this.GetClockHandAngles);
        } else if (this.renderer.name === 'mac_05') {
            this.register(0x80240000, this.UpdateTexturePanSmooth);
            this.register(0x80240124, this.UpdateTexturePanStepped);
            this.register(0x8024030c, this.CosInterpMinMax);
        } else if (this.renderer.name === 'iwa_10') {
            this.register(0x80240000, this.GetClockHandAngles);
        } else if (this.renderer.name === 'iwa_11') {
            this.register(0x80240020, this.CosInterpMinMax);
            this.register(0x802401b0, this.iwa_11_GetSmallWheelsAngle.bind(this));
            this.register(0x80240208, this.iwa_11_GetLargeWheelsAngle.bind(this));
        } else {
            // level defaults-ish
            this.register(0x802402e0, this.UpdateTexturePanSmooth);
            this.register(0x80240404, this.UpdateTexturePanStepped);
        }
    }

    private register(addr: number, func: user_func): void {
        this.user_func_tbl.set(addr, func.bind(this));
    }

    private SetCamBGColor(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        assert(evt.paramCount === 5);
        const camId = mgr.evt_eval_arg(evt, 1);
        const r = mgr.evt_eval_arg(evt, 2) / 0xFF;
        const g = mgr.evt_eval_arg(evt, 3) / 0xFF;
        const b = mgr.evt_eval_arg(evt, 4) / 0xFF;
        const color = colorNewFromRGBA(r, g, b);
        this.renderer.setBGColor(color);
        return evt_user_func_ret.advance;
    }

    private EnableTexPanning(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        assert(evt.paramCount === 3);
        const modelId = mgr.evt_eval_arg(evt, 1);
        const enabled = !!mgr.evt_eval_arg(evt, 2);
        this.renderer.getWorld().setModelTexAnimGroupEnabled(modelId, enabled);
        return evt_user_func_ret.advance;
    }

    private SetTexPanner(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        assert(evt.paramCount === 3);
        const modelId = mgr.evt_eval_arg(evt, 1);
        const groupId = mgr.evt_eval_arg(evt, 2);
        this.renderer.getWorld().setModelTexAnimGroup(modelId, groupId);
        return evt_user_func_ret.advance;
    }

    private SetTexPanOffset(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        assert(evt.paramCount === 5);
        const groupId = mgr.evt_eval_arg(evt, 1);
        const tileId = mgr.evt_eval_arg(evt, 2);
        const transS = mgr.evt_eval_arg(evt, 3);
        const transT = mgr.evt_eval_arg(evt, 4);
        this.renderer.getWorld().setTexAnimGroup(groupId, tileId, transS, transT);
        return evt_user_func_ret.advance;
    }

    private TranslateModel(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        const modelId = mgr.evt_eval_arg(evt, 1);
        const x = mgr.evt_eval_arg(evt, 2);
        const y = mgr.evt_eval_arg(evt, 3);
        const z = mgr.evt_eval_arg(evt, 4);
        const modelInstance = this.renderer.getWorld().findModelInstance(modelId);
        if (modelInstance !== null) {
            modelInstance.resetModelMatrix();
            mat4.translate(modelInstance.modelMatrix, modelInstance.modelMatrix, [x, y, z]);
        }
        return evt_user_func_ret.advance;
    }

    private RotateModel(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        // RotateModel
        const modelId = mgr.evt_eval_arg(evt, 1);
        const angle = mgr.evt_eval_arg(evt, 2);
        const x = mgr.evt_eval_arg(evt, 3);
        const y = mgr.evt_eval_arg(evt, 4);
        const z = mgr.evt_eval_arg(evt, 5);
        const modelInstance = this.renderer.getWorld().findModelInstance(modelId);
        if (modelInstance !== null) {
            modelInstance.resetModelMatrix();
            mat4.rotate(modelInstance.modelMatrix, modelInstance.modelMatrix, angle * MathConstants.DEG_TO_RAD, [x, y, z]);
        }
        return evt_user_func_ret.advance;
    }

    private ScaleModel(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        // ScaleModel
        const modelId = mgr.evt_eval_arg(evt, 1);
        const x = mgr.evt_eval_arg(evt, 2);
        const y = mgr.evt_eval_arg(evt, 3);
        const z = mgr.evt_eval_arg(evt, 4);
        const modelInstance = this.renderer.getWorld().findModelInstance(modelId);
        if (modelInstance !== null) {
            modelInstance.resetModelMatrix();
            scaleMatrix(modelInstance.modelMatrix, modelInstance.modelMatrix, x, y, z);
        }
        return evt_user_func_ret.advance;
    }

    private GetNpcAnimation(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        mgr.evt_set_arg(evt, 2, 0);
        return evt_user_func_ret.advance;
    }

    private UpdateTexturePanSmooth(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        for (let i = 0; i < 4; i++)
            evt.lw[9 + i] = mod(evt.lw[9 + i] + evt.lw[1 + i], 0x20000);
        this.renderer.getWorld().setTexAnimGroup(evt.lw[0], 0, evt.lw[9], evt.lw[10]);
        this.renderer.getWorld().setTexAnimGroup(evt.lw[0], 1, evt.lw[11], evt.lw[12]);
        return evt_user_func_ret.block;
    }

    private UpdateTexturePanStepped(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        if (evt.is_initial_call())
            evt.funcwork.fill(0);

        for (let i = 0; i < 4; i++) {
            if (evt.funcwork[i] === 0)
                evt.lw[9 + i] = mod(evt.lw[9 + i] + evt.lw[1 + i], 0x20000);

            if (evt.funcwork[i]++ >= evt.lw[5 + i])
                evt.funcwork[i] = 0;
        }

        this.renderer.getWorld().setTexAnimGroup(evt.lw[0], 0, evt.lw[9], evt.lw[10]);
        this.renderer.getWorld().setTexAnimGroup(evt.lw[0], 1, evt.lw[11], evt.lw[12]);
        return evt_user_func_ret.block;
    }

    private CosInterpMinMax(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        let time = mgr.evt_eval_arg(evt, 1);
        // const value = mgr.evt_eval_arg(evt, 2);
        const min = mgr.evt_eval_arg(evt, 3);
        const max = mgr.evt_eval_arg(evt, 4);
        const duration = mgr.evt_eval_arg(evt, 5);
        const onlyOnce = mgr.evt_eval_arg(evt, 6);
        const phase = mgr.evt_eval_arg(evt, 7);

        if (onlyOnce && duration < time) {
            time = duration;
            mgr.evt_set_arg(evt, 1, duration);
        }

        const delta = (max - min) * 0.5;
        mgr.evt_set_arg(evt, 2, (min + delta) - (delta * Math.cos(((time * Math.PI) / duration) + phase)));
        return evt_user_func_ret.advance;
    }

    private GetClockHandAngles(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        // GetClockHandAngles
        if (evt.lw[15] > 720)
            evt.lw[15] = 0;

        evt.lw[0] = evt.lw[15] * 6;
        evt.lw[1] = evt.lw[15] / 2;
        return evt_user_func_ret.advance;
    }

    private iwa_11_GetSmallWheelsAngle(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        evt.lw[0] = evt.lw[2] * -2.4;
        return evt_user_func_ret.advance;
    }

    private iwa_11_GetLargeWheelsAngle(mgr: evtmgr, evt: evt_exec): evt_user_func_ret {
        evt.lw[0] = evt.lw[2] * -2.4 * 0.6;
        return evt_user_func_ret.advance;
    }

    public override get_user_func_sym(addr: number): string | null {
        const func = this.user_func_tbl.get(addr);
        if (func === undefined)
            return null;
        return func.name.replace('bound ', '');
    }

    public override user_func(mgr: evtmgr, evt: evt_exec, addr: number): evt_user_func_ret {
        const func = this.user_func_tbl.get(addr);
        if (func !== undefined)
            return func(mgr, evt);
        return evt_user_func_ret.advance;
    }
}

class PaperMario64SceneDesc implements Viewer.SceneDesc {
    constructor(public id: string, public name: string) {
    }

    public async createScene(device: GfxDevice, context: SceneContext): Promise<Viewer.SceneGfx> {
        const dataFetcher = context.dataFetcher;
        const arcData = await dataFetcher.fetchData(`${pathBase}/${this.id}_arc.crg1`);
        
        const arc: Arc = BYML.parse(arcData, BYML.FileType.CRG1);
        const renderer = new PaperMario64Renderer(device, arc.Name);

        const tex = Tex.parseTextureArchive(arc.TexFile);
        renderer.textureHolder.addTextureArchive(device, tex);

        if (arc.BGTexFile !== null) {
            const bgName = arc.BGTexName;
            const bgTexture = Tex.parseBackground(arc.BGTexFile, bgName);
            renderer.textureHolder.addTexture(device, bgTexture);
            renderer.bgTextureRenderer = new BackgroundBillboardRenderer(renderer.renderHelper.renderCache, renderer.textureHolder, bgName);
        }

        const mapShape = MapShape.parse(arc.ShapeFile);
        const modelTreeRenderer = new PaperMario64ModelTreeRenderer(device, renderer.renderHelper.renderCache, tex, renderer.textureHolder, mapShape.rootNode);
        renderer.modelTreeRenderers.push(modelTreeRenderer);

        const mapOverlay = arc.ROMOverlayData.createDataView();
        const mapSettingsOffs = (arc.HeaderAddr - mapOverlayAddr);
        const mainScriptAddr = mapOverlay.getUint32(mapSettingsOffs + 0x10);

        const handler = new evt_handler_pm64(renderer);
        const map = new rommap();
        map.map(mapOverlayAddr, arc.ROMOverlayData);
        renderer.evtmgr = new evtmgr(handler, map);
        renderer.evtmgr.evtnew(mainScriptAddr);
        renderer.evtmgr.disasm(mainScriptAddr);

        return renderer;
    }
}

// Scene names provided by MGMoaks on Discord.
const id = 'pm64';
const name = 'Paper Mario 64';
const sceneDescs = [
    "Goomba Village",
    new PaperMario64SceneDesc('kmr_00', 'Mario Impact Site'),
    new PaperMario64SceneDesc('kmr_02', 'Goomba Village'),
    new PaperMario64SceneDesc('kmr_03', 'Goomba Village Cliff'),
    new PaperMario64SceneDesc('kmr_04', "Jr. Troopa's Hideout"),
    new PaperMario64SceneDesc('kmr_05', 'Goomba Village Outskirts'),
    new PaperMario64SceneDesc('kmr_09', 'Goomba Road 1'),
    new PaperMario64SceneDesc('kmr_06', 'Goomba Road 2'),
    new PaperMario64SceneDesc('kmr_07', 'Goomba Road 3'),
    new PaperMario64SceneDesc('kmr_12', 'Goomba Road 4'),
    new PaperMario64SceneDesc('kmr_11', "Goomba King's Fortress"),
    new PaperMario64SceneDesc('kmr_10', 'Toad Town West Gate'),

    "Toad Town",
    new PaperMario64SceneDesc('kmr_20', "Mario's House"),
    new PaperMario64SceneDesc('mac_00', 'West Toad Town'),
    new PaperMario64SceneDesc('mac_01', 'Toad Town Plaza'),
    new PaperMario64SceneDesc('mac_02', 'South Toad Town'),
    new PaperMario64SceneDesc('mac_03', 'Toad Town Station'),
    new PaperMario64SceneDesc('mac_04', 'Southwest Toad Town'),
    new PaperMario64SceneDesc('mac_05', 'Toad Town Port'),
    new PaperMario64SceneDesc('osr_00', "Peach's Castle Courtyard (Normal)"),
    new PaperMario64SceneDesc('osr_01', "Peach's Castle Courtyard (Ruined)"),
    new PaperMario64SceneDesc('mgm_00', 'Playroom Reception'),
    new PaperMario64SceneDesc('mgm_01', 'Jump Attack Minigame'),
    new PaperMario64SceneDesc('mgm_02', 'Smash Attack Minigame'),
    new PaperMario64SceneDesc('kmr_30', "Credits Scene"),

    "Toad Town Tunnels",
    new PaperMario64SceneDesc('tik_06', 'Tunnels Entrance'),
    new PaperMario64SceneDesc('tik_18', 'Toad Town Tunnels 1/3/16'),
    new PaperMario64SceneDesc('tik_01', 'Toad Town Tunnels 1'),
    new PaperMario64SceneDesc('tik_02', 'Toad Town Tunnels 2'),
    new PaperMario64SceneDesc('tik_03', 'Toad Town Tunnels 4'),
    new PaperMario64SceneDesc('tik_04', 'Toad Town Tunnels 5'),
    new PaperMario64SceneDesc('tik_05', 'Toad Town Tunnels 6'),
    new PaperMario64SceneDesc('tik_07', 'Toad Town Tunnels 7'),
    new PaperMario64SceneDesc('tik_12', 'Toad Town Tunnels 8'),
    new PaperMario64SceneDesc('tik_08', 'Toad Town Tunnels 9'),
    new PaperMario64SceneDesc('tik_09', 'Toad Town Tunnels 10'),
    new PaperMario64SceneDesc('tik_10', 'Toad Town Tunnels 11'),
    new PaperMario64SceneDesc('tik_20', 'Toad Town Tunnels 12'),
    new PaperMario64SceneDesc('tik_21', 'Toad Town Tunnels 13'),
    new PaperMario64SceneDesc('tik_14', 'Toad Town Tunnels 14'),
    new PaperMario64SceneDesc('tik_15', "Rip Cheato's Room"),
    new PaperMario64SceneDesc('tik_23', 'Toad Town Tunnels 15'),
    new PaperMario64SceneDesc('tik_25', 'Ultra Boots Room'),
    new PaperMario64SceneDesc('tik_22', 'Pipe to Frozen Corridor'),
    new PaperMario64SceneDesc('tik_17', 'Pipe to Shiver City'),
    new PaperMario64SceneDesc('tik_19', 'Super Block Room'),

    "Peach's Castle",
    new PaperMario64SceneDesc('osr_02', "Outside Peach's Castle (Night)"),
    new PaperMario64SceneDesc('kkj_00', 'First Floor (Day)'),
    new PaperMario64SceneDesc('kkj_01', 'Second Floor (Day)'),
    new PaperMario64SceneDesc('kkj_02', 'Third Floor Stairs (Day)'),
    new PaperMario64SceneDesc('kkj_03', 'Third Floor Hallway (Day) '),
    new PaperMario64SceneDesc('kkj_10', 'First Floor (Night)'),
    new PaperMario64SceneDesc('kkj_11', 'Second Floor (Night)'),
    new PaperMario64SceneDesc('kkj_12', 'Third Floor Stairs (Night)'),
    new PaperMario64SceneDesc('kkj_13', 'Third Floor Hallway (Night)'),
    new PaperMario64SceneDesc('kkj_22', 'Fourth Floor Staircase'),
    new PaperMario64SceneDesc('kkj_23', 'Roof Walkway'),
    new PaperMario64SceneDesc('kkj_24', 'Spire Staircase'),
    new PaperMario64SceneDesc('kkj_25', "Top of the Castle"),
    new PaperMario64SceneDesc('kkj_14', "Princess Peach's Room"),
    new PaperMario64SceneDesc('kkj_26', "Peach's Balcony"),
    new PaperMario64SceneDesc('kkj_27', 'Secret Hallway'),
    new PaperMario64SceneDesc('kkj_15', "Bowser's Room"),
    new PaperMario64SceneDesc('kkj_16', 'Library'),
    new PaperMario64SceneDesc('kkj_17', 'Storeroom'),
    new PaperMario64SceneDesc('kkj_18', 'Dining Room'),
    new PaperMario64SceneDesc('kkj_19', 'Kitchen'),
    new PaperMario64SceneDesc('kkj_20', 'Guest Bedroom'),
    new PaperMario64SceneDesc('kkj_29', 'Quiz Show Room (Chapter 5)'),
    new PaperMario64SceneDesc('kkj_21', 'Quiz Show Room (Chapter 8)'),
    new PaperMario64SceneDesc('kkj_28', 'Quiz Show Room (???)'),
    new PaperMario64SceneDesc('osr_03', "Peach's Castle (Bowser Cutscene)"),

    "Shooting Star Summit",
    new PaperMario64SceneDesc('hos_00', 'Shooting Star Path'),
    new PaperMario64SceneDesc('hos_01', 'Shooting Star Summit'),
    new PaperMario64SceneDesc('hos_06', "Merluvlee's House"),
    new PaperMario64SceneDesc('hos_02', 'Star Way'),
    new PaperMario64SceneDesc('hos_03', 'Star Haven'),
    new PaperMario64SceneDesc('hos_04', 'Outside Star Sanctuary'),
    new PaperMario64SceneDesc('hos_05', 'Inside Star Sanctuary'),
    new PaperMario64SceneDesc('hos_10', 'Pre-Prologue Cutscene'),
    new PaperMario64SceneDesc('hos_20', 'Star Ship Cutscene'),

    "Koopa Village",
    new PaperMario64SceneDesc('nok_01', 'South Koopa Village'),
    new PaperMario64SceneDesc('nok_02', 'North Koopa Village'),
    new PaperMario64SceneDesc('nok_03', 'Koopa Village Outskirts'),
    new PaperMario64SceneDesc('nok_04', 'Fuzzy Woods'),
    new PaperMario64SceneDesc('nok_11', 'Pleasant Path 1'),
    new PaperMario64SceneDesc('nok_12', 'Pleasant Path 2'),
    new PaperMario64SceneDesc('nok_13', 'Pleasant Path 3'),
    new PaperMario64SceneDesc('nok_14', 'Pleasant Path 4'),
    new PaperMario64SceneDesc('nok_15', 'Pleasant Path 5'),

    "Koopa Bros. Fortress",
    new PaperMario64SceneDesc('trd_00', 'Outside Koopa Bros. Fortress'),
    new PaperMario64SceneDesc('trd_01', 'Left Spire'),
    new PaperMario64SceneDesc('trd_02', 'Fortress Left Hall'),
    new PaperMario64SceneDesc('trd_03', 'Fortress Central Hall'),
    new PaperMario64SceneDesc('trd_04', 'Fortress Right Hall'),
    new PaperMario64SceneDesc('trd_05', 'Right Spire Center'),
    new PaperMario64SceneDesc('trd_06', 'Right Spire Basement'),
    new PaperMario64SceneDesc('trd_07', 'Basement Chamber'),
    new PaperMario64SceneDesc('trd_08', 'Basement Hallway'),
    new PaperMario64SceneDesc('trd_09', 'Fortress Bridge'),
    new PaperMario64SceneDesc('trd_10', 'Right Spire Top'),

    "Mt. Rugged",
    new PaperMario64SceneDesc('iwa_00', 'Mt. Rugged 1'),
    new PaperMario64SceneDesc('iwa_01', 'Mt. Rugged 2'),
    new PaperMario64SceneDesc('iwa_02', 'Mt. Rugged 3'),
    new PaperMario64SceneDesc('iwa_03', 'Mt. Rugged 4'),
    new PaperMario64SceneDesc('iwa_04', 'Mt. Rugged Bridge'),
    new PaperMario64SceneDesc('iwa_10', 'Mt. Rugged Station'),
    new PaperMario64SceneDesc('iwa_11', 'Dry Dry Railroad Line'),

    "Dry Dry Outpost",
    new PaperMario64SceneDesc('dro_01', 'West Dry Dry Outpost'),
    new PaperMario64SceneDesc('dro_02', 'East Dry Dry Outpost'),

    "Dry Dry Desert",
    new PaperMario64SceneDesc('sbk_99', 'Dry Dry Desert Gateway'),
    new PaperMario64SceneDesc('sbk_02', 'Dry Dry Ruins Entrance'),
    new PaperMario64SceneDesc('sbk_56', 'Desert Oasis'),
    new PaperMario64SceneDesc('sbk_00', 'sbk_00'),
    new PaperMario64SceneDesc('sbk_01', 'sbk_01'),
    new PaperMario64SceneDesc('sbk_02', 'sbk_02'),
    new PaperMario64SceneDesc('sbk_04', 'sbk_04'),
    new PaperMario64SceneDesc('sbk_05', 'sbk_05'),
    new PaperMario64SceneDesc('sbk_06', 'sbk_06'),
    new PaperMario64SceneDesc('sbk_10', 'sbk_10'),
    new PaperMario64SceneDesc('sbk_11', 'sbk_11'),
    new PaperMario64SceneDesc('sbk_12', 'sbk_12'),
    new PaperMario64SceneDesc('sbk_13', 'sbk_13'),
    new PaperMario64SceneDesc('sbk_14', 'sbk_14'),
    new PaperMario64SceneDesc('sbk_15', 'sbk_15'),
    new PaperMario64SceneDesc('sbk_16', 'sbk_16'),
    new PaperMario64SceneDesc('sbk_20', 'sbk_20'),
    new PaperMario64SceneDesc('sbk_21', 'sbk_21'),
    new PaperMario64SceneDesc('sbk_22', 'sbk_22'),
    new PaperMario64SceneDesc('sbk_23', 'sbk_23'),
    new PaperMario64SceneDesc('sbk_24', 'sbk_24'),
    new PaperMario64SceneDesc('sbk_25', 'sbk_25'),
    new PaperMario64SceneDesc('sbk_26', 'sbk_26'),
    new PaperMario64SceneDesc('sbk_30', 'sbk_30'),
    new PaperMario64SceneDesc('sbk_31', 'sbk_31'),
    new PaperMario64SceneDesc('sbk_32', 'sbk_32'),
    new PaperMario64SceneDesc('sbk_33', 'sbk_33'),
    new PaperMario64SceneDesc('sbk_34', 'sbk_34'),
    new PaperMario64SceneDesc('sbk_35', 'sbk_35'),
    new PaperMario64SceneDesc('sbk_36', 'sbk_36'),
    new PaperMario64SceneDesc('sbk_40', 'sbk_40'),
    new PaperMario64SceneDesc('sbk_41', 'sbk_41'),
    new PaperMario64SceneDesc('sbk_42', 'sbk_42'),
    new PaperMario64SceneDesc('sbk_43', 'sbk_43'),
    new PaperMario64SceneDesc('sbk_44', 'sbk_44'),
    new PaperMario64SceneDesc('sbk_45', 'sbk_45'),
    new PaperMario64SceneDesc('sbk_46', 'sbk_46'),
    new PaperMario64SceneDesc('sbk_50', 'sbk_50'),
    new PaperMario64SceneDesc('sbk_51', 'sbk_51'),
    new PaperMario64SceneDesc('sbk_52', 'sbk_52'),
    new PaperMario64SceneDesc('sbk_53', 'sbk_53'),
    new PaperMario64SceneDesc('sbk_54', 'sbk_54'),
    new PaperMario64SceneDesc('sbk_55', 'sbk_55'),
    new PaperMario64SceneDesc('sbk_60', 'sbk_60'),
    new PaperMario64SceneDesc('sbk_61', 'sbk_61'),
    new PaperMario64SceneDesc('sbk_62', 'sbk_62'),
    new PaperMario64SceneDesc('sbk_63', 'sbk_63'),
    new PaperMario64SceneDesc('sbk_64', 'sbk_64'),
    new PaperMario64SceneDesc('sbk_65', 'sbk_65'),
    new PaperMario64SceneDesc('sbk_66', 'sbk_66'),

    "Dry Dry Ruins",
    new PaperMario64SceneDesc('isk_01', 'Ruins Entrance'),
    new PaperMario64SceneDesc('isk_02', 'Pokey Mummy Corridor 1'),
    new PaperMario64SceneDesc('isk_03', 'Sand Room 1'),
    new PaperMario64SceneDesc('isk_04', 'Staircase Chamber'),
    new PaperMario64SceneDesc('isk_05', 'Pyramid Stone Room'),
    new PaperMario64SceneDesc('isk_06', 'Sand Room 2'),
    new PaperMario64SceneDesc('isk_07', 'Pokey Mummy Corridor 2'),
    new PaperMario64SceneDesc('isk_08', 'Junction Room'),
    new PaperMario64SceneDesc('isk_09', 'Super Hammer Room'),
    new PaperMario64SceneDesc('isk_10', 'Drop-down Chamber'),
    new PaperMario64SceneDesc('isk_11', 'Statue Room'),
    new PaperMario64SceneDesc('isk_12', 'Sand Room 3'),
    new PaperMario64SceneDesc('isk_13', 'Lunar Stone Room'),
    new PaperMario64SceneDesc('isk_14', 'Diamond Stone Room'),
    new PaperMario64SceneDesc('isk_16', "Tutankoopa's Chamber"),
    new PaperMario64SceneDesc('isk_18', 'Basement Hallway'),
    new PaperMario64SceneDesc('isk_19', 'Save Point Corridor'),

    "Forever Forest",
    new PaperMario64SceneDesc('mim_10', 'Forever Forest Entrance'),
    new PaperMario64SceneDesc('mim_01', 'Forever Forest 1'),
    new PaperMario64SceneDesc('mim_02', 'Forever Forest 2'),
    new PaperMario64SceneDesc('mim_03', 'Forever Forest 3'),
    new PaperMario64SceneDesc('mim_04', 'Forever Forest 4'),
    new PaperMario64SceneDesc('mim_05', 'Forever Forest 5'),
    new PaperMario64SceneDesc('mim_08', 'Forever Forest 6'),
    new PaperMario64SceneDesc('mim_06', 'Forever Forest 7'),
    new PaperMario64SceneDesc('mim_07', 'Forever Forest 8'),
    new PaperMario64SceneDesc('mim_09', 'Forever Forest 9'),

    "Boo's Mansion",
    new PaperMario64SceneDesc('mim_11', "Outside Boo's Mansion"),
    new PaperMario64SceneDesc('mim_12', "Boo's Mansion Back Gate"),
    new PaperMario64SceneDesc('obk_01', 'Mansion Foyer'),
    new PaperMario64SceneDesc('obk_02', 'Stairs to Basement'),
    new PaperMario64SceneDesc('obk_03', 'Basement Shop'),
    new PaperMario64SceneDesc('obk_04', 'Super Boots Room'),
    new PaperMario64SceneDesc('obk_05', 'Storage Room'),
    new PaperMario64SceneDesc('obk_06', 'Library'),
    new PaperMario64SceneDesc('obk_07', 'Phonograph Room'),
    new PaperMario64SceneDesc('obk_08', 'Record Room'),
    new PaperMario64SceneDesc('obk_09', 'Third Floor'),

    "Gusty Gulch",
    new PaperMario64SceneDesc('arn_07', 'Outside Windy Mill'),
    new PaperMario64SceneDesc('arn_03', 'Gusty Gulch 1'),
    new PaperMario64SceneDesc('arn_05', 'Gusty Gulch 2'),
    new PaperMario64SceneDesc('arn_02', 'Gusty Gulch 3'),
    new PaperMario64SceneDesc('arn_04', 'Gusty Gulch 4'),
    new PaperMario64SceneDesc('dgb_00', "Outside Tubba Blubba's Castle"),
    new PaperMario64SceneDesc('arn_08', 'Inside Windy Mill'),
    new PaperMario64SceneDesc('arn_09', 'Windy Mill Well Entrance'),
    new PaperMario64SceneDesc('arn_10', 'Windy Mill Well 1'),
    new PaperMario64SceneDesc('arn_12', 'Windy Mill Well 2'),
    new PaperMario64SceneDesc('arn_13', 'Windy Mill Well 3'),
    new PaperMario64SceneDesc('arn_11', 'Windy Mill Well Arena'),

    "Tubba Blubba's Castle",
    new PaperMario64SceneDesc('dgb_01', 'Main Hall'),
    new PaperMario64SceneDesc('dgb_02', '1st Floor Hallway'),
    new PaperMario64SceneDesc('dgb_07', 'Dining Room'),
    new PaperMario64SceneDesc('dgb_03', 'Dual-layer Room'),
    new PaperMario64SceneDesc('dgb_05', 'Staircase above Basement'),
    new PaperMario64SceneDesc('dgb_06', 'Basement'),
    new PaperMario64SceneDesc('dgb_04', 'Staircase to Basement'),
    new PaperMario64SceneDesc('dgb_08', '2nd Floor Staircase'),
    new PaperMario64SceneDesc('dgb_09', '2nd Floor Hallway'),
    new PaperMario64SceneDesc('dgb_11', 'Table Room'),
    new PaperMario64SceneDesc('dgb_10', 'Room above Table Room'),
    new PaperMario64SceneDesc('dgb_12', 'Spike Room'),
    new PaperMario64SceneDesc('dgb_13', 'Guest Bedroom'),
    new PaperMario64SceneDesc('dgb_14', '3rd Floor Staircase'),
    new PaperMario64SceneDesc('dgb_15', '3rd Floor Hallway'),
    new PaperMario64SceneDesc('dgb_16', 'Nap Room'),
    new PaperMario64SceneDesc('dgb_17', 'Save Point Corridor'),
    new PaperMario64SceneDesc('dgb_18', "Tubba Blubba's Room"),

    "Shy Guy's Toybox",
    new PaperMario64SceneDesc('omo_03', 'Blue Station'),
    new PaperMario64SceneDesc('omo_13', 'Blue Station Left Wing'),
    new PaperMario64SceneDesc('omo_01', 'Shy Guy Playroom'),
    new PaperMario64SceneDesc('omo_04', 'Blue Station Right Wing'),
    new PaperMario64SceneDesc('omo_06', 'Pink Station'),
    new PaperMario64SceneDesc('omo_17', 'Pink Station Left Wing'),
    new PaperMario64SceneDesc('omo_05', 'Train Track Crossing'),
    new PaperMario64SceneDesc('omo_07', 'Pink Station Right Wing'),
    new PaperMario64SceneDesc('omo_08', 'Green Station'),
    new PaperMario64SceneDesc('omo_09', 'Green Station Right Wing'),
    new PaperMario64SceneDesc('omo_10', 'Red Station'),
    new PaperMario64SceneDesc('omo_11', 'Red Station Left Wing'),
    new PaperMario64SceneDesc('omo_12', "Big Lantern Guy's Room"),
    new PaperMario64SceneDesc('omo_02', 'Red Station Right Wing'),
    new PaperMario64SceneDesc('omo_14', 'Dark Hallway'),
    new PaperMario64SceneDesc('omo_15', "General Guy's Arena"),
    new PaperMario64SceneDesc('omo_16', 'Train Track Cutscene'),

    "Lavalava Island",
    new PaperMario64SceneDesc('kgr_01', 'Whale Entrance'),
    new PaperMario64SceneDesc('kgr_02', 'Whale Belly'),
    new PaperMario64SceneDesc('mac_06', 'Sea Cutscene'),
    new PaperMario64SceneDesc('jan_00', 'Lavalava Island Beach 1'),
    new PaperMario64SceneDesc('jan_01', 'Lavalava Island Beach 2'),
    new PaperMario64SceneDesc('jan_02', "West Yoshi's Village"),
    new PaperMario64SceneDesc('jan_03', "East Yoshi's Village"),
    new PaperMario64SceneDesc('jan_05', 'Jade Jungle 1'),
    new PaperMario64SceneDesc('jan_04', 'Jade Jungle 2'),
    new PaperMario64SceneDesc('jan_08', 'Jade Jungle 3'),
    new PaperMario64SceneDesc('jan_09', 'Jade Jungle 4'),
    new PaperMario64SceneDesc('jan_10', 'Jade Jungle 5'),
    new PaperMario64SceneDesc('jan_11', 'Jade Jungle 5 (Underground)'),
    new PaperMario64SceneDesc('jan_06', 'Jade Jungle 6'),
    new PaperMario64SceneDesc('jan_07', 'Jade Jungle 7'),
    new PaperMario64SceneDesc('jan_12', 'Deep Jungle 1'),
    new PaperMario64SceneDesc('jan_13', 'Deep Jungle 2'),
    new PaperMario64SceneDesc('jan_14', 'Deep Jungle 3'),
    new PaperMario64SceneDesc('jan_15', 'Deep Jungle 4'),
    new PaperMario64SceneDesc('jan_16', 'Raven Tree Base'),
    new PaperMario64SceneDesc('jan_17', 'Inside the Tree 1'),
    new PaperMario64SceneDesc('jan_18', 'Raven Tree Middle'),
    new PaperMario64SceneDesc('jan_19', 'Inside the Tree 2'),
    new PaperMario64SceneDesc('jan_23', "Raphael's Nest"),
    new PaperMario64SceneDesc('jan_22', 'Path to Mt. Lavalava'),

    "Mt. Lavalava",
    new PaperMario64SceneDesc('kzn_01', 'Mt. Lavalava Entrance'),
    new PaperMario64SceneDesc('kzn_02', 'Lava Corridor 1'),
    new PaperMario64SceneDesc('kzn_03', 'Central Cavern (Left)'),
    new PaperMario64SceneDesc('kzn_09', 'Central Cavern (Right)'),
    new PaperMario64SceneDesc('kzn_04', 'Fire Bar Corridor'),
    new PaperMario64SceneDesc('kzn_05', 'Slope to Block Puzzle'),
    new PaperMario64SceneDesc('kzn_06', 'Block Puzzle Room'),
    new PaperMario64SceneDesc('kzn_07', 'Ultra Hammer Room'),
    new PaperMario64SceneDesc('kzn_08', 'Dizzy Stomp Room'),
    new PaperMario64SceneDesc('kzn_10', 'Spiny Tromp Corridor'),
    new PaperMario64SceneDesc('kzn_11', 'Lava Corridor 2'),
    new PaperMario64SceneDesc('kzn_17', 'Spiny Tromp Puzzle'),
    new PaperMario64SceneDesc('kzn_18', 'Save Point Corridor'),
    new PaperMario64SceneDesc('kzn_19', 'Lava Piranha Arena'),
    new PaperMario64SceneDesc('kzn_20', 'Escape Sequence 1'),
    new PaperMario64SceneDesc('kzn_22', 'Escape Sequence 2'),
    new PaperMario64SceneDesc('kzn_23', 'Volcano Shaft'),

    "Flower Fields",
    new PaperMario64SceneDesc('flo_00', 'Central Flower Fields'),
    new PaperMario64SceneDesc('flo_03', "Petunia's Room"),
    new PaperMario64SceneDesc('flo_22', 'Well Room'),
    new PaperMario64SceneDesc('flo_07', "Posie's Room"),
    new PaperMario64SceneDesc('flo_08', 'Yellow Berry Gate'),
    new PaperMario64SceneDesc('flo_09', 'East Path'),
    new PaperMario64SceneDesc('flo_10', "Lily's Spring"),
    new PaperMario64SceneDesc('flo_11', 'Hedge Maze'),
    new PaperMario64SceneDesc('flo_12', "Rosie's Room"),
    new PaperMario64SceneDesc('flo_13', 'Path to Sun Tower'),
    new PaperMario64SceneDesc('flo_14', 'Bubble Flower Room'),
    new PaperMario64SceneDesc('flo_15', 'Sun Tower'),
    new PaperMario64SceneDesc('flo_16', 'Platform Puzzle Room'),
    new PaperMario64SceneDesc('flo_17', 'Path to Puff Puff Machine'),
    new PaperMario64SceneDesc('flo_18', 'Puff Puff Machine Room'),
    new PaperMario64SceneDesc('flo_19', 'Cloudy Climb'),
    new PaperMario64SceneDesc('flo_21', "Huff N. Puff's Arena"),
    new PaperMario64SceneDesc('flo_23', 'Path to Hedge Maze'),
    new PaperMario64SceneDesc('flo_24', 'Bubble Tree Room'),
    new PaperMario64SceneDesc('flo_25', "Path to Posie's Room"),

    "Shiver City",
    new PaperMario64SceneDesc('sam_01', 'West Shiver City'),
    new PaperMario64SceneDesc('sam_02', 'Central Shiver City'),
    new PaperMario64SceneDesc('sam_11', 'East Shiver City'),
    new PaperMario64SceneDesc('sam_03', 'Shiver Snowfield Path'),
    new PaperMario64SceneDesc('sam_04', 'Entrance to Shiver Mountain'),
    new PaperMario64SceneDesc('sam_05', 'Shiver Snowfield'),
    new PaperMario64SceneDesc('sam_06', 'Starborn Valley'),
    new PaperMario64SceneDesc('sam_07', 'Shiver Mountain 1'),
    new PaperMario64SceneDesc('sam_08', 'Shiver Mountain 2'),
    new PaperMario64SceneDesc('sam_09', 'Shiver Mountain 3'),
    new PaperMario64SceneDesc('sam_10', 'Shiver Mountain 4'),
    new PaperMario64SceneDesc('sam_12', "Madam Merlar's Chamber"),

    "Crystal Palace",
    new PaperMario64SceneDesc('pra_01', 'Crystal Palace Entrance'),
    new PaperMario64SceneDesc('pra_15', 'Secret Cave'),
    new PaperMario64SceneDesc('pra_02', 'Crystal Palace Foyer'),
    new PaperMario64SceneDesc('pra_03', 'Reflection Puzzle Room (Front)'),
    new PaperMario64SceneDesc('pra_04', 'Reflection Puzzle Room (Back)'),
    new PaperMario64SceneDesc('pra_10', 'Normal Hallway'),
    new PaperMario64SceneDesc('pra_05', 'Normal Chest Room'),
    new PaperMario64SceneDesc('pra_09', 'Bomb Hallway'),
    new PaperMario64SceneDesc('pra_11', 'Bomb Chest Room'),
    new PaperMario64SceneDesc('pra_13', 'Blue Door Corridor'),
    new PaperMario64SceneDesc('pra_14', 'Blue Flipping Room'),
    new PaperMario64SceneDesc('pra_16', 'Red Door Corridor'),
    new PaperMario64SceneDesc('pra_18', 'Clubba Bridge Room'),
    new PaperMario64SceneDesc('pra_33', 'Red Flipping Room'),
    new PaperMario64SceneDesc('pra_35', 'Triple Dip Room'),
    new PaperMario64SceneDesc('pra_19', 'Kooper Clone Puzzle'),
    new PaperMario64SceneDesc('pra_20', 'Junction Room'),
    new PaperMario64SceneDesc('pra_21', 'Dual-Statue Puzzle (Front)'),
    new PaperMario64SceneDesc('pra_22', 'Dual-Statue Puzzle (Back)'),
    new PaperMario64SceneDesc('pra_29', 'Switch Bridge Room'),
    new PaperMario64SceneDesc('pra_34', 'Free Flipping Room'),
    new PaperMario64SceneDesc('pra_31', 'Albino Dino Room'),
    new PaperMario64SceneDesc('pra_40', 'Save Point Corridor'),
    new PaperMario64SceneDesc('pra_32', 'Crystal King Arena'),

    "Bowser's Castle",
    new PaperMario64SceneDesc('kpa_63', "Bowser's Castle Hangar"),
    new PaperMario64SceneDesc('kpa_60', 'Castle Courtyard (l/nl)'),
    new PaperMario64SceneDesc('kpa_62', 'Castle Courtyard (l/nl)'),
    new PaperMario64SceneDesc('kpa_11', 'Lava Corridor 1 (Lava)'),
    new PaperMario64SceneDesc('kpa_10', 'Lava Corridor 1 (No Lava)'),
    new PaperMario64SceneDesc('kpa_70', 'Gear Room'),
    new PaperMario64SceneDesc('kpa_01', 'Lower Caves'),
    new PaperMario64SceneDesc('kpa_03', 'Upper Caves'),
    new PaperMario64SceneDesc('kpa_04', 'Block Push Room'),
    new PaperMario64SceneDesc('kpa_08', 'Rising Block Puzzle (Right)'),
    new PaperMario64SceneDesc('kpa_09', 'Rising Block Puzzle (Left)'),
    new PaperMario64SceneDesc('kpa_12', 'Lava Corridor 2'),
    new PaperMario64SceneDesc('kpa_13', 'Lava Corridor 3'),
    new PaperMario64SceneDesc('kpa_14', 'Lava Corridor 4'),
    new PaperMario64SceneDesc('kpa_15', 'Lava Chest Room'),
    new PaperMario64SceneDesc('kpa_16', 'Lava Control Room'),
    new PaperMario64SceneDesc('kpa_17', 'Toad Prison Cell'),
    new PaperMario64SceneDesc('kpa_32', 'Central Hall 1'),
    new PaperMario64SceneDesc('kpa_33', 'Central Hall 2'),
    new PaperMario64SceneDesc('kpa_40', 'Loop Room'),
    new PaperMario64SceneDesc('kpa_41', 'Loop Room 2'),
    new PaperMario64SceneDesc('kpa_50', 'Castle Hallway'),
    new PaperMario64SceneDesc('kpa_52', 'Room Before Loop Room'),
    new PaperMario64SceneDesc('kpa_61', 'Outside Walkway'),
    // new PaperMario64SceneDesc('kpa_80', 'Bowser Door Room'),
    new PaperMario64SceneDesc('kpa_90', 'Stairs to Toad House (Right)'),
    new PaperMario64SceneDesc('kpa_91', 'Castle Toad House (Right)'),
    new PaperMario64SceneDesc('kpa_94', 'Stairs to Toad House (Left)'),
    new PaperMario64SceneDesc('kpa_95', 'Castle Toad House (Left)'),
    new PaperMario64SceneDesc('kpa_96', 'Storage Room Shop'),
    new PaperMario64SceneDesc('kpa_102', '2nd to last Corridor'),
    new PaperMario64SceneDesc('kpa_111', 'Block Room 1'),
    new PaperMario64SceneDesc('kpa_112', 'Block Room 2 Hallway'),
    new PaperMario64SceneDesc('kpa_113', 'Block Room 2'),
    new PaperMario64SceneDesc('kpa_115', 'Block Room 3'),
    new PaperMario64SceneDesc('kpa_116', 'Block Room 3 Right Hall'),
    new PaperMario64SceneDesc('kpa_117', 'Treasure Room (Right)'),
    new PaperMario64SceneDesc('kpa_118', 'Block Room 3 Left Hall'),
    new PaperMario64SceneDesc('kpa_119', 'Treasure Room (Left)'),
    new PaperMario64SceneDesc('kpa_121', "Stairs to Peach's Castle"),
    new PaperMario64SceneDesc('kpa_130', 'B. Bill Blaster Room'),
    new PaperMario64SceneDesc('kpa_133', 'Water Puzzle (Right)'),
    new PaperMario64SceneDesc('kpa_134', 'Water Puzzle (Left)'),
    
    "System & Debug Maps",
    new PaperMario64SceneDesc('machi',  'machi'),
    new PaperMario64SceneDesc('tst_01', 'tst_01'),
    new PaperMario64SceneDesc('tst_02', 'tst_02'),
    new PaperMario64SceneDesc('tst_03', 'tst_03'),
    new PaperMario64SceneDesc('tst_04', 'tst_04'),
    new PaperMario64SceneDesc('tst_10', 'tst_10'),
    new PaperMario64SceneDesc('tst_11', 'tst_11'),
    new PaperMario64SceneDesc('tst_12', 'tst_12'),
    new PaperMario64SceneDesc('tst_13', 'tst_13'),
    new PaperMario64SceneDesc('tst_20', 'tst_20'),
    new PaperMario64SceneDesc('end_00', 'end_00'),
    new PaperMario64SceneDesc('end_01', 'end_01'),
    new PaperMario64SceneDesc('gv_01', 'gv_01'),
    new PaperMario64SceneDesc('mgm_03', 'mgm_03'),
];

export const sceneGroup: Viewer.SceneGroup = { id, name, sceneDescs };

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTTYD/AnimGroup.ts","encoding":"utf8","bytes":49089,"sha256":"b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1"} -->
~~~~~~~~~~~~text

import { ReadonlyMat4, mat4, vec3 } from "gl-matrix";
import ArrayBufferSlice from "../ArrayBufferSlice.js";
import BitMap from "../BitMap.js";
import { computeViewSpaceDepthFromWorldSpacePoint } from "../Camera.js";
import { BTIData, TEX1_SamplerSub } from "../Common/JSYSTEM/JUTTexture.js";
import { AbortedCallback, DataFetcher } from "../DataFetcher.js";
import { MathConstants, computeModelMatrixS, computeModelMatrixT, getMatrixTranslation } from "../MathHelpers.js";
import { Endianness } from "../endian.js";
import { GfxTopology, convertToTrianglesRange, getTriangleIndexCountForTopologyIndexCount } from "../gfx/helpers/TopologyHelpers.js";
import { GfxBuffer, GfxBufferFrequencyHint, GfxBufferUsage, GfxDevice, GfxFormat, GfxIndexBufferDescriptor, GfxInputLayout, GfxSampler, GfxVertexBufferDescriptor } from "../gfx/platform/GfxPlatform.js";
import { GfxRenderCache } from "../gfx/render/GfxRenderCache.js";
import { GfxRenderInst, GfxRenderInstManager, GfxRendererLayer, setSortKeyDepth, setSortKeyLayer } from "../gfx/render/GfxRenderInstManager.js";
import { GXMaterialBuilder } from "../gx/GXMaterialBuilder.js";
import { GX_Array, GX_VtxAttrFmt, GX_VtxDesc, GX_VtxDescOutputMode, LoadedVertexLayout, compileLoadedVertexLayout } from "../gx/gx_displaylist.js";
import * as GX from "../gx/gx_enum.js";
import { DrawParams, GXMaterialHelperGfx, MaterialParams, createInputLayout, translateTexFilterGfx, translateWrapModeGfx } from "../gx/gx_render.js";
import { align, assert, assertExists, nArray, readString } from "../util.js";
import { ViewerRenderInput } from "../viewer.js";
import * as TPL from "./tpl.js";
import { mapSetMaterialTev } from "./world.js";

export interface AnimGroup {
    anmFilename: string;
    texFilename: string;
    buildTime: string;
    groups: AnimGroupData_Group[];
    shapes: AnimGroupData_Shape[];
    texBase: AnimGroupData_TexBase[];
    texMtxs: AnimGroup_TexMtx[];
    // One per texture in the TPL.
    textures: AnimGroupData_Texture[];
    node: Float32Array;
    vis: BitMap;
    anims: AnimGroupData_Animation[];
    hasAnyVtxAnm: boolean;
    bufferVtxPos: ArrayBufferSlice;
    bufferVtxNrm: ArrayBufferSlice;
}

interface AnimGroupData_Draw {
    tevMode: number;
    texId: number[];
    vertexCount: number;
    indexCount: number;
    loadedVertexLayout: LoadedVertexLayout;
    loadedVertexData: ArrayBuffer;
    loadedIndexData: Uint16Array;
    sourceIndexData: ArrayLike<number>[];
}

interface AnimGroupData_Shape {
    name: string;
    vtxArrays: GX_Array[];
    draws: AnimGroupData_Draw[];
    dispMode: number;
    cullMode: GX.CullMode;
}

class AnimGroup_TexMtx {
    public textureIdxAdd = 0;
    public transS = 0.0;
    public transT = 0.0;
    public scaleS = 1.0;
    public scaleT = 1.0;
    public rotate = 0.0;

    public copy(o: AnimGroup_TexMtx): void {
        this.textureIdxAdd = o.textureIdxAdd;
        this.transS = o.transS;
        this.transT = o.transT;
        this.scaleS = o.scaleS;
        this.scaleT = o.scaleT;
        this.rotate = o.rotate;
    }
}

interface AnimGroupData_TexBase {
    textureIdxBase: number;
    wrapFlags: number;
}

interface AnimGroupData_Texture {
    texArcIdx: number;
    texType: number;
    name: string;
}

interface AnimGroupData_Group {
    name: string;
    nextSiblingIdx: number;
    firstChildIdx: number;
    shapeIdx: number;
    visIdx: number;
    nodeIdx: number;
    ssc: boolean;
}

interface AnimGroupData_VtxUpd {
    indexDelta: number;
    xDelta: number;
    yDelta: number;
    zDelta: number;
}

interface AnimGroupData_TexMtxUpd {
    indexDelta: number;
    textureIdxDelta: number;
    transSDelta: number;
    transTDelta: number;
}

interface AnimGroupData_VisUpd {
    indexDelta: number;
    value: boolean;
}

interface AnimGroupData_NodeUpd {
    indexDelta: number;
    valueDelta: number;
    tangentIn: number;
    tangentOut: number;
}

interface AnimGroupData_Keyframe {
    time: number;
    vtxPosUpd: AnimGroupData_VtxUpd[];
    vtxNrmUpd: AnimGroupData_VtxUpd[];
    texMtxUpd: AnimGroupData_TexMtxUpd[];
    visUpd: AnimGroupData_VisUpd[];
    nodeUpd: AnimGroupData_NodeUpd[];
}

interface AnimGroupData_Animation {
    name: string;
    loop: boolean;
    timeStart: number;
    timeEnd: number;
    hasVtxAnm: boolean;
    keyframes: AnimGroupData_Keyframe[];
}

function animGroupDrawLoadVertexData(draw: AnimGroupData_Draw, vtxArrays: GX_Array[]): void {
    const dstView = new DataView(draw.loadedVertexData);
    for (let attr = 0; attr <= GX.Attr.MAX; attr++) {
        const srcArray = vtxArrays[attr];
        if (srcArray === undefined)
            continue;

        const srcView = srcArray.buffer.createDataView();

        const dstStride = draw.loadedVertexLayout.vertexBufferStrides[0];
        const dstBaseOffs = draw.loadedVertexLayout.vertexAttributeOffsets[attr];
        if (dstBaseOffs === undefined)
            continue;

        // assume input == output here
        const format = draw.loadedVertexLayout.vertexAttributeFormats[attr];

        const idxArray = draw.sourceIndexData[attr];
        for (let i = 0; i < idxArray.length; i++) {
            const srcIdx = idxArray[i];
            const srcOffs = srcIdx * srcArray.stride + srcArray.offs;
            const dstOffs = dstBaseOffs + dstStride * i;
            if (format === GfxFormat.F32_RG) {
                dstView.setFloat32(dstOffs + 0x00, srcView.getFloat32(srcOffs + 0x00), true);
                dstView.setFloat32(dstOffs + 0x04, srcView.getFloat32(srcOffs + 0x04), true);
            } else if (format === GfxFormat.F32_RGB) {
                dstView.setFloat32(dstOffs + 0x00, srcView.getFloat32(srcOffs + 0x00), true);
                dstView.setFloat32(dstOffs + 0x04, srcView.getFloat32(srcOffs + 0x04), true);
                dstView.setFloat32(dstOffs + 0x08, srcView.getFloat32(srcOffs + 0x08), true);
            } else if (format === GfxFormat.U8_RGBA_NORM) {
                dstView.setUint32(dstOffs + 0x00, srcView.getUint32(srcOffs + 0x00));
            } else {
                throw new Error("whoops");
            }
        }
    }
}

export function parse(buffer: ArrayBufferSlice): AnimGroup {
    const view = buffer.createDataView();

    const size = view.getUint32(0x00);
    const anmFilename = readString(buffer, 0x04, 0x40, true);
    const texFilename = readString(buffer, 0x44, 0x40, true);
    const buildTime = readString(buffer, 0x84, 0x40, true);
    const dispModeMask = view.getUint32(0xC8);
    const radius = view.getUint32(0xC8);
    const height = view.getUint32(0xCC);
    const bboxMinX = view.getFloat32(0xD0);
    const bboxMinY = view.getFloat32(0xD4);
    const bboxMinZ = view.getFloat32(0xD8);
    const bboxMaxX = view.getFloat32(0xDC);
    const bboxMaxY = view.getFloat32(0xE0);
    const bboxMaxZ = view.getFloat32(0xE4);

    const shapeCount = view.getUint32(0xE8);
    const drawCallCount = view.getUint32(0xEC);
    const bufferVtxPosCount = view.getUint32(0xF0);
    const bufferIdxPosCount = view.getUint32(0xF4);
    const bufferVtxNrmCount = view.getUint32(0xF8);
    const bufferIdxNrmCount = view.getUint32(0xFC);
    const bufferVtxClrCount = view.getUint32(0x100);
    const bufferIdxClr0Count = view.getUint32(0x104);
    const bufferIdxTexCount = nArray(8, (i) => view.getUint32(0x108 + i * 0x04));
    const bufferVtxTexCount = view.getUint32(0x128);
    const texMtxCount = view.getUint32(0x12C);
    const texBaseCount = view.getUint32(0x130);
    const textureCount = view.getUint32(0x134);
    const drawCount = view.getUint32(0x138);
    const visCount = view.getUint32(0x13C);
    const nodeCount = view.getUint32(0x140);
    const groupCount = view.getUint32(0x144);
    const animTableCount = view.getUint32(0x148);

    const shapeOffs = view.getUint32(0x14C);
    const drawCallOffs = view.getUint32(0x150);
    const bufferVtxPosOffs = view.getUint32(0x154);
    const bufferIdxPosOffs = view.getUint32(0x158);
    const bufferVtxNrmOffs = view.getUint32(0x15C);
    const bufferIdxNrmOffs = view.getUint32(0x160);
    const bufferVtxClrOffs = view.getUint32(0x164);
    const bufferIdxClr0Offs = view.getUint32(0x168);
    const bufferIdxTexOffs = nArray(8, (i) => view.getUint32(0x16C + i * 0x04));
    const bufferVtxTexOffs = view.getUint32(0x18C);
    const texMtxOffs = view.getUint32(0x190);
    const texBaseOffs = view.getUint32(0x194);
    const textureOffs = view.getUint32(0x198);
    const drawOffs = view.getUint32(0x19C);
    const visOffs = view.getUint32(0x1A0);
    const nodeOffs = view.getUint32(0x1A4);
    const groupOffs = view.getUint32(0x1A8);
    const animTableOffs = view.getUint32(0x1AC);

    const bufferVtxPos = buffer.subarray(bufferVtxPosOffs, bufferVtxPosCount * 0x0C);
    const bufferVtxNrm = buffer.subarray(bufferVtxNrmOffs, bufferVtxNrmCount * 0x0C);
    const bufferVtxClr = buffer.subarray(bufferVtxClrOffs, bufferVtxClrCount * 0x0C);

    // Since animations can modify the vertex animations, we use the two-stage load process where we first
    // decode topologies, and then we fill in with actual array data later.

    const shapes: AnimGroupData_Shape[] = [];
    let shapeIdx = shapeOffs;
    for (let i = 0; i < shapeCount; i++, shapeIdx += 0xA8) {
        const name = readString(buffer, shapeIdx + 0x00, 0x40, true);

        // Gather vertex arrays.
        const vtxPosFirst = view.getUint32(shapeIdx + 0x40);
        const vtxPosCount = view.getUint32(shapeIdx + 0x44);
        const vtxNrmFirst = view.getUint32(shapeIdx + 0x48);
        const vtxNrmCount = view.getUint32(shapeIdx + 0x4C);
        const vtxClrFirst = view.getUint32(shapeIdx + 0x50);
        const vtxClrCount = view.getUint32(shapeIdx + 0x54);

        const vtxArrays: GX_Array[] = [];
        vtxArrays[GX.Attr.POS] = { buffer: bufferVtxPos, offs: vtxPosFirst * 0x0C, stride: 0x0C };
        vtxArrays[GX.Attr.NRM] = { buffer: bufferVtxNrm, offs: vtxNrmFirst * 0x0C, stride: 0x0C };
        vtxArrays[GX.Attr.CLR0] = { buffer: bufferVtxClr, offs: vtxClrFirst * 0x04, stride: 0x04 };
        for (let t = 0; t < 8; t++) {
            const texArrayIdx = 0;
            const vtxTexFirst = view.getUint32(shapeIdx + 0x58 + texArrayIdx * 0x08);
            const vtxTexCount = view.getUint32(shapeIdx + 0x5C + texArrayIdx * 0x08);
            vtxArrays[GX.Attr.TEX0 + t] = { buffer: buffer.subarray(bufferVtxTexOffs + vtxTexFirst * 0x08, vtxTexCount * 0x08), offs: 0, stride: 0x08 };
        }

        // Parse shape draws.
        const drawStart = view.getUint32(shapeIdx + 0x98);
        const drawCount = view.getUint32(shapeIdx + 0x9C);
        const draws: AnimGroupData_Draw[] = [];
        for (let d = 0; d < drawCount; d++) {
            const drawIdx = drawOffs + (drawStart + d) * 0x6C;

            const texCount = view.getUint32(drawIdx + 0x00);

            const tevMode = view.getUint32(drawIdx + 0x08);
            const texId = nArray(texCount, (i) => view.getInt32(drawIdx + 0x10 + i * 0x04));

            const texArrayIdx = nArray(texCount, (i) => view.getInt8(drawIdx + 0x30 + i * 0x01));
            // We rely on the texArrayIdx array always being 0 for our loading scheme.
            for (let j = 0; j < texCount; j++)
                assert(texArrayIdx[j] === 0);

            const drawCallRunStart = view.getUint32(drawIdx + 0x38);
            const drawCallRunCount = view.getUint32(drawIdx + 0x3C);
            const idxPosStart = view.getUint32(drawIdx + 0x40);
            const idxNrmStart = view.getUint32(drawIdx + 0x44);
            const idxClr0Start = view.getUint32(drawIdx + 0x48);
            const idxTexStart = nArray(8, (i) => view.getUint32(drawIdx + 0x4C + i * 0x04));

            const vcd: GX_VtxDesc[] = [];
            const vat: GX_VtxAttrFmt[] = [];

            assert(vtxPosCount > 0);
            vcd[GX.Attr.POS] = { type: GX.AttrType.INDEX16, outputMode: vtxArrays[GX.Attr.POS].buffer.byteLength > 0 ? GX_VtxDescOutputMode.VertexData : GX_VtxDescOutputMode.None };
            vat[GX.Attr.POS] = { compCnt: GX.CompCnt.POS_XYZ, compType: GX.CompType.F32, compShift: 0 };
            vcd[GX.Attr.NRM] = { type: GX.AttrType.INDEX16, outputMode: vtxArrays[GX.Attr.NRM].buffer.byteLength > 0 ? GX_VtxDescOutputMode.VertexData : GX_VtxDescOutputMode.None };
            vat[GX.Attr.NRM] = { compCnt: GX.CompCnt.NRM_XYZ, compType: GX.CompType.F32, compShift: 0 };
            vcd[GX.Attr.CLR0] = { type: GX.AttrType.INDEX16, outputMode: vtxArrays[GX.Attr.CLR0].buffer.byteLength > 0 ? GX_VtxDescOutputMode.VertexData : GX_VtxDescOutputMode.None };
            vat[GX.Attr.CLR0] = { compCnt: GX.CompCnt.CLR_RGBA, compType: GX.CompType.RGBA8, compShift: 0 };

            for (let j = 0; j < texCount; j++) {
                const attr = GX.Attr.TEX0 + j;
                vcd[attr] = { type: GX.AttrType.INDEX16, outputMode: vtxArrays[attr].buffer.byteLength > 0 ? GX_VtxDescOutputMode.VertexData : GX_VtxDescOutputMode.None };
                vat[attr] = { compCnt: GX.CompCnt.TEX_ST, compType: GX.CompType.F32, compShift: 0 };
            }

            const loadedVertexLayout = compileLoadedVertexLayout(vcd, false);
            const sourceIndexData: Uint32Array[] = [];

            let vertexCount = 0, indexCount = 0;
            let drawCallIdx = drawCallOffs + drawCallRunStart * 0x08;
            for (let j = 0; j < drawCallRunCount; j++, drawCallIdx += 0x08) {
                const elemVertCount = view.getUint32(drawCallIdx + 0x04);
                vertexCount += elemVertCount;
                indexCount += getTriangleIndexCountForTopologyIndexCount(GfxTopology.TriFans, elemVertCount);
            }

            if (vertexCount === 0)
                continue;

            // Copy and merge our source index data
            sourceIndexData[GX.Attr.POS] = new Uint32Array(vertexCount);
            sourceIndexData[GX.Attr.NRM] = new Uint32Array(vertexCount);
            sourceIndexData[GX.Attr.CLR0] = new Uint32Array(vertexCount);
            for (let t = 0; t < texCount; t++)
                sourceIndexData[GX.Attr.TEX0 + t] = new Uint32Array(vertexCount);

            const loadedIndexData = new Uint16Array(indexCount);
            vertexCount = 0;
            indexCount = 0;
            drawCallIdx = drawCallOffs + drawCallRunStart * 0x08;
            for (let j = 0; j < drawCallRunCount; j++, drawCallIdx += 0x08) {
                const elemIdxStart = view.getUint32(drawCallIdx + 0x00);
                const elemVertCount = view.getUint32(drawCallIdx + 0x04);

                sourceIndexData[GX.Attr.POS].set(buffer.createTypedArray(Uint32Array, bufferIdxPosOffs + (elemIdxStart + idxPosStart) * 4, elemVertCount, Endianness.BIG_ENDIAN), vertexCount);
                sourceIndexData[GX.Attr.NRM].set(buffer.createTypedArray(Uint32Array, bufferIdxNrmOffs + (elemIdxStart + idxNrmStart) * 4, elemVertCount, Endianness.BIG_ENDIAN), vertexCount);
                sourceIndexData[GX.Attr.CLR0].set(buffer.createTypedArray(Uint32Array, bufferIdxClr0Offs + (elemIdxStart + idxClr0Start) * 4, elemVertCount, Endianness.BIG_ENDIAN), vertexCount);
                for (let t = 0; t < texCount; t++)
                    sourceIndexData[GX.Attr.TEX0 + t].set(buffer.createTypedArray(Uint32Array, bufferIdxTexOffs[t] + (elemIdxStart + idxTexStart[t]) * 4, elemVertCount, Endianness.BIG_ENDIAN), vertexCount);

                indexCount += convertToTrianglesRange(loadedIndexData, indexCount, GfxTopology.TriFans, vertexCount, elemVertCount);
                vertexCount += elemVertCount;
            }

            const loadedVertexData = new ArrayBuffer(loadedVertexLayout.vertexBufferStrides[0] * vertexCount);
            const draw: AnimGroupData_Draw = { tevMode, texId, vertexCount, indexCount, loadedVertexLayout, loadedVertexData, loadedIndexData, sourceIndexData };
            animGroupDrawLoadVertexData(draw, vtxArrays);
            draws.push(draw);
        }

        const dispMode = view.getUint32(shapeIdx + 0xA0);

        const cullModeRaw = view.getUint32(shapeIdx + 0xA4);
        const cullModeTable: GX.CullMode[] = [GX.CullMode.BACK, GX.CullMode.FRONT, GX.CullMode.NONE, GX.CullMode.NONE];
        const cullMode = cullModeTable[cullModeRaw];

        const shape: AnimGroupData_Shape = { name, vtxArrays, draws, dispMode, cullMode };
        shapes.push(shape);
    }

    const texMtxs: AnimGroup_TexMtx[] = [];
    let texMtxIdx = texMtxOffs;
    for (let i = 0; i < texMtxCount; i++, texMtxIdx += 0x18) {
        const texMtx = new AnimGroup_TexMtx();
        texMtx.textureIdxAdd = view.getUint8(texMtxIdx + 0x00);
        texMtx.transS = view.getFloat32(texMtxIdx + 0x04);
        texMtx.transT = view.getFloat32(texMtxIdx + 0x08);
        texMtx.scaleS = view.getFloat32(texMtxIdx + 0x0C);
        texMtx.scaleT = view.getFloat32(texMtxIdx + 0x10);
        texMtx.rotate = view.getFloat32(texMtxIdx + 0x14);
        texMtxs.push(texMtx);
    }

    const texBase: AnimGroupData_TexBase[] = [];
    let texBaseIdx = texBaseOffs;
    for (let i = 0; i < texBaseCount; i++, texBaseIdx += 0x08) {
        const textureIdxBase = view.getUint32(texBaseIdx + 0x00);
        const wrapFlags = view.getUint32(texBaseIdx + 0x04);
        texBase.push({ textureIdxBase, wrapFlags });
    }

    const textures: AnimGroupData_Texture[] = [];
    let textureIdx = textureOffs;
    for (let i = 0; i < textureCount; i++, textureIdx += 0x40) {
        const texArcIdx = view.getUint32(textureIdx + 0x04);
        const texType = view.getUint32(textureIdx + 0x08);
        const name = readString(buffer, textureIdx + 0x0C, 0x28, true);
        textures.push({ texArcIdx, texType, name });
    }

    const groups: AnimGroupData_Group[] = [];
    let groupIdx = groupOffs;
    for (let i = 0; i < groupCount; i++, groupIdx += 0x58) {
        const name = readString(buffer, groupIdx + 0x00, 0x40, true);
        const nextSiblingIdx = view.getInt32(groupIdx + 0x40);
        const firstChildIdx = view.getInt32(groupIdx + 0x44);
        const shapeIdx = view.getInt32(groupIdx + 0x48);
        const visIdx = view.getUint32(groupIdx + 0x4C);
        const nodeIdx = view.getUint32(groupIdx + 0x50);
        const ssc = !!view.getUint32(groupIdx + 0x54);
        groups.push({ name, nextSiblingIdx, firstChildIdx, shapeIdx, visIdx, nodeIdx, ssc });
    }

    const node = buffer.createTypedArray(Float32Array, nodeOffs, nodeCount, Endianness.BIG_ENDIAN);

    const vis = new BitMap(visCount);
    let visIdx = visOffs;
    for (let i = 0; i < visCount; i++, visIdx++)
        vis.setBit(i, !!view.getUint8(visIdx));

    let hasAnyVtxAnm = false;
    let animTableIdx = animTableOffs;
    const anims: AnimGroupData_Animation[] = [];
    for (let i = 0; i < animTableCount; i++, animTableIdx += 0x40) {
        const name = readString(buffer, animTableIdx + 0x00, 0x3C, true);

        const dataOffs = view.getUint32(animTableIdx + 0x3C);
        if (dataOffs === 0) {
            console.warn("AnimGroup has animation with no data:", name);
            continue;
        }

        const size = view.getUint32(dataOffs + 0x00);
        const loopCount = view.getUint32(dataOffs + 0x04);
        const frameCount = view.getUint32(dataOffs + 0x08);
        const vtxPosUpdCount = view.getUint32(dataOffs + 0x0C);
        const vtxNrmUpdCount = view.getUint32(dataOffs + 0x10);
        const texMtxUpdCount = view.getUint32(dataOffs + 0x14);
        const visUpdCount = view.getUint32(dataOffs + 0x18);
        const nodeUpdCount = view.getUint32(dataOffs + 0x1C);

        const loopOffs = dataOffs + view.getUint32(dataOffs + 0x24);
        const frameOffs = dataOffs + view.getUint32(dataOffs + 0x28);
        const vtxPosUpdOffs = dataOffs + view.getUint32(dataOffs + 0x2C);
        const vtxNrmUpdOffs = dataOffs + view.getUint32(dataOffs + 0x30);
        const texMtxUpdOffs = dataOffs + view.getUint32(dataOffs + 0x34);
        const visUpdOffs = dataOffs + view.getUint32(dataOffs + 0x38);
        const nodeUpdOffs = dataOffs + view.getUint32(dataOffs + 0x3C);

        // Animation timing information.
        assert(loopCount === 1);
        const loop = !!view.getUint32(loopOffs + 0x00);
        const timeStart = view.getFloat32(loopOffs + 0x04);
        const timeEnd = view.getFloat32(loopOffs + 0x08);
        const hasVtxAnm = vtxPosUpdCount > 0 || vtxNrmUpdCount > 0;
        if (hasVtxAnm)
            hasAnyVtxAnm = true;

        assert(frameCount >= 1);
        let frameIdx = frameOffs;
        const keyframes: AnimGroupData_Keyframe[] = [];
        for (let j = 0; j < frameCount; j++, frameIdx += 0x2C) {
            const time = view.getFloat32(frameIdx + 0x00);

            const vtxPosUpdStart = view.getUint32(frameIdx + 0x04);
            const vtxPosUpdCount = view.getUint32(frameIdx + 0x08);
            const vtxPosUpd: AnimGroupData_VtxUpd[] = [];
            let vtxPosUpdIdx = vtxPosUpdOffs + vtxPosUpdStart * 0x04;
            for (let k = 0; k < vtxPosUpdCount; k++, vtxPosUpdIdx += 0x04) {
                const indexDelta = view.getUint8(vtxPosUpdIdx + 0x00);
                const xDelta = view.getInt8(vtxPosUpdIdx + 0x01) * 1/16.0;
                const yDelta = view.getInt8(vtxPosUpdIdx + 0x02) * 1/16.0;
                const zDelta = view.getInt8(vtxPosUpdIdx + 0x03) * 1/16.0;
                vtxPosUpd.push({ indexDelta, xDelta, yDelta, zDelta });
            }

            const vtxNrmUpdStart = view.getUint32(frameIdx + 0x0C);
            const vtxNrmUpdCount = view.getUint32(frameIdx + 0x10);
            const vtxNrmUpd: AnimGroupData_VtxUpd[] = [];
            let vtxNrmUpdIdx = vtxNrmUpdOffs + vtxNrmUpdStart * 0x04;
            for (let k = 0; k < vtxNrmUpdCount; k++, vtxNrmUpdIdx += 0x04) {
                const indexDelta = view.getUint8(vtxNrmUpdIdx + 0x00);
                const xDelta = view.getInt8(vtxNrmUpdIdx + 0x01) * 1/16.0;
                const yDelta = view.getInt8(vtxNrmUpdIdx + 0x02) * 1/16.0;
                const zDelta = view.getInt8(vtxNrmUpdIdx + 0x03) * 1/16.0;
                vtxNrmUpd.push({ indexDelta, xDelta, yDelta, zDelta });
            }

            const texMtxUpdStart = view.getUint32(frameIdx + 0x14);
            const texMtxUpdCount = view.getUint32(frameIdx + 0x18);
            const texMtxUpd: AnimGroupData_TexMtxUpd[] = [];
            let texMtxUpdIdx = texMtxUpdOffs + texMtxUpdStart * 0x0C;
            for (let k = 0; k < texMtxUpdCount; k++, texMtxUpdIdx += 0x0C) {
                const indexDelta = view.getUint8(texMtxUpdIdx + 0x00);
                const textureIdxDelta = view.getInt8(texMtxUpdIdx + 0x01);
                const transSDelta = view.getFloat32(texMtxUpdIdx + 0x04);
                const transTDelta = view.getFloat32(texMtxUpdIdx + 0x08);
                texMtxUpd.push({ indexDelta, textureIdxDelta, transSDelta, transTDelta });
            }

            const visUpdStart = view.getUint32(frameIdx + 0x1C);
            const visUpdCount = view.getUint32(frameIdx + 0x20);
            const visUpd: AnimGroupData_VisUpd[] = [];
            let visUpdIdx = visUpdOffs + visUpdStart * 0x02;
            for (let k = 0; k < visUpdCount; k++, visUpdIdx += 0x02) {
                const indexDelta = view.getUint8(visUpdIdx + 0x00);
                const rawValue = view.getInt8(visUpdIdx + 0x01);
                // SPM seems to use this in some animations. Does it mean something?
                if (rawValue === 0)
                    continue;
                assert(rawValue === 1 || rawValue === -1);
                const value = rawValue === 1 ? true : false;
                visUpd.push({ indexDelta, value });
            }

            const nodeUpdStart = view.getUint32(frameIdx + 0x24);
            const nodeUpdCount = view.getUint32(frameIdx + 0x28);
            const nodeUpd: AnimGroupData_NodeUpd[] = [];
            let nodeUpdIdx = nodeUpdOffs + nodeUpdStart * 0x04;
            for (let k = 0; k < nodeUpdCount; k++, nodeUpdIdx += 0x04) {
                const indexDelta = view.getUint8(nodeUpdIdx + 0x00);
                const valueDelta = view.getInt8(nodeUpdIdx + 0x01) * 1/16.0;
                const tangentInDeg = view.getInt8(nodeUpdIdx + 0x02);
                const tangentOutDeg = view.getInt8(nodeUpdIdx + 0x03);
                assert(tangentInDeg >= -89 && tangentInDeg <= 89);
                assert(tangentOutDeg >= -89 && tangentOutDeg <= 90);
                const tangentIn = Math.tan(MathConstants.DEG_TO_RAD * tangentInDeg);
                // Special case -- tangentOutDeg 90 means "instant"
                const tangentOut = tangentOutDeg === 90 ? Infinity : Math.tan(MathConstants.DEG_TO_RAD * tangentOutDeg);
                nodeUpd.push({ indexDelta, valueDelta, tangentIn, tangentOut });
            }

            keyframes.push({ time, vtxPosUpd, vtxNrmUpd, texMtxUpd, visUpd, nodeUpd });
        }

        anims.push({ name, loop, timeStart, timeEnd, hasVtxAnm, keyframes });
    }

    return { anmFilename, texFilename, buildTime, groups, shapes, texMtxs, texBase, textures, node, vis, anims, hasAnyVtxAnm, bufferVtxPos, bufferVtxNrm };
}

export class AnimGroupData {
    public textureData: BTIData[] = [];

    constructor(device: GfxDevice, cache: GfxRenderCache, public animGroup: AnimGroup, public tpl: TPL.TPL) {
        this.textureData = this.tpl.textures.map((tex) => {
            return new BTIData(device, cache, tex);
        });
    }

    public destroy(device: GfxDevice): void {
        for (let i = 0; i < this.textureData.length; i++)
            this.textureData[i].destroy(device);
    }
}

function translateSampler(cache: GfxRenderCache, sampler: TEX1_SamplerSub, wrapS: GX.WrapMode, wrapT: GX.WrapMode): GfxSampler {
    const isNoMip = sampler.minFilter === GX.TexFilter.LINEAR || sampler.minFilter === GX.TexFilter.NEAR;
    const [minFilter, mipFilter] = translateTexFilterGfx(sampler.minFilter);
    const [magFilter]            = translateTexFilterGfx(sampler.magFilter);

    const gfxSampler = cache.createSampler({
        wrapS: translateWrapModeGfx(wrapS),
        wrapT: translateWrapModeGfx(wrapT),
        minFilter, mipFilter, magFilter,
        minLOD: sampler.minLOD,
        maxLOD: isNoMip ? sampler.minLOD : sampler.maxLOD,
    });

    return gfxSampler;
}

const materialParams = new MaterialParams();
const drawParams = new DrawParams();
const scratchVec3a = vec3.create();

class AnimGroupData_ShapeDraw {
    public inputLayout: GfxInputLayout;

    constructor(cache: GfxRenderCache, public vertexBufferDescriptors: GfxVertexBufferDescriptor[], public indexBufferDescriptor: GfxIndexBufferDescriptor, public loadedVertexLayout: LoadedVertexLayout, public indexOffset: number, public indexCount: number) {
        this.inputLayout = createInputLayout(cache, loadedVertexLayout);
    }

    public setOnRenderInst(renderInst: GfxRenderInst): void {
        renderInst.setVertexInput(this.inputLayout, this.vertexBufferDescriptors, this.indexBufferDescriptor);
        renderInst.setDrawCount(this.indexCount, this.indexOffset);
    }
}

class AnimGroupInstance_Shape {
    private shapeDraw: AnimGroupData_ShapeDraw[];
    private materialHelper: GXMaterialHelperGfx[];
    private renderLayers: GfxRendererLayer[] = [];
    private vtxBuffer: GfxBuffer;
    private idxBuffer: GfxBuffer;
    private visible = true;

    constructor(device: GfxDevice, cache: GfxRenderCache, private animGroupData: AnimGroupData, private shape: AnimGroupData_Shape) {
        let vtxByteCount = 0, idxByteCount = 0;
        for (let i = 0; i < this.shape.draws.length; i++) {
            vtxByteCount += this.shape.draws[i].loadedVertexData.byteLength;
            idxByteCount += this.shape.draws[i].loadedIndexData.byteLength;
        }
        this.vtxBuffer = device.createBuffer(vtxByteCount, GfxBufferUsage.Vertex, this.animGroupData.animGroup.hasAnyVtxAnm ? GfxBufferFrequencyHint.Dynamic : GfxBufferFrequencyHint.Static);
        this.idxBuffer = device.createBuffer(idxByteCount, GfxBufferUsage.Index, GfxBufferFrequencyHint.Static);

        let vtxByteOffset = 0, idxByteOffset = 0;
        this.shapeDraw = this.shape.draws.map((draw, i) => {
            const vertexBuffer: GfxVertexBufferDescriptor = { buffer: this.vtxBuffer, byteOffset: vtxByteOffset };
            const indexBuffer: GfxIndexBufferDescriptor = { buffer: this.idxBuffer, byteOffset: idxByteOffset };
            device.uploadBufferData(this.vtxBuffer, vtxByteOffset, new Uint8Array(draw.loadedVertexData));
            device.uploadBufferData(this.idxBuffer, idxByteOffset, new Uint8Array(draw.loadedIndexData.buffer));
            vtxByteOffset += draw.loadedVertexData.byteLength;
            idxByteOffset += draw.loadedIndexData.byteLength;
            return new AnimGroupData_ShapeDraw(cache, [vertexBuffer], indexBuffer, draw.loadedVertexLayout, 0, draw.indexCount);
        });

        this.materialHelper = this.shape.draws.map((draw, idx) => {
            const mb = new GXMaterialBuilder();
            mb.setCullMode(this.shape.cullMode);
            mb.setChanCtrl(GX.ColorChannelID.COLOR0, false, GX.ColorSrc.REG, GX.ColorSrc.VTX, 0, GX.DiffuseFunction.CLAMP, GX.AttenuationFunction.NONE);

            for (let i = 0; i < draw.texId.length; i++)
                mb.setTexCoordGen(GX.TexCoordID.TEXCOORD0 + i, GX.TexGenType.MTX2x4, GX.TexGenSrc.TEX0 + i, GX.TexGenMatrix.TEXMTX0 + i * 3);

            mapSetMaterialTev(mb, draw.texId.length, draw.tevMode);
            mb.setChanCtrl(GX.ColorChannelID.ALPHA0, false, GX.ColorSrc.REG, GX.ColorSrc.VTX, 0, GX.DiffuseFunction.CLAMP, GX.AttenuationFunction.NONE);

            if (this.shape.dispMode === 0 || this.shape.dispMode === 2) {
                mb.setBlendMode(GX.BlendMode.NONE, GX.BlendFactor.ONE, GX.BlendFactor.ZERO);
                mb.setAlphaCompare(GX.CompareType.GEQUAL, 0x80, GX.AlphaOp.OR, GX.CompareType.NEVER, 0);
                mb.setZMode(true, GX.CompareType.LEQUAL, true);
                if (this.shape.dispMode === 0)
                    this.renderLayers[idx] = GfxRendererLayer.ALPHA_TEST;
                else
                    this.renderLayers[idx] = GfxRendererLayer.TRANSLUCENT + 1;
            } else if (this.shape.dispMode === 1) {
                mb.setBlendMode(GX.BlendMode.NONE, GX.BlendFactor.ONE, GX.BlendFactor.ZERO);
                mb.setAlphaCompare(GX.CompareType.ALWAYS, 0, GX.AlphaOp.AND, GX.CompareType.ALWAYS, 0);
                mb.setZMode(true, GX.CompareType.LEQUAL, true);
                this.renderLayers[idx] = GfxRendererLayer.OPAQUE;
            } else if (this.shape.dispMode === 3) {
                mb.setBlendMode(GX.BlendMode.BLEND, GX.BlendFactor.SRCALPHA, GX.BlendFactor.INVSRCALPHA);
                mb.setAlphaCompare(GX.CompareType.ALWAYS, 0, GX.AlphaOp.AND, GX.CompareType.ALWAYS, 0);
                mb.setZMode(true, GX.CompareType.LEQUAL, false);
                this.renderLayers[idx] = GfxRendererLayer.TRANSLUCENT;
            }

            mb.setUsePnMtxIdx(false);

            return new GXMaterialHelperGfx(mb.finish());
        });
    }

    public runAndUploadVertexData(device: GfxDevice, animVtxPos: ArrayBufferSlice, animVtxNrm: ArrayBufferSlice): void {
        const vtxArrays: GX_Array[] = [];
        vtxArrays[GX.Attr.POS] = { buffer: animVtxPos, offs: 0, stride: 0x0C };
        vtxArrays[GX.Attr.NRM] = { buffer: animVtxNrm, offs: 0, stride: 0x0C };

        let vtxByteOffset = 0;
        for (let i = 0; i < this.shape.draws.length; i++) {
            const draw = this.shape.draws[i];
            animGroupDrawLoadVertexData(draw, vtxArrays);
            device.uploadBufferData(this.vtxBuffer, vtxByteOffset, new Uint8Array(draw.loadedVertexData));
            vtxByteOffset += draw.loadedVertexData.byteLength;
        }
    }

    public prepareToRender(device: GfxDevice, renderInstManager: GfxRenderInstManager, viewerInput: ViewerRenderInput, texMtxs: AnimGroup_TexMtx[], modelMatrix: ReadonlyMat4): void {
        if (!this.visible)
            return;

        const template = renderInstManager.pushTemplate();

        getMatrixTranslation(scratchVec3a, modelMatrix);
        const depth = computeViewSpaceDepthFromWorldSpacePoint(viewerInput.camera.viewMatrix, scratchVec3a);
        template.sortKey = setSortKeyDepth(template.sortKey, depth);
    
        for (let i = 0; i < this.shape.draws.length; i++) {
            const draw = this.shape.draws[i];
            const shapeDraw = this.shapeDraw[i];
            const materialHelper = this.materialHelper[i];

            const renderInst = renderInstManager.newRenderInst();
            shapeDraw.setOnRenderInst(renderInst);
            materialHelper.setOnRenderInst(renderInstManager.gfxRenderCache, renderInst);

            mat4.mul(drawParams.u_PosMtx[0], viewerInput.camera.viewMatrix, modelMatrix);
            materialHelper.allocateDrawParamsDataOnInst(renderInst, drawParams);

            for (let j = 0; j < draw.texId.length; j++) {
                const texId = draw.texId[j];
                const texBase = this.animGroupData.animGroup.texBase[texId];
                const texMtx = texMtxs[texId];

                const texture = this.animGroupData.animGroup.textures[texBase.textureIdxBase + texMtx.textureIdxAdd];
                const texArcIdx = texture.texArcIdx;

                computeTexMatrix(materialParams.u_TexMtx[j], texMtx);
                this.animGroupData.textureData[texArcIdx].fillTextureMapping(materialParams.m_TextureMapping[j]);

                if (texBase.wrapFlags >= 0) {
                    const wrapS = !!(texBase.wrapFlags & 0x04) ? GX.WrapMode.MIRROR : !!(texBase.wrapFlags & 0x01) ? GX.WrapMode.REPEAT : GX.WrapMode.CLAMP;
                    const wrapT = !!(texBase.wrapFlags & 0x08) ? GX.WrapMode.MIRROR : !!(texBase.wrapFlags & 0x02) ? GX.WrapMode.REPEAT : GX.WrapMode.CLAMP;
                    materialParams.m_TextureMapping[j].gfxSampler = translateSampler(renderInstManager.gfxRenderCache, this.animGroupData.textureData[texArcIdx].btiTexture, wrapS, wrapT);
                }
            }

            materialHelper.allocateMaterialParamsDataOnInst(renderInst, materialParams);
            renderInst.setSamplerBindingsFromTextureMappings(materialParams.m_TextureMapping);
            renderInst.sortKey = setSortKeyLayer(renderInst.sortKey, this.renderLayers[i]);

            renderInstManager.submitRenderInst(renderInst);
        }

        renderInstManager.popTemplate();
    }

    public destroy(device: GfxDevice): void {
        device.destroyBuffer(this.vtxBuffer);
        device.destroyBuffer(this.idxBuffer);
    }
}

const scratchMatrix = nArray(3, () => mat4.create());
function computeTexMatrix(dst: mat4, texMtx: AnimGroup_TexMtx): void {
    const scale = scratchMatrix[0];
    const rot = scratchMatrix[1];

    computeModelMatrixT(rot, 0.5, 0.5, 0.0);
    mat4.rotateZ(rot, rot, MathConstants.DEG_TO_RAD * -texMtx.rotate);
    computeModelMatrixT(scale, -0.5, -0.5, 0.0);
    mat4.mul(rot, rot, scale);

    computeModelMatrixT(dst, texMtx.transS, texMtx.transT, 0.0);
    mat4.mul(dst, rot, dst);

    computeModelMatrixS(scale, texMtx.scaleS, texMtx.scaleT, 1.0);
    mat4.mul(dst, dst, scale);
}

function computeNodeMatrix(dst: mat4, node: Float32Array, nodeIndex: number, sscParentIndex: number): void {
    const translationX    = node[nodeIndex + 0];
    const translationY    = node[nodeIndex + 1];
    const translationZ    = node[nodeIndex + 2];
    const scaleX          = node[nodeIndex + 3];
    const scaleY          = node[nodeIndex + 4];
    const scaleZ          = node[nodeIndex + 5];
    const rotation1X      = node[nodeIndex + 6];
    const rotation1Y      = node[nodeIndex + 7];
    const rotation1Z      = node[nodeIndex + 8];
    const rotation2X      = node[nodeIndex + 9];
    const rotation2Y      = node[nodeIndex + 10];
    const rotation2Z      = node[nodeIndex + 11];
    const rotationCenterX = node[nodeIndex + 12];
    const rotationCenterY = node[nodeIndex + 13];
    const rotationCenterZ = node[nodeIndex + 14];
    const scaleCenterX    = node[nodeIndex + 15];
    const scaleCenterY    = node[nodeIndex + 16];
    const scaleCenterZ    = node[nodeIndex + 17];
    const rotationPivotX  = node[nodeIndex + 18];
    const rotationPivotY  = node[nodeIndex + 19];
    const rotationPivotZ  = node[nodeIndex + 20];
    const scalePivotX     = node[nodeIndex + 21];
    const scalePivotY     = node[nodeIndex + 22];
    const scalePivotZ     = node[nodeIndex + 23];

    const scale = scratchMatrix[0];
    const rot = scratchMatrix[1];

    computeModelMatrixS(scale, scaleX, scaleY, scaleZ);

    computeModelMatrixT(scratchMatrix[2], scaleCenterX + scalePivotX, scaleCenterY + scalePivotY, scaleCenterZ + scalePivotZ);
    mat4.mul(scale, scratchMatrix[2], scale);
    computeModelMatrixT(scratchMatrix[2], -scaleCenterX, -scaleCenterY, -scaleCenterZ);
    mat4.mul(scale, scale, scratchMatrix[2]);

    mat4.identity(rot);
    mat4.rotateZ(rot, rot, MathConstants.DEG_TO_RAD * rotation2Z);
    mat4.rotateY(rot, rot, MathConstants.DEG_TO_RAD * rotation2Y);
    mat4.rotateX(rot, rot, MathConstants.DEG_TO_RAD * rotation2X);
    mat4.rotateZ(rot, rot, MathConstants.DEG_TO_RAD * rotation1Z * 2.0);
    mat4.rotateY(rot, rot, MathConstants.DEG_TO_RAD * rotation1Y * 2.0);
    mat4.rotateX(rot, rot, MathConstants.DEG_TO_RAD * rotation1X * 2.0);
    computeModelMatrixT(scratchMatrix[2], rotationCenterX + rotationPivotX, rotationCenterY + rotationPivotY, rotationCenterZ + rotationPivotZ);
    mat4.mul(rot, scratchMatrix[2], rot);
    computeModelMatrixT(scratchMatrix[2], -rotationCenterX, -rotationCenterY, -rotationCenterZ);
    mat4.mul(rot, rot, scratchMatrix[2]);

    if (sscParentIndex >= 0) {
        const parentScaleX = node[sscParentIndex + 3];
        const parentScaleY = node[sscParentIndex + 4];
        const parentScaleZ = node[sscParentIndex + 5];
        computeModelMatrixS(scratchMatrix[2], 1.0 / parentScaleX, 1.0 / parentScaleY, 1.0 / parentScaleZ);
        mat4.mul(rot, scratchMatrix[2], rot);
    }

    computeModelMatrixT(dst, translationX, translationY, translationZ);
    mat4.mul(dst, dst, rot);
    mat4.mul(dst, dst, scale);
}

class NodeMatrixStack {
    public stack: mat4[] = nArray(100, () => mat4.create());
    public top: number = 0;

    public push(): mat4 {
        this.top++;
        assert(this.top < this.stack.length - 1);
        return this.stack[this.top];
    }

    public pop(): void {
        this.top--;
        assert(this.top >= 0);
    }

    public get(o: number = 0): mat4 {
        const idx = this.top - o;
        assert(idx >= 0 && idx < this.stack.length - 1);
        return this.stack[idx];
    }
}

function findKeyframe(frames: AnimGroupData_Keyframe[], time: number): number {
    for (let i = 0; i < frames.length; i++)
        if (time < frames[i].time)
            return i;
    return -1;
}

export class AnimGroupInstance {
    private shapes: AnimGroupInstance_Shape[] = [];
    private nodeMatrixStack = new NodeMatrixStack();

    private animVtxPos: ArrayBufferSlice | null = null;
    private animVtxNrm: ArrayBufferSlice | null = null;
    private animTexMtx: AnimGroup_TexMtx[];
    private animVis: BitMap;
    private animNode: Float32Array;
    private anim: AnimGroupData_Animation | null = null;
    private animTime: number = 0;

    public modelMatrix = mat4.create();

    constructor(device: GfxDevice, cache: GfxRenderCache, private animGroupData: AnimGroupData) {
        const animGroup = this.animGroupData.animGroup;

        this.shapes = this.animGroupData.animGroup.shapes.map((shape) => {
            return new AnimGroupInstance_Shape(device, cache, this.animGroupData, shape);
        });

        if (animGroup.hasAnyVtxAnm) {
            this.animVtxPos = new ArrayBufferSlice(animGroup.bufferVtxPos.copyToBuffer());
            this.animVtxNrm = new ArrayBufferSlice(animGroup.bufferVtxNrm.copyToBuffer());
        }

        this.animTexMtx = nArray(animGroup.texMtxs.length, () => new AnimGroup_TexMtx());
        this.animVis = new BitMap(animGroup.vis.numBits);
        this.animNode = new Float32Array(animGroup.node.length);
        this.animReset();
    }

    public playAnimation(s: string): void {
        this.anim = assertExists(this.animGroupData.animGroup.anims.find((anim) => anim.name === s));
        this.animTime = 0;
    }

    private animReset(): void {
        const animGroup = this.animGroupData.animGroup;

        if (this.animVtxPos !== null)
            this.animVtxPos.createTypedArray(Uint8Array).set(animGroup.bufferVtxPos.createTypedArray(Uint8Array));
        if (this.animVtxNrm !== null)
            this.animVtxNrm.createTypedArray(Uint8Array).set(animGroup.bufferVtxNrm.createTypedArray(Uint8Array));
        for (let i = 0; i < animGroup.texMtxs.length; i++)
            this.animTexMtx[i].copy(animGroup.texMtxs[i]);
        this.animVis.copy(animGroup.vis);
        this.animNode.set(animGroup.node);
    }

    private animUpdFrame(frame: Readonly<AnimGroupData_Keyframe>, t: number, duration: number): void {
        let vtxPosIndex = 0;
        for (let i = 0; i < frame.vtxPosUpd.length; i++) {
            const vtxPosUpd = frame.vtxPosUpd[i];
            vtxPosIndex += vtxPosUpd.indexDelta;
            const animVtxPos = this.animVtxPos!.createDataView();
            animVtxPos.setFloat32(vtxPosIndex * 0x0C + 0x00, animVtxPos.getFloat32(vtxPosIndex * 0x0C + 0x00) + vtxPosUpd.xDelta * t);
            animVtxPos.setFloat32(vtxPosIndex * 0x0C + 0x04, animVtxPos.getFloat32(vtxPosIndex * 0x0C + 0x04) + vtxPosUpd.yDelta * t);
            animVtxPos.setFloat32(vtxPosIndex * 0x0C + 0x08, animVtxPos.getFloat32(vtxPosIndex * 0x0C + 0x08) + vtxPosUpd.zDelta * t);
        }

        let vtxNrmIndex = 0;
        for (let i = 0; i < frame.vtxNrmUpd.length; i++) {
            const vtxNrmUpd = frame.vtxNrmUpd[i];
            vtxNrmIndex += vtxNrmUpd.indexDelta;
            const animVtxNrm = this.animVtxNrm!.createDataView();
            animVtxNrm.setFloat32(vtxNrmIndex * 0x0C + 0x00, animVtxNrm.getFloat32(vtxNrmIndex * 0x0C + 0x00) + vtxNrmUpd.xDelta * t);
            animVtxNrm.setFloat32(vtxNrmIndex * 0x0C + 0x04, animVtxNrm.getFloat32(vtxNrmIndex * 0x0C + 0x04) + vtxNrmUpd.yDelta * t);
            animVtxNrm.setFloat32(vtxNrmIndex * 0x0C + 0x08, animVtxNrm.getFloat32(vtxNrmIndex * 0x0C + 0x08) + vtxNrmUpd.zDelta * t);
        }

        // Stepped animations only apply if this is frame has been passed.
        if (t >= 1.0) {
            let texMtxIndex = 0;
            for (let i = 0; i < frame.texMtxUpd.length; i++) {
                const texMtxUpd = frame.texMtxUpd[i];
                texMtxIndex += texMtxUpd.indexDelta;
                const animTexMtx = this.animTexMtx[texMtxIndex];
                animTexMtx.textureIdxAdd += texMtxUpd.textureIdxDelta;
                animTexMtx.transS += texMtxUpd.transSDelta * t;
                animTexMtx.transT += texMtxUpd.transTDelta * t;
            }

            let visIndex = 0;
            for (let i = 0; i < frame.visUpd.length; i++) {
                const visUpd = frame.visUpd[i];
                visIndex += visUpd.indexDelta;
                this.animVis.setBit(visIndex, visUpd.value);
            }
        }

        let nodeIndex = 0;
        for (let i = 0; i < frame.nodeUpd.length; i++) {
            const nodeUpd = frame.nodeUpd[i];
            nodeIndex += nodeUpd.indexDelta;

            if (t === 1.0 || nodeUpd.tangentOut === Infinity) {
                // Fast path.
                this.animNode[nodeIndex] += nodeUpd.valueDelta;
            } else {
                // TODO(jstpierre): Replace with getPointHermite

                const t2 = t*t, t3 = t2*t;
                // Tangents are already converted when parsing the frames, and the 1/16.0 is also applied there.
                this.animNode[nodeIndex] += (
                    ( 1.0 * t3 + -1.0 * t2 + 0.0 * t) * (duration * nodeUpd.tangentOut) +
                    (-2.0 * t3 +  3.0 * t2 + 0.0 * t) * nodeUpd.valueDelta +
                    ( 1.0 * t3 + -2.0 * t2 + 1.0 * t) * (duration * nodeUpd.tangentIn)
                );
            }
        }
    }

    private animUpd(anim: Readonly<AnimGroupData_Animation>, time: number): void {
        this.animReset();
        if (anim.keyframes.length === 1) {
            this.animUpdFrame(anim.keyframes[0], 1.0, 0.0);
            return;
        }

        time = Math.max(time, anim.timeStart);
        if (anim.loop) {
            while (time >= anim.timeEnd)
                time -= (anim.timeEnd - anim.timeStart);
        } else {
            time = Math.min(time, anim.timeEnd - 0.01);
        }

        // Find our two enclosed frames.
        const i1 = findKeyframe(anim.keyframes, time);
        const i0 = Math.max(i1 - 1, 0);

        // Update our base animation
        for (let i = 0; i < i1; i++)
            this.animUpdFrame(anim.keyframes[i], 1.0, 0.0);

        if (i1 > i0) {
            const duration = anim.keyframes[i1].time - anim.keyframes[i0].time;
            const t = (time - anim.keyframes[i0].time) / duration;
            this.animUpdFrame(anim.keyframes[i1], t, duration);
        }
    }

    private prepareToRenderGroup(device: GfxDevice, renderInstManager: GfxRenderInstManager, viewerInput: ViewerRenderInput, groupIndex: number, parentIndex: number = -1): void {
        const groups = this.animGroupData.animGroup.groups;
        const group = groups[groupIndex];

        if (this.animVis.getBit(group.visIdx)) {
            const m = this.nodeMatrixStack.push();

            const parentNodeIdx = (group.ssc && parentIndex >= 0) ? groups[parentIndex].nodeIdx : -1;
            computeNodeMatrix(m, this.animNode, group.nodeIdx, parentNodeIdx);
            mat4.mul(m, this.nodeMatrixStack.get(1), m);

            if (group.shapeIdx !== -1) {
                const shape = this.shapes[group.shapeIdx];

                if (this.anim !== null && this.anim.hasVtxAnm) {
                    shape.runAndUploadVertexData(device, this.animVtxPos!, this.animVtxNrm!);
                }

                shape.prepareToRender(device, renderInstManager, viewerInput, this.animTexMtx, m);
            }

            if (group.firstChildIdx !== -1)
                this.prepareToRenderGroup(device, renderInstManager, viewerInput, group.firstChildIdx, groupIndex);

            this.nodeMatrixStack.pop();
        }

        if (group.nextSiblingIdx !== -1)
            this.prepareToRenderGroup(device, renderInstManager, viewerInput, group.nextSiblingIdx, parentIndex);
    }

    public prepareToRender(device: GfxDevice, renderInstManager: GfxRenderInstManager, viewerInput: ViewerRenderInput): void {
        if (this.anim !== null) {
            this.animTime += viewerInput.deltaTime * 60.0/1000.0;
            this.animUpd(this.anim, this.animTime);
        }

        mat4.copy(this.nodeMatrixStack.get(0), this.modelMatrix);
        this.prepareToRenderGroup(device, renderInstManager, viewerInput, this.animGroupData.animGroup.groups.length - 1);
    }

    public destroy(device: GfxDevice): void {
        for (let i = 0; i < this.shapes.length; i++)
            this.shapes[i].destroy(device);
    }
}

export class AnimGroupDataCache {
    public animGroupDataCache = new Map<string, AnimGroupData>();
    public promiseCache = new Map<string, Promise<AnimGroupData>>();
    private renderCache: GfxRenderCache;

    constructor(private device: GfxDevice, private dataFetcher: DataFetcher, private pathBase: string) {
        this.renderCache = new GfxRenderCache(device);
    }

    private async requestAnimGroupDataInternal(ag: string, abortedCallback: AbortedCallback): Promise<AnimGroupData> {
        const agData = await this.dataFetcher.fetchData(`${this.pathBase}/a/${ag}`, { abortedCallback });

        const animGroup = parse(agData);
        const textureNames: string[] = [];
        for (let i = 0; i < animGroup.textures.length; i++)
            textureNames[animGroup.textures[i].texArcIdx] = animGroup.textures[i].name;

        const tg = animGroup.texFilename;
        const tgData = await this.dataFetcher.fetchData(`${this.pathBase}/a/${tg}-`, { abortedCallback });

        const tpl = TPL.parse(tgData, textureNames);
        const animGroupData = new AnimGroupData(this.device, this.renderCache, animGroup, tpl);
        this.animGroupDataCache.set(ag, animGroupData);
        return animGroupData;
    }

    public requestAnimGroupData(archivePath: string): Promise<AnimGroupData> {
        if (this.promiseCache.has(archivePath))
            return this.promiseCache.get(archivePath)!;

        const p = this.requestAnimGroupDataInternal(archivePath, () => {
            this.promiseCache.delete(archivePath);
        });
        this.promiseCache.set(archivePath, p);
        return p;
    }

    public destroy(device: GfxDevice): void {
        this.renderCache.destroy();
        for (const animGroupData of this.animGroupDataCache.values())
            animGroupData.destroy(device);
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTTYD/Scenes_PaperMarioTTYD.ts","encoding":"utf8","bytes":41460,"sha256":"0370e8daaa21fb392ca6265f1b470c745c5003da0fdac9a937e21c6a2139a7ee"} -->
~~~~~~~~~~~~text

import ArrayBufferSlice from '../ArrayBufferSlice.js';
import { CameraController } from '../Camera.js';
import { Green } from '../Color.js';
import { SceneContext } from '../SceneBase.js';
import { makeSolidColorTexture2D } from '../gfx/helpers/TextureHelpers.js';
import { GfxDevice } from '../gfx/platform/GfxPlatform.js';
import * as Viewer from '../viewer.js';
import * as AnimGroup from './AnimGroup.js';
import { linkREL } from './REL.js';
import { evt_handler_ttyd, evtmgr, rommap } from './evt.js';
import { TPLTextureHolder, WorldRenderer } from './render.js';
import * as TPL from './tpl.js';
import * as World from './world.js';

const pathBase = `PaperMarioTTYD`;

class TTYDRenderer extends WorldRenderer {
    public adjustCameraController(c: CameraController) {
        c.setSceneMoveSpeedMult(58/60);
    }
}

class TTYDSceneDesc implements Viewer.SceneDesc {
    constructor(public id: string, public name: string = id, public relName: string | null = null, public relEntry: number | null = null, public relBaseAddress: number | null = null) {
    }

    public async createScene(device: GfxDevice, context: SceneContext): Promise<Viewer.SceneGfx> {
        const dataFetcher = context.dataFetcher;

        const [dBuffer, tBuffer, bgBuffer] = await Promise.all([
            dataFetcher.fetchData(`${pathBase}/m/${this.id}/d`),
            dataFetcher.fetchData(`${pathBase}/m/${this.id}/t`),
            dataFetcher.fetchData(`${pathBase}/b/${this.id}.tpl`, { allow404: true }),
        ]);

        const d = World.parse(dBuffer);
        const textureHolder = new TPLTextureHolder();
        const tpl = TPL.parse(tBuffer, d.textureNameTable);
        textureHolder.addTPLTextures(device, tpl);

        let backgroundTextureName: string | null = null;
        if (bgBuffer.byteLength > 0) {
            backgroundTextureName = `bg_${this.id}`;
            const bgTpl = TPL.parse(bgBuffer, [backgroundTextureName]);
            textureHolder.addTPLTextures(device, bgTpl);
        }

        if (textureHolder.hasTexture('tou_k_dummy')) {
            // Replace dummy texture with a pure green.
            // TODO(jstpierre): This leaks.
            const gfxTexture = makeSolidColorTexture2D(device, Green);
            textureHolder.setTextureOverride('tou_k_dummy', { width: 1, height: 1, flipY: false, gfxTexture });
        }

        const renderer = new TTYDRenderer(device, d, textureHolder, backgroundTextureName);
        renderer.animGroupCache = new AnimGroup.AnimGroupDataCache(device, dataFetcher, pathBase);

        let rel: ArrayBufferSlice | null = null;
        if (this.relName !== null) {
            rel = await dataFetcher.fetchData(`${pathBase}/rel/${this.relName}`);
            linkREL(rel, this.relBaseAddress!);

            const mapFile = await dataFetcher.fetchData(`${pathBase}/G8ME01.map`, { allow404: true });

            const handler = new evt_handler_ttyd(mapFile, renderer);
            const map = new rommap();
            map.map(this.relBaseAddress!, rel);
            renderer.evtmgr = new evtmgr(handler, map);
            renderer.evtmgr.evtnew(this.relEntry!);
            renderer.evtmgr.disasm(this.relEntry!);
        }

        return renderer;
    }
}

export function createWorldRendererFromBuffers(device: GfxDevice, dBuffer: ArrayBufferSlice, tBuffer: ArrayBufferSlice): WorldRenderer {
    const d = World.parse(dBuffer);
    const textureHolder = new TPLTextureHolder();
    const tpl = TPL.parse(tBuffer, d.textureNameTable);
    textureHolder.addTPLTextures(device, tpl);

    const backgroundTextureName: string | null = null;

    return new WorldRenderer(device, d, textureHolder, backgroundTextureName);
}

// Room names compiled by Ralf@gc-forever.
// http://www.gc-forever.com/forums/viewtopic.php?p=30808#p30808

const sceneDescs = [
    `Intro`,
    new TTYDSceneDesc('aaa_00', "Mario's House",                                    'aaa.rel', 0x805bd41c, 0x805ba9a0),

    "Rogueport",
    new TTYDSceneDesc('gor_00', "Harbor",                                           'gor.rel', 0x805e99a4, 0x805ba9a0),
    new TTYDSceneDesc('gor_01', "Main Square",                                      'gor.rel', 0x805f6ba0, 0x805ba9a0),
    new TTYDSceneDesc('gor_02', "East Side",                                        'gor.rel', 0x80607ef4, 0x805ba9a0),
    new TTYDSceneDesc('gor_03', "West Side",                                        'gor.rel', 0x80614d18, 0x805ba9a0),
    new TTYDSceneDesc('gor_04', "Station",                                          'gor.rel', 0x8061ad00, 0x805ba9a0),
    new TTYDSceneDesc('gor_10', "Arrival (Cutscene)",                               'gor.rel', 0x80621654, 0x805ba9a0),
    new TTYDSceneDesc('gor_11', "Outside (Dusk)",                                   'gor.rel', 0x80628160, 0x805ba9a0),
    new TTYDSceneDesc('gor_12', "Outside (Dawn)",                                   'gor.rel', 0x80627f8c, 0x805ba9a0),

    "Rogueport Sewers",
    new TTYDSceneDesc('tik_00', "Underground Shop Area",                            'tik.rel', 0x805cdc98, 0x805ba9a0),
    new TTYDSceneDesc('tik_01', "East Side Entrance",                               'tik.rel', 0x805cf438, 0x805ba9a0),
    new TTYDSceneDesc('tik_02', "Pipe To Petal Meadows",                            'tik.rel', 0x805d0ed0, 0x805ba9a0),
    new TTYDSceneDesc('tik_03', "Pipe To Boggly Woods",                             'tik.rel', 0x805d2628, 0x805ba9a0),
    new TTYDSceneDesc('tik_04', "Staircase Room",                                   'tik.rel', 0x805d3228, 0x805ba9a0),
    new TTYDSceneDesc('tik_05', "Thousand-Year Door Room",                          'tik.rel', 0x805d9690, 0x805ba9a0),
    new TTYDSceneDesc('tik_06', "Entrance To The Pit Of 100 Trials",                'tik.rel', 0x805da470, 0x805ba9a0),
    new TTYDSceneDesc('tik_07', "West Side Entrance",                               'tik.rel', 0x805dad18, 0x805ba9a0),
    new TTYDSceneDesc('tik_08', "Pipe To Twilight Town",                            'tik.rel', 0x805db4cc, 0x805ba9a0),
    new TTYDSceneDesc('tik_11', "Chet Rippo's House",                               'tik.rel', 0x805dd924, 0x805ba9a0),
    new TTYDSceneDesc('tik_12', "Merlee The Charmer's House",                       'tik.rel', 0x805deb44, 0x805ba9a0),
    new TTYDSceneDesc('tik_13', "Storage Room",                                     'tik.rel', 0x805dbb80, 0x805ba9a0),
    new TTYDSceneDesc('tik_15', "Garden-Variety Corridor",                          'tik.rel', 0x805e633c, 0x805ba9a0),
    new TTYDSceneDesc('tik_16', "Underground Corridor #1",                          'tik.rel', 0x805e6a14, 0x805ba9a0),
    new TTYDSceneDesc('tik_17', "Underground Corridor #2",                          'tik.rel', 0x805e71d4, 0x805ba9a0),
    new TTYDSceneDesc('tik_18', "Underground Corridor #3",                          'tik.rel', 0x805e7608, 0x805ba9a0),
    new TTYDSceneDesc('tik_19', "Black Chest Room",                                 'tik.rel', 0x805e83a8, 0x805ba9a0),
    new TTYDSceneDesc('tik_20', "Undiscovered Chamber",                             'tik.rel', 0x805e85b0, 0x805ba9a0),
    new TTYDSceneDesc('tik_21', "Spike Trap Room",                                  'tik.rel', 0x805e5fec, 0x805ba9a0),

    `Chapter 1 - Petal Meadows`,
    new TTYDSceneDesc('hei_00', "Pipe To Hooktail Castle",                          'hei.rel', 0x805c6f8c, 0x805ba9a0),
    new TTYDSceneDesc('hei_01', "River Bridge",                                     'hei.rel', 0x805c97a8, 0x805ba9a0),
    new TTYDSceneDesc('nok_00', "Petalburg: West Side",                             'nok.rel', 0x805bff3c, 0x805ba9a0),
    new TTYDSceneDesc('nok_01', "Petalburg: East Side",                             'nok.rel', 0x805c3e88, 0x805ba9a0),
    new TTYDSceneDesc('hei_02', "Path To Shhwonk Fortress #1",                      'hei.rel', 0x805c9d5c, 0x805ba9a0),
    new TTYDSceneDesc('hei_03', "Pedestal Room #1",                                 'hei.rel', 0x805ca70c, 0x805ba9a0),
    new TTYDSceneDesc('hei_04', "Path To Shhwonk Fortress #2",                      'hei.rel', 0x805cacb4, 0x805ba9a0),
    new TTYDSceneDesc('hei_05', "Pedestal Room #2",                                 'hei.rel', 0x805cb4b4, 0x805ba9a0),
    new TTYDSceneDesc('hei_06', "Path To Shhwonk Fortress #3",                      'hei.rel', 0x805cb97c, 0x805ba9a0),
    new TTYDSceneDesc('hei_07', "Shwonk Fortress: Entrance",                        'hei.rel', 0x805cd8c8, 0x805ba9a0),
    new TTYDSceneDesc('hei_08', "Shwonk Fortress: Moon Stone Room",                 'hei.rel', 0x805cdd78, 0x805ba9a0),
    new TTYDSceneDesc('hei_09', "Shwonk Fortress: Western Room",                    'hei.rel', 0x805ce01c, 0x805ba9a0),
    new TTYDSceneDesc('hei_10', "Shwonk Fortress: Red Block Room",                  'hei.rel', 0x805ce914, 0x805ba9a0),
    new TTYDSceneDesc('hei_11', "Shwonk Fortress: Eastern Room",                    'hei.rel', 0x805ceb5c, 0x805ba9a0),
    new TTYDSceneDesc('hei_12', "Shwonk Fortress: Sun Stone Room",                  'hei.rel', 0x805ceef8, 0x805ba9a0),
    new TTYDSceneDesc('hei_13', "Long Pipe Area",                                   'hei.rel', 0x805cf318, 0x805ba9a0),

    "Chapter 1 - Hooktail Castle",
    new TTYDSceneDesc('gon_00', "Entrance",                                         'gon.rel', 0x805c2318, 0x805ba9a0),
    new TTYDSceneDesc('gon_01', "Garden",                                           'gon.rel', 0x805c3130, 0x805ba9a0),
    new TTYDSceneDesc('gon_02', "Corridor",                                         'gon.rel', 0x805c3518, 0x805ba9a0),
    new TTYDSceneDesc('gon_03', "Red Bones' Room",                                  'gon.rel', 0x805c4a18, 0x805ba9a0),
    new TTYDSceneDesc('gon_04', "Great Hall",                                       'gon.rel', 0x805c71e4, 0x805ba9a0),
    new TTYDSceneDesc('gon_05', "Save Block Room",                                  'gon.rel', 0x805c8ce0, 0x805ba9a0),
    new TTYDSceneDesc('gon_06', "Black Chest Room",                                 'gon.rel', 0x805ca260, 0x805ba9a0),
    new TTYDSceneDesc('gon_07', "Spike Trap Room",                                  'gon.rel', 0x805cb2a0, 0x805ba9a0),
    new TTYDSceneDesc('gon_08', "Green Block Room",                                 'gon.rel', 0x805cc33c, 0x805ba9a0),
    new TTYDSceneDesc('gon_09', "Yellow Block Room",                                'gon.rel', 0x805cd04c, 0x805ba9a0),
    new TTYDSceneDesc('gon_10', "Tower",                                            'gon.rel', 0x805cd66c, 0x805ba9a0),
    new TTYDSceneDesc('gon_11', "Hooktail's Lair",                                  'gon.rel', 0x805cf444, 0x805ba9a0),
    new TTYDSceneDesc('gon_12', "Treasure Room",                                    'gon.rel', 0x805d02ec, 0x805ba9a0),
    new TTYDSceneDesc('gon_13', "Hidden Room",                                      'gon.rel', 0x805e0ce0, 0x805ba9a0),

    `Chapter 2 - Boggly Woods`,
    new TTYDSceneDesc('win_00', "Western Field",                                    'win.rel', 0x805c4144, 0x805ba9a0),
    new TTYDSceneDesc('win_01', "Pipe To The Great Tree",                           'win.rel', 0x805c4f58, 0x805ba9a0),
    new TTYDSceneDesc('win_02', "Eastern Field",                                    'win.rel', 0x805c5664, 0x805ba9a0),
    new TTYDSceneDesc('win_03', "Pipe To Flurrie's House",                          'win.rel', 0x805c6030, 0x805ba9a0),
    new TTYDSceneDesc('win_04', "Flurrie's House: Entrance",                        'win.rel', 0x805ca554, 0x805ba9a0),
    new TTYDSceneDesc('win_05', "Flurrie's House: Bedroom",                         'win.rel', 0x805caa68, 0x805ba9a0),
    new TTYDSceneDesc('win_06', "Pipe Entrance",                                    'win.rel', 0x805d13b4, 0x805ba9a0),

    "Chapter 2 - The Great Boggly Tree",
    new TTYDSceneDesc('mri_00', "Base Of The Tree",                                 'mri.rel', 0x805e7214, 0x805ba9a0),
    new TTYDSceneDesc('mri_01', "Entrance",                                         'mri.rel', 0x805f2250, 0x805ba9a0),
    new TTYDSceneDesc('mri_02', "Punies Switch Room",                               'mri.rel', 0x805f3254, 0x805ba9a0),
    new TTYDSceneDesc('mri_03', "Red & Blue Cell Room",                             'mri.rel', 0x805f705c, 0x805ba9a0),
    new TTYDSceneDesc('mri_04', "Storage Room",                                     'mri.rel', 0x805f8a90, 0x805ba9a0),
    new TTYDSceneDesc('mri_05', "Bubble Room",                                      'mri.rel', 0x805f9f84, 0x805ba9a0),
    new TTYDSceneDesc('mri_06', "Red Block Room",                                   'mri.rel', 0x805fb58c, 0x805ba9a0),
    new TTYDSceneDesc('mri_07', "Hidden Shop",                                      'mri.rel', 0x805fc398, 0x805ba9a0),
    new TTYDSceneDesc('mri_08', "Punies vs. 10 Jabbies",                            'mri.rel', 0x805fdc44, 0x805ba9a0),
    new TTYDSceneDesc('mri_09', "Blue Key Room",                                    'mri.rel', 0x805fee04, 0x805ba9a0),
    new TTYDSceneDesc('mri_10', "Big Treasure Chest Room",                          'mri.rel', 0x805ff378, 0x805ba9a0),
    new TTYDSceneDesc('mri_11', "Punies vs. 100 Jabbies",                           'mri.rel', 0x80600abc, 0x805ba9a0),
    new TTYDSceneDesc('mri_12', "Big Pedestal Room",                                'mri.rel', 0x806011e4, 0x805ba9a0),
    new TTYDSceneDesc('mri_13', "101 Punies Switch Room",                           'mri.rel', 0x806024ec, 0x805ba9a0),
    new TTYDSceneDesc('mri_14', "Lowest Chamber",                                   'mri.rel', 0x8060487c, 0x805ba9a0),
    new TTYDSceneDesc('mri_15', "Control Panel Room",                               'mri.rel', 0x80605274, 0x805ba9a0),
    new TTYDSceneDesc('mri_16', "Water Room",                                       'mri.rel', 0x80605f64, 0x805ba9a0),
    new TTYDSceneDesc('mri_17', "Cage Room",                                        'mri.rel', 0x80618664, 0x805ba9a0),
    new TTYDSceneDesc('mri_18', "Passageway Room #1",                               'mri.rel', 0x8061904c, 0x805ba9a0),
    new TTYDSceneDesc('mri_19', "Plane Tile Room",                                  'mri.rel', 0x80619478, 0x805ba9a0),
    new TTYDSceneDesc('mri_20', "Passageway Room #2",                               'mri.rel', 0x80618c20, 0x805ba9a0),

    "Chapter 3 - Glitzville",
    new TTYDSceneDesc('tou_00', "Cutscene: Arrival at Glitzville",                  'tou.rel', 0x805d4bf8, 0x805ba9a0),
    new TTYDSceneDesc('tou_01', "Main Square",                                      'tou.rel', 0x805dc320, 0x805ba9a0),
    new TTYDSceneDesc('tou_02', "Glitz Pit Lobby",                                  'tou.rel', 0x805e17a8, 0x805ba9a0),
    new TTYDSceneDesc('tou_03', "Glitz Pit",                                        'tou2.rel', 0x805d8a08, 0x805ba9a0),
    new TTYDSceneDesc('tou_04', "Backstage Corridor",                               'tou.rel', 0x805e7214, 0x805ba9a0),
    new TTYDSceneDesc('tou_05', "Promoter's Room",                                  'tou.rel', 0x805eb9b0, 0x805ba9a0),
    new TTYDSceneDesc('tou_06', "Glitz Pit Storage Room",                           'tou.rel', 0x805ed3a8, 0x805ba9a0),
    new TTYDSceneDesc('tou_07', "Champ's Room",                                     'tou.rel', 0x805ef864, 0x805ba9a0),
    new TTYDSceneDesc('tou_08', "Major-League Locker Room",                         'tou.rel', 0x805f2dd4, 0x805ba9a0),
    new TTYDSceneDesc('tou_09', "Major-League Locker Room (Locked)",                'tou.rel', 0x805f3bdc, 0x805ba9a0),
    new TTYDSceneDesc('tou_10', "Minor-League Locker Room",                         'tou.rel', 0x805f82c4, 0x805ba9a0),
    new TTYDSceneDesc('tou_11', "Minor-League Locker Room (Locked)",                'tou.rel', 0x805f90e4, 0x805ba9a0),
    new TTYDSceneDesc('tou_12', "Glitz Pit Top Floor Storage Room",                 'tou.rel', 0x805f9c80, 0x805ba9a0),
    new TTYDSceneDesc('tou_13', "Ventilation Duct",                                 'tou.rel', 0x805fa3cc, 0x805ba9a0),
    new TTYDSceneDesc('tou_20', "Cutscene: Cheep Blimp",                            'tou.rel', 0x805faabc, 0x805ba9a0),

    "Chapter 4 - Twilight Town",
    new TTYDSceneDesc('usu_00', "West Side",                                        'usu.rel', 0x805c9da0, 0x805ba9a0),
    new TTYDSceneDesc('usu_01', "East Side",                                        'usu.rel', 0x805d1304, 0x805ba9a0),

    "Chapter 4 - Twilight Trail",
    new TTYDSceneDesc('gra_00', "Shed Area",                                        'gra.rel', 0x805bf320, 0x805ba9a0),
    new TTYDSceneDesc('gra_01', "Long Path",                                        'gra.rel', 0x805bf724, 0x805ba9a0),
    new TTYDSceneDesc('gra_02', "Fallen Tree Area",                                 'gra.rel', 0x805bfca8, 0x805ba9a0),
    new TTYDSceneDesc('gra_03', "Twilight Woods",                                   'gra.rel', 0x805bff04, 0x805ba9a0),
    new TTYDSceneDesc('gra_04', "Huge Tree Area",                                   'gra.rel', 0x805c05e4, 0x805ba9a0),
    new TTYDSceneDesc('gra_05', "Boulder Area",                                     'gra.rel', 0x805c15dc, 0x805ba9a0),
    new TTYDSceneDesc('gra_06', "Outside Creepy Steeple",                           'gra.rel', 0x805c2610, 0x805ba9a0),

    "Chapter 4 - Creepy Steeple",
    new TTYDSceneDesc('jin_00', "Entrance",                                         'jin.rel', 0x805c820c, 0x805ba9a0),
    new TTYDSceneDesc('jin_01', "Northern Courtyard",                               'jin.rel', 0x805c8afc, 0x805ba9a0),
    new TTYDSceneDesc('jin_02', "Southern Courtyard",                               'jin.rel', 0x805c909c, 0x805ba9a0),
    new TTYDSceneDesc('jin_03', "Staircase Room",                                   'jin.rel', 0x805c9554, 0x805ba9a0),
    new TTYDSceneDesc('jin_04', "Belfry",                                           'jin.rel', 0x805cc354, 0x805ba9a0),
    new TTYDSceneDesc('jin_05', "Storage Room",                                     'jin.rel', 0x805cc708, 0x805ba9a0),
    new TTYDSceneDesc('jin_06', "Hidden Room",                                      'jin.rel', 0x805ccaa0, 0x805ba9a0),
    new TTYDSceneDesc('jin_07', "Underground Corridor",                             'jin.rel', 0x805cdadc, 0x805ba9a0),
    new TTYDSceneDesc('jin_08', "Underground Room",                                 'jin.rel', 0x805ce830, 0x805ba9a0),
    new TTYDSceneDesc('jin_09', "Well's Bottom",                                    'jin.rel', 0x805ceb74, 0x805ba9a0),
    new TTYDSceneDesc('jin_10', "Buzzy Beetles Room",                               'jin.rel', 0x805cf6dc, 0x805ba9a0),
    new TTYDSceneDesc('jin_11', "Door-Shaped Object Room",                          'jin.rel', 0x805cf970, 0x805ba9a0),

    "Chapter 5 - Keelhaul Key",
    new TTYDSceneDesc('muj_00', "Entrance",                                         'muj.rel', 0x805d8ed4, 0x805ba9a0),
    new TTYDSceneDesc('muj_01', "Shantytown",                                       'muj.rel', 0x805de9f0, 0x805ba9a0),
    new TTYDSceneDesc('muj_02', "Jungle Path",                                      'muj.rel', 0x805e02ac, 0x805ba9a0),
    new TTYDSceneDesc('muj_03', "Cliff Area",                                       'muj.rel', 0x805e0bd8, 0x805ba9a0),
    new TTYDSceneDesc('muj_04', "Rope Bridge",                                      'muj.rel', 0x805e2238, 0x805ba9a0),
    new TTYDSceneDesc('muj_05', "Mustache Statues",                                 'muj.rel', 0x805e5978, 0x805ba9a0),
    new TTYDSceneDesc('muj_11', "Entrance",                                         'muj.rel', 0x805e7ce4, 0x805ba9a0),

    "Chapter 5 - Pirate's Grotto",
    new TTYDSceneDesc('dou_00', "Entrance",                                         'dou.rel', 0x805c1a8c, 0x805ba9a0),
    new TTYDSceneDesc('dou_01', "Springboard Room",                                 'dou.rel', 0x805c1dac, 0x805ba9a0),
    new TTYDSceneDesc('dou_02', "Spike Trap Room #1",                               'dou.rel', 0x805c25d4, 0x805ba9a0),
    new TTYDSceneDesc('dou_03', "Sluice Gate Room",                                 'dou.rel', 0x805c3584, 0x805ba9a0),
    new TTYDSceneDesc('dou_04', "Black Key Room",                                   'dou.rel', 0x805c5308, 0x805ba9a0),
    new TTYDSceneDesc('dou_05', "Save Block Room",                                  'dou.rel', 0x805c5b80, 0x805ba9a0),
    new TTYDSceneDesc('dou_06', "Parabuzzy Room",                                   'dou.rel', 0x805c5ea4, 0x805ba9a0),
    new TTYDSceneDesc('dou_07', "Black Chest Room",                                 'dou.rel', 0x805c6cc8, 0x805ba9a0),
    new TTYDSceneDesc('dou_08', "Sunken Ship",                                      'dou.rel', 0x805c71b4, 0x805ba9a0),
    new TTYDSceneDesc('dou_09', "Platform Room",                                    'dou.rel', 0x805c7ecc, 0x805ba9a0),
    new TTYDSceneDesc('dou_10', "Spike Trap Room #2",                               'dou.rel', 0x805c9480, 0x805ba9a0),
    new TTYDSceneDesc('dou_11', "Exit",                                             'dou.rel', 0x805cf958, 0x805ba9a0),
    new TTYDSceneDesc('dou_12', "Bill Blaster Bridge",                              'dou.rel', 0x805da5bc, 0x805ba9a0),
    new TTYDSceneDesc('dou_13', "Long Corridor",                                    'dou.rel', 0x805da33c, 0x805ba9a0),
    new TTYDSceneDesc('muj_10', "Deepest Part",                                     'muj.rel', 0x805e774c, 0x805ba9a0),

    "Chapter 5 - Cortez's Ship",
    new TTYDSceneDesc('muj_12', "Captain's Cabin",                                  'muj.rel', 0x805e9fa8, 0x805ba9a0),
    new TTYDSceneDesc('muj_20', "Outside (Cutscene)",                               'muj.rel', 0x805eeb38, 0x805ba9a0),
    new TTYDSceneDesc('muj_21', "Cutscene: Mario & Peach",                          'muj.rel', 0x8060cb90, 0x805ba9a0),

    "Chapter 6 - Excess Express",
    new TTYDSceneDesc('rsh_00_a', "Right Engineer's Car (Day)",                     'rsh.rel', 0x805d42a8, 0x805ba9a0),
    new TTYDSceneDesc('rsh_00_b', "Right Engineer's Car (Dusk)",                    'rsh.rel', 0x805d42d4, 0x805ba9a0),
    new TTYDSceneDesc('rsh_00_c', "Right Engineer's Car (Night)",                   'rsh.rel', 0x805d4300, 0x805ba9a0),
    new TTYDSceneDesc('rsh_01_a', "Cabins #1-2 (Day)",                              'rsh.rel', 0x805d6150, 0x805ba9a0),
    new TTYDSceneDesc('rsh_01_b', "Cabins #1-2 (Dusk)",                             'rsh.rel', 0x805d6214, 0x805ba9a0),
    new TTYDSceneDesc('rsh_01_c', "Cabins #1-2 (Night)",                            'rsh.rel', 0x805d6290, 0x805ba9a0),
    new TTYDSceneDesc('rsh_02_a', "Cabins #3-5 (Day)",                              'rsh.rel', 0x805dac64, 0x805ba9a0),
    new TTYDSceneDesc('rsh_02_b', "Cabins #3-5 (Dusk)",                             'rsh.rel', 0x805db1a8, 0x805ba9a0),
    new TTYDSceneDesc('rsh_02_c', "Cabins #3-5 (Night)",                            'rsh.rel', 0x805db4fc, 0x805ba9a0),
    new TTYDSceneDesc('rsh_03_a', "Dining Car (Day)",                               'rsh.rel', 0x805dff08, 0x805ba9a0),
    new TTYDSceneDesc('rsh_03_b', "Dining Car (Dusk)",                              'rsh.rel', 0x805dff64, 0x805ba9a0),
    new TTYDSceneDesc('rsh_03_c', "Dining Car (Night)",                             'rsh.rel', 0x805dff90, 0x805ba9a0),
    new TTYDSceneDesc('rsh_04_a', "Cabins #6-8 (Day)",                              'rsh.rel', 0x805e3e24, 0x805ba9a0),
    new TTYDSceneDesc('rsh_04_b', "Cabins #6-8 (Dusk)",                             'rsh.rel', 0x805e3e94, 0x805ba9a0),
    new TTYDSceneDesc('rsh_04_c', "Cabins #6-8 (Night)",                            'rsh.rel', 0x805e3f04, 0x805ba9a0),
    new TTYDSceneDesc('rsh_05_a', "Left Freight Car",                               'rsh.rel', 0x805e5860, 0x805ba9a0),
    new TTYDSceneDesc('rsh_06_a', "Train's Roof",                                   'rsh.rel', 0x805e8d58, 0x805ba9a0),
    new TTYDSceneDesc('rsh_07_a', "Left Engineer's Car (Day)",                      'rsh.rel', 0x805eb710, 0x805ba9a0),
    new TTYDSceneDesc('rsh_07_b', "Left Engineer's Car (Dusk)",                     'rsh.rel', 0x805eb73c, 0x805ba9a0),
    new TTYDSceneDesc('rsh_07_c', "Left Engineer's Car (Night)",                    'rsh.rel', 0x805eb77c, 0x805ba9a0),
    new TTYDSceneDesc('rsh_08_a', "Right Freight Car",                              'rsh.rel', 0x805eb0b0, 0x805ba9a0),
    new TTYDSceneDesc('hom_10', "Cutscene: To Poshley Heights #1",                  'hom.rel', 0x805bf46c, 0x805ba9a0),
    new TTYDSceneDesc('hom_11', "Cutscene: To Riverside Station",                   'hom.rel', 0x805bf6f0, 0x805ba9a0),
    new TTYDSceneDesc('hom_12', "Cutscene: To Poshley Heights #2",                  'hom.rel', 0x805bf970, 0x805ba9a0),

    "Chapter 6 - Riverside Station",
    new TTYDSceneDesc('hom_00', "Outside",                                          'hom.rel', 0x805bd83c, 0x805ba9a0),
    new TTYDSceneDesc('eki_00', "Entrance",                                         'eki.rel', 0x805c72fc, 0x805ba9a0),
    new TTYDSceneDesc('eki_01', "Wooden Gates Room",                                'eki.rel', 0x805c7af8, 0x805ba9a0),
    new TTYDSceneDesc('eki_02', "Big Clock Room",                                   'eki.rel', 0x805c7fb4, 0x805ba9a0),
    new TTYDSceneDesc('eki_03', "Outer Stairs",                                     'eki.rel', 0x805c85e8, 0x805ba9a0),
    new TTYDSceneDesc('eki_04', "Garbage Dump",                                     'eki.rel', 0x805c8f58, 0x805ba9a0),
    new TTYDSceneDesc('eki_05', "Office",                                           'eki.rel', 0x805c9448, 0x805ba9a0),
    new TTYDSceneDesc('eki_06', "Records Room",                                     'eki.rel', 0x805c9d78, 0x805ba9a0),

    "Chapter 6 - Poshley Heights",
    new TTYDSceneDesc('pik_00', "Train Station",                                    'pik.rel', 0x805c2780, 0x805ba9a0),
    new TTYDSceneDesc('pik_04', "Main Square",                                      'pik.rel', 0x805cbd94, 0x805ba9a0),
    new TTYDSceneDesc('pik_01', "Outside Poshley Sanctum",                          'pik.rel', 0x805c6174, 0x805ba9a0),
    new TTYDSceneDesc('pik_02', "Fake Poshley Sanctum",                             'pik.rel', 0x805c91e0, 0x805ba9a0),
    new TTYDSceneDesc('pik_03', "Real Poshley Sanctum",                             'pik.rel', 0x805c9750, 0x805ba9a0),

    "Chapter 7 - Fahr Outpost",
    new TTYDSceneDesc('bom_00', "Pipe Entrance",                                    'bom.rel', 0x805c35ec, 0x805ba9a0),
    new TTYDSceneDesc('bom_01', "West Side",                                        'bom.rel', 0x805c841c, 0x805ba9a0),
    new TTYDSceneDesc('bom_02', "East Side",                                        'bom.rel', 0x805cc6e4, 0x805ba9a0),
    new TTYDSceneDesc('bom_03', "Field #1",                                         'bom.rel', 0x805ccf88, 0x805ba9a0),
    new TTYDSceneDesc('bom_04', "Field #2",                                         'bom.rel', 0x805ccd48, 0x805ba9a0),

    "Chapter 7 - The Moon",
    new TTYDSceneDesc('moo_00', "Save Block Area",                                  'moo.rel', 0x805bfa68, 0x805ba9a0),
    new TTYDSceneDesc('moo_01', "Moon Stage #1",                                    'moo.rel', 0x805bfdfc, 0x805ba9a0),
    new TTYDSceneDesc('moo_02', "Pipe To X-Naut Fortress",                          'moo.rel', 0x805c041c, 0x805ba9a0),
    new TTYDSceneDesc('moo_03', "Cutscene #1",                                      'moo.rel', 0x805c0a7c, 0x805ba9a0),
    new TTYDSceneDesc('moo_04', "Cutscene #2",                                      'moo.rel', 0x805c13bc, 0x805ba9a0),
    new TTYDSceneDesc('moo_05', "Moon Stage #2",                                    'moo.rel', 0x805c3d80, 0x805ba9a0),
    new TTYDSceneDesc('moo_06', "Moon Stage #3",                                    'moo.rel', 0x805c3fec, 0x805ba9a0),
    new TTYDSceneDesc('moo_07', "Moon Stage #4",                                    'moo.rel', 0x805c42a0, 0x805ba9a0),

    "Chapter 7 - The X-Naut Fortress",
    new TTYDSceneDesc('aji_00', "Entrance",                                         'aji.rel', 0x805d363c, 0x805ba9a0),
    new TTYDSceneDesc('aji_01', "Elevator Corridor",                                'aji.rel', 0x805d9088, 0x805ba9a0),
    new TTYDSceneDesc('aji_02', "Electric Tile Room (Lvl 1)",                       'aji.rel', 0x805d994c, 0x805ba9a0),
    new TTYDSceneDesc('aji_03', "Storage Room",                                     'aji.rel', 0x805dc0c4, 0x805ba9a0),
    new TTYDSceneDesc('aji_04', "Thwomp Statue Room",                               'aji.rel', 0x805de6f0, 0x805ba9a0),
    new TTYDSceneDesc('aji_05', "Electric Tile Room (Lvl 2)",                       'aji.rel', 0x805debc4, 0x805ba9a0),
    new TTYDSceneDesc('aji_06', "Grodus's Lab",                                     'aji.rel', 0x805e345c, 0x805ba9a0),
    new TTYDSceneDesc('aji_07', "Teleporter Room",                                  'aji.rel', 0x805e42cc, 0x805ba9a0),
    new TTYDSceneDesc('aji_08', "Genetic Lab",                                      'aji.rel', 0x805e4898, 0x805ba9a0),
    new TTYDSceneDesc('aji_09', "Changing Room",                                    'aji.rel', 0x805e6774, 0x805ba9a0),
    new TTYDSceneDesc('aji_10', "Control Room",                                     'aji.rel', 0x805ea6cc, 0x805ba9a0),
    new TTYDSceneDesc('aji_11', "Office",                                           'aji.rel', 0x805eb5f0, 0x805ba9a0),
    new TTYDSceneDesc('aji_12', "Electric Tile Room (Lvl 3)",                       'aji.rel', 0x805ebc14, 0x805ba9a0),
    new TTYDSceneDesc('aji_13', "Factory",                                          'aji.rel', 0x805ed48c, 0x805ba9a0),
    new TTYDSceneDesc('aji_14', "Magnus Von Grapple's Room",                        'aji.rel', 0x805eeafc, 0x805ba9a0),
    new TTYDSceneDesc('aji_15', "Shower Room",                                      'aji.rel', 0x805efbb0, 0x805ba9a0),
    new TTYDSceneDesc('aji_16', "Locker Room",                                      'aji.rel', 0x805f0d38, 0x805ba9a0),
    new TTYDSceneDesc('aji_17', "Computer Room",                                    'aji.rel', 0x805f9cec, 0x805ba9a0),
    new TTYDSceneDesc('aji_18', "Card Key Room",                                    'aji.rel', 0x80600ee4, 0x805ba9a0),
    new TTYDSceneDesc('aji_19', "Conveyor Belt",                                    'aji.rel', 0x80601680, 0x805ba9a0),

    "The Pit of 100 Trials",
    new TTYDSceneDesc('jon_00', "Regular Floor #1",                                 'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_01', "Regular Floor #2",                                 'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_02', "Regular Floor #3",                                 'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_03', "Intermediate Floor #1",                            'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_04', "Intermediate Floor #2",                            'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_05', "Intermediate Floor #3",                            'jon.rel', 0x80c862f0, 0x80c779a0),
    new TTYDSceneDesc('jon_06', "Lowest Floor",                                     'jon.rel', 0x80c862f0, 0x80c779a0),

    "Bowser",
    new TTYDSceneDesc('kpa_00', "Bowser's Castle: Outside",                         'kpa.rel', 0x805be9c8, 0x805ba9a0),
    new TTYDSceneDesc('kpa_01', "Bowser's Castle: Hall",                            'kpa.rel', 0x805c1a98, 0x805ba9a0),
    new TTYDSceneDesc('kpa_02', "Super Koopa Bros.: World 1",                       'kpa.rel', 0x805bcfc0, 0x805ba9a0),
    new TTYDSceneDesc('kpa_03', "Super Koopa Bros.: World 2 (Part 1)",              'kpa.rel', 0x805c2700, 0x805ba9a0),
    new TTYDSceneDesc('kpa_04', "Super Koopa Bros.: World 2 (Part 2)",              'kpa.rel', 0x805c2a98, 0x805ba9a0),
    new TTYDSceneDesc('kpa_05', "Super Koopa Bros.: World 3 (Part 1)",              'kpa.rel', 0x805c31a0, 0x805ba9a0),
    new TTYDSceneDesc('kpa_06', "Super Koopa Bros.: World 3 (Part 2)",              'kpa.rel', 0x805c1eb0, 0x805ba9a0),
    new TTYDSceneDesc('kpa_07', "Bowser's Castle: Mini-Gym",                        'kpa.rel', 0x805c4928, 0x805ba9a0),

    "Chapter 8 - Palace of Shadow",
    new TTYDSceneDesc('las_00', "Entrance",                                         'las.rel', 0x805d6554, 0x805ba9a0),
    new TTYDSceneDesc('las_01', "Long Stairway",                                    'las.rel', 0x805d683c, 0x805ba9a0),
    new TTYDSceneDesc('las_02', "Long Corridor",                                    'las.rel', 0x805d6be4, 0x805ba9a0),
    new TTYDSceneDesc('las_03', "Spike Trap Room",                                  'las.rel', 0x805d72b0, 0x805ba9a0),
    new TTYDSceneDesc('las_04', "Large Bridge Room",                                'las.rel', 0x805d7994, 0x805ba9a0),
    new TTYDSceneDesc('las_05', "Humongous Room",                                   'las.rel', 0x805d921c, 0x805ba9a0),
    new TTYDSceneDesc('las_06', "Long Hall",                                        'las.rel', 0x805d9634, 0x805ba9a0),
    new TTYDSceneDesc('las_07', "Red & Yellow Blocks Room",                         'las.rel', 0x805d9b94, 0x805ba9a0),
    new TTYDSceneDesc('las_08', "Staircase Room",                                   'las.rel', 0x805da4e4, 0x805ba9a0),
    new TTYDSceneDesc('las_09', "Palace Garden",                                    'las.rel', 0x805dca40, 0x805ba9a0),
    new TTYDSceneDesc('las_10', "Tower Entrance",                                   'las.rel', 0x805df594, 0x805ba9a0),
    new TTYDSceneDesc('las_11', "Riddle Room #1",                                   'las.rel', 0x805dfd58, 0x805ba9a0),
    new TTYDSceneDesc('las_12', "Riddle Room #2",                                   'las.rel', 0x805e0210, 0x805ba9a0),
    new TTYDSceneDesc('las_13', "Riddle Room #3",                                   'las.rel', 0x805e0710, 0x805ba9a0),
    new TTYDSceneDesc('las_14', "Riddle Room #4",                                   'las.rel', 0x805e0b38, 0x805ba9a0),
    new TTYDSceneDesc('las_15', "Riddle Room #5",                                   'las.rel', 0x805e0fa8, 0x805ba9a0),
    new TTYDSceneDesc('las_16', "Riddle Room #6",                                   'las.rel', 0x805e1638, 0x805ba9a0),
    new TTYDSceneDesc('las_17', "Riddle Room #7",                                   'las.rel', 0x805e1c5c, 0x805ba9a0),
    new TTYDSceneDesc('las_18', "Riddle Room #8",                                   'las.rel', 0x805e2250, 0x805ba9a0),
    new TTYDSceneDesc('las_19', "Corridor #1",                                      'las.rel', 0x805e2d90, 0x805ba9a0),
    new TTYDSceneDesc('las_20', "Seven Stars Room (Part 1)",                        'las.rel', 0x805e40f0, 0x805ba9a0),
    new TTYDSceneDesc('las_21', "Corridor #2",                                      'las.rel', 0x805e4eb0, 0x805ba9a0),
    new TTYDSceneDesc('las_22', "Seven Stars Room (Part 2)",                        'las.rel', 0x805e5e80, 0x805ba9a0),
    new TTYDSceneDesc('las_23', "Corridor #3",                                      'las.rel', 0x805e653c, 0x805ba9a0),
    new TTYDSceneDesc('las_24', "Seven Stars Room (Part 3)",                        'las.rel', 0x805e6e6c, 0x805ba9a0),
    new TTYDSceneDesc('las_25', "Corridor #4",                                      'las.rel', 0x805e75bc, 0x805ba9a0),
    new TTYDSceneDesc('las_26', "Gloomtail's Room",                                 'las.rel', 0x805e8d64, 0x805ba9a0),
    new TTYDSceneDesc('las_27', "Weird Room",                                       'las.rel', 0x805e938c, 0x805ba9a0),
    new TTYDSceneDesc('las_28', "Main Hall",                                        'las.rel', 0x805ed134, 0x805ba9a0),
    new TTYDSceneDesc('las_29', "Deepest Room",                                     'las.rel', 0x805f5188, 0x805ba9a0),
    new TTYDSceneDesc('las_30', "Long Staircase Room",                              'las.rel', 0x80617744, 0x805ba9a0),

    "Extra",
    // new TTYDSceneDesc('sys_00', "Game Over Screen (Broken)",                     'sys.rel', 0x805bcf38, 0x805ba9a0),
    // new TTYDSceneDesc('sys_01', "Prologue Screen (Broken)",                      'sys.rel', 0x805bd2a0, 0x805ba9a0),
    // new TTYDSceneDesc('end_00', "Ending Credits",                                'end.rel', 0x805bf0b8, 0x805ba9a0),

    new TTYDSceneDesc('yuu_00', "Pianta Parlor: Plane Game",                        'yuu.rel', 0x805d5494, 0x805ba9a0),
    new TTYDSceneDesc('yuu_01', "Pianta Parlor: Boat Game",                         'yuu.rel', 0x805d6408, 0x805ba9a0),
    new TTYDSceneDesc('yuu_02', "Pianta Parlor: Tube Game",                         'yuu.rel', 0x805d1f74, 0x805ba9a0),
    new TTYDSceneDesc('yuu_03', "Pianta Parlor: Paper Game",                        'yuu.rel', 0x805d2b94, 0x805ba9a0),

    new TTYDSceneDesc('bti_01', "Battle Stage: Rising Star", null, null),
    new TTYDSceneDesc('bti_02', "Battle Stage: B-List Star", null, null),
    new TTYDSceneDesc('bti_03', "Battle Stage: A-List Star", null, null),
    new TTYDSceneDesc('bti_04', "Battle Stage: Superstar", null, null),

    new TTYDSceneDesc('stg_01', "Battle Stage: Red (Unused)", null, null),
    new TTYDSceneDesc('stg_02', "Battle Stage: Green (Unused)", null, null),
    new TTYDSceneDesc('stg_03', "Battle Stage: Blue (Unused)", null, null),
    new TTYDSceneDesc('stg_04', "Battle Stage: White (Unused)", null, null),

    new TTYDSceneDesc('tik_09', "Pit of 100 Trials Intermediate Floor #1 (Unused)", 'tik.rel', 0x805db7b0, 0x805ba9a0),
    new TTYDSceneDesc('tik_10', "Pit of 100 Trials Intermediate Floor #2 (Unused)", 'tik.rel', 0x805dba08, 0x805ba9a0),
    new TTYDSceneDesc('tik_14', "Pit of 100 Trials Lower Floor (Unused)",           'tik.rel', 0x805e3844, 0x805ba9a0),

    new TTYDSceneDesc('rsh_05_b'),
    new TTYDSceneDesc('rsh_05_c'),
    new TTYDSceneDesc('rsh_06_b'),
    new TTYDSceneDesc('rsh_06_c'),

    "Battle Backgrounds",    
    new TTYDSceneDesc('stg_00_0', "Rogueport Harbor", null, null),
    new TTYDSceneDesc('stg_00_4', "Rogueport East", null, null),
    new TTYDSceneDesc('stg_00_1', "Rogueport Sewers", null, null),
    new TTYDSceneDesc('stg_00_2', "Blooper Fight", null, null),
    new TTYDSceneDesc('stg_01_0', "Petal Meadows", null, null),
    new TTYDSceneDesc('stg_01_1', "Pedestal Room", null, null),
    new TTYDSceneDesc('stg_01_4', "Path to Schwonk Fortress", null, null),
    new TTYDSceneDesc('stg01_1', "Schwonk Fortress 1", null, null),
    new TTYDSceneDesc('stg_01_2', "Schwonk Fortress 2", null, null),
    new TTYDSceneDesc('stg_01_3', "Hooktail Castle", null, null),
    new TTYDSceneDesc('stg_01_5', "Hooktail Castle Bridge", null, null),
    new TTYDSceneDesc('stg_01_6', "Hooktail Fight", null, null),
    new TTYDSceneDesc('stg_02_0', "Boggly Woods", null, null),
    new TTYDSceneDesc('stg_02_1', "The Great Tree", null, null),
    new TTYDSceneDesc('stg_03_0', "Glitz Pit", null, null),
    new TTYDSceneDesc('stg_04_0', "Twilight Trail 1", null, null),
    new TTYDSceneDesc('stg_04_1', "Twilight Trail 2", null, null),
    new TTYDSceneDesc('stg_04_2', "Creepy Steeple 1", null, null),
    new TTYDSceneDesc('stg_04_3', "Creepy Steeple 2", null, null),
    new TTYDSceneDesc('stg_04_5', "Creepy Steeple 3", null, null),
    new TTYDSceneDesc('stg_04_6', "Creepy Steeple 4", null, null),
    new TTYDSceneDesc('stg_04_4', "Doopliss Fight", null, null),
    new TTYDSceneDesc('stg_05_1', "Keelhaul Key 1", null, null),
    new TTYDSceneDesc('stg_05_2', "Keelhaul Key 2", null, null),
    new TTYDSceneDesc('stg_05_3', "Pirate's Grotto 1", null, null),
    new TTYDSceneDesc('stg_05_4', "Pirate's Grotto 2", null, null),
    new TTYDSceneDesc('stg_05_5', "Cortez Fight", null, null),
    new TTYDSceneDesc('stg_05_0', "Lord Crump Fight", null, null),
    new TTYDSceneDesc('stg_06_1', "Riverside Station", null, null),
    new TTYDSceneDesc('stg_06_2', "Riverside Station 2", null, null),
    new TTYDSceneDesc('stg_06_3', "Riverside Station 3", null, null),
    new TTYDSceneDesc('stg_06_0', "Smorg Fight", null, null),
    new TTYDSceneDesc('stg_06_4', "Poshley Sanctum", null, null),
    new TTYDSceneDesc('stg_07_0', "Fahr Outpost", null, null),
    new TTYDSceneDesc('stg_07_4', "The Moon", null, null),
    new TTYDSceneDesc('stg_07_1', "X-Naut Fortress 1", null, null),
    new TTYDSceneDesc('stg_07_2', "X-Naut Fortress 2", null, null),
    new TTYDSceneDesc('stg_07_3', "X-Naut Fortress 3", null, null),
    new TTYDSceneDesc('stg_07_5', "X-Naut Fortress 4", null, null),
    new TTYDSceneDesc('stg_07_6', "X-Naut Fortress 5", null, null),
    new TTYDSceneDesc('stg_08_0', "Palace of Shadow 1", null, null),
    new TTYDSceneDesc('stg_08_1', "Palace of Shadow 2", null, null),
    new TTYDSceneDesc('stg_08_2', "Palace of Shadow 3", null, null),
    new TTYDSceneDesc('stg_08_3', "Palace of Shadow 4", null, null),
    new TTYDSceneDesc('stg_08_4', "Palace of Shadow 5", null, null),
    new TTYDSceneDesc('stg_08_5', "Palace of Shadow 6", null, null),
    new TTYDSceneDesc('stg_08_6', "Palace of Shadow 7", null, null),
    new TTYDSceneDesc('stg_00_3', "Pit of 100 Trials", null, null),
];

const id = 'ttyd';
const name = 'Paper Mario: The Thousand-Year Door';
export const sceneGroup: Viewer.SceneGroup = { id, name, sceneDescs };

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTTYD/Scenes_SuperPaperMario.ts","encoding":"utf8","bytes":25183,"sha256":"5ff430be4d32ffda049f6065716a71d8a0dc78d2dc46f907c11fe68b6c0f24f4"} -->
~~~~~~~~~~~~text

import * as Viewer from '../viewer.js';

import * as CX from '../Common/Compression/CX.js';
import * as U8 from '../rres/u8.js';

import * as TPL from './tpl.js';
import * as World from './world.js';
import { WorldRenderer, TPLTextureHolder } from './render.js';
import { GfxDevice } from '../gfx/platform/GfxPlatform.js';
import { SceneContext } from '../SceneBase.js';
import { assertExists } from '../util.js';
import { CameraController } from '../Camera.js';
import * as AnimGroup from './AnimGroup.js';

class SuperPaperMarioRenderer extends WorldRenderer {
    public adjustCameraController(c: CameraController) {
        c.setSceneMoveSpeedMult(24/60);
    }
}

const pathBase = `SuperPaperMario`;
class SPMSceneDesc implements Viewer.SceneDesc {
    constructor(public id: string, public name: string = id) {
    }

    public async createScene(device: GfxDevice, context: SceneContext): Promise<Viewer.SceneGfx> {
        const dataFetcher = context.dataFetcher;
        const buffer = await dataFetcher.fetchData(`${pathBase}/${this.id}.bin`);
        const decompressed = CX.decompress(buffer);
        const arc = U8.parse(decompressed);
        const dFile = assertExists(arc.findFileData(`./dvd/map/*/map.dat`));
        const d = World.parse(dFile);

        const textureHolder = new TPLTextureHolder();
        const tFile = assertExists(arc.findFileData(`./dvd/map/*/texture.tpl`));
        const tpl = TPL.parse(tFile, d.textureNameTable);
        textureHolder.addTPLTextures(device, tpl);

        const bDir = arc.findDir(`./dvd/bg`);
        let backgroundTextureName: string | null = null;
        if (bDir !== null) {
            for (let i = 0; i < bDir.files.length; i++) {
                const bFile = bDir.files[i];
                const bgTpl = TPL.parse(bFile.buffer, [bFile.name]);
                textureHolder.addTPLTextures(device, bgTpl);
            }

            // TODO(jstpierre): Figure out how the backgrounds are rendered.
            backgroundTextureName = bDir.files[0].name;
        }

        const renderer = new SuperPaperMarioRenderer(device, d, textureHolder, backgroundTextureName);
        renderer.animGroupCache = new AnimGroup.AnimGroupDataCache(device, dataFetcher, 'spm');
        renderer.playAllAnimations();

        return renderer;
    }
}

// Courses organized by MGMoaks and EruditeWho (@EruditeWhy).
const sceneDescs = [
    "Flipside / Flopside",
    new SPMSceneDesc('mac_22', "Flipside Tower"),
    new SPMSceneDesc('mac_01', "Flipside 3rd Floor"),
    new SPMSceneDesc('mac_02', "Flipside 2nd Floor"),
    new SPMSceneDesc('mac_09', "Flipside 1st Floor"),
    new SPMSceneDesc('mac_04', "Flipside B1"),
    new SPMSceneDesc('mac_05', "Flipside B2"),
    new SPMSceneDesc('mac_06', "Flipside 1st Floor Outskirts"),
    new SPMSceneDesc('mac_08', "Flipside Treasure Room"),
    new SPMSceneDesc('mac_07', "Flipside B1 Outskirts"),
    new SPMSceneDesc('mac_30', "Flipside Arcade"),
    new SPMSceneDesc('mac_03', "Mirror Hall"),
    new SPMSceneDesc('mac_11', "Flopside 3rd Floor"),
    new SPMSceneDesc('mac_12', "Flopside 2nd Floor"),
    new SPMSceneDesc('mac_19', "Flopside 1st Floor"),
    new SPMSceneDesc('mac_14', "Flopside B1"),
    new SPMSceneDesc('mac_15', "Flopside B2"),
    new SPMSceneDesc('mac_16', "Flopside 1st Floor Outskirts"),
    new SPMSceneDesc('mac_18', "Flopside Treasure Room"),
    new SPMSceneDesc('mac_17', "Flopside B1 Outskirts"),

    "Chapter 1 - Lineland",
    new SPMSceneDesc('he1_01', "Lineland Road 1"),
    new SPMSceneDesc('he1_03', "Lineland Road 1 Secret Room"),
    new SPMSceneDesc('he1_06', "Bestovius' House"),
    new SPMSceneDesc('he1_02', "Lineland Road 2"),
    new SPMSceneDesc('he1_04', "Lineland Road 3"),
    new SPMSceneDesc('he1_05', "Lineland Road 4"),
    new SPMSceneDesc('he2_01', "Mount Lineland 1"),
    new SPMSceneDesc('he2_02', "Mount Lineland 2"),
    new SPMSceneDesc('he2_03', "Yold Town"),
    new SPMSceneDesc('he2_08', "Yold Town Secret Room"),
    new SPMSceneDesc('he2_04', "Red's House"),
    new SPMSceneDesc('he2_05', "Green's House"),
    new SPMSceneDesc('he2_06', "Thowmp Hallway"),
    new SPMSceneDesc('he2_09', "Transition Room"),
    new SPMSceneDesc('he2_07', "Thoreau's Room"),
    new SPMSceneDesc('he3_01', "Yold Desert 1"),
    new SPMSceneDesc('he3_02', "Yold Desert 2"),
    new SPMSceneDesc('he3_03', "Yold Desert 3"),
    new SPMSceneDesc('he3_05', "Desert Secret Pipe"),
    new SPMSceneDesc('he3_04', "O'Chunks Arena"),
    new SPMSceneDesc('he3_06', "Yold Desert 4"),
    new SPMSceneDesc('he3_07', "Yold Desert 5"),
    new SPMSceneDesc('he3_08', "Yold Ruins Entrance"),
    new SPMSceneDesc('he4_01', "Yold Ruins 1"),
    new SPMSceneDesc('he4_02', "Yold Ruins 2"),
    new SPMSceneDesc('he4_03', "Yold Ruins 3"),
    new SPMSceneDesc('he4_04', "Yold Ruins 4"),
    new SPMSceneDesc('he4_05', "Yold Ruins 5"),
    new SPMSceneDesc('he4_06', "Yold Ruins 6"),
    new SPMSceneDesc('he4_12', "Yold Ruins 7"),
    new SPMSceneDesc('he4_07', "Yold Ruins 8"),
    new SPMSceneDesc('he4_08', "Yold Ruins 9"),
    new SPMSceneDesc('he4_09', "Yold Ruins 10"),
    new SPMSceneDesc('he4_10', "Fracktail's Arena"),
    new SPMSceneDesc('he4_11', "Merlumina's Chamber"),

    "Chapter 2 - Gloam Valley",
    new SPMSceneDesc('mi1_01', "Gloam Valley 1"),
    new SPMSceneDesc('mi1_05', "Gloam Valley 1 - Pipe Room 1"),
    new SPMSceneDesc('mi1_08', "Gloam Valley 2"),
    new SPMSceneDesc('mi1_09', "Gloam Valley 3"),
    new SPMSceneDesc('mi1_11', "Gloam Valley 4"),
    new SPMSceneDesc('mi1_10', "Gloam Valley 5"),
    new SPMSceneDesc('mi1_06', "Gloam Valley 5 - Pipe Room 1"),
    new SPMSceneDesc('mi1_07', "Gloam Valley 5 - Boomer's Room"),
    new SPMSceneDesc('mi1_02', "Gloam Valley 5 - Maze Room 1"),
    new SPMSceneDesc('mi1_03', "Gloam Valley 5 - Maze Room 2"),
    new SPMSceneDesc('mi1_04', "Gloam Valley 6"),
    new SPMSceneDesc('mi2_01', "Merlee's Mansion Exterior"),
    new SPMSceneDesc('mi2_02', "Merlee's Mansion Foyer"),
    new SPMSceneDesc('mi2_03', "Merlee's Mansion - Hub 1"),
    new SPMSceneDesc('mi2_04', "Merlee's Mansion - Hanging Mushroom Trap 1"),
    new SPMSceneDesc('mi2_11', "Merlee's Mansion - Hanging Mushroom Trap 2"),
    new SPMSceneDesc('mi2_05', "Merlee's Mansion - Coin Trap 1"),
    new SPMSceneDesc('mi2_10', "Merlee's Mansion - Coin Trap 2"),
    new SPMSceneDesc('mi2_06', "Merlee's Mansion - Spike Trap"),
    new SPMSceneDesc('mi2_07', "Merlee's Mansion - Mushroom Trap 1"),
    new SPMSceneDesc('mi2_09', "Merlee's Mansion - Mushroom Trap 2"),
    new SPMSceneDesc('mi2_08', "Merlee's Mansion - Ending Room"),
    new SPMSceneDesc('mi3_01', "Merlee's Mansion - Hub 2"),
    new SPMSceneDesc('mi3_05', "Merlee's Mansion - Mushroom Room"),
    new SPMSceneDesc('mi3_04', "Merlee's Mansion - Standard Generator"),
    new SPMSceneDesc('mi3_02', "Merlee's Mansion - Break Room"),
    new SPMSceneDesc('mi3_03', "Merlee's Mansion - VIP Generator"),
    new SPMSceneDesc('mi3_06', "Merlee's Mansion - Office"),
    new SPMSceneDesc('mi4_01', "Merlee's Basement Entrance"),
    new SPMSceneDesc('mi4_02', "Merlee's Basement - Room 1"),
    new SPMSceneDesc('mi4_03', "Merlee's Basement - Room 2"),
    new SPMSceneDesc('mi4_04', "Merlee's Basement - Room 3"),
    new SPMSceneDesc('mi4_05', "Merlee's Basement - Room 4"),
    new SPMSceneDesc('mi4_06', "Merlee's Basement - Pink Room"),
    new SPMSceneDesc('mi4_09', "Merlee's Basement - Room 5"),
    new SPMSceneDesc('mi4_07', "Merlee's Basement - Room 6"),
    new SPMSceneDesc('mi4_08', "Merlee's Basement - Room 7"),
    new SPMSceneDesc('mi4_10', "Merlee's Basement - Room 8"),
    new SPMSceneDesc('mi4_11', "Merlee's Basement - Room 9"),
    new SPMSceneDesc('mi4_15', "Merlee's Basement - Staircase Room"),
    new SPMSceneDesc('mi4_12', "Merlee's Basement - Restroom Hall"),
    new SPMSceneDesc('mi4_13', "Merlee's Basement - Male Restroom"),
    new SPMSceneDesc('mi4_14', "Merlee's Basement - Female Restroom"),

    "Chapter 3 - The Bitlands",
    new SPMSceneDesc('ta1_01', "The Bitlands 1"),
    new SPMSceneDesc('ta1_05', "The Bitlands 1 - Pipe Room"),
    new SPMSceneDesc('ta1_02', "The Bitlands 2"),
    new SPMSceneDesc('ta1_09', "The Bitlands 3"),
    new SPMSceneDesc('ta1_03', "SMB 1-2 Segment"),
    new SPMSceneDesc('ta1_06', "SMB 1-2 Segment - Pipe Room 1"),
    new SPMSceneDesc('ta1_08', "SMB 1-2 Segment - Pipe Room 2"),
    new SPMSceneDesc('ta1_07', "SMB 1-2 Segment - Pipe Room 3"),
    new SPMSceneDesc('ta1_04', "The Bitlands 4"),
    new SPMSceneDesc('ta2_01', "The Tile Pool 1"),
    new SPMSceneDesc('ta2_02', "The Tile Pool 2"),
    new SPMSceneDesc('ta2_03', "The Tile Pool 3"),
    new SPMSceneDesc('ta2_04', "The Tile Pool 4"),
    new SPMSceneDesc('ta2_05', "The Tile Pool 5"),
    new SPMSceneDesc('ta2_06', "The Tile Pool 6"),
    new SPMSceneDesc('ta3_01', "The Dotwood Tree 1 - Exterior"),
    new SPMSceneDesc('ta3_05', "The Dotwood Tree 1 - Pipe Room"),
    new SPMSceneDesc('ta3_02', "The Dotwood Tree 2 - Interior"),
    new SPMSceneDesc('ta3_06', "The Dotwood Tree 2 - Pipe Room 1"),
    new SPMSceneDesc('ta3_07', "The Dotwood Tree 2 - Pipe Room 2"),
    new SPMSceneDesc('ta3_08', "The Dotwood Tree 2 - Pipe Room 3"),
    new SPMSceneDesc('ta3_03', "The Dotwood Tree 3 - Top"),
    new SPMSceneDesc('ta3_04', "The Dotwood Tree 4 - Level End"),
    new SPMSceneDesc('ta4_01', "Fort Francis - Exterior"),
    new SPMSceneDesc('ta4_02', "Fort Francis - Pipe Room"),
    new SPMSceneDesc('ta4_03', "Fort Francis - Entrance Room"),
    new SPMSceneDesc('ta4_04', "Fort Francis - Cat Door Hallway"),
    new SPMSceneDesc('ta4_05', "Fort Francis - Tower 1"),
    new SPMSceneDesc('ta4_06', "Fort Francis - Hanging Door Hallway"),
    new SPMSceneDesc('ta4_07', "Fort Francis - Tower 2"),
    new SPMSceneDesc('ta4_08', "Fort Francis - Bridge"),
    new SPMSceneDesc('ta4_09', "Fort Francis - Computer Room "),
    new SPMSceneDesc('ta4_15', "Fort Francis - Dungeon Room 1"),
    new SPMSceneDesc('ta4_12', "Fort Francis - Dungeon Room 2"),
    new SPMSceneDesc('ta4_14', "Fort Francis - Spike Hallway"),
    new SPMSceneDesc('ta4_11', "Fort Francis - Collectibles Room 1"),
    new SPMSceneDesc('ta4_10', "Fort Francis - Collectibles Room 2"),
    new SPMSceneDesc('ta4_13', "Fort Francis - Francis's Room"),

    "Chapter 4 - Outer Space",
    new SPMSceneDesc('sp1_01', "Outer Space 1"),
    new SPMSceneDesc('sp1_02', "Outer Space 2"),
    new SPMSceneDesc('sp1_03', "Outer Space 3"),
    new SPMSceneDesc('sp1_04', "Outer Space 4"),
    new SPMSceneDesc('sp1_05', "Outer Space 5"),
    new SPMSceneDesc('sp1_06', "Outer Space 6"),
    new SPMSceneDesc('sp1_07', "Outer Space 6 - Pipe Room"),
    new SPMSceneDesc('sp2_01', "Planet Bobule 1"),
    new SPMSceneDesc('sp2_03', "Planet Bobule 2"),
    new SPMSceneDesc('sp2_09', "Planet Bobule 2 - Pipe Room"),
    new SPMSceneDesc('sp2_04', "Planet Bobule 3"),
    new SPMSceneDesc('sp2_10', "Planet Bobule 4"),
    new SPMSceneDesc('sp2_05', "Planet Bobule 5"),
    new SPMSceneDesc('sp2_06', "Planet Bobule - House 1"),
    new SPMSceneDesc('sp2_07', "Planet Bobule - House 2"),
    new SPMSceneDesc('sp2_08', "Planet Bobule - House 3"),
    new SPMSceneDesc('sp2_02', "Planet Bobule - Level End"),
    new SPMSceneDesc('sp3_01', "Outer Limits 1"),
    new SPMSceneDesc('sp3_02', "Outer Limits 2"),
    new SPMSceneDesc('sp3_03', "Outer Limits 3"),
    new SPMSceneDesc('sp3_04', "Outer Limits 4"),
    new SPMSceneDesc('sp3_05', "Outer Limits 5"),
    new SPMSceneDesc('sp3_06', "Outer Limits 6"),
    new SPMSceneDesc('sp3_07', "Outer Limits 7"),
    new SPMSceneDesc('sp4_01', "The Woah Zone 1"),
    new SPMSceneDesc('sp4_02', "The Woah Zone 2"),
    new SPMSceneDesc('sp4_03', "The Woah Zone 3"),
    new SPMSceneDesc('sp4_04', "The Woah Zone 4"),
    new SPMSceneDesc('sp4_05', "The Woah Zone 5"),
    new SPMSceneDesc('sp4_06', "The Woah Zone 6"),
    new SPMSceneDesc('sp4_07', "The Woah Zone 7"),
    new SPMSceneDesc('sp4_15', "The Woah Zone 7 - Pipe Room"),
    new SPMSceneDesc('sp4_08', "The Woah Zone 8"),
    new SPMSceneDesc('sp4_09', "The Woah Zone 9"),
    new SPMSceneDesc('sp4_10', "The Woah Zone 10"),
    new SPMSceneDesc('sp4_11', "The Woah Zone 11"),
    new SPMSceneDesc('sp4_12', "The Woah Zone 12"),
    new SPMSceneDesc('sp4_13', "The Woah Zone 13"),
    new SPMSceneDesc('sp4_16', "The Woah Zone 15"),
    new SPMSceneDesc('sp4_17', "The Woah Zone - Brobot Fight"),
    new SPMSceneDesc('sp4_14', "The Woah Zone - Level End"),

    "Chapter 5 - Land of the Cragnons",
    new SPMSceneDesc('gn1_01', "Downtown of Crag 1"),
    new SPMSceneDesc('gn1_05', "Downtown of Crag 1 - Pipe Room"),
    new SPMSceneDesc('gn1_02', "Downtown of Crag 2"),
    new SPMSceneDesc('gn1_04', "Downtown of Crag 2 - Pipe Room"),
    new SPMSceneDesc('gn1_03', "Downtown of Crag 3"),
    new SPMSceneDesc('gn2_01', "Gap of Crag 1"),
    new SPMSceneDesc('gn2_02', "Gap of Crag 2"),
    new SPMSceneDesc('gn2_06', "Gap of Crag 2 - Puzzle Room"),
    new SPMSceneDesc('gn2_03', "Gap of Crag 3"),
    new SPMSceneDesc('gn2_04', "Gap of Crag 4"),
    new SPMSceneDesc('gn2_05', "Gap of Crag 5"),
    new SPMSceneDesc('gn3_01', "Floro Caverns 1"),
    new SPMSceneDesc('gn3_03', "Floro Caverns 2"),
    new SPMSceneDesc('gn3_06', "Floro Caverns 3"),
    new SPMSceneDesc('gn3_08', "Floro Caverns 4"),
    new SPMSceneDesc('gn3_14', "Floro Caverns 5"),
    new SPMSceneDesc('gn3_02', "Floro Caverns 6"),
    new SPMSceneDesc('gn3_05', "Floro Caverns 7"),
    new SPMSceneDesc('gn3_07', "Floro Caverns 8"),
    new SPMSceneDesc('gn3_10', "Floro Caverns 9"),
    new SPMSceneDesc('gn3_09', "Floro Caverns - Level End"),
    new SPMSceneDesc('gn3_15', "SMB 2-1 Segment"),
    new SPMSceneDesc('gn3_16', "SMB 2-1 Segment - Secret Room"),
    new SPMSceneDesc('gn3_04', "SMB 2-1 Segment - Coin Room"),
    new SPMSceneDesc('gn3_11', "Cart Ride 1"),
    new SPMSceneDesc('gn3_12', "Cart Ride 2"),
    new SPMSceneDesc('gn3_13', "Cart Ride 3"),
    new SPMSceneDesc('gn4_01', "Floro Capital 1"),
    new SPMSceneDesc('gn4_02', "Floro Capital 2"),
    new SPMSceneDesc('gn4_03', "Floro Capital - Dottie Room"),
    new SPMSceneDesc('gn4_04', "Floro Capital - Maze Room 1"),
    new SPMSceneDesc('gn4_05', "Floro Capital - Maze Room 2"),
    new SPMSceneDesc('gn4_06', "Floro Capital - Maze Room 3"),
    new SPMSceneDesc('gn4_07', "Floro Capital - Maze Room 4"),
    new SPMSceneDesc('gn4_08', "Floro Capital - Maze Room 5"),
    new SPMSceneDesc('gn4_09', "Floro Capital - Maze Room 6"),
    new SPMSceneDesc('gn4_10', "Floro Capital - Processing Room 1"),
    new SPMSceneDesc('gn4_11', "Floro Capital - Processing Room 2"),
    new SPMSceneDesc('gn4_12', "Floro Capital - Processing Room 3"),
    new SPMSceneDesc('gn4_13', "Floro Capital - Processing Room 4"),
    new SPMSceneDesc('gn4_14', "Floro Capital - Processing Room 5"),
    new SPMSceneDesc('gn4_15', "Floro Capital - Hallway"),
    new SPMSceneDesc('gn4_16', "Floro Capital - King Croacus Room"),
    new SPMSceneDesc('gn4_17', "Floro Capital - Pipe Room"),

    "Chapter 6 - Sammer's Kingdom",
    new SPMSceneDesc('wa1_01', "Sammer's Kingdom Intro"),
    new SPMSceneDesc('wa1_02', "Sammer's Kingdom Battles 1-24"),
    new SPMSceneDesc('wa1_03', "Sammer's Kingdom Battle 25"),
    new SPMSceneDesc('wa2_01', "Sammer's Kingdom Battle 26"),
    new SPMSceneDesc('wa2_02', "Sammer's Kingdom Battle 27-49"),
    new SPMSceneDesc('wa2_03', "Sammer's Kingdom Battle 50"),
    new SPMSceneDesc('wa3_01', "Sammer's Kingdom Battle 51"),
    new SPMSceneDesc('wa3_02', "Sammer's Kingdom Battles 52-74"),
    new SPMSceneDesc('wa3_03', "Sammer's Kingdom Battle 75"),
    new SPMSceneDesc('wa4_01', "Sammer's Kingdom Battle 76"),
    new SPMSceneDesc('wa4_02', "Sammer's Kingdom Battle 77-100"),
    new SPMSceneDesc('wa4_03', "Sammer's Kingdom End"),
    new SPMSceneDesc('wa1_04', "World of Nothing"),

    "Chapter 7 - The Underwhere",
    new SPMSceneDesc('an1_01', "The Underwhere 1"),
    new SPMSceneDesc('an1_02', "The Underwhere 2"),
    new SPMSceneDesc('an1_03', "The Underwhere - River Styx"),
    new SPMSceneDesc('an1_04', "The Underwhere - Jaydes Palace"),
    new SPMSceneDesc('an1_05', "The Underwhere - Level End"),
    new SPMSceneDesc('an1_06', "The Underwhere - River Styx Underground"),
    new SPMSceneDesc('an1_07', "The Underwhere - Luigi's Location"),
    new SPMSceneDesc('an1_08', "The Underwhere - Luvbi's Location"),
    new SPMSceneDesc('an1_09', "The Underwhere - Pipe Room 1"),
    new SPMSceneDesc('an1_10', "The Underwhere - Pipe Room 2"),
    new SPMSceneDesc('an1_11', "The Underwhere - Pipe Room 3"),
    new SPMSceneDesc('an2_01', "Underwhere Road 1"),
    new SPMSceneDesc('an2_02', "Underwhere Road 2"),
    new SPMSceneDesc('an2_03', "Underwhere Road 3"),
    new SPMSceneDesc('an2_05', "Underwhere Road 4"),
    new SPMSceneDesc('an2_10', "Underwhere Road 4 - Pipe Room"),
    new SPMSceneDesc('an2_06', "Underwhere Road 5"),
    new SPMSceneDesc('an2_08', "Underwhere Road 6"),
    new SPMSceneDesc('an2_04', "Underwhere Road - Bowser Fight"),
    new SPMSceneDesc('an2_07', "Underwhere Road - Ladies House"),
    new SPMSceneDesc('an2_09', "Underwhere Road - Level End"),
    new SPMSceneDesc('an3_01', "Overthere Stair 1"),
    new SPMSceneDesc('an3_02', "Overthere Stair 2"),
    new SPMSceneDesc('an3_03', "Overthere Stair 3"),
    new SPMSceneDesc('an3_04', "Overthere Stair 4"),
    new SPMSceneDesc('an3_05', "Overthere Stair 5"),
    new SPMSceneDesc('an3_06', "Overthere Stair 6"),
    new SPMSceneDesc('an3_07', "Overthere Stair 7"),
    new SPMSceneDesc('an3_08', "Overthere Stair 8"),
    new SPMSceneDesc('an3_09', "Overthere Stair 9"),
    new SPMSceneDesc('an3_10', "Overthere Stair 10"),
    new SPMSceneDesc('an3_11', "Overthere Stair 11"),
    new SPMSceneDesc('an3_12', "Overthere Stair 12"),
    new SPMSceneDesc('an3_13', "Overthere Stair 13"),
    new SPMSceneDesc('an3_14', "Overthere Stair 14"),
    new SPMSceneDesc('an3_15', "Overthere Stair 15"),
    new SPMSceneDesc('an3_16', "Overthere Stair - Space Background"),
    new SPMSceneDesc('an4_01', "The Overthere 1"),
    new SPMSceneDesc('an4_02', "The Overthere 2"),
    new SPMSceneDesc('an4_04', "The Overthere 3"),
    new SPMSceneDesc('an4_05', "The Overthere 4"),
    new SPMSceneDesc('an4_06', "The Overthere 5"),
    new SPMSceneDesc('an4_07', "The Overthere 6"),
    new SPMSceneDesc('an4_08', "The Overthere 7"),
    new SPMSceneDesc('an4_09', "The Overthere 8"),
    new SPMSceneDesc('an4_10', "The Overthere 9"),
    new SPMSceneDesc('an4_03', "The Overthere - Rainbow Bridge"),
    new SPMSceneDesc('an4_11', "The Overthere - Bonechill"),
    new SPMSceneDesc('an4_12', "The Overthere - Pipe Room"),

    "Chapter 8 - Castle Bleck",
    new SPMSceneDesc('ls1_01', "Castle Bleck Entry 1"),
    new SPMSceneDesc('ls1_02', "Castle Bleck Entry 2"),
    new SPMSceneDesc('ls1_03', "Castle Bleck Entry 3"),
    new SPMSceneDesc('ls1_04', "Castle Bleck Entry 4"),
    new SPMSceneDesc('ls1_05', "Castle Bleck Entry 5"),
    new SPMSceneDesc('ls1_06', "Castle Bleck Entry 6"),
    new SPMSceneDesc('ls1_07', "Castle Bleck Entry 7"),
    new SPMSceneDesc('ls1_08', "Castle Bleck Entry 8"),
    new SPMSceneDesc('ls1_09', "Castle Bleck Entry 9"),
    new SPMSceneDesc('ls1_10', "Castle Bleck Entry 10"),
    new SPMSceneDesc('ls1_11', "Castle Bleck Entry - O'Chunks Fight"),
    new SPMSceneDesc('ls1_12', "Castle Bleck Entry - Level End"),
    new SPMSceneDesc('ls2_01', "Castle Bleck Foyer 1"),
    new SPMSceneDesc('ls2_02', "Castle Bleck Foyer 2"),
    new SPMSceneDesc('ls2_03', "Castle Bleck Foyer 3"),
    new SPMSceneDesc('ls2_04', "Castle Bleck Foyer 4"),
    new SPMSceneDesc('ls2_05', "Castle Bleck Foyer 5"),
    new SPMSceneDesc('ls2_06', "Castle Bleck Foyer 6"),
    new SPMSceneDesc('ls2_07', "Castle Bleck Foyer 7"),
    new SPMSceneDesc('ls2_08', "Castle Bleck Foyer 8"),
    new SPMSceneDesc('ls2_09', "Castle Bleck Foyer 9"),
    new SPMSceneDesc('ls2_13', "Castle Bleck Foyer 10"),
    new SPMSceneDesc('ls2_14', "Castle Bleck Foyer 11"),
    new SPMSceneDesc('ls2_15', "Castle Bleck Foyer 12"),
    new SPMSceneDesc('ls2_16', "Castle Bleck Foyer 13"),
    new SPMSceneDesc('ls2_10', "Castle Bleck Foyer - Trap 1"),
    new SPMSceneDesc('ls2_11', "Castle Bleck Foyer - Trap 2"),
    new SPMSceneDesc('ls2_12', "Castle Bleck Foyer - Trap 3"),
    new SPMSceneDesc('ls2_17', "Castle Bleck Foyer - Destroyed Room"),
    new SPMSceneDesc('ls2_18', "Castle Bleck Foyer - Level End"),
    new SPMSceneDesc('ls3_01', "Castle Bleck Interior 1"),
    new SPMSceneDesc('ls3_02', "Castle Bleck Interior 2"),
    new SPMSceneDesc('ls3_04', "Castle Bleck Interior 3"),
    new SPMSceneDesc('ls3_05', "Castle Bleck Interior 4"),
    new SPMSceneDesc('ls3_06', "Castle Bleck Interior 5"),
    new SPMSceneDesc('ls3_07', "Castle Bleck Interior 6"),
    new SPMSceneDesc('ls3_08', "Castle Bleck Interior 7"),
    new SPMSceneDesc('ls3_09', "Castle Bleck Interior 8"),
    new SPMSceneDesc('ls3_10', "Castle Bleck Interior 9"),
    new SPMSceneDesc('ls3_03', "Castle Bleck Interior - Mirror Room 1"),
    new SPMSceneDesc('ls3_11', "Castle Bleck Interior - Mirror Room 2"),
    new SPMSceneDesc('ls3_12', "Castle Bleck Interior - Dimentio Fight"),
    new SPMSceneDesc('ls3_13', "Castle Bleck Interior - Level End"),
    new SPMSceneDesc('ls4_01', "Castle Bleck Inner Sanctum 1"),
    new SPMSceneDesc('ls4_02', "Castle Bleck Inner Sanctum 2"),
    new SPMSceneDesc('ls4_03', "Castle Bleck Inner Sanctum 3"),
    new SPMSceneDesc('ls4_04', "Castle Bleck Inner Sanctum 4"),
    new SPMSceneDesc('ls4_05', "Castle Bleck Inner Sanctum 5"),
    new SPMSceneDesc('ls4_06', "Castle Bleck Inner Sanctum 6"),
    new SPMSceneDesc('ls4_07', "Castle Bleck Inner Sanctum 7"),
    new SPMSceneDesc('ls4_08', "Castle Bleck Inner Sanctum 8"),
    new SPMSceneDesc('ls4_09', "Castle Bleck Inner Sanctum 9"),
    new SPMSceneDesc('ls4_10', "Castle Bleck Inner Sanctum 10"),
    new SPMSceneDesc('ls4_11', "Castle Bleck Inner Sanctum - Final Room"),
    new SPMSceneDesc('ls4_12', "Castle Bleck Inner Sanctum - Wedding Chapel"),
    new SPMSceneDesc('ls4_13', "Castle Bleck Inner Sanctum - Secret Room"),

    "Pit of 100 Trials",
    new SPMSceneDesc('dan_01', "Flipside Pits 1-25"),
    new SPMSceneDesc('dan_02', "Flipside Pits 26-50"),
    new SPMSceneDesc('dan_03', "Flipside Pits 51-75"),
    new SPMSceneDesc('dan_04', "Flipside Pits 76-99"),
    new SPMSceneDesc('dan_21', "Flipside Intermediate Floor 1"),
    new SPMSceneDesc('dan_22', "Flipside Intermediate Floor 2"),
    new SPMSceneDesc('dan_23', "Flipside Intermediate Floor 3"),
    new SPMSceneDesc('dan_24', "Flipside Intermediate Floor 4"),
    new SPMSceneDesc('dan_30', "Flipside Pit 100"),
    new SPMSceneDesc('dan_41', "Flopside Pits 1-25"),
    new SPMSceneDesc('dan_42', "Flopside Pits 26-50"),
    new SPMSceneDesc('dan_43', "Flopside Pits 51-75"),
    new SPMSceneDesc('dan_44', "Flopside Pits 76-99"),
    new SPMSceneDesc('dan_61', "Flopside Intermediate Floor 1"),
    new SPMSceneDesc('dan_62', "Flopside Intermediate Floor 2"),
    new SPMSceneDesc('dan_63', "Flopside Intermediate Floor 3"),
    new SPMSceneDesc('dan_64', "Flopside Intermediate Floor 4"),
    new SPMSceneDesc('dan_70', "Flopside Pit 100"),
    new SPMSceneDesc('dan_11'),
    new SPMSceneDesc('dan_12'),
    new SPMSceneDesc('dan_13'),
    new SPMSceneDesc('dan_14'),

    "Arcade Games",
    new SPMSceneDesc('mg1_01', "Tilt Island"),
    new SPMSceneDesc('mg4_01', "Mansion Patrol"),
    new SPMSceneDesc('mg2_01', "Forget Me Not 1"),
    new SPMSceneDesc('mg2_02', "Forget Me Not 2"),
    new SPMSceneDesc('mg2_03', "Forget Me Not 3"),
    new SPMSceneDesc('mg2_04', "Forget Me Not 4"),
    new SPMSceneDesc('mg2_05', "Forget Me Not 5"),
    new SPMSceneDesc('mg3_01', "Hammer Whacker 1"),
    new SPMSceneDesc('mg3_02', "Hammer Whacker 2"),
    new SPMSceneDesc('mg3_03', "Hammer Whacker 3"),
    new SPMSceneDesc('mg3_04', "Hammer Whacker 4"),
    new SPMSceneDesc('mg3_05', "Hammer Whacker 5"),

    "Cutscenes",
    new SPMSceneDesc('aa1_01', "Outside Mario's House"),
    new SPMSceneDesc('aa1_02', "Inside Mario's House"),
    new SPMSceneDesc('aa2_01', "Outside Bowser's Castle"),
    new SPMSceneDesc('aa2_02', "Inside Bowser's Castle"),
    new SPMSceneDesc('aa3_01', "The End"),
    new SPMSceneDesc('aa4_01', "Magic Tome"),
    new SPMSceneDesc('go1_01', "Game Over (Japanese)"),
    new SPMSceneDesc('go1_02', "Game Over (English)"),
    new SPMSceneDesc('go1_03', "Game Over (PAL)"),

    "Unused Maps",
    new SPMSceneDesc('bos_01'),
    new SPMSceneDesc('dos_01'),

    "Cat Adventure Prototype (Korean Exclusive)",
    new SPMSceneDesc('kri_00'),
    new SPMSceneDesc('kri_01'),
    new SPMSceneDesc('kri_02'),
    new SPMSceneDesc('kri_03'),
    new SPMSceneDesc('kri_04'),
    new SPMSceneDesc('kri_05'),
    new SPMSceneDesc('kri_06'),
    new SPMSceneDesc('kri_07'),
    new SPMSceneDesc('kri_08'),
    new SPMSceneDesc('kri_09'),
    new SPMSceneDesc('kri_10'),
];

const id = 'spm';
const name = 'Super Paper Mario';
export const sceneGroup: Viewer.SceneGroup = { id, name, sceneDescs };

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTTYD/render.ts","encoding":"utf8","bytes":32552,"sha256":"c29e295c7d572fa170d0f3916e5c03b2fbd3f3c42be8ea8401877c79d4264983"} -->
~~~~~~~~~~~~text

import { BasicGXRendererHelper, calcLODBias, ColorKind, createInputLayout, DrawParams, fillSceneParamsData, fillSceneParamsDataOnTemplate, GXMaterialHelperGfx, GXTextureHolder, GXTextureMapping, loadedDataCoalescerComboGfx, MaterialParams, SceneParams, translateWrapModeGfx, ub_SceneParamsBufferSize } from '../gx/gx_render.js';

import * as TPL from './tpl.js';
import { AnimationEntry, Batch, bindMaterialAnimator, bindMeshAnimator, CollisionFlags, DrawModeFlags, Material, MaterialAnimator, MaterialLayer, MeshAnimator, Sampler, SceneGraphNode, SceneGraphPart, TTYDWorld } from './world.js';

import { mat4, ReadonlyMat4 } from 'gl-matrix';
import AnimationController from '../AnimationController.js';
import { computeViewSpaceDepthFromWorldSpaceAABB } from '../Camera.js';
import { Color, colorCopy, colorFromRGBA, colorNewCopy, White } from '../Color.js';
import { AABB } from '../Geometry.js';
import { GfxBufferCoalescerCombo, GfxCoalescedBuffersCombo } from '../gfx/helpers/BufferHelpers.js';
import { projectionMatrixConvertClipSpaceNearZ } from '../gfx/helpers/ProjectionHelpers.js';
import { reverseDepthForDepthOffset } from '../gfx/helpers/ReversedDepthHelpers.js';
import { fillVec4 } from '../gfx/helpers/UniformBufferHelpers.js';
import { GfxBindingLayoutDescriptor, GfxClipSpaceNearZ, GfxCullMode, GfxDevice, GfxInputLayout, GfxMegaStateDescriptor, GfxMipFilterMode, GfxProgram, GfxSampler, GfxTexFilterMode } from '../gfx/platform/GfxPlatform.js';
import { GfxRenderCache } from '../gfx/render/GfxRenderCache.js';
import { GfxRendererLayer, GfxRenderInst, GfxRenderInstManager, makeSortKey, makeSortKeyOpaque, setSortKeyDepth } from '../gfx/render/GfxRenderInstManager.js';
import * as GX from '../gx/gx_enum.js';
import { GX_Program, GXMaterialHacks } from '../gx/gx_material.js';
import { GXMaterialBuilder } from '../gx/GXMaterialBuilder.js';
import { computeModelMatrixT, MathConstants, scaleMatrix } from '../MathHelpers.js';
import { DeviceProgram } from '../Program.js';
import * as UI from '../ui.js';
import { assert, nArray, setBitFlagEnabled } from '../util.js';
import * as Viewer from '../viewer.js';
import { AnimGroupDataCache, AnimGroupInstance } from './AnimGroup.js';
import { evtmgr } from './evt.js';

export class TPLTextureHolder extends GXTextureHolder {
    public addTPLTextures(device: GfxDevice, tpl: TPL.TPL): void {
        for (let i = 0; i < tpl.textures.length; i++)
            this.addTexture(device, tpl.textures[i]);
    }
}

class BackgroundBillboardProgram extends DeviceProgram {
    public static ub_Params = 0;

    public override both: string = `
layout(std140) uniform ub_Params {
    vec4 u_ScaleOffset;
};

uniform sampler2D u_Texture;
`;

    public override vert: string = `
out vec2 v_TexCoord;

void main() {
    vec2 p;
    p.x = (gl_VertexID == 1) ? 2.0 : 0.0;
    p.y = (gl_VertexID == 2) ? 2.0 : 0.0;
    gl_Position.xy = p * vec2(2) - vec2(1);
    gl_Position.zw = vec2(${reverseDepthForDepthOffset(1)}, 1);
    v_TexCoord = p * u_ScaleOffset.xy + u_ScaleOffset.zw;

#if GFX_CLIPSPACE_NEAR_ZERO()
    gl_Position.z = (gl_Position.z + gl_Position.w) * 0.5;
#endif
}
`;

    public override frag: string = `
in vec2 v_TexCoord;

void main() {
    vec4 color = texture(SAMPLER_2D(u_Texture), v_TexCoord);
    gl_FragColor = vec4(color.rgb, 1.0);
}
`;
}

const backgroundBillboardBindingLayouts: GfxBindingLayoutDescriptor[] = [{ numUniformBuffers: 1, numSamplers: 1 }];

class BackgroundBillboardRenderer {
    private program = new BackgroundBillboardProgram();
    private gfxProgram: GfxProgram;
    private textureMappings = nArray(1, () => new GXTextureMapping());
    public scroll: boolean = false;

    constructor(cache: GfxRenderCache, public textureHolder: TPLTextureHolder, public textureName: string) {
        this.gfxProgram = cache.createProgram(this.program);
        // Fill texture mapping.
        this.textureHolder.fillTextureMapping(this.textureMappings[0], this.textureName);
    }

    public prepareToRender(renderInstManager: GfxRenderInstManager, renderInput: Viewer.ViewerRenderInput): void {
        const renderInst = renderInstManager.newRenderInst();
        renderInst.setDrawCount(3);
        renderInst.sortKey = makeSortKeyOpaque(GfxRendererLayer.BACKGROUND, this.gfxProgram.ResourceUniqueId);
        renderInst.setVertexInput(null, null, null);
        renderInst.setBindingLayouts(backgroundBillboardBindingLayouts);
        renderInst.setGfxProgram(this.gfxProgram);
        renderInst.setSamplerBindingsFromTextureMappings(this.textureMappings);

        const d = renderInst.allocateUniformBufferF32(BackgroundBillboardProgram.ub_Params, 4);
        let offs = 0;

        const aspect = renderInput.backbufferWidth / renderInput.backbufferHeight;

        // Extract yaw
        const view = renderInput.camera.viewMatrix;
        const angle = Math.atan2(-view[2], view[0]) / (Math.PI * 2);

        let o = 4 * angle;
        if (this.scroll) {
            o += 0.001 * (view[12]);
        }

        offs += fillVec4(d, offs, aspect, -1, o, 0);

        renderInstManager.submitRenderInst(renderInst);
    }

    public destroy(device: GfxDevice): void {
    }
}

const materialParams = new MaterialParams();
class MaterialInstance {
    private materialAnimators: MaterialAnimator[] = [];
    private gfxSamplers: GfxSampler[] = [];
    public materialHelper: GXMaterialHelperGfx;
    public konst0 = colorNewCopy(White);
    public isTranslucent: boolean;

    constructor(device: GfxDevice, cache: GfxRenderCache, public material: Material) {
        this.materialHelper = new GXMaterialHelperGfx(this.material.gxMaterial);
        // Cull mode is set by the node
        this.materialHelper.megaStateFlags.cullMode = undefined;
        this.materialHelper.cacheProgram(cache);

        this.gfxSamplers = this.material.samplers.map((sampler) => {
            return MaterialInstance.translateSampler(device, cache, sampler);
        });

        this.isTranslucent = material.materialLayer === MaterialLayer.Blend;

        this.materialHelper.megaStateFlags.polygonOffset = material.materialLayer === MaterialLayer.AlphaTest;
    }

    public setMaterialHacks(materialHacks: GXMaterialHacks): void {
        this.materialHelper.setMaterialHacks(materialHacks);
    }

    private getRendererLayer(materialLayer: MaterialLayer): GfxRendererLayer {
        switch (materialLayer) {
        case MaterialLayer.Opaque:
            return GfxRendererLayer.OPAQUE;
        case MaterialLayer.OpaquePunchthrough:
            return GfxRendererLayer.OPAQUE + 1;
        case MaterialLayer.AlphaTest:
            return GfxRendererLayer.ALPHA_TEST;
        case MaterialLayer.AlphaTestPunchthrough:
            return GfxRendererLayer.ALPHA_TEST + 1;
        case MaterialLayer.Blend:
            return GfxRendererLayer.TRANSLUCENT;
        }
    }

    private static translateSampler(device: GfxDevice, cache: GfxRenderCache, sampler: Sampler): GfxSampler {
        return cache.createSampler({
            minFilter: GfxTexFilterMode.Bilinear,
            magFilter: GfxTexFilterMode.Bilinear,
            mipFilter: GfxMipFilterMode.Linear,
            wrapS: translateWrapModeGfx(sampler.wrapS),
            wrapT: translateWrapModeGfx(sampler.wrapT),
            maxLOD: 100,
            minLOD: 0,
        });
    }

    private fillMaterialParams(materialParams: MaterialParams, textureHolder: TPLTextureHolder): void {
        for (let i = 0; i < 8; i++)
            materialParams.m_TextureMapping[i].reset();

        for (let i = 0; i < this.material.samplers.length; i++) {
            const sampler = this.material.samplers[i];

            const texMapping = materialParams.m_TextureMapping[i];
            assert(textureHolder.fillTextureMapping(texMapping, sampler.textureName));
            texMapping.gfxSampler = this.gfxSamplers[i];

            if (this.materialAnimators[i]) {
                this.materialAnimators[i].calcTexMtx(materialParams.u_TexMtx[i]);
            } else {
                mat4.copy(materialParams.u_TexMtx[i], this.material.texMtx[i]);
            }
        }

        colorCopy(materialParams.u_Color[ColorKind.MAT0], this.material.matColorReg);
        colorCopy(materialParams.u_Color[ColorKind.K0], this.konst0);
    }

    public stopAnimation(): void {
        for (let i = 0; i < this.material.samplers.length; i++)
            delete this.materialAnimators[i];
    }

    public playAnimation(animationController: AnimationController, animation: AnimationEntry): boolean {
        let hasAnimation = false;
        for (let i = 0; i < this.material.samplers.length; i++) {
            const m = bindMaterialAnimator(animationController, animation, this.material.name, i);
            if (m) {
                this.materialAnimators[i] = m;
                hasAnimation = true;
            }
        }
        return hasAnimation;
    }

    public setOnRenderInst(cache: GfxRenderCache, renderInst: GfxRenderInst, textureHolder: TPLTextureHolder): void {
        // Set up the program.
        this.materialHelper.setOnRenderInst(cache, renderInst);

        this.fillMaterialParams(materialParams, textureHolder);
        this.materialHelper.allocateMaterialParamsDataOnInst(renderInst, materialParams);

        renderInst.setSamplerBindingsFromTextureMappings(materialParams.m_TextureMapping);
        renderInst.setMegaStateFlags(this.materialHelper.megaStateFlags);

        const layer = this.getRendererLayer(this.material.materialLayer);
        renderInst.sortKey = makeSortKey(layer, this.materialHelper.programKey);
    }
}

const drawParams = new DrawParams();
class BatchInstance {
    private inputLayout: GfxInputLayout;
    private indexCount: number;

    constructor(cache: GfxRenderCache, public materialInstance: MaterialInstance, batch: Batch, private coalescedBuffers: GfxCoalescedBuffersCombo) {
        this.inputLayout = createInputLayout(cache, batch.loadedVertexLayout);
        assert(batch.loadedVertexData.draws.length === 1);
        assert(batch.loadedVertexData.draws[0].indexOffset === 0);
        this.indexCount = batch.loadedVertexData.draws[0].indexCount;
    }

    public prepareToRender(renderInstManager: GfxRenderInstManager, viewerInput: Viewer.ViewerRenderInput, textureHolder: TPLTextureHolder, modelMatrix: ReadonlyMat4, materialInstanceOverride: MaterialInstance | null = null): void {
        const renderInst = renderInstManager.newRenderInst();
        renderInst.setVertexInput(this.inputLayout, this.coalescedBuffers.vertexBuffers, this.coalescedBuffers.indexBuffer);
        renderInst.setDrawCount(this.indexCount);
        const materialInstance = materialInstanceOverride !== null ? materialInstanceOverride : this.materialInstance;
        materialInstance.setOnRenderInst(renderInstManager.gfxRenderCache, renderInst, textureHolder);
        mat4.mul(drawParams.u_PosMtx[0], viewerInput.camera.viewMatrix, modelMatrix);
        materialInstance.materialHelper.allocateDrawParamsDataOnInst(renderInst, drawParams);
        renderInstManager.submitRenderInst(renderInst);
    }
}

function fillDebugColorFromCollisionFlags(dst: Color, flags: CollisionFlags): void {
    if (!!(flags & CollisionFlags.WalkSlow)) {
        colorFromRGBA(dst, 0.0, 0.0, 1.0);
    } else if (!!(flags & CollisionFlags.HazardRespawnEnabled)) {
        colorFromRGBA(dst, 0.0, 1.0, 0.0);
    } else if (!!(flags & 0x200000)) {
        colorFromRGBA(dst, 1.0, 0.0, 1.0);
    } else if (flags !== CollisionFlags.None) {
        colorFromRGBA(dst, 1.0, 0.0, 0.0);
    } else {
        colorFromRGBA(dst, 1.0, 1.0, 1.0);
    }

    dst.a = 0.25;
}

const sceneParams = new SceneParams();
const scratchAABB = new AABB();
const scratchMatrix = mat4.create();
class NodeInstance {
    public visible: boolean = true;
    public children: NodeInstance[] = [];
    public modelMatrix: mat4 = mat4.create();
    public meshAnimator: MeshAnimator | null = null;
    public batchInstances: BatchInstance[] = [];
    public namePath: string;
    public isDecal: boolean;
    private showCollisionAttrib: boolean = false;
    private collisionMaterialInstance: MaterialInstance | null = null;
    private megaStateFlags: Partial<GfxMegaStateDescriptor>;
    private flags = 0x200;
    private runtimeModelMatrix = mat4.create();

    constructor(public node: SceneGraphNode, parentNamePath: string, private childIndex: number) {
        this.namePath = `${parentNamePath}/${node.nameStr}`;
        this.isDecal = !!(node.drawModeFlags & DrawModeFlags.IsDecal);
        this.megaStateFlags = Object.assign({}, this.node.renderFlags);
    }

    public updateModelMatrix(parentMatrix: ReadonlyMat4): void {
        if (this.meshAnimator !== null) {
            this.meshAnimator.calcModelMtx(this.modelMatrix);
            mat4.mul(this.modelMatrix, this.node.modelMatrix, this.modelMatrix);
            mat4.mul(this.modelMatrix, parentMatrix, this.modelMatrix);
        } else {
            mat4.mul(this.modelMatrix, parentMatrix, this.node.modelMatrix);
        }
    }

    public prepareToRender(device: GfxDevice, renderInstManager: GfxRenderInstManager, viewerInput: Viewer.ViewerRenderInput, textureHolder: TPLTextureHolder): void {
        if (!this.visible)
            return;

        const forceVisible = !!(this.flags & 0x20);
        const hidden = !!((this.flags & 0x4000) || ((this.flags & 0x01) && !(this.flags & 0x80)));
        if (!forceVisible && hidden)
            return;

        mat4.mul(scratchMatrix, this.modelMatrix, this.runtimeModelMatrix);
        this.flags = setBitFlagEnabled(this.flags, 0x200, false);

        for (let i = 0; i < this.children.length; i++)
            this.children[i].updateModelMatrix(scratchMatrix);

        scratchAABB.transform(this.node.bbox, scratchMatrix);
        const depth = computeViewSpaceDepthFromWorldSpaceAABB(viewerInput.camera.viewMatrix, scratchAABB);

        const template = renderInstManager.pushTemplate();
        template.sortKey = setSortKeyDepth(template.sortKey, depth);
        template.setMegaStateFlags(this.megaStateFlags);

        if (this.isDecal) {
            // TODO(jstpierre): Fix this math.
            //
            // The game will actually adjust the projection matrix based on the child index, if the decal flag
            // is set. This happens in _mapDispMapObj.
            //
            // proj = proj[5] * (1.0 + (indexBias * -2.0 * f * n) / ((f + n) * (1.0 + indexBias)));
            //
            // Reminder that the clip space near in GX is -1.0, and the far is 0.0; aka a typical projection matrix
            // maps z to (-w, 0).
            //
            // proj[5] = (-(f * n) / (f - n));
            //
            // proj[5] = (-(f * n) / (f - n)) * (1.0 + (indexBias * -2.0 * f * n) / ((f + n) * (1.0 + indexBias)));

            const indexBias = this.childIndex * 0.01;
            const camera = viewerInput.camera, far = camera.far, near = camera.near;
            const depthBias = 1.0 + (indexBias * 2.0 * far * near) / ((far + near) * (1.0 + indexBias));

            if (depthBias !== 1.0) {
                let offs = template.allocateUniformBuffer(GX_Program.ub_SceneParams, ub_SceneParamsBufferSize);
                const d = template.mapUniformBufferF32(GX_Program.ub_SceneParams);
                mat4.copy(sceneParams.u_Projection, viewerInput.camera.projectionMatrix);
                sceneParams.u_SceneTextureLODBias = calcLODBias(viewerInput.backbufferWidth, viewerInput.backbufferHeight);

                projectionMatrixConvertClipSpaceNearZ(sceneParams.u_Projection, GfxClipSpaceNearZ.Zero, camera.clipSpaceNearZ);
                sceneParams.u_Projection[10] *= depthBias;
                projectionMatrixConvertClipSpaceNearZ(sceneParams.u_Projection, camera.clipSpaceNearZ, GfxClipSpaceNearZ.Zero);
                fillSceneParamsData(d, offs, sceneParams);
            }
        }

        const materialInstanceOverride = this.getMaterialInstanceOverride(device, renderInstManager.gfxRenderCache);

        for (let i = 0; i < this.batchInstances.length; i++)
            this.batchInstances[i].prepareToRender(renderInstManager, viewerInput, textureHolder, scratchMatrix, materialInstanceOverride);

        for (let i = 0; i < this.children.length; i++)
            this.children[i].prepareToRender(device, renderInstManager, viewerInput, textureHolder);

        renderInstManager.popTemplate();
    }

    private createCollisionMaterialInstance(device: GfxDevice, cache: GfxRenderCache): void {
        const mb = new GXMaterialBuilder('Collision');
        mb.setBlendMode(GX.BlendMode.BLEND, GX.BlendFactor.SRCALPHA, GX.BlendFactor.INVSRCALPHA);
        mb.setZMode(true, GX.CompareType.LESS, false);
        mb.setTevOrder(0, GX.TexCoordID.TEXCOORD_NULL, GX.TexMapID.TEXMAP_NULL, GX.RasColorChannelID.COLOR_ZERO);
        mb.setTevColorIn(0, GX.CC.ZERO, GX.CC.ZERO, GX.CC.ZERO, GX.CC.KONST);
        mb.setTevAlphaIn(0, GX.CA.ZERO, GX.CA.ZERO, GX.CA.ZERO, GX.CA.KONST);
        mb.setTevKColorSel(0, GX.KonstColorSel.KCSEL_K0);
        mb.setTevKColorSel(0, GX.KonstColorSel.KCSEL_K0_A);

        const collisionMaterial: Material = {
            index: -1,
            samplers: [],
            texMtx: [],
            matColorReg: White,
            materialLayer: MaterialLayer.Blend,
            name: "Collision",
            gxMaterial: mb.finish(),
        };
        this.collisionMaterialInstance = new MaterialInstance(device, cache, collisionMaterial);
        this.collisionMaterialInstance.materialHelper.megaStateFlags.polygonOffset = true;
        this.collisionMaterialInstance.materialHelper.megaStateFlags.cullMode = GfxCullMode.None;
        fillDebugColorFromCollisionFlags(this.collisionMaterialInstance.konst0, this.node.collisionFlags);
    }

    private getMaterialInstanceOverride(device: GfxDevice, cache: GfxRenderCache): MaterialInstance | null {
        if (this.showCollisionAttrib) {
            if (this.collisionMaterialInstance === null)
                this.createCollisionMaterialInstance(device, cache);
            return this.collisionMaterialInstance;
        } else {
            return null;
        }
    }

    public stopAnimation(): void {
        this.meshAnimator = null;

        for (let i = 0; i < this.children.length; i++)
            this.children[i].stopAnimation();
    }

    public setVisible(visible: boolean): void {
        this.visible = visible;
        for (let i = 0; i < this.children.length; i++)
            this.children[i].setVisible(visible);
    }

    public setFlag(flag: number, v: boolean, recurse: boolean): void {
        this.flags = setBitFlagEnabled(this.flags, flag, v);

        if (recurse)
            for (let i = 0; i < this.children.length; i++)
                this.children[i].setFlag(flag, v, recurse);
    }

    private maybeResetRuntimeModelMatrix(): void {
        if (!(this.flags & 0x200)) {
            mat4.identity(this.runtimeModelMatrix);
            this.flags |= 0x200;
        }
    }

    public rotate(rx: number, ry: number, rz: number): void {
        this.maybeResetRuntimeModelMatrix();
        mat4.rotateZ(this.runtimeModelMatrix, this.runtimeModelMatrix, rz * MathConstants.DEG_TO_RAD);
        mat4.rotateY(this.runtimeModelMatrix, this.runtimeModelMatrix, ry * MathConstants.DEG_TO_RAD);
        mat4.rotateX(this.runtimeModelMatrix, this.runtimeModelMatrix, rx * MathConstants.DEG_TO_RAD);
    }

    public scale(sx: number, sy: number, sz: number): void {
        this.maybeResetRuntimeModelMatrix();
        scaleMatrix(this.runtimeModelMatrix, this.runtimeModelMatrix, sx, sy, sz);
    }

    public trans(tx: number, ty: number, tz: number): void {
        this.maybeResetRuntimeModelMatrix();
        computeModelMatrixT(scratchMatrix, tx, ty, tz);
        mat4.mul(this.runtimeModelMatrix, this.runtimeModelMatrix, scratchMatrix);
    }

    public setShowCollisionAttrib(v: boolean): void {
        this.showCollisionAttrib = v;

        for (let i = 0; i < this.children.length; i++)
            this.children[i].setShowCollisionAttrib(v);
    }

    public playAnimation(animationController: AnimationController, animation: AnimationEntry): void {
        const m = bindMeshAnimator(animationController, animation, this.node.nameStr);
        if (m)
            this.meshAnimator = m;

        for (let i = 0; i < this.children.length; i++)
            this.children[i].playAnimation(animationController, animation);
    }

    public getMapObj(name: string): NodeInstance | null {
        if (this.node.nameStr === name)
            return this;

        for (let i = 0; i < this.children.length; i++) {
            const sub = this.children[i].getMapObj(name);
            if (sub !== null)
                return sub;
        }

        return null;
    }

    public destroy(device: GfxDevice): void {
        for (let i = 0; i < this.children.length; i++)
            this.children[i].destroy(device);
    }
}

export class MOBJ {
    private animGroup: AnimGroupInstance | null = null;
    private animName: string | null = null;
    private modelMatrix = mat4.create();

    constructor(device: GfxDevice, cache: GfxRenderCache, animGroupDataCache: AnimGroupDataCache, public name: string, animPoseName: string) {
        this.init(device, cache, animGroupDataCache, animPoseName);
    }

    private async init(device: GfxDevice, cache: GfxRenderCache, animGroupDataCache: AnimGroupDataCache, mobjName: string) {
        const animGroupData = await animGroupDataCache.requestAnimGroupData(mobjName);
        this.animGroup = new AnimGroupInstance(device, cache, animGroupData);
    }

    public prepareToRender(device: GfxDevice, renderInstManager: GfxRenderInstManager, viewerInput: Viewer.ViewerRenderInput): void {
        if (this.animGroup === null)
            return;

        if (this.animName !== null) {
            this.animGroup.playAnimation(this.animName);
            this.animName = null;
        }

        mat4.copy(this.animGroup.modelMatrix, this.modelMatrix);
        this.animGroup.prepareToRender(device, renderInstManager, viewerInput);
    }

    public destroy(device: GfxDevice): void {
        if (this.animGroup !== null)
            this.animGroup.destroy(device);
    }

    public setPosition(x: number, y: number, z: number): void {
        mat4.fromScaling(this.modelMatrix, [75, 75, 75]);
        this.modelMatrix[12] = x * 7.5;
        this.modelMatrix[13] = y * 7.5;
        this.modelMatrix[14] = z * 7.5;
    }

    public setAnim(animName: string): void {
        this.animName = animName;
    }
}

export class WorldRenderer extends BasicGXRendererHelper {
    public name: string;

    private bufferCoalescer: GfxBufferCoalescerCombo;
    private batches: Batch[];

    private batchInstances: BatchInstance[] = [];
    private materialInstances: MaterialInstance[] = [];
    private rootNode: NodeInstance;
    private rootMatrix: mat4 = mat4.create();

    private backgroundRenderer: BackgroundBillboardRenderer | null = null;
    private animationController = new AnimationController(60);
    private animationNames: string[];
    private wireframe: boolean = false;

    public animGroupCache: AnimGroupDataCache | null = null;
    public mobj: MOBJ[] = [];

    public evtmgr: evtmgr | null = null;

    constructor(private device: GfxDevice, private d: TTYDWorld, public textureHolder: TPLTextureHolder, backgroundTextureName: string | null) {
        super(device);

        this.translateModel(device, d);

        const rootScale = 75;
        mat4.fromScaling(this.rootMatrix, [rootScale, rootScale, rootScale]);

        this.animationNames = this.d.animations.map((a) => a.name);

        // Play all animations b/c why not.
        // this.playAllAnimations();

        if (backgroundTextureName !== null)
            this.backgroundRenderer = new BackgroundBillboardRenderer(this.getCache(), textureHolder, backgroundTextureName);
    }

    public spawnMOBJ(mobjName: string, animPoseName: string): MOBJ {
        const mobj = new MOBJ(this.device, this.renderHelper.renderCache, this.animGroupCache!, mobjName, animPoseName);
        this.mobj.push(mobj);
        return mobj;
    }

    public getMapObj(name: string): NodeInstance | null {
        return this.rootNode.getMapObj(name);
    }

    public playAllAnimations(): void {
        for (let i = 0; i < this.d.animations.length; i++)
            this.playAnimation(this.d.animations[i]);
    }

    public playAnimation(animation: AnimationEntry): void {
        if (animation.materialAnimation !== null)
            for (let i = 0; i < this.materialInstances.length; i++)
                this.materialInstances[i].playAnimation(this.animationController, animation);

        if (animation.meshAnimation !== null)
            this.rootNode.playAnimation(this.animationController, animation);
    }

    public playAnimationName(animationName: string): boolean {
        const animation = this.d.animations.find((a) => a.name === animationName);
        if (animation) {
            this.playAnimation(animation);
            return true;
        } else {
            return false;
        }
    }

    public stopAllAnimations(): void {
        for (let i = 0; i < this.materialInstances.length; i++)
            this.materialInstances[i].stopAnimation();

        this.rootNode.stopAnimation();
    }

    public prepareToRender(device: GfxDevice, viewerInput: Viewer.ViewerRenderInput): void {
        if (this.evtmgr !== null)
            this.evtmgr.exec();

        viewerInput.camera.setClipPlanes(1, 32768);

        const renderInstManager = this.renderHelper.renderInstManager;
        const template = this.renderHelper.pushTemplateRenderInst();

        if (this.wireframe)
            template.setMegaStateFlags({ wireframe: true });

        this.animationController.setTimeInMilliseconds(viewerInput.time);

        if (this.backgroundRenderer !== null)
            this.backgroundRenderer.prepareToRender(this.renderHelper.renderInstManager, viewerInput);

        fillSceneParamsDataOnTemplate(template, viewerInput);

        this.rootNode.updateModelMatrix(this.rootMatrix);
        this.rootNode.prepareToRender(device, this.renderHelper.renderInstManager, viewerInput, this.textureHolder);

        for (let i = 0; i < this.mobj.length; i++)
            this.mobj[i].prepareToRender(device, renderInstManager, viewerInput);

        renderInstManager.popTemplate();
        this.renderHelper.prepareToRender();
    }

    public createPanels(): UI.Panel[] {
        const renderHacksPanel = new UI.Panel();
        renderHacksPanel.customHeaderBackgroundColor = UI.COOL_BLUE_COLOR;
        renderHacksPanel.setTitle(UI.RENDER_HACKS_ICON, 'Render Hacks');
        const enableVertexColorsCheckbox = new UI.Checkbox('Enable Vertex Colors', true);
        enableVertexColorsCheckbox.onchanged = () => {
            for (let i = 0; i < this.materialInstances.length; i++)
                this.materialInstances[i].setMaterialHacks({ disableVertexColors: !enableVertexColorsCheckbox.checked });
        };
        renderHacksPanel.contents.appendChild(enableVertexColorsCheckbox.elem);
        const enableTextures = new UI.Checkbox('Enable Textures', true);
        enableTextures.onchanged = () => {
            for (let i = 0; i < this.materialInstances.length; i++)
                this.materialInstances[i].setMaterialHacks({ disableTextures: !enableTextures.checked });
        };
        renderHacksPanel.contents.appendChild(enableTextures.elem);
        const enableANode = new UI.Checkbox('Enable Collision', false);
        enableANode.onchanged = () => {
            const aNodeInst = this.rootNode.children.find((nodeInstance) => nodeInstance.node.nameStr === this.d.information.aNodeStr)!;
            aNodeInst.setVisible(enableANode.checked);
        };
        renderHacksPanel.contents.appendChild(enableANode.elem);
        const enableAAttrib = new UI.Checkbox('Show Collision Attributes', false);
        enableAAttrib.onchanged = () => {
            const aNodeInst = this.rootNode.children.find((nodeInstance) => nodeInstance.node.nameStr === this.d.information.aNodeStr)!;
            aNodeInst.setShowCollisionAttrib(enableAAttrib.checked);
        };
        renderHacksPanel.contents.appendChild(enableAAttrib.elem);
        const enableSNode = new UI.Checkbox('Enable Render Root', true);
        enableSNode.onchanged = () => {
            const sNodeInst = this.rootNode.children.find((nodeInstance) => nodeInstance.node.nameStr === this.d.information.sNodeStr)!;
            sNodeInst.setVisible(enableSNode.checked);
        };
        renderHacksPanel.contents.appendChild(enableSNode.elem);
        const otherNodes = this.rootNode.children.filter((nodeInstance) => nodeInstance.node.nameStr !== this.d.information.aNodeStr && nodeInstance.node.nameStr !== this.d.information.sNodeStr);
        if (otherNodes.length > 0) {
            const enableOtherNodes = new UI.Checkbox('Enable Other Root Nodes', false);
            enableOtherNodes.onchanged = () => {
                otherNodes.forEach((nodeInstance) => nodeInstance.setVisible(enableOtherNodes.checked));
            };
            renderHacksPanel.contents.appendChild(enableOtherNodes.elem);
        }
        if (this.renderHelper.device.queryLimits().wireframeSupported) {
            const wireframe = new UI.Checkbox('Wireframe', false);
            wireframe.onchanged = () => {
                const v = wireframe.checked;
                this.wireframe = v;
            };
            renderHacksPanel.contents.appendChild(wireframe.elem);
        }
        return [renderHacksPanel];
    }

    public override destroy(device: GfxDevice): void {
        super.destroy(device);

        this.bufferCoalescer.destroy(device);
        this.textureHolder.destroy(device);
        if (this.backgroundRenderer !== null)
            this.backgroundRenderer.destroy(device);
        if (this.animGroupCache !== null)
            this.animGroupCache.destroy(device);
        for (let i = 0; i < this.mobj.length; i++)
            this.mobj[i].destroy(device);
        this.rootNode.destroy(device);
    }

    private translatePart(nodeInstance: NodeInstance, part: SceneGraphPart): void {
        const batch = part.batch;
        const batchIndex = this.batches.indexOf(batch);
        assert(batchIndex >= 0);
        const materialInstance = this.materialInstances[part.material.index];
        const cache = this.getCache();
        const batchInstance = new BatchInstance(cache, materialInstance, batch, this.bufferCoalescer.coalescedBuffers[batchIndex]);
        nodeInstance.batchInstances.push(batchInstance);
        this.batchInstances.push(batchInstance);
    }

    private translateSceneGraph(node: SceneGraphNode, parentPath: string = '', childIndex: number = 0): NodeInstance {
        const nodeInstance = new NodeInstance(node, parentPath, childIndex);
        for (let i = 0; i < node.parts.length; i++)
            this.translatePart(nodeInstance, node.parts[i]);
        for (let i = 0; i < node.children.length; i++) {
            const childInstance = this.translateSceneGraph(node.children[i], nodeInstance.namePath, i);
            if (nodeInstance.isDecal)
                childInstance.isDecal = true;
            nodeInstance.children.push(childInstance);
        }
        return nodeInstance;
    }

    private collectBatches(batches: Batch[], node: SceneGraphNode): void {
        for (const part of node.parts)
            batches.push(part.batch);
        for (const child of node.children)
            this.collectBatches(batches, child);
    }

    private translateModel(device: GfxDevice, d: TTYDWorld): void {
        this.materialInstances = d.materials.map((material) => {
            return new MaterialInstance(device, this.renderHelper.renderInstManager.gfxRenderCache, material);
        });

        const rootNode = d.rootNode;

        this.batches = [];
        this.collectBatches(this.batches, rootNode);

        // Coalesce buffers.
        this.bufferCoalescer = loadedDataCoalescerComboGfx(device, this.batches.map((batch) => batch.loadedVertexData));

        this.rootNode = this.translateSceneGraph(rootNode);

        for (let i = 0; i < this.rootNode.children.length; i++) {
            const nodeInstance = this.rootNode.children[i];
            if (nodeInstance.node.nameStr !== d.information.sNodeStr)
                nodeInstance.setVisible(false);
        }
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTTYD/evt.ts","encoding":"utf8","bytes":41461,"sha256":"ff3dce1373aa58086e2dfb92b9fbc05139991a77c8be5782924e7cd5f028a5fe"} -->
~~~~~~~~~~~~text

// https://github.com/PistonMiner/ttyd-tools/blob/master/ttyd-tools/ttydasm/ttydasm.cpp
// https://github.com/PistonMiner/ttyd-tools/blob/master/ttyd-tools/docs/ttyd-opc-summary.txt

import ArrayBufferSlice from "../ArrayBufferSlice.js";
import { MathConstants } from "../MathHelpers.js";
import { hexzero0x, hexzero, decodeString, readString, assert, nullify } from "../util.js";
import { WorldRenderer } from "./render.js";

enum op {
	END = 0x01,

    end_evt,
    lbl,
    goto,
    do,
    while,
    do_break,
    do_continue,
    wait_frm,
    wait_msec,
    halt,
    if_str_equal,
    if_str_not_equal,
    if_str_small,
    if_str_large,
    if_str_small_equal,
    if_str_large_equal,
    iff_equal,
    iff_not_equal,
    iff_small,
    iff_large,
    iff_small_equal,
    iff_large_equal,
    if_equal,
    if_not_equal,
    if_small,
    if_large,
    if_small_equal,
    if_large_equal,
    if_flag,
    if_not_flag,
    else,
    end_if,
    switch,
    switchi,
    case_equal,
    case_not_equal,
    case_small,
    case_large,
    case_small_equal,
    case_large_equal,
    case_etc,
    case_or,
    case_and,
    case_flag,
    case_end,
    case_between,
    switch_break,
    end_switch,
    set,
    seti,
    setf,
    add,
    sub,
    mul,
    div,
    mod,
    addf,
    subf,
    mulf,
    divf,
    set_read,
    read,
    read2,
    read3,
    read4,
    read_n,
    set_readf,
    readf,
    readf2,
    readf3,
    readf4,
    readf_n,
    // NOTE: spm adds clampint in here
    set_user_wrk,
    set_user_flg,
    alloc_user_wrk,
    and,
    andi,
    or,
    ori,
    set_frame_from_msec,
    set_msec_from_frame,
    set_ram,
    set_ramf,
    get_ram,
    get_ramf,
    setr,
    setrf,
    getr,
    getrf,
    user_func,
    run_evt,
    run_evt_id,
    run_child_evt,
    delete_evt,
    restart_evt,
    set_pri,
    set_spd,
    set_type,
    stop_all,
    start_all,
    stop_other,
    start_other,
    stop_id,
    start_id,
    chk_evt,
    inline_evt,
    inline_evt_id,
    end_inline,
    brother_evt,
    brother_evt_id,
    end_brother,
    debug_put_msg,
    debug_msg_clear,
    debug_put_reg,
    debug_name,
    debug_rem,
    debug_bp,
}

interface evt_sym {
    name: string;
    filename: string;
}

export class evt_map {
    private symbols = new Map<number, evt_sym>();

    constructor(buffer: ArrayBufferSlice) {
        const text = decodeString(buffer);
        const lines = text.split('\n');

        for (let i = 0; i < lines.length; i++) {
            const line = lines[i];
            // not a symbol
            if (!line.startsWith('8'))
                continue;

            const [addrStr, , , , name, filename] = line.split(' ');
            const addr = parseInt(addrStr, 16);
            this.symbols.set(addr, { name, filename });
        }
    }

    public getSymbol(addr: number): evt_sym | null {
        return nullify(this.symbols.get(addr));
    }
}

export class evt_handler {
    public get_user_func_sym(addr: number): evt_sym | null {
        return null;
    }

    public op_decode(op: number): op {
        return op;
    }

    public user_func(mgr: evtmgr, evt: evt_exec, addr: number): evt_user_func_ret {
        return evt_user_func_ret.advance;
    }
}

class mapentry {
    public view: DataView;

    constructor(public readonly base: number, public readonly buf: ArrayBufferSlice) {
        this.view = buf.createDataView();
    }

    public getUint32(addr: number): number {
        assert(addr >= this.base && addr <= this.base + this.view.byteLength);
        return this.view.getUint32(addr - this.base);
    }
}

export class rommap {
    private entry: mapentry[] = [];

    public map(addr: number, buf: ArrayBufferSlice): void {
        this.entry.push(new mapentry(addr, buf));
    }

    public ref(addr: number): mapentry | null {
        for (let i = 0; i < this.entry.length; i++) {
            const entry = this.entry[i];
            const end = entry.base + entry.buf.byteLength;
            if (addr >= entry.base && addr < end)
                return this.entry[i];
        }
        return null;
    }
}

enum evt_user_func_ret { advance, block, stop, }

interface evt_loop_record {
    pc: number;
    count: number | null;
}

interface evt_switch_record {
    operand: number | null;
}

enum evt_flags {
    active        = 0x01,
    stopped       = 0x02,
    userfuncblock = 0x04,
}

export class evt_exec {
    public flags = evt_flags.active;
    public waitonfrm: number | null = null;
    public waitonevtid: number | null = null;
    public waitonexpr: number | null = null;
    public uf: Uint32Array;
    public uw: Float32Array;
    public lf: Uint8Array = new Uint8Array(512);
    public lw: Float32Array = new Float32Array(512);
    public funcwork: Float32Array = new Float32Array(4);
    public typeMask: number = 0xEF;

    public opcode: op;
    public paramCount: number;
    public switchRecord: evt_switch_record[] = [];
    public loopRecord: evt_loop_record[] = [];
    public entryAddress: number;
    public debug = false;

    constructor(public id: number, public pc: number, public readonly entry: mapentry) {
        this.entryAddress = this.pc;
    }

    public is_initial_call(): boolean {
        return !(this.flags & evt_flags.userfuncblock);
    }

    public copy(o: evt_exec): void {
        this.uf = o.uf;
        this.uw = o.uw;
        this.lf.set(o.lf);
        this.lw.set(o.lw);
        this.typeMask = o.typeMask;
    }
}

export class evtmgr {
    private view: DataView;
    private evt: evt_exec[] = [];
    private evtid = 0;

    public gswf: Uint8Array = new Uint8Array(65535);
    public lswf: Float32Array = new Float32Array(512);
    public gsw: Uint32Array = new Uint32Array(512);
    public lsw: Float32Array = new Float32Array(512);
    public gf: Uint8Array = new Uint8Array(512);
    public gw: Float32Array = new Float32Array(512);

    constructor(private handler: evt_handler, private map: rommap) {
    }

    public disasm(addr: number): void {
        const disasm = new evt_disasm_ctx(this.handler, this.map);
        disasm.disasm(addr);
    }

    public evtnew(addr: number, parent: evt_exec | null = null): evt_exec {
        const entry = this.map.ref(addr);
        const evt = new evt_exec(this.evtid++, addr, entry!);
        if (parent !== null)
            evt.copy(parent);
        if (entry === null)
            evt.flags &= ~evt_flags.active;
        this.evt.push(evt);
        return evt;
    }

    private evtgetbyid(id: number): evt_exec | null {
        for (let i = 0; i < this.evt.length; i++)
            if (this.evt[i].id === id)
                return this.evt[i];
        return null;
    }

    private evtdecode(evt: evt_exec): void {
        const header = evt.entry.getUint32(evt.pc);
        evt.opcode = this.handler.op_decode(header & 0xFFFF);
        evt.paramCount = (header >>> 16) & 0xFFFF;
    }

    private evtnextpc(evt: evt_exec): number {
        return evt.pc + 0x04 + evt.paramCount * 0x04;
    }

    private evtadv(evt: evt_exec): void {
        evt.pc = this.evtnextpc(evt);
        this.evtdecode(evt);
    }

    private evt_raw_arg(evt: evt_exec, i: number): number {
        assert(i < evt.paramCount);
        return evt.entry.getUint32(evt.pc + 0x04 + 0x04 * i);
    }

    public evt_set_arg(evt: evt_exec, i: number, v: number): void {
        const expr = this.evt_raw_arg(evt, i);
        this.evtset(evt, expr, v);
    }

    public evt_eval_arg(evt: evt_exec, i: number): number {
        const expr = this.evt_raw_arg(evt, i);
        return this.evtevalexpr(evt, expr);
    }

    public evt_eval_string_arg(evt: evt_exec, i: number): string {
        return this.getstr(this.evt_eval_arg(evt, i));
    }

    private evtevalexpr(evt: evt_exec, uexpr: number): number {
        const expr = (uexpr | 0);
        if (expr <= -250000000)
            return uexpr; // addr
        else if (expr <= -210000000)
            return (expr - -230000000) / 1024.0; // float imm
        else if (expr < -200000000)
            return evt.uf[expr - -210000000];
        else if (expr < -180000000)
            return evt.uw[expr - -190000000];
        else if (expr < -160000000)
            return this.gsw[expr - -170000000];
        else if (expr < -140000000)
            return this.lsw[expr - -150000000];
        else if (expr < -120000000)
            return this.gswf[expr - -130000000];
        else if (expr < -100000000)
            return this.lswf[expr - -110000000];
        else if (expr < -80000000)
            return this.gf[expr - -90000000];
        else if (expr < -60000000)
            return evt.lf[expr - -70000000];
        else if (expr < -40000000)
            return this.gw[expr - -50000000];
        else if (expr < -20000000)
            return evt.lw[expr - -30000000];
        else
            return expr; // imm
    }

    private evtset(evt: evt_exec, uexpr: number, v: number): void {
        const expr = (uexpr | 0);
        if (expr < -200000000)
            evt.uf[expr - -210000000] = v;
        else if (expr < -180000000)
            evt.uw[expr - -190000000] = v;
        else if (expr < -160000000)
            this.gsw[expr - -170000000] = v;
        else if (expr < -140000000)
            this.lsw[expr - -150000000] = v;
        else if (expr < -120000000)
            this.gswf[expr - -130000000] = v;
        else if (expr < -100000000)
            this.lswf[expr - -110000000] = v;
        else if (expr < -80000000)
            this.gf[expr - -90000000] = v;
        else if (expr < -60000000)
            evt.lf[expr - -70000000] = v;
        else if (expr < -40000000)
            this.gw[expr - -50000000] = v;
        else if (expr < -20000000)
            evt.lw[expr - -30000000] = v;
        else
            console.warn('evtset bad expr', expr);
    }

    private scanend(evt: evt_exec, opena: op[], close: op): void {
        let count = 0;
        const beginop = evt.opcode;
        assert(opena.includes(beginop));

        while (true) {
            if (count === 0)
                assert(beginop === evt.opcode);

            if (opena.includes(evt.opcode))
                ++count;
            else if (evt.opcode === close)
                --count;

            this.evtadv(evt);

            if (count === 0)
                return;
        }
    }

    private getstr(addr: number): string {
        const entry = this.map.ref(addr);
        if (entry === null)
            return "";
        return readString(entry.buf, addr - entry.base, 0xFF, true);
    }

    private switch_get_cur_operand(evt: evt_exec): number {
        return evt.switchRecord[0].operand!;
    }

    private switch_check_skip(evt: evt_exec): boolean {
        if (evt.switchRecord[0].operand === null) {
            this.switch_skip(evt);
            return true;
        } else {
            return false;
        }
    }

    private switch_skip(evt: evt_exec): void {
        // Skip this switch case.

        // Since we're inside a switch, our count is 1.
        const start = evt.pc;
        let count = 1;
        while (true) {
            let found = false;

            if (count === 1 && evt.pc !== start && evt.opcode >= op.case_equal && evt.opcode <= op.case_between)
                found = true;
            else if (evt.opcode === op.switch || evt.opcode === op.switchi)
                ++count;
            else if (evt.opcode === op.end_switch)
                --count;

            this.evtadv(evt);

            if (found || count === 0)
                break;
        }
    }

    private switch_accept(evt: evt_exec): void {
        evt.switchRecord[0].operand = null;
    }

    private op_else(evt: evt_exec): void {
        // If we naturally hit an else, we need to find the endif and skip to it. Note that
        // we're inside an if block here, so count starts as 1.

        let count = 1;
        while (true) {
            if (evt.opcode >= op.if_str_equal && evt.opcode <= op.if_not_flag)
                ++count;
            else if (evt.opcode === op.end_if)
                --count;

            this.evtadv(evt);

            if (count === 0)
                break;
        }
    }

    private op_if(evt: evt_exec, v: boolean): void {
        // If comparison was true, step inside the if, which will happen naturally.
        // If the v is false, we need to scan for an else or an endif.

        if (v)
            return;

        let count = 0;
        while (true) {
            let found = false;

            if (evt.opcode === op.else && count === 1)
                break;

            if (evt.opcode >= op.if_str_equal && evt.opcode <= op.if_not_flag)
                ++count;
            else if (evt.opcode === op.end_if)
                --count;

            this.evtadv(evt);

            if (found || count === 0)
                break;
        }
    }

    private do_go_start(evt: evt_exec): void {
        evt.pc = evt.loopRecord[0].pc;
    }

    private do_go_break(evt: evt_exec): void {
        // Search forward for a "while".

        // Since we're inside a loop, we start our do/while counter at 1.
        assert(evt.loopRecord.length >= 1);
        let count = 1;

        while (true) {
            if (evt.opcode === op.do)
                ++count;
            else if (evt.opcode === op.while)
                --count;

            this.evtadv(evt);

            if (count === 0)
                break;
        }

        evt.loopRecord.shift();
    }

    private op_goto(evt: evt_exec, needle: number): void {
        // Look for lbl

        evt.pc = evt.entryAddress;
        this.evtdecode(evt);

        while (true) {
            let found = false;

            if (evt.opcode === op.lbl && evt.paramCount === 1) {
                const lbl = this.evt_raw_arg(evt, 0);
                if (lbl === needle)
                    found = true;
            }

            this.evtadv(evt);

            if (found)
                break;
        }
    }

    private execone(evt: evt_exec): void {
        this.evtdecode(evt);
        const oldpc = evt.pc;
        let nextpc = this.evtnextpc(evt);

        if (evt.debug)
            console.log(evt.id, hexzero(evt.pc, 8), op[evt.opcode]);

        // Dispatch opcode.
        switch (evt.opcode) {
        case op.END: {
            // no-op
        } break;
        case op.end_evt:
        case op.end_inline:
        case op.end_brother: {
            evt.flags &= ~evt_flags.active;
        } break;
        case op.lbl: break;
        case op.goto: {
            this.op_goto(evt, this.evt_eval_arg(evt, 0));
        } break;
        case op.do: {
            const rawCount = this.evt_eval_arg(evt, 0);
            const count = rawCount === 0 ? null : rawCount;
            evt.loopRecord.unshift({ pc: nextpc, count });
        } break;
        case op.do_break: {
            this.do_go_break(evt);
        } break;
        case op.do_continue: {
            this.do_go_start(evt);
        } break;
        case op.while: {
            const loopRecord = evt.loopRecord[0]!;
            if (loopRecord.count === null || loopRecord.count-- > 0)
                this.do_go_start(evt);
            else
                evt.loopRecord.shift();
        } break;
        case op.wait_frm: {
            evt.waitonfrm = this.evt_eval_arg(evt, 0);
        } break;
        case op.wait_msec: {
            evt.waitonfrm = this.evt_eval_arg(evt, 0) * (60/1000);
        } break;
        case op.halt: {
            evt.waitonexpr = this.evt_raw_arg(evt, 0);
        } break;
        case op.if_str_equal: {
            const op0 = this.evt_eval_string_arg(evt, 0);
            const op1 = this.evt_eval_string_arg(evt, 1);
            this.op_if(evt, op0 === op1);
        } break;
        case op.if_str_not_equal: {
            const op0 = this.evt_eval_string_arg(evt, 0);
            const op1 = this.evt_eval_string_arg(evt, 1);
            this.op_if(evt, op0 !== op1);
        } break;
        case op.if_equal:
        case op.iff_equal: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 === op1);
        } break;
        case op.if_not_equal:
        case op.iff_not_equal: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 !== op1);
        } break;
        case op.if_small:
        case op.iff_small: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 < op1);
        } break;
        case op.if_large:
        case op.iff_large: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 > op1);
        } break;
        case op.if_small_equal:
        case op.iff_small_equal: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 <= op1);
        } break;
        case op.if_large_equal:
        case op.iff_large_equal: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.op_if(evt, op0 >= op1);
        } break;
        case op.if_flag: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_raw_arg(evt, 1);
            this.op_if(evt, !!(op0 & op1));
        } break;
        case op.if_not_flag: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_raw_arg(evt, 1);
            this.op_if(evt, !(op0 & op1));
        } break;
        case op.else: {
            this.op_else(evt);
        } break;
        case op.end_if: break;
        case op.switch: {
            const operand = this.evt_eval_arg(evt, 0);
            evt.switchRecord.push({ operand });
        } break;
        case op.case_equal: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) === eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_not_equal: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) !== eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_small: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) < eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_large: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) > eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_small_equal: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) <= eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_large_equal: {
            if (this.switch_check_skip(evt))
                break;

            const eq = this.evt_eval_arg(evt, 0);
            if (this.switch_get_cur_operand(evt) >= eq) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_between: {
            if (this.switch_check_skip(evt))
                break;

            const min = this.evt_eval_arg(evt, 0);
            const max = this.evt_eval_arg(evt, 1);
            if (this.switch_get_cur_operand(evt) >= min && this.switch_get_cur_operand(evt) <= max) {
                this.switch_accept(evt);
            } else {
                this.switch_skip(evt);
                break;
            }
        } break;
        case op.case_etc: {
            if (this.switch_check_skip(evt))
                break;

            this.switch_accept(evt);
        } break;
        case op.case_or: {
            let check = false;
            while (evt.opcode === op.case_or) {
                const eq = this.evt_eval_arg(evt, 0);
                if (this.switch_get_cur_operand(evt) === eq)
                    check = true;
                this.evtadv(evt);
            }
            // first non-case_or

            if (check) {
                // we passed
            } else {
                // we failed, look for case_end
                while (!(evt.opcode === op.case_end || evt.opcode === op.end_switch))
                    this.evtadv(evt);
            }
        } break;
        case op.case_end: {
            // nothing to do
        } break;
        case op.end_switch: {
            evt.switchRecord.shift();
        } break;
        case op.set:
        case op.seti:
        case op.setf: {
            const v = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, v);
        } break;
        case op.add:
        case op.addf: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 + op1);
        } break;
        case op.sub:
        case op.subf: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 - op1);
        } break;
        case op.mul:
        case op.mulf: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 * op1);
        } break;
        case op.div:
        case op.divf: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 / op1);
        } break;
        case op.mod: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 % op1);
        } break;
        case op.set_read:
        case op.set_readf: {
            // TODO
        } break;
        case op.read:
        case op.readf: {
            this.evt_set_arg(evt, 0, 0);
        } break;
        case op.read2:
        case op.readf2: {
            this.evt_set_arg(evt, 0, 0);
            this.evt_set_arg(evt, 1, 0);
        } break;
        case op.read3:
        case op.readf3: {
            this.evt_set_arg(evt, 0, 0);
            this.evt_set_arg(evt, 1, 0);
            this.evt_set_arg(evt, 2, 0);
        } break;
        case op.read4:
        case op.readf4: {
            this.evt_set_arg(evt, 0, 0);
            this.evt_set_arg(evt, 1, 0);
            this.evt_set_arg(evt, 2, 0);
            this.evt_set_arg(evt, 3, 0);
        } break;
        case op.set_user_wrk:
        case op.set_user_flg:
            // TODO
            break;
        case op.alloc_user_wrk: {
            const size = this.evt_eval_arg(evt, 0);
            evt.uw = new Float32Array(size);
        } break;
        case op.and: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 & op1);
        } break;
        case op.andi: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_raw_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 & op1);
        } break;
        case op.or: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 | op1);
        } break;
        case op.ori: {
            const op0 = this.evt_eval_arg(evt, 0);
            const op1 = this.evt_raw_arg(evt, 1);
            this.evt_set_arg(evt, 0, op0 | op1);
        } break;
        case op.set_frame_from_msec: {
            const msec = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, msec * 60/1000);
        } break;
        case op.set_msec_from_frame: {
            const frame = this.evt_eval_arg(evt, 1);
            this.evt_set_arg(evt, 0, frame * 1000/60);
        } break;
        case op.setr:
        case op.setrf: {
            // TODO
        } break;
        case op.getr:
        case op.getrf: {
            // TODO
        } break;
        case op.user_func: {
            const func_addr = this.evt_eval_arg(evt, 0);
            const ret = this.handler.user_func(this, evt, func_addr);

            if (ret === evt_user_func_ret.block)
                evt.flags |= evt_flags.userfuncblock;
            else if (ret === evt_user_func_ret.stop)
                evt.flags &= ~evt_flags.active;
        } break;
        case op.run_evt: {
            const addr = this.evt_eval_arg(evt, 0);
            this.evtnew(addr, evt);
        } break;
        case op.run_evt_id: {
            const addr = this.evt_eval_arg(evt, 0);
            const subevt = this.evtnew(addr, evt);
            this.evt_set_arg(evt, 1, subevt.id);
        } break;
        case op.run_child_evt: {
            const addr = this.evt_eval_arg(evt, 0);
            const subevt = this.evtnew(addr, evt);
            evt.waitonevtid = subevt.id;
        } break;
        case op.delete_evt: {
            const id = this.evt_eval_arg(evt, 0);
            const subevt = this.evtgetbyid(id);
            if (subevt !== null)
                subevt.flags &= ~evt_flags.active;
        } break;
        case op.set_type: {
            evt.typeMask = this.evt_eval_arg(evt, 0);
        } break;
        case op.stop_all: {
            const typeMask = this.evt_eval_arg(evt, 0);
            for (let i = 0; i < this.evt.length; i++) {
                const e = this.evt[i];
                if (!(e.typeMask & typeMask))
                    continue;
                e.flags |= evt_flags.stopped;
            }
        } break;
        case op.start_all: {
            const typeMask = this.evt_eval_arg(evt, 0);
            for (let i = 0; i < this.evt.length; i++) {
                const e = this.evt[i];
                if (!(e.typeMask & typeMask))
                    continue;
                e.flags &= ~evt_flags.stopped;
            }
        } break;
        case op.stop_other: {
            const typeMask = this.evt_eval_arg(evt, 0);
            for (let i = 0; i < this.evt.length; i++) {
                const e = this.evt[i];
                if (e === evt)
                    continue;
                if (!(e.typeMask & typeMask))
                    continue;
                e.flags |= evt_flags.stopped;
            }
        } break;
        case op.start_other: {
            const typeMask = this.evt_eval_arg(evt, 0);
            for (let i = 0; i < this.evt.length; i++) {
                const e = this.evt[i];
                if (e === evt)
                    continue;
                if (!(e.typeMask & typeMask))
                    continue;
                e.flags &= ~evt_flags.stopped;
            }
        } break;
        case op.chk_evt: {
            const id = this.evt_eval_arg(evt, 0);
            const subevt = this.evtgetbyid(id);
            const is_running = subevt !== null ? !!(subevt.flags & evt_flags.active) : false;
            this.evt_set_arg(evt, 1, is_running ? 1 : 0);
        } break;
        case op.inline_evt: {
            const subevt = this.evtnew(nextpc, evt);
            this.scanend(evt, [op.inline_evt, op.inline_evt_id], op.end_inline);
        } break;
        case op.inline_evt_id: {
            const subevt = this.evtnew(nextpc, evt);
            this.scanend(evt, [op.inline_evt, op.inline_evt_id], op.end_inline);
            this.evt_set_arg(evt, 0, subevt.id);
        } break;
        case op.brother_evt: {
            const subevt = this.evtnew(nextpc, evt);
            this.scanend(evt, [op.brother_evt, op.brother_evt_id], op.end_brother);
        } break;
        case op.brother_evt_id: {
            const subevt = this.evtnew(nextpc, evt);
            this.scanend(evt, [op.brother_evt, op.brother_evt_id], op.end_brother);
            this.evt_set_arg(evt, 0, subevt.id);
        } break;
        case op.debug_put_msg:
        case op.debug_put_reg: {
            // No implementation
        } break;
        default:
            console.warn("unimplemented op", op[evt.opcode]);
            throw new Error("whoops");
        }

        if (evt.pc === oldpc && !(evt.flags & evt_flags.userfuncblock))
            evt.pc = nextpc;
    }

    private runevtcmd(evt: evt_exec): boolean {
        if (!(evt.flags & evt_flags.active))
            return false;
        if (evt.flags & evt_flags.stopped)
            return false;
        if (evt.waitonevtid !== null || evt.waitonfrm !== null || evt.waitonexpr !== null)
            return false;
        return true;
    }

    private execevt(evt: evt_exec): void {
        let instCount = 0;

        while (this.runevtcmd(evt)) {
            this.execone(evt);

            // Yield to another thread, for now.
            if (instCount++ > 1000)
                break;
        }

        if (evt.flags & evt_flags.active) {
            if (evt.waitonfrm !== null) {
                if (--evt.waitonfrm <= 0)
                    evt.waitonfrm = null;
            } else if (evt.waitonevtid !== null) {
                const subevt = this.evtgetbyid(evt.waitonevtid);
                if (subevt === null || !(subevt.flags & evt_flags.active))
                    evt.waitonevtid = null;
            } else if (evt.waitonexpr !== null) {
                if (this.evtevalexpr(evt, evt.waitonexpr) === 0)
                    evt.waitonexpr = null;
            }
        }
    }

    public exec(): void {
        for (let i = 0; i < this.evt.length; i++)
            this.execevt(this.evt[i]);
    }
}

enum evt_disasm_ptype { user_func, str, evt, }
interface evt_disasm_opcode_tbl_entry {
    t: evt_disasm_ptype[];
    varargs: boolean;
}

function opt(t: evt_disasm_ptype[], varargs = false): evt_disasm_opcode_tbl_entry {
    return { t, varargs };
}

const evt_disasm_opcode_tbl: { [o: number]: evt_disasm_opcode_tbl_entry } = {
    [op.if_str_equal]:  opt([evt_disasm_ptype.str, evt_disasm_ptype.str]),
    [op.user_func]:     opt([evt_disasm_ptype.user_func], true),
    [op.run_child_evt]: opt([evt_disasm_ptype.evt]),
    [op.run_evt]:       opt([evt_disasm_ptype.evt]),
};

class evt_disasm_sub {
    constructor(public addr: number, public name: string, public res: string | null = null) {
    }
}

export class evt_disasm_ctx {
    private sub: evt_disasm_sub[] = [];

    constructor(private handler: evt_handler, private map: rommap) {
    }

    private disasm_addr(addr: number, type: evt_disasm_ptype): string {
        if (type === evt_disasm_ptype.user_func) {
            const sym = this.handler.get_user_func_sym(addr);
            if (sym !== null)
                return `${sym.filename}/${sym.name}`;
        }

        const entry = this.map.ref(addr);
        if (type === evt_disasm_ptype.evt && entry !== null) {
            const sub = this.disasm_sub_maybe(addr);
            return sub.name;
        }

        if (type === evt_disasm_ptype.str && entry !== null) {
            const str = readString(entry.buf, addr - entry.base, 0xFF, true);
            return `"${str}"`;
        }

        // Try to guess.
        if (type === undefined && entry !== null) {
            let str: string | null = null;
            try {
                str = readString(entry.buf, addr - entry.base, 0xFF, true);
            } catch(e) {
            }

            if (str !== null && (str.length > 3 && str.split('').every((c) => c.charCodeAt(0) > 0x20 && c.charCodeAt(0) <= 0x7F)))
                return `"${str}"`;
        }

        return `$${hexzero0x(addr, 8)}`;
    }

    private disasm_expr(uexpr: number, type: evt_disasm_ptype): string {
        const expr = (uexpr | 0);
        if (expr <= -250000000)
            return this.disasm_addr(uexpr, type);
        else if (expr <= -210000000)
            return `${(expr - -230000000) / 1024.0}`;
        else if (expr < -200000000)
            return `UF(${expr - -210000000})`;
        else if (expr < -180000000)
            return `UW(${expr - -190000000})`;
        else if (expr < -160000000)
            return `GSW(${expr - -170000000})`;
        else if (expr < -140000000)
            return `LSW(${expr - -150000000})`;
        else if (expr < -120000000)
            return `GSWF(${expr - -130000000})`;
        else if (expr < -100000000)
            return `LSWF(${expr - -110000000})`;
        else if (expr < -80000000)
            return `GF(${expr - -90000000})`;
        else if (expr < -60000000)
            return `LF(${expr - -70000000})`;
        else if (expr < -40000000)
            return `GW(${expr - -50000000})`;
        else if (expr < -20000000)
            return `LW(${expr - -30000000})`;
        else
            return `${expr}`;
    }

    private disasm_sub(sub: evt_disasm_sub, entry: mapentry | null): string {
        let S = `${sub.name}:\n`;

        if (entry === null)
            return S + `    [not found]`;

        let pc = sub.addr;

        let indent = '';

        function pushIndent(): void {
            indent += `  `;
        }
        function popIndent(): void {
            indent = indent.slice(2);
        }

        while (true) {
            const header = entry.getUint32(pc);
            const opcode = this.handler.op_decode(header & 0xFFFF);
            const paramCount = (header >>> 16) & 0xFFFF;

            if ((opcode === op.end_if) || opcode === op.else || opcode === op.while || opcode === op.end_switch || opcode === op.end_inline || opcode === op.end_brother)
                popIndent();

            const pcs = hexzero(pc, 8);
            S += `${pcs}  ${indent}  ${op[opcode]}`;

            pc += 0x04;
            const tbl = evt_disasm_opcode_tbl[opcode];
            let ptype: evt_disasm_ptype[] = [];
            if (tbl !== undefined) {
                if (!tbl.varargs)
                    assert(tbl.t.length === paramCount);
                ptype = tbl.t;
            }

            for (let i = 0; i < paramCount; i++) {
                const expr = entry.getUint32(pc);
                pc += 0x04;

                const exprType = ptype[i];
                S += `  ${this.disasm_expr(expr, exprType)}`;
            }

            S += `\n`;

            if (opcode === op.END)
                break;

            if ((opcode >= op.if_str_equal && opcode <= op.if_not_flag) || opcode === op.else || opcode === op.do || opcode === op.switch || opcode === op.inline_evt || opcode === op.inline_evt_id || opcode === op.brother_evt || opcode === op.brother_evt_id)
                pushIndent();
        }

        return S;
    }

    private disasm_sub_maybe(addr: number, prefix = 'SUB_'): evt_disasm_sub {
        let sub = this.sub.find((sub) => sub.addr === addr);
        if (!sub) {
            sub = new evt_disasm_sub(addr, `${prefix}_${hexzero(addr, 8)}`);
            this.sub.push(sub);
            const entry = this.map.ref(addr);
            sub.res = this.disasm_sub(sub, entry);
        }
        return sub;
    }

    public disasm(entry: number): void {
        this.disasm_sub_maybe(entry, 'ENTRY_');

        let S = ``;
        for (let i = 0; i < this.sub.length; i++)
            S += `${this.sub[i].res}\n\n`;
        console.log(S);
    }
}

export class evt_handler_ttyd extends evt_handler {
    private mapfile: evt_map;

    constructor(mapFileData: ArrayBufferSlice, private renderer: WorldRenderer) {
        super();
        this.mapfile = new evt_map(mapFileData);
    }

    public override user_func(mgr: evtmgr, evt: evt_exec, addr: number): evt_user_func_ret {
        if (addr === 0x805bea21) {
            // HACK: fix for tou_01
            mgr.evt_set_arg(evt, 1, 1);
            return evt_user_func_ret.advance;
        }

        const sym = this.mapfile.getSymbol(addr);
        if (sym === null)
            return evt_user_func_ret.advance;

        if (sym.name === 'evt_sub_get_language') {
            // 0 = Japanese, 1 = English, 2 = German, 3 = French, 4 = Spanish, 5 = Italian
            mgr.evt_set_arg(evt, 1, 1);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_sub_get_sincos') {
            const theta = mgr.evt_eval_arg(evt, 1) * MathConstants.DEG_TO_RAD;
            mgr.evt_set_arg(evt, 2, Math.sin(theta));
            mgr.evt_set_arg(evt, 3, Math.cos(theta));
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_sub_intpl_init') {
            evt.lw[11] = mgr.evt_eval_arg(evt, 1);
            evt.lw[12] = mgr.evt_eval_arg(evt, 2);
            evt.lw[13] = mgr.evt_eval_arg(evt, 3);
            evt.lw[14] = 0;
            evt.lw[15] = mgr.evt_eval_arg(evt, 4);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_sub_intpl_get_value') {
            evt.lw[0] = intplGetValue(evt.lw[12], evt.lw[13], evt.lw[11], evt.lw[14], evt.lw[15]);
            evt.lw[1] = evt.lw[13] < evt.lw[14] ? 1 : 0;
            evt.lw[13]++;
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_map_playanim') {
            const animName = mgr.evt_eval_string_arg(evt, 1);
            this.renderer.playAnimationName(animName);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_mapobj_flag_onoff') {
            const recurse = mgr.evt_eval_arg(evt, 1);
            const v = mgr.evt_eval_arg(evt, 2);
            const name = mgr.evt_eval_string_arg(evt, 3);
            const flag = mgr.evt_eval_arg(evt, 4);
            const mapObj = this.renderer.getMapObj(name);
            if (mapObj !== null)
                mapObj.setFlag(flag, !!v, !!recurse);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_mapobj_rotate') {
            const flag = mgr.evt_eval_arg(evt, 1);
            const name = mgr.evt_eval_string_arg(evt, 2);
            const rx = mgr.evt_eval_arg(evt, 3);
            const ry = mgr.evt_eval_arg(evt, 4);
            const rz = mgr.evt_eval_arg(evt, 5);
            const mapObj = this.renderer.getMapObj(name);
            if (mapObj !== null)
                mapObj.rotate(rx, ry, rz);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_mapobj_scale') {
            const flag = mgr.evt_eval_arg(evt, 1);
            const name = mgr.evt_eval_string_arg(evt, 2);
            const sx = mgr.evt_eval_arg(evt, 3);
            const sy = mgr.evt_eval_arg(evt, 4);
            const sz = mgr.evt_eval_arg(evt, 5);
            const mapObj = this.renderer.getMapObj(name);
            if (mapObj !== null)
                mapObj.scale(sx, sy, sz);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_mapobj_trans') {
            const flag = mgr.evt_eval_arg(evt, 1);
            const name = mgr.evt_eval_string_arg(evt, 2);
            const tx = mgr.evt_eval_arg(evt, 3);
            const ty = mgr.evt_eval_arg(evt, 4);
            const tz = mgr.evt_eval_arg(evt, 5);
            const mapObj = this.renderer.getMapObj(name);
            if (mapObj !== null)
                mapObj.trans(tx, ty, tz);
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_mobj_save_blk') {
            const mobjName = mgr.evt_eval_string_arg(evt, 1);
            const x = mgr.evt_eval_arg(evt, 2);
            const y = mgr.evt_eval_arg(evt, 3);
            const z = mgr.evt_eval_arg(evt, 4);
            const evtEntry = mgr.evt_eval_arg(evt, 5);
            const mobj = this.renderer.spawnMOBJ(mobjName, 'MOBJ_SaveBlock');
            mobj.setPosition(x, y, z);
            mobj.setAnim('S_1');
            return evt_user_func_ret.advance;
        } else if (sym.name === 'evt_npc_glide_position') {
            return evt_user_func_ret.stop;
        }

        return evt_user_func_ret.advance;
    }

    public override get_user_func_sym(addr: number): evt_sym | null {
        return this.mapfile.getSymbol(addr);
    }
}

function intplGetValue(a: number, b: number, mode: number, frm: number, numFrm: number): number {
    // https://github.com/pmret/papermario/blob/e6da18503fbe55f4bb178ab3ec84e910c000728d/src/43F0.c#L731-L779
    if (numFrm === 0)
        return b;

    switch (mode) {
    case 0: return a + (b - a) * frm / numFrm;
    case 1: return a + frm**2 * (b - a) / numFrm**2;
    case 2: return a + frm**3 * (b - a) / numFrm**3;
    case 3: return a + frm**4 * (b - a) / numFrm**4;
    case 11: return a + (b - a) * (1.0 - Math.cos(Math.PI * frm) / numFrm) / 2.0;
    default: throw new Error("whoops");
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTheOrigamiKing/scenes.ts","encoding":"utf8","bytes":48986,"sha256":"3719019ff77cc218bb0e5f44d9a0d4293aae19e99666213764a285200d1531b0"} -->
~~~~~~~~~~~~text
import * as BNTX from "../fres_nx/bntx.js";
import * as BFRES from "../fres_nx/bfres.js";
import { decompress } from "fzstd";
import { Destroyable, SceneContext, SceneDesc, SceneGroup } from "../SceneBase.js";
import { SceneGfx, ViewerRenderInput } from "../viewer.js";
import { GfxDevice } from "../gfx/platform/GfxPlatform.js";
import { GfxRenderCache } from "../gfx/render/GfxRenderCache.js";
import { OrigamiModelData } from "./render_data.js";
import { OrigamiModelRenderer } from "./render.js";
import { OrigamiELFType, OrigamiItemInstance, OrigamiItemType, OrigamiMobjInstance, OrigamiSobjInstance, OrigamiMobjType, OrigamiModelDef, parseOrigamiELF, OrigamiNPCInstance, OrigamiNPCType } from "./bin_elf.js";
import { computeModelMatrixSRT, MathConstants } from "../MathHelpers.js";
import ArrayBufferSlice from "../ArrayBufferSlice.js";
import { mat4 } from "gl-matrix";
import { makeBackbufferDescSimple, standardFullClearRenderPassDescriptor } from "../gfx/helpers/RenderGraphHelpers.js";
import { GfxrAttachmentSlot } from "../gfx/render/GfxRenderGraph.js";
import { GfxRenderHelper } from "../gfx/render/GfxRenderHelper.js";
import { GfxRenderInstList } from "../gfx/render/GfxRenderInstManager.js";
import { OrigamiTextureHolder } from "./texture.js";
import { getOrigamiLevelConfig, OrigamiLevelConfig } from "./level_config.js";
import { DataFetcher } from "../DataFetcher.js";
import { getOrigamiModelConfig } from "./model_config.js";
import { LayerPanel, Panel } from "../ui.js";
import { CameraController } from "../Camera.js";

interface LevelObjectInstances {
    mobjInstances: OrigamiMobjInstance[];
    sobjInstances: OrigamiSobjInstance[];
    itemInstances: OrigamiItemInstance[];
    npcInstances: OrigamiNPCInstance[];
}

/**
 * Resource system for _Paper Mario: The Origami King_. Based on Odyssey's ResourceSystem class.
 */
export class OrigamiResources implements Destroyable {
    public textureHolder = new OrigamiTextureHolder();
    public modelData = new Map<string, OrigamiModelData>();
    private renderCache: GfxRenderCache;
    private loadedBFRESNames: string[] = [];
    private requestedCommonTextures: string[] = [];

    constructor(device: GfxDevice) {
        this.renderCache = new GfxRenderCache(device);
    }

    private loadBFRESTextures(device: GfxDevice, name: string, bfres: BFRES.FRES, search: string, whiteList?: string[]) {
        const embeddedTextureFile = bfres.externalFiles.find((f) => f.name.endsWith(search));
        if (embeddedTextureFile) {
            const bntx = BNTX.parse(embeddedTextureFile.buffer);
            for (const t of bntx.textures) {
                if (whiteList && !whiteList.includes(t.name)) {
                    continue;
                }
                if (!t.name.startsWith("Cmn_")) {
                    t.name = `${name}_${t.name}`;
                }
                this.textureHolder.addTexture(device, t);
            }
        }
    }

    /**
     * Load model and embedded textures from BFRES and records any common textures that are needed
     */
    public loadBFRES(device: GfxDevice, name: string, bfres: BFRES.FRES, configName?: string) {
        if (!this.loadedBFRESNames.includes(name)) {
            this.loadedBFRESNames.push(name);
            const referencedTextureNames: string[] = [];
            const model = bfres.fmdl[0];
            for (const material of model.fmat) {
                referencedTextureNames.push(...material.textureName);
            }

            const config = getOrigamiModelConfig(configName ? configName : name);
            const md = new OrigamiModelData(this.renderCache, bfres, config);

            if (md.texturePatternAnimation) {
                referencedTextureNames.push(...md.texturePatternAnimation.textureNames);
            }

            this.loadBFRESTextures(device, name, bfres, ".bntx", referencedTextureNames);
            this.loadBFRESTextures(device, name, bfres, ".en-US.bntx"); // some models have language-dependent textures

            this.modelData.set(model.name, md);

            for (const material of model.fmat) {
                for (const t of material.textureName) {
                    if (t.startsWith("Cmn_") && !this.requestedCommonTextures.includes(t)) {
                        this.requestedCommonTextures.push(t);
                    }
                }
            }
        }
    }

    /**
     * Call after loading all BFRES
     */
    public loadRequestedCommonTextures(device: GfxDevice, file: ArrayBufferSlice) {
        const bntx = BNTX.parse(file);
        for (const texture of bntx.textures) {
            if (this.requestedCommonTextures.includes(texture.name)) {
                this.textureHolder.addTexture(device, texture);
            }
        }
    }

    public destroy(device: GfxDevice): void {
        this.renderCache.destroy();
        this.textureHolder.destroy(device);
        this.modelData.forEach((value) => { value.destroy(device) });
    }
}

class OrigamiRenderer implements SceneGfx {
    private renderInstListMain = new GfxRenderInstList();
    public renderHelper: GfxRenderHelper;
    public textureHolder: OrigamiTextureHolder;
    public modelRenderers: OrigamiModelRenderer[] = [];

    constructor(device: GfxDevice, public resources: OrigamiResources) {
        this.renderHelper = new GfxRenderHelper(device);
        this.textureHolder = resources.textureHolder;
    }

    public createPanels(): Panel[] {
        const layersPanel = new LayerPanel();
        layersPanel.setLayers(this.modelRenderers);
        return [layersPanel];
    }

    public adjustCameraController(c: CameraController) {
        c.setSceneMoveSpeedMult(0.02);
    }

    public render(device: GfxDevice, viewerInput: ViewerRenderInput) {
        const builder = this.renderHelper.renderGraph.newGraphBuilder();
        const mainColorDesc = makeBackbufferDescSimple(GfxrAttachmentSlot.Color0, viewerInput, standardFullClearRenderPassDescriptor);
        const mainDepthDesc = makeBackbufferDescSimple(GfxrAttachmentSlot.DepthStencil, viewerInput, standardFullClearRenderPassDescriptor);
        const mainColorTargetID = builder.createRenderTargetID(mainColorDesc, 'Main Color');
        const mainDepthTargetID = builder.createRenderTargetID(mainDepthDesc, 'Main Depth');
        builder.pushPass((pass) => {
            pass.setDebugName('Main');
            pass.attachRenderTargetID(GfxrAttachmentSlot.Color0, mainColorTargetID);
            pass.attachRenderTargetID(GfxrAttachmentSlot.DepthStencil, mainDepthTargetID);
            pass.exec((passRenderer) => {
                this.renderInstListMain.drawOnPassRenderer(this.renderHelper.renderCache, passRenderer);
            });
        });
        // this.renderHelper.debugDraw.pushPasses(builder, mainColorTargetID, mainDepthTargetID);
        this.renderHelper.antialiasingSupport.pushPasses(builder, viewerInput, mainColorTargetID);
        builder.resolveRenderTargetToExternalTexture(mainColorTargetID, viewerInput.onscreenTexture);
        this.prepareToRender(device, viewerInput);
        builder.execute();
        this.renderInstListMain.reset();
    }

    private prepareToRender(device: GfxDevice, viewerInput: ViewerRenderInput): void {
        this.renderHelper.renderInstManager.setCurrentList(this.renderInstListMain);
        this.renderHelper.pushTemplateRenderInst();
        // this.renderHelper.debugDraw.beginFrame(viewerInput.camera.projectionMatrix, viewerInput.camera.viewMatrix, viewerInput.backbufferWidth, viewerInput.backbufferHeight);
        // level states would be handled here with different sets of model renderers (list of indicies, not duplicate renderers being stored)
        for (const renderer of this.modelRenderers) {
            if (renderer.visible) {
                renderer.prepareToRender(this.renderHelper.renderInstManager, viewerInput);
            }
        }
        this.renderHelper.renderInstManager.popTemplate();
        this.renderHelper.prepareToRender();
    }

    public destroy(device: GfxDevice): void {
        this.renderHelper.destroy();
        this.resources.destroy(device);
    }
}

function decompressZST(file: ArrayBufferSlice): ArrayBufferSlice {
    return ArrayBufferSlice.fromView(decompress(file.createTypedArray(Uint8Array)));
}

function patchLevelObjectRenderers(instances: LevelObjectInstances, renderer: OrigamiRenderer) {
    for (const instance of instances.mobjInstances) {
        const modelRenderer = renderer.modelRenderers.find(m => m.name === instance.resolvedModelName);
        if (!modelRenderer) {
            continue;
        }
        const m = mat4.create();
        computeModelMatrixSRT(m, 1, 1, 1,
            instance.rotation[0] * MathConstants.DEG_TO_RAD, instance.rotation[1] * MathConstants.DEG_TO_RAD, instance.rotation[2] * MathConstants.DEG_TO_RAD,
            instance.position[0], instance.position[1], instance.position[2]);
        modelRenderer.addInstanceMatrix(m);
    }

    for (const instance of instances.sobjInstances) {
        const modelRenderer = renderer.modelRenderers.find(m => m.name === instance.modelName);
        if (!modelRenderer) {
            continue;
        }
        const m = mat4.create();
        computeModelMatrixSRT(m, instance.scale[0], instance.scale[1], instance.scale[2],
            instance.rotation[0] * MathConstants.DEG_TO_RAD, instance.rotation[1] * MathConstants.DEG_TO_RAD, instance.rotation[2] * MathConstants.DEG_TO_RAD,
            instance.position[0], instance.position[1], instance.position[2]);
        modelRenderer.addInstanceMatrix(m);
    }

    for (const instance of instances.itemInstances) {
        const modelRenderer = renderer.modelRenderers.find(m => m.name === instance.resolvedModelName);
        if (!modelRenderer) {
            continue;
        }
        const m = mat4.create();
        computeModelMatrixSRT(m, 1, 1, 1, 0, 0, 0, instance.position[0], instance.position[1], instance.position[2]);
        modelRenderer.addInstanceMatrix(m);
    }

    for (const instance of instances.npcInstances) {
        const modelRenderer = renderer.modelRenderers.find(m => m.name === instance.resolvedModelName);
        if (!modelRenderer) {
            continue;
        }
        const m = mat4.create();
        computeModelMatrixSRT(m, 1, 1, 1,
            0, 0, /*instance.rotationDeg * MathConstants.DEG_TO_RAD,*/ 0,
            instance.position[0], instance.position[1], instance.position[2]
        );
        modelRenderer.addInstanceMatrix(m);
    }
}

async function getMobjInstances(id: string, config: OrigamiLevelConfig, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice): Promise<OrigamiMobjInstance[]> {
    const instances: OrigamiMobjInstance[] = [];
    const worldId = id.substring(0, 2);
    const levelGroupId = id.substring(0, 4);

    const types: OrigamiMobjType[] = [];
    for (const s of ["data_mobj_Cmn", `data_mobj_${worldId}_Cmn`, `data_mobj_${levelGroupId}`]) {
        const file = await dataFetcher.fetchData(`${pathBase}/data/mobj/${s}.elf.zst`);
        types.push(...parseOrigamiELF(decompressZST(file), OrigamiELFType.MobjType) as OrigamiMobjType[]);
    }
    if (config.aobj) {
        const file = await dataFetcher.fetchData(`${pathBase}/data/mobj/data_aobj.elf.zst`);
        types.push(...parseOrigamiELF(decompressZST(file), OrigamiELFType.MobjType) as OrigamiMobjType[]);
    }

    const mobjModels: OrigamiModelDef[] = [];
    for (const s of ["data_mobj_model_Cmn", `data_mobj_model_${worldId}_Cmn`, `data_mobj_model_${levelGroupId}`]) {
        const file = await dataFetcher.fetchData(`${pathBase}/data/mobj_model/${s}.elf.zst`);
        mobjModels.push(...parseOrigamiELF(decompressZST(file), OrigamiELFType.MobjModel) as OrigamiModelDef[]);
    }

    for (const mobj of config.altMobj !== undefined ? config.altMobj : ["Mobj"]) {
        const file = await dataFetcher.fetchData(`${pathBase}/data/map/${id}/dispos_${mobj}.elf.zst`);
        instances.push(...parseOrigamiELF(decompressZST(file), OrigamiELFType.DisposMobj) as OrigamiMobjInstance[]);
    }
    if (config.aobj) {
        const file = await dataFetcher.fetchData(`${pathBase}/data/map/${id}/dispos_Aobj.elf.zst`);
        instances.push(...parseOrigamiELF(decompressZST(file), OrigamiELFType.DisposAobj) as OrigamiMobjInstance[]);
    }

    const uniqueTypes: string[] = [];
    for (const instance of instances) {
        if (!uniqueTypes.includes(instance.type)) {
            uniqueTypes.push(instance.type);
        }
    }

    // get location of each type's model file by traversing data ELF files (absurdly obtuse)
    for (const uniqueType of uniqueTypes) {
        const type = types.find(m => m.id === uniqueType)!;
        const assetGroup = mobjModels.find(m => m.id === type.modelId)!.assetGroups[0];
        for (const instance of instances) {
            if (instance.type === uniqueType) {
                // store model's name for later when patching its renderer with instance matrices
                instance.resolvedModelName = assetGroup.file;
            }
        }
        const file = await dataFetcher.fetchData(`${pathBase}/${assetGroup.directory}/${assetGroup.file}.bfres.zst`);
        resources.loadBFRES(device, assetGroup.file, BFRES.parse(decompressZST(file)));
    }

    return instances;
}

async function getSobjInstances(id: string, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice): Promise<OrigamiSobjInstance[]> {
    const instances: OrigamiSobjInstance[] = [];
    const disposFile = await dataFetcher.fetchData(`${pathBase}/data/map/${id}/dispos_Sobj.elf.zst`);
    instances.push(...parseOrigamiELF(decompressZST(disposFile), OrigamiELFType.DisposSobj) as OrigamiSobjInstance[]);

    const uniqueModels: Map<string, string> = new Map();
    for (const instance of instances) {
        if (!uniqueModels.has(instance.modelName)) {
            uniqueModels.set(instance.modelName, instance.modelPath);
        }
    }

    for (const [modelName, modelPath] of uniqueModels.entries()) {
        const file = await dataFetcher.fetchData(`${pathBase}/${modelPath}/${modelName}.bfres.zst`);
        resources.loadBFRES(device, modelName, BFRES.parse(decompressZST(file)));
    }

    return instances;
}

async function getItemInstances(id: string, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice): Promise<OrigamiItemInstance[]> {
    const instances: OrigamiItemInstance[] = [];

    const typesFile = await dataFetcher.fetchData(`${pathBase}/data/data_item.elf.zst`);
    const types = parseOrigamiELF(decompressZST(typesFile), OrigamiELFType.ItemType) as OrigamiItemType[];
    const modelsFile = await dataFetcher.fetchData(`${pathBase}/data/data_item_model.elf.zst`);
    const models = parseOrigamiELF(decompressZST(modelsFile), OrigamiELFType.ItemModel) as OrigamiModelDef[];
    const disposFile = await dataFetcher.fetchData(`${pathBase}/data/map/${id}/dispos_Item.elf.zst`)
    instances.push(...parseOrigamiELF(decompressZST(disposFile), OrigamiELFType.DisposItem) as OrigamiItemInstance[]);

    const uniqueTypes: string[] = [];
    for (const instance of instances) {
        if (!uniqueTypes.includes(instance.type)) {
            uniqueTypes.push(instance.type);
        }
    }

    // get location of each type's model file by traversing data ELF files (absurdly obtuse)
    for (const type of uniqueTypes) {
        const itemType = types.find(i => i.id === type)!;
        const assetGroup = models.find(i => i.id === itemType.modelId)!.assetGroups[0];
        for (const instance of instances) {
            if (instance.type === type) {
                // store model's name for later when patching its renderer with instance matrices
                instance.resolvedModelName = assetGroup.file;
            }
        }
        const file = await dataFetcher.fetchData(`${pathBase}/${assetGroup.directory}/${assetGroup.file}.bfres.zst`);
        resources.loadBFRES(device, assetGroup.file, BFRES.parse(decompressZST(file)));
    }

    return instances;
}

async function getNPCInstances(id: string, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice): Promise<OrigamiNPCInstance[]> {
    const instances: OrigamiNPCInstance[] = [];

    const typesFile = await dataFetcher.fetchData(`${pathBase}/data/data_npc.elf.zst`);
    const npcTypes = parseOrigamiELF(decompressZST(typesFile), OrigamiELFType.NPCType) as OrigamiNPCType[];
    const modelsFile = await dataFetcher.fetchData(`${pathBase}/data/data_npc_model.elf.zst`);
    const npcModels = parseOrigamiELF(decompressZST(modelsFile), OrigamiELFType.NPCModel) as OrigamiModelDef[];
    const disposFile = await dataFetcher.fetchData(`${pathBase}/data/map/${id}/dispos_Npc.elf.zst`);
    instances.push(...parseOrigamiELF(decompressZST(disposFile), OrigamiELFType.DisposNPC) as OrigamiNPCInstance[]);

    const uniqueTypes: string[] = [];
    for (const instance of instances) {
        if (!uniqueTypes.includes(instance.type)) {
            uniqueTypes.push(instance.type);
        }
    }

    // get location of each type's model file by traversing data ELF files (absurdly obtuse)
    for (const uniqueType of uniqueTypes) {
        const type = npcTypes.find(i => i.id === uniqueType)!;
        const assetGroup = npcModels.find(i => i.id === type.modelId)!.assetGroups[0];
        for (const instance of instances) {
            if (instance.type === uniqueType) {
                // store model's name for later when patching its renderer with instance matrices
                instance.resolvedModelName = assetGroup.file;
            }
        }
        const file = await dataFetcher.fetchData(`${pathBase}/${assetGroup.directory}/${assetGroup.file}.bfres.zst`);
        resources.loadBFRES(device, assetGroup.file, BFRES.parse(decompressZST(file)));
        if (assetGroup.file.startsWith("P_") && assetGroup.file !== "P_KNPOLI_ITEM") {
            const texFile = await dataFetcher.fetchData(`${pathBase}/${assetGroup.directory}/${assetGroup.file}.Default.bntx.zst`);
            const textures = BNTX.parse(decompressZST(texFile)).textures;
            // only load in the textures referenced in the materials and texture pattern animation
            const model = resources.modelData.get(assetGroup.file)!;
            const materials = model.materials;
            for (const m of materials) {
                if (!m) {
                    continue;
                }
                for (const n of m.textureName) {
                    const t = textures.find((t) => model.name + "_" + t.name === n);
                    if (t) {
                        if (!t.name.startsWith("Cmn_")) {
                            t.name = `${assetGroup.file}_${t.name}`;
                        }
                        resources.textureHolder.addTexture(device, t);
                    }
                }
            }
            if (model.texturePatternAnimation) {
                for (const n of model.texturePatternAnimation.textureNames) {
                    const t = textures.find((t) => t.name === n); // use unpatched texture name
                    if (t) {
                        if (!t.name.startsWith("Cmn_")) {
                            t.name = `${assetGroup.file}_${t.name}`;
                        }
                        resources.textureHolder.addTexture(device, t);
                    }
                }
            }
        }
    }

    return instances;
}

async function loadLevelObjects(id: string, config: OrigamiLevelConfig, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice): Promise<LevelObjectInstances> {
    let mobjInstances: OrigamiMobjInstance[] = [];
    if (config.mobj) {
        mobjInstances = await getMobjInstances(id, config, resources, dataFetcher, device);
    }

    let sobjInstances: OrigamiSobjInstance[] = [];
    if (config.sobj) {
        sobjInstances = await getSobjInstances(id, resources, dataFetcher, device);
    }

    let itemInstances: OrigamiItemInstance[] = [];
    if (config.item) {
        itemInstances = await getItemInstances(id, resources, dataFetcher, device);
    }

    let npcInstances: OrigamiNPCInstance[] = [];
    if (config.npc) {
        npcInstances = await getNPCInstances(id, resources, dataFetcher, device);
    }

    return { mobjInstances, sobjInstances, itemInstances, npcInstances };
}

async function patchAltTextures(levelId: string, altTextures: string, resources: OrigamiResources, dataFetcher: DataFetcher, device: GfxDevice) {
    const altBntx = await dataFetcher.fetchData(`${pathBase}/map/field/${altTextures}.bntx.zst`);
    const bntx = BNTX.parse(decompressZST(altBntx));
    const referencedTextureNames: string[] = [];
    const model = resources.modelData.get(levelId)!;

    // patch texture names with tpa (assumes tpa is static)
    if (model.texturePatternAnimation) {
        for (let i = 0; i < model.texturePatternAnimation.materialAnimations.length; i++) {
            const ma = model.texturePatternAnimation.materialAnimations[i];
            for (let j = 0; j < ma.texturePatternAnimations.length; j++) {
                const newTextureName = model.texturePatternFrames.get(i)!.get(j)!.get(0)!;
                const tpa = ma.texturePatternAnimations[j];
                const material = model.materials.find(m => m?.name === ma.name);
                if (material) {
                    material.textureName[material.samplerInfo.findIndex(s => s.name === tpa.samplerName)!] = newTextureName;
                }
            }
        }
    }
    // "turn off" tpa since it's not needed anymore, don't waste frame time on static tpa
    model.texturePatternAnimation = undefined;

    for (const material of model.materials) {
        if (material) {
            referencedTextureNames.push(...material.textureName);
        }
    }

    for (const t of bntx.textures) {
        const patchedName = `${levelId}_${t.name}`;
        if (!referencedTextureNames.includes(patchedName)) {
            continue;
        }
        if (!t.name.startsWith("Cmn_")) {
            t.name = patchedName;
        }
        resources.textureHolder.addTexture(device, t);
    }
}

/*
TODO

Fix UVs that are sometimes the wrong set (top of save block, sea tower walls, etc.)
Figure out level objects for battle stages
Add level variants that share the same base BFRES file (e.g. sensor lab offices and desert, seems to use .probe files)
Add level states (i.e. post-game, before or after story events, etc)
    Ability to hide specific objects from level (rather than blindly rendering all of them)
    Ability to change animation/texture set/etc of shown objects
    Use sets of model renderers by indices and switch with ui panel
Decide how to handle different mobj dispos files
Look in to how water works more, try to remove hardcoded color
Configure hardcoded water color by level
Figure out how "real" ice and lava works
Figure out gobj placement (models are just like other objs)
Figure out additional how additional spa keys map to texsrt values (only have translationT for now)
Add particle effects
Add bloom? Might be too expensive but most levels have enough head room
Remove invisibile bones/shapes with static fbvs's instead of constantly skipping over them
Figure out how phantom models should be loaded (magic circles, vellumental spots, etc.)
Investigate disfigured skeletons of collectible toad variants (messed up in Switch Toolbox too)
Add model color variants, both color pattern and NPC texture sets
Patch model bboxes on first frame of animations with SRT
Add texture whitelist/blacklist to model configs to speed up load times when decompression is required by low end devices
Investigate the .probe and .light files
Investigate instanced rendering (requires some re-work of vertex buffer building if same approach as Casper, otherwise might do uniform buffers instead)
Pre-compute fska SRT values by frame (like BVS/TPA/SPA)
Conditional NPC rotation, their type def has a rotation enum
Debug occasional "status access violation" and "status breakpoint" browser-level errors (not a memory leak, can happen when tabbing out)
Scene setup for kart road and bowser castle on rails segment
*/

const pathBase = "PaperMarioTOK";
class PMTOKScene implements SceneDesc {
    public id: string;
    private levelId: string;

    constructor(private path: string, public name: string, private altTextures?: string) {
        this.id = this.path.split("/").slice(-1)[0];
        this.levelId = this.id;
        if (this.altTextures) {
            this.id += "_" + this.altTextures.split(".")[1];
        }
    }

    public async createScene(device: GfxDevice, context: SceneContext): Promise<SceneGfx> {
        const resources = new OrigamiResources(device);
        const renderer = new OrigamiRenderer(device, resources);

        const bfres = await context.dataFetcher.fetchData(`${pathBase}/${this.path}.bfres.zst`);
        const commonBntx = await context.dataFetcher.fetchData(`${pathBase}/graphics/textures/common/default.bntx.zst`);

        if (this.altTextures) {
            resources.loadBFRES(device, this.levelId, BFRES.parse(decompressZST(bfres)), this.id);
        } else {
            resources.loadBFRES(device, this.levelId, BFRES.parse(decompressZST(bfres)));
        }

        // this is messy, will replace with more robust level state system eventually
        // only used for desert day/night variants as of now
        if (this.altTextures) {
            await patchAltTextures(this.levelId, this.altTextures, resources, context.dataFetcher, device);
        }

        // there's not an apparent way to detect if a level has mobj/sobjs etc, so that info is hardcoded as configs
        let config = getOrigamiLevelConfig(this.levelId);
        if (!config) {
            // battle levels don't have configs for now
            if (this.levelId.startsWith("W")) {
                console.warn("No level config found for", this.levelId);
            }
            config = { mobj: false, sobj: false, aobj: false, item: false, npc: false };
        }

        const levelObjects = await loadLevelObjects(this.levelId, config, resources, context.dataFetcher, device);

        resources.loadRequestedCommonTextures(device, decompressZST(commonBntx));

        for (const modelData of resources.modelData.values()) {
            renderer.modelRenderers.push(new OrigamiModelRenderer(renderer.renderHelper.renderCache, resources.textureHolder, modelData));
        }

        patchLevelObjectRenderers(levelObjects, renderer);

        // patch base model renderer
        for (const modelRenderer of renderer.modelRenderers) {
            if (modelRenderer.name.startsWith(this.levelId.slice(0, 4))) {
                modelRenderer.addInstanceMatrix(mat4.create());
                break;
            }
        }

        return renderer;
    }
}

const id = "PMTOK";
const name = "Paper Mario: The Origami King";
const sceneDescs = [
    "Peach's Castle",
    new PMTOKScene("map/field/W0C1_CastleGate", "Outside the Castle"),
    new PMTOKScene("map/field/W0C1_EntranceWay", "Entrance Hallway"),
    new PMTOKScene("map/field/W0C1_MainHall", "Main Room"),
    new PMTOKScene("map/field/W0C1_HelpOlivia", "Dungeon (Rescue Olivia)"),
    new PMTOKScene("map/field/W0C1_WallHole", "Dungeon (Main)"),
    new PMTOKScene("map/field/W0C1_FoldRoom", "Dungeon (Help Bowser)"),
    new PMTOKScene("map/field/W0C1_BasementWay", "Dungeon (Exit)"),
    new PMTOKScene("map/field/W0C1_SpiralStair", "Spiral Staircase"),
    new PMTOKScene("map/field/W0C2_VolcanoCastle", "Top of the Volcano"),
    new PMTOKScene("map/battle/Btl_W0C1_PeachcastleA", "Battle - Peach's Castle"),
    "Whispering Woods",
    new PMTOKScene("map/field/W1C1_WakeUp", "Starting Area"),
    new PMTOKScene("map/field/W1C1_CastleView", "Castle Overlook"),
    new PMTOKScene("map/field/W1C1_LostForest", "Whispering Woods"),
    new PMTOKScene("map/field/W1C1_BigStump", "Whispering Woods (Grandsappy)"),
    new PMTOKScene("map/field/W1C1_CampSite", "Camp Site"),
    new PMTOKScene("map/field/W1C1_LogHouse", "Log Cabin (Interior)"),
    new PMTOKScene("map/battle/Btl_W1C1_MountainA", "Battle - Whispering Woods"),
    "Toad Town",
    new PMTOKScene("map/field/W1G1_KinokoTown", "Toad Town"),
    new PMTOKScene("map/field/W1G1_KinokoTownEnding", "Toad Town (Ending)"),
    new PMTOKScene("map/field/W1G1_MuseumEntrance", "Museum (Entrance)"),
    new PMTOKScene("map/field/W1G1_ArtGallery", "Museum (Art Gallery)"),
    new PMTOKScene("map/field/W1G1_KinopioGallery", "Museum (Toad Gallery)"),
    new PMTOKScene("map/field/W1G1_CollectableGallery", "Museum (Collectible Gallery)"),
    new PMTOKScene("map/field/W1G1_EnemyGallery", "Museum (Enemy Gallery)"),
    new PMTOKScene("map/field/W1G1_SoundGallery", "Museum (Sound Gallery)"),
    new PMTOKScene("map/field/W1G1_HouseA", "House 1"),
    new PMTOKScene("map/field/W1G1_HouseB", "House 2"),
    new PMTOKScene("map/field/W1G1_HouseC", "House 3"),
    new PMTOKScene("map/field/W1G1_HouseD", "House 4"),
    new PMTOKScene("map/field/W1G1_HouseE", "House 5"),
    new PMTOKScene("map/field/W1G1_HouseF", "House 6"),
    new PMTOKScene("map/field/W1G1_HouseG", "House 7"),
    new PMTOKScene("map/field/W1G1_KinopioHouse", "Mushroom House"),
    // new PMTOKScene("map/field/W1G1_KartRoad", "Kart Road (Opening Cutscene)"), // disabled for now until scene setup is figured out
    new PMTOKScene("map/field/W1G1_DokanRoom", "Pipe Room"),
    new PMTOKScene("map/field/W1G1_Shop", "Item Shop"),
    new PMTOKScene("map/field/W1G1_BattleLab", "Battle Lab"),
    new PMTOKScene("map/field/W1G1_StoreRoom", "Storage (Main Room)"),
    new PMTOKScene("map/field/W1G1_BackRoom", "Storage (Back Room)"),
    new PMTOKScene("map/field/W1G1_CastleGate", "Peach's Castle Rubble"),
    new PMTOKScene("map/battle/Btl_W1G1_KinokoTownA", "Battle - Toad Town"),
    new PMTOKScene("map/battle/Btl_W1G1_KinokoTownB", "Battle - Toad Town Underground"),
    "Graffiti Underground",
    new PMTOKScene("map/field/W1C2_BasementFirst", "1st Floor"),
    new PMTOKScene("map/field/W1C2_BasementSecond", "2nd Floor"),
    new PMTOKScene("map/field/W1C2_BasementThird", "3rd Floor"),
    new PMTOKScene("map/field/W1C2_TurnValve", "Main Room"),
    new PMTOKScene("map/field/W1C2_HelpKinopio", "Side Room"),
    new PMTOKScene("map/battle/Btl_W1C2_WaterwayA", "Battle - Graffiti Underground"),
    "Picnic Road",
    new PMTOKScene("map/field/W1G2_Hill", "Picnic Road"),
    new PMTOKScene("map/field/W7C1_KinopioHouse", "Sensor Lab"),
    new PMTOKScene("map/battle/Btl_W1G2_HillA", "Battle - Picnic Road"),
    "Overlook Moutain",
    new PMTOKScene("map/field/W1G3_Observatory", "Overlook Mountain"),
    new PMTOKScene("map/field/W1G3_GondolaLift", "Gondola Lift"),
    new PMTOKScene("map/battle/Btl_W1G3_ObservatoryA", "Battle - Overlook Mountain"),
    "Earth Vellumental Temple",
    new PMTOKScene("map/field/W1C3_UpDownRock", "Temple Path"),
    new PMTOKScene("map/field/W1C3_BigTurtle", "Entrance"),
    new PMTOKScene("map/field/W1C3_PushRock", "Side Room 1"),
    new PMTOKScene("map/field/W1C3_RollingTurtle", "Side Room 2"),
    new PMTOKScene("map/field/W1C3_BossArea", "Boss Room"),
    new PMTOKScene("map/battle/Btl_W1C3_CaveA", "Battle - Earth Vellumental Temple"),
    new PMTOKScene("map/battle/Btl_W1C3_CaveBossA", "Battle - Earth Vellumental Temple (Boss)"),
    "Overlook Tower",
    new PMTOKScene("map/field/W1C4_FirstFloor", "1st Floor"),
    new PMTOKScene("map/field/W1C4_SecondFloor", "2nd Floor"),
    new PMTOKScene("map/field/W1C4_ThirdFloor", "3rd Floor"),
    new PMTOKScene("map/field/W1C4_FourthFloor", "4th Floor"),
    new PMTOKScene("map/field/W1C4_Elevator", "Elevator"),
    new PMTOKScene("map/field/W1C4_BossArea", "Top of the Tower"),
    new PMTOKScene("map/battle/Btl_W1C4_TenbouTowerA", "Battle - Overlook Tower"),
    new PMTOKScene("map/battle/Btl_W1C4_TenbouTowerBossA", "Battle - Overlook Tower (Boss)"),
    "Autumn Mountain",
    new PMTOKScene("map/field/W2G1_MomijiMountain", "Autumn Mountain"),
    new PMTOKScene("map/field/W2C1_IgaguriValley", "Chestnut Valley"),
    new PMTOKScene("map/field/W2C3_DownRiver", "Eddy River"),
    new PMTOKScene("map/battle/Btl_W2G1_MomijiMountainA", "Battle - Autumn Mountain"),
    "Water Vellumental Shrine",
    new PMTOKScene("map/field/W2C2_EntranceDragon", "Main Room"),
    new PMTOKScene("map/field/W2C2_CrabIntro", "Crab Room"),
    new PMTOKScene("map/field/W2C2_BoxMaze", "Box Maze"),
    new PMTOKScene("map/field/W2C2_CryDragon", "Water Wheels"),
    new PMTOKScene("map/field/W2C2_PuzzleEasy", "Slide Puzzle (Easy)"),
    new PMTOKScene("map/field/W2C2_PuzzleHard", "Slide Puzzle (Hard)"),
    new PMTOKScene("map/field/W2C2_LoopWay", "Interstitial Room"),
    new PMTOKScene("map/field/W2C2_PanelGetA", "Secret Room 1"),
    new PMTOKScene("map/field/W2C2_PanelGetB", "Secret Room 2"),
    new PMTOKScene("map/field/W2C2_BossArea", "Boss Room"),
    new PMTOKScene("map/battle/Btl_W2C2_WaterCaveA", "Battle - Water Vellumental Shrine"),
    new PMTOKScene("map/battle/Btl_W2C2_WaterCaveBossA", "Battle - Water Vellumental Shrine (Boss)"),
    "Shogun Studios",
    new PMTOKScene("map/field/W2G2_CastlePark", "Shogun Studios"),
    new PMTOKScene("map/field/W2G2_HouseA", "House 1"),
    new PMTOKScene("map/field/W2G2_HouseE", "House 2"),
    new PMTOKScene("map/field/W2G2_HouseF", "House 3"),
    new PMTOKScene("map/field/W2G2_HouseH", "House 4"),
    new PMTOKScene("map/field/W2G2_LongHouseA", "Long House 1"),
    new PMTOKScene("map/field/W2G2_LongHouseB", "Long House 2"),
    new PMTOKScene("map/field/W2G2_HitTarget", "Shuriken Minigame"),
    new PMTOKScene("map/field/W2G2_PhotoStudio", "Photo Studio"),
    new PMTOKScene("map/field/W2G2_Shop", "Shop"),
    new PMTOKScene("map/field/W2G2_ShopUpstairs", "Shop (Upstairs)"),
    new PMTOKScene("map/field/W2G2_StaffRoom", "Staff Room"),
    new PMTOKScene("map/field/W2G2_TeaRoom", "Tea Building"),
    new PMTOKScene("map/battle/Btl_W2G2_CastleParkA", "Battle - Shogun Studios"),
    "Ninja Attraction",
    new PMTOKScene("map/field/W2C4_StartGoal", "Outside"),
    new PMTOKScene("map/field/W2C4_EntranceWay", "Entrance Room"),
    new PMTOKScene("map/field/W2C4_HangingScroll", "Hanging Scroll Room"),
    new PMTOKScene("map/field/W2C4_TatamiFlip", "Panel Flip Room"),
    new PMTOKScene("map/field/W2C4_TeaHouse", "Tea House"),
    new PMTOKScene("map/field/W2C4_StaffRoom", "Staff Room"),
    new PMTOKScene("map/field/W2C4_MaintenanceRoom", "Maintenance Room"),
    new PMTOKScene("map/field/W2C4_SpearTrap", "Spear Trap"),
    new PMTOKScene("map/field/W2C4_CabinetStair", "File Cabinet Room"),
    new PMTOKScene("map/field/W2C4_PressWall", "Thwomp Wall Room"),
    new PMTOKScene("map/field/W2C4_GoalRoom", "Goal Room"),
    new PMTOKScene("map/battle/Btl_W2C4_NinjyayashikiA", "Battle - Ninja Attraction"),
    "Big Sho' Theater",
    new PMTOKScene("map/field/W2C5_EntranceGate", "Outside"),
    new PMTOKScene("map/field/W2C5_Lobby", "Lobby"),
    new PMTOKScene("map/field/W2C5_FirstTheater", "Stage 1"),
    new PMTOKScene("map/field/W2C5_SecondTheater", "Stage 2"),
    new PMTOKScene("map/field/W2C5_ThirdTheater", "Stage 3"),
    new PMTOKScene("map/field/W2C5_FourthTheater", "Stage 4"),
    new PMTOKScene("map/battle/Btl_W2C5_GekijouBossA", "Battle - Big Sho' Theater"),
    "The Princess Peach",
    new PMTOKScene("map/field/W4C1_ShipDeck", "The Princess Peach"),
    new PMTOKScene("map/field/W4C1_ControlRoom", "Bridge"),
    new PMTOKScene("map/field/W4C1_EngineRoom", "Engine Room"),
    new PMTOKScene("map/field/W4C1_GuestPassage", "Guest Area Hallway"),
    new PMTOKScene("map/field/W4C1_GuestAreaFirst", "Guest Area (1st Floor)"),
    new PMTOKScene("map/field/W4C1_GuestAreaSecond", "Guest Area (2nd Floor)"),
    new PMTOKScene("map/field/W4C1_Lounge", "Lounge"),
    new PMTOKScene("map/field/W4C1_StaffPassage", "Staff Hallway"),
    new PMTOKScene("map/field/W4C1_StaffAreaFirst", "Staff Area (1st Floor)"),
    new PMTOKScene("map/field/W4C1_StaffAreaSecond", "Staff Area (2nd Floor)"),
    new PMTOKScene("map/field/W4C1_StoreRoom", "Storage Room"),
    new PMTOKScene("map/field/W4C1_VIPRoom", "VIP Room"),
    new PMTOKScene("map/field/W4C1_GessoArea", "Gooper Blooper Arena"),
    new PMTOKScene("map/battle/Btl_W4C1_PeachShipA", "Battle - The Princess Peach"),
    "Sweetpaper Valley",
    new PMTOKScene("map/field/W3G1_Canyon", "Sweetpaper Valley"),
    "Breezy Tunnel",
    new PMTOKScene("map/field/W3C1_Tunnel", "Breezy Tunnel"),
    new PMTOKScene("map/field/W3C1_LeftPassage", "Side Room 1"),
    new PMTOKScene("map/field/W3C1_RoomA", "Side Room 2"),
    new PMTOKScene("map/field/W3C1_FindOlivia", "Cheer Up Olivia"),
    new PMTOKScene("map/field/W3C1_TunnelExit", "Breezy Tunnel Exit"),
    new PMTOKScene("map/battle/Btl_W3C1_TunnelA", "Battle - Breezy Tunnel"),
    "Scorching Sandpaper Desert",
    new PMTOKScene("map/field/W3G2_Desert", "Scorching Sandpaper Desert (Night)", "W3G2_Desert.0001"),
    new PMTOKScene("map/field/W3G2_Desert", "Scorching Sandpaper Desert (Day)", "W3G2_Desert.0002"),
    new PMTOKScene("map/field/W3G2_DesertRuin", "Desert Ruin"),
    new PMTOKScene("map/field/W3G2_IceKinopio", "Rescue Captain T. Ode"),
    new PMTOKScene("map/field/W3G2_KinopioTop", "Tower Top"),
    new PMTOKScene("map/field/W3G2_KinopioTopRe", "Tower Top Reversed"),
    new PMTOKScene("map/field/W3G2_OasisLeft", "West of Shroom City"),
    new PMTOKScene("map/field/W3G2_OasisRight", "East of Shroom City"),
    new PMTOKScene("map/field/W3G2_RuinLeft", "Ruin (West)"),
    new PMTOKScene("map/field/W3G2_RuinRight", "Ruin (East)"),
    new PMTOKScene("map/field/W3G2_SamboArea", "Giant Pokey Arena"),
    new PMTOKScene("map/battle/Btl_W3G2_DesertA", "Battle - Scorching Sandpaper Desert"),
    "Shroom City",
    new PMTOKScene("map/field/W3G3_Oasis", "Shroom City"),
    new PMTOKScene("map/field/W3G3_HotelLobby", "Hotel Lobby"),
    new PMTOKScene("map/field/W3G3_HotelPool", "Hotel Pool"),
    new PMTOKScene("map/field/W3G3_LeftPassage", "Hotel Hallway (Left)"),
    new PMTOKScene("map/field/W3G3_RightPassage", "Hotel Hallway (Right)"),
    new PMTOKScene("map/field/W3G3_LeftRoomL", "Hotel Room (Left)"),
    new PMTOKScene("map/field/W3G3_LeftRoomR", "Hotel Room (Right)"),
    new PMTOKScene("map/field/W3G3_SuiteRoom", "Hotel Suite"),
    new PMTOKScene("map/field/W3G3_HouseA", "House 1"),
    new PMTOKScene("map/field/W3G3_HouseB", "House 2"),
    new PMTOKScene("map/field/W3G3_HouseC", "House 3"),
    new PMTOKScene("map/field/W3G3_HouseD", "House 4"),
    new PMTOKScene("map/field/W3G3_HouseE", "House 5"),
    "Fire Vellumental Cave",
    new PMTOKScene("map/field/W3C3_EntranceWay", "Entrance"),
    new PMTOKScene("map/field/W3C3_LightMemory", "Memory Puzzle"),
    new PMTOKScene("map/field/W3C3_FireBucketA", "Oil Bucket Room"),
    new PMTOKScene("map/field/W3C3_FireJump", "Platforming Room"),
    new PMTOKScene("map/field/W3C3_FallBird", "Falling Statues Room"),
    new PMTOKScene("map/field/W3C3_BossArea", "Boss Room"),
    new PMTOKScene("map/battle/Btl_W3C3_FirecaveA", "Battle - Fire Vellumental Cave"),
    new PMTOKScene("map/battle/Btl_W3C3_FirecaveBossA", "Battle - Fire Vellumental Cave (Boss)"),
    "Temple of Shrooms",
    new PMTOKScene("map/field/W3C4_Desert", "Desert Activation Area"),
    new PMTOKScene("map/field/W3C4_Outside", "Outside Entrance"),
    new PMTOKScene("map/field/W3C4_EntranceWay", "Entrance Hallway"),
    new PMTOKScene("map/field/W3C4_TwoKinopio", "Twin Statues Room"),
    new PMTOKScene("map/field/W3C4_HorrorWay", "Horror Hallway"),
    new PMTOKScene("map/field/W3C4_MummyKuriboArea", "Mummy Goomba Room"),
    new PMTOKScene("map/field/W3C4_FourSwitch", "Four Switches Puzzle"),
    new PMTOKScene("map/field/W3C4_TreasureRoom", "Treasure Chest Room"),
    new PMTOKScene("map/field/W3C4_MoveStatue", "Statue Hallway"),
    new PMTOKScene("map/field/W3C4_KanokeHall", "Coffin Puzzle"),
    new PMTOKScene("map/field/W3C4_FallStatue", "Falling Statue Hallway"),
    new PMTOKScene("map/field/W3C4_PilePuzzle", "Star Puzzle"),
    new PMTOKScene("map/field/W3C4_DiscoEntrance", "Disco Hall Entrance"),
    new PMTOKScene("map/field/W3C4_DiscoHall", "Disco Hall"),
    new PMTOKScene("map/field/W3C4_SpiderNest", "Spider Nest"),
    new PMTOKScene("map/field/W3C4_FavoriteCD", "CD Room"),
    new PMTOKScene("map/battle/Btl_W3C4_RuinB", "Battle - Temple of Shrooms"),
    new PMTOKScene("map/battle/Btl_W3C4_RuinA", "Battle - Temple of Shrooms (Disco Hall)"),
    new PMTOKScene("map/battle/Btl_W3C4_RuinBossA", "Battle - Temple of Shrooms (Boss)"),
    "The Great Sea",
    new PMTOKScene("map/field/W4G1_Ocean", "The Great Sea"),
    new PMTOKScene("map/field/W4G1_Ship", "Boat at Sea"),
    new PMTOKScene("map/field/W4G1_UnderSeaA", "Underwater"),
    new PMTOKScene("map/field/W4G1_DokuroIsland", "Bonehead Island"),
    new PMTOKScene("map/field/W4G1_DokuroFirst", "Bonehead Island (Interior 1)"),
    new PMTOKScene("map/field/W4G1_DokuroSecond", "Bonehead Island (Interior 2)"),
    new PMTOKScene("map/field/W4G1_HeartIsland", "Heart Island"),
    new PMTOKScene("map/field/W4G1_KinokoIsland", "Mushroom Island"),
    new PMTOKScene("map/field/W4G1_KinopioHouse", "Mushroom Island (House)"),
    new PMTOKScene("map/field/W4G1_BasementStair", "Mushroom Island (Basement Stairs)"),
    new PMTOKScene("map/field/W4G1_OrigamiStudio", "Mushroom Island (Origami Studio)"),
    new PMTOKScene("map/field/W4G1_HammerIsland", "Hammer Island"),
    new PMTOKScene("map/field/W4G1_HatenaIsland", "? Island"),
    new PMTOKScene("map/field/W4G1_CloverIsland", "Club Island"),
    new PMTOKScene("map/field/W4G1_MoonIsland", "Full Moon Island"),
    new PMTOKScene("map/field/W4G1_UnderSeaMoonIsland", "Full Moon Island (Underwater)"),
    new PMTOKScene("map/field/W4G1_SpadeIsland", "Spade Island"),
    new PMTOKScene("map/field/W4G1_RingIsland", "Scuffle Island"),
    new PMTOKScene("map/battle/Btl_W4G1_OceanA", "Battle - The Great Sea"),
    "Diamond Island",
    new PMTOKScene("map/field/W4G2_OrbIsland", "Diamond Island"),
    new PMTOKScene("map/field/W4G1_UnderSeaOrb", "Diamond Island (Underwater)"),
    new PMTOKScene("map/field/W4G2_CourageEntrance", "Trial Entrance"),
    new PMTOKScene("map/field/W4G2_CourageLevel1", "Courage Trial"),
    new PMTOKScene("map/field/W4G2_WisdomLevel1", "Wisdom Trial"),
    new PMTOKScene("map/field/W4G2_CourageOrb", "Trial Reward Room"),
    "Ice Vellumental Mountain",
    new PMTOKScene("map/field/W4C2_IceEntrance", "Entrance"),
    new PMTOKScene("map/field/W4C2_JumpStart", "Jump Start"),
    new PMTOKScene("map/field/W4C2_BigJump", "Big Jump"),
    new PMTOKScene("map/field/W4C2_IceSlide", "Ice Slide"),
    new PMTOKScene("map/field/W4C2_PuzzleTutorial", "Slide Puzzle (Tutorial)"),
    new PMTOKScene("map/field/W4C2_PuzzleEasy", "Slide Puzzle (Easy)"),
    new PMTOKScene("map/field/W4C2_PuzzleHard", "Slide Puzzle (Hard)"),
    new PMTOKScene("map/field/W4C2_PuzzleResetA", "Puzzle Reset Room"),
    new PMTOKScene("map/field/W4C2_SpiralStair", "Spiral Staircase"),
    new PMTOKScene("map/field/W4C2_BossArea", "Boss Room"),
    new PMTOKScene("map/battle/Btl_W4C2_IceMountainA", "Battle - Ice Vellumental Mountain"),
    new PMTOKScene("map/battle/Btl_W4C2_IceMountainBossA", "Battle - Ice Vellumental Mountain (Boss)"),
    "Sea Tower",
    new PMTOKScene("map/field/W4C3_OrbTower", "Sea Tower"),
    new PMTOKScene("map/field/W4C3_OutSideA", "Outside (Lower)"),
    new PMTOKScene("map/field/W4C3_OutSideB", "Outside (Upper)"),
    new PMTOKScene("map/field/W4C3_EarthArea", "Earth Room"),
    new PMTOKScene("map/field/W4C3_WaterArea", "Water Room"),
    new PMTOKScene("map/field/W4C3_EarthWater", "Earth/Water Room"),
    new PMTOKScene("map/field/W4C3_FireArea", "Fire Room"),
    new PMTOKScene("map/field/W4C3_FireIce", "Fire/Ice Room"),
    new PMTOKScene("map/field/W4C3_PuzzleReset", "Puzzle Reset Room"),
    new PMTOKScene("map/field/W4C3_FourGod", "Four Vellumentals Room"),
    new PMTOKScene("map/field/W4C3_BossArea", "Top of Sea Tower"),
    new PMTOKScene("map/battle/Btl_W4C3_OrbTowerA", "Battle - Sea Tower"),
    new PMTOKScene("map/battle/Btl_W4C3_OrbTowerBossA", "Battle - Sea Tower (Boss)"),
    "Shangri-Spa",
    new PMTOKScene("map/field/W5G1_SkySpa", "Shangri-Spa"),
    new PMTOKScene("map/field/W5G1_SpaEntrance", "Spa Entrance"),
    new PMTOKScene("map/field/W5G1_SpaRoom", "Spa Room"),
    new PMTOKScene("map/field/W5G1_DokanRoom", "Pipe Room"),
    new PMTOKScene("map/battle/Btl_W5G1_SkySpaA", "Battle - Shangri-Spa"),
    new PMTOKScene("map/battle/Btl_W5G1_SkySpaBossA", "Battle - Shangri-Spa (Boss)"),
    "Spring of Jungle Mist",
    new PMTOKScene("map/field/W5C2_BreakBridge", "Entrance"),
    new PMTOKScene("map/field/W5C2_JungleSpa", "Spring of Jungle Mist"),
    new PMTOKScene("map/field/W5C2_BigTreeFirst", "Big Tree (1st Level)"),
    new PMTOKScene("map/field/W5C2_BigTreeSecond", "Big Tree (2nd Level)"),
    new PMTOKScene("map/field/W5C2_BigTreeThird", "Big Tree (3rd Level)"),
    new PMTOKScene("map/field/W5C2_DeepJungle", "Deep Jungle"),
    new PMTOKScene("map/field/W5C2_DeadEnd", "Dead End 1"),
    new PMTOKScene("map/field/W5C2_DeadEndB", "Dead End 2"),
    new PMTOKScene("map/field/W5C2_LeafMemory", "Leaf Memory Puzzle"),
    new PMTOKScene("map/battle/Btl_W5C2_JungleA", "Battle - Spring of Jungle Mist"),
    "Spring of Rainbows",
    new PMTOKScene("map/field/W5C1_CliffWay", "Cliff Way"),
    new PMTOKScene("map/field/W5C1_QuizRoom", "Quiz Room"),
    new PMTOKScene("map/field/W5C1_RaceQuiz", "Quiz Race"),
    new PMTOKScene("map/field/W5C1_SecretSpa", "Spring of Rainbows"),
    new PMTOKScene("map/field/W5C1_SteamFirst", "Steam Area"),
    new PMTOKScene("map/battle/Btl_W5C1_QuizA", "Battle - Spring of Rainbows"),
    "Bowser's Castle",
    new PMTOKScene("map/field/W5C3_EntranceWay", "Entrance Hallway"),
    new PMTOKScene("map/field/W5C3_MainHall", "Main Room"),
    new PMTOKScene("map/field/W5C3_MetStatue", "Buzzy Beetle Statue Puzzle"),
    new PMTOKScene("map/field/W5C3_BlackHandAreaSide", "Black Hand Hallway"),
    new PMTOKScene("map/field/W5C3_PillarPassage", "Broken Pillars Room"),
    new PMTOKScene("map/field/W5C3_ResidenceFloor", "Guest Rooms"),
    new PMTOKScene("map/field/W5C3_RoomA", "Guest Room (Window Peek)"),
    new PMTOKScene("map/field/W5C3_SavePoint", "Save Room"),
    // new PMTOKScene("map/field/W5C3_Shooting", "Shooting Gallery 1"), // disabled for now, need to figure out dynamic placement of objects, scene setup
    // new PMTOKScene("map/field/W5C3_ShootingDemoAfter", "Shooting Gallery 2"),
    // new PMTOKScene("map/field/W5C3_ShootingDemoBefore", "Shooting Gallery 3"),
    new PMTOKScene("map/field/W5C3_ThroneRoom", "Throne Room"),
    new PMTOKScene("map/field/W5C3_Dockyard", "Dockyard"),
    new PMTOKScene("map/battle/Btl_W5C3_KoopaCastleA", "Battle - Bowser's Castle"),
    new PMTOKScene("map/battle/Btl_W5C3_KoopaCastleBossA", "Battle - Bowser's Castle (Boss 1)"),
    new PMTOKScene("map/battle/Btl_W5C3_KoopaCastleBossB", "Battle - Bowser's Castle (Boss 2)"),
    "Volcano",
    new PMTOKScene("map/field/W6C1_Volcano", "Inside the Volcano"),
    new PMTOKScene("map/field/W6C2_CollapsedWall", "Peach's Castle Broken Wall"),
    new PMTOKScene("map/field/W6C2_CastleGate", "Top of the Volcano (Peach's Castle)"),
    new PMTOKScene("map/field/W6C2_OrigamiCastle", "Top of the Volcano (Origami Castle)"),
    new PMTOKScene("map/battle/Btl_W6C2_OrigamiCastleA", "Battle - Top of the Volcano (Origami Castle)"),
    "Origami Castle",
    new PMTOKScene("map/field/W6C2_EnemyRush", "Entrance Hall"),
    new PMTOKScene("map/field/W6C2_FirstFloor", "First Floor"),
    new PMTOKScene("map/field/W6C2_SecondFloor", "Second Floor"),
    new PMTOKScene("map/field/W6C2_ThirdFloor", "Third Floor"),
    new PMTOKScene("map/field/W6C2_GrowRoom", "Grow Room"),
    new PMTOKScene("map/field/W6C2_LateralLift", "Side Room"),
    new PMTOKScene("map/field/W6C2_PopUpBox", "Pop-Up Box Room"),
    new PMTOKScene("map/field/W6C2_InsideBox", "Pop-Up Box Room (Interior)"),
    new PMTOKScene("map/field/W6C2_StairRoomA", "Stairway 1"),
    new PMTOKScene("map/field/W6C2_StairRoomC", "Stairway 2"),
    new PMTOKScene("map/field/W6C2_ThroneRoom", "Throne Room"),
    new PMTOKScene("map/field/W6C2_LastBossArea", "Final Boss Arena"),
    new PMTOKScene("map/battle/Btl_W6C2_OrigamiCastleB", "Battle - Origami Castle"),
    new PMTOKScene("map/battle/Btl_W6C2_OrigamiCastleBossA", "Battle - Origami Castle (Boss)"),
    "Other",
    new PMTOKScene("map/field/W7C1_KinokoRoomA", "Sensor Lab Office"),
    new PMTOKScene("map/field/W7C1_RadarTutorialA", "Sensor Lab Interior"),
    new PMTOKScene("map/field/W7C2_CafeRoomA", "Cafe Room")
];

export const sceneGroup: SceneGroup = { id, name, sceneDescs };

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTheOrigamiKing/model_config.ts","encoding":"utf8","bytes":22540,"sha256":"a0056646682c93a2a59df4f8646f83b72723aae4532d8731a1af402bc87041de"} -->
~~~~~~~~~~~~text
export interface OrigamiModelConfig {
    shapeWhitelist?: string[];
    shapeBlacklist?: string[];
    materialWhitelist?: string[];
    materialBlacklist?: string[];
    fska?: string;
    fbvs?: string;
    texturePattern?: string;
    shaderParam?: string;
}

const C1 = "C1";
const IDLE1 = "NML_Stand_1";
const IDLE2 = "N_WaitA1";
const PERA_SHAPE = ["Pera01_Shape__Mt_Pera"];

// static fbvs's are cheaper than static fska's, use when fska doesn't do any srt
// see modeldata for materials always ignored like shadows
// bone visibilities are automatic when fska/fbvs is specified and one exists with the same name

// model configs are needed to know which animations to load by default and which shapes or materials to whitelist or blacklist

// common configs grouped by name, checked before the other map
const SHARED_ORIGAMI_MODEL_CONFIGS: Map<OrigamiModelConfig, string[]> = new Map<OrigamiModelConfig, string[]>([
    [{ fska: IDLE2 },
    ["B_GOM", "B_HPC", "B_TAP_Last_new", "B_TAP_new", "B_TAP_Part", "H_BBL", "H_BOM", "H_GBNG", "H_GBNR", "H_GESB",
        "H_GESB_Foot1", "H_HEI", "H_HEID", "H_HEIM", "H_KURG", "H_KURM", "H_MET", "H_METF_Face", "H_MUTG", "H_NOK", "H_NOKG",
        "H_PAT", "H_SNBB", "H_TRS", "O_BDY", "O_BDY_COSA", "O_BDY_COSB", "O_BDY_COSC", "O_BDY_COSD", "O_BDY_COSE", "O_BRSB",
        "O_BRSF", "O_BRSH", "O_BRSI", "O_BRSM", "O_BSA", "O_BSAD", "O_BUL", "O_CBN", "O_CHU", "O_HEI", "O_KBN", "O_KNG",
        "O_KNK", "O_KNP_Butterfly", "O_KNP_Dog", "O_KNP_Dragonfly", "O_KNP_FlowerA", "O_KNP_FlowerB", "O_KNP_Monkey",
        "O_KNP_Prairiedog", "O_KNP_Scarab", "O_KNP_Waterfowl", "O_KUR", "O_KURP", "O_NOK", "O_PCH", "O_PUK", "O_PUK_Fishing",
        "O_TGZ", "OG_ETH", "OG_FIR", "OG_WTR", "O_CHUD", "O_FPAC", "O_GES", "O_GSG", "O_HCN", "O_HEIP", "O_HKN", "O_KNG_Last",
        "O_KNP_Cat", "O_KNP_Excavator", "O_KNP_Lizard", "O_KNP_Rabbit", "O_KNP_Scorpion", "O_KNP_Snake", "O_KNP_Throwingstar",
        "O_KPAM", "O_KRN", "O_KSK", "O_KURB", "O_KURK", "O_MET", "O_METT", "O_MUC", "O_MUCI", "O_PAT", "O_PKF", "O_POO",
        "O_PPK", "O_SMO", "O_SMOM", "O_SNB", "O_TRS", "OG_ICE", "PC_HND", "PC_HND2", "PC_SLD", "PC_SLDP"]],
    [{ shapeWhitelist: PERA_SHAPE, fska: IDLE1, texturePattern: IDLE1 },
    ["P_BOME", "P_CRN", "P_CRP", "P_GBN", "P_HEI", "P_HEISOM", "P_KNP", "P_KNP_Break", "P_KNP_Saisyo", "P_KNP_Shop",
        "P_KNPBT", "P_KNPC", "P_KNPCAP", "P_KNPCK", "P_KNPG", "P_KNPN", "P_KNPOLI", "P_KPA", "P_KUR", "P_KURB", "P_LUG",
        "P_MET", "P_NOK", "P_PCH", "P_PUK", "P_BOM", "P_BOM_Cosplay", "P_BOM_END", "P_BOMG", "P_CRP_END", "P_CRP_Shop",
        "P_FPAC", "P_GES", "P_GES_Fishing", "P_HEIL", "P_HKN", "P_WAN", "P_KNPST", "P_TGZ", "P_PAT", "P_PAT_END", "P_NOKC",
        "P_NOKC_END", "P_NOK_END", "P_MUCL", "P_MUCC", "P_LUG_Kart", "P_LUG_HatLose", "P_LUG_Gear", "P_LIT", "P_KURC",
        "P_KUR_END", "P_KNP_Sumi", "P_KNP_Hole", "P_KNP_HeadBrk", "P_KNP_Head", "P_KNP_END", "P_KNPE", "P_KNPE_END",
        "P_KNPNIN", "P_KNPST_GOM", "P_KNPP", "P_KNPSK", "P_KPA_Crown", "P_KNPASS"]],
    // lots of these should probably be checked again for fbvs instead of fska. Most were checked before fbvs's were parsed
    [{ fska: C1 },
    ["Item_Coin1", "Item_Coin10", "Item_Coin100", "Item_Coin10000", "Item_FireSet", "Item_Flower", "Item_FlowerSuper",
        "Item_Hammer", "Item_HeartLarge", "Item_HeartMiddle", "Item_HeartSmall", "Item_HPMaxUp", "Item_HPMaxUPLarge",
        "Item_HPMaxUPSmall", "Item_Kinoko", "Item_KinokoDoubleSet", "Item_KinokoDry", "Item_KinokoGreat", "Item_KinokoSuper",
        "Item_OrigamiBookEarth", "Item_OrigamiBookFire", "Item_OrigamiBookIce", "Item_OrigamiBookWater", "Item_PaperLarge",
        "Item_PaperMiddle", "Item_PaperSmall", "Item_PaperTank", "Item_Star", "Item_SuperKinokoSet", "Item_Tail", "Item_TailSuper",
        "Mobj_BathPlugA", "Mobj_BlackWaterSurfaceA", "Mobj_BlackWaterSurfaceB", "Mobj_BlackWaterSurfaceC", "Mobj_BlackWaterSurfaceD",
        "Mobj_BlackWaterSurfaceE", "Mobj_BlackWaterSurfaceF", "Mobj_BlackWaterSurfaceG", "Mobj_BlackWaterSurfaceH",
        "Mobj_BlackWaterSurfaceI", "Mobj_BlackWaterSurfaceJ", "Mobj_BlackWaterSurfaceK", "Mobj_BoatWaveA", "Mobj_BoatWaveB",
        "Mobj_CanyonRiverA", "Mobj_CastleFlagA", "Mobj_CeilingFanA", "Mobj_ClockPendulumA", "Mobj_CloverIslandWhitecapsA",
        "Mobj_ClubIsland", "Mobj_CollapseWallTurtleBoss", "Mobj_CollaspeRockA", "Mobj_DokuroIsland", "Mobj_DokuroIslandWhitecapsA",
        "Mobj_FlowerC", "Mobj_GearB", "Mobj_GrassB", "Mobj_HammerIsland", "Mobj_HammerIslandWhitecapsA", "Mobj_HatenaIsland",
        "Mobj_HatenaIslandWhitecapsA", "Mobj_HeartIsland", "Mobj_HeartIslandWhitecapsA", "Mobj_HillPondA", "Mobj_HillRiverA",
        "Mobj_KinokoIsland", "Mobj_KinokoIslandWhitecapsA", "Mobj_KoopaShipWhitecapsA", "Mobj_LanternE", "Mobj_MoonIslandWavcA",
        "Mobj_MoonIslandWhitecapsA", "Mobj_MoonIslandWhitecapsB", "Mobj_NinjaSingboardA", "Mobj_OarWhitecapsA", "Mobj_ObservatoryRiverA",
        "Mobj_OceanFloatA", "Mobj_OceanReefA", "Mobj_OceanReefB", "Mobj_OceanReefC", "Mobj_OceanReefD", "Mobj_OceanReefE",
        "Mobj_OceanReefsA", "Mobj_OceanReefsB", "Mobj_OceanReefsC", "Mobj_OceanReefsD", "Mobj_OceanReefsE", "Mobj_OceanReefsF",
        "Mobj_OceanReefsG", "Mobj_OceanRockA", "Mobj_OceanRockB", "Mobj_OceanRockC", "Mobj_OceanRockD", "Mobj_OceanRockF", "Mobj_OrbTower",
        "Mobj_OrbTowerWhitecapsA", "Mobj_OrigamiCastle", "Mobj_OrigamiPakupaku", "Mobj_PaperTapeLockA", "Mobj_PaperTapeLockB",
        "Mobj_PaperTapeLockC", "Mobj_PaperTapeLockD", "Mobj_PaperTapeLockDesertA", "Mobj_PaperTapeLockE", "Mobj_PaperTapeLockF",
        "Mobj_PaperTapeLockG", "Mobj_PaperTapeLockH", "Mobj_PaperTapeLockI", "Mobj_PaperTapeLockJ", "Mobj_PaperTapeLockMountainA",
        "Mobj_PaperTapeLockMountainB", "Mobj_PaperTapeLockMountainC", "Mobj_PaperTapeLockMountainD", "Mobj_PaperTapeLockMountainE",
        "Mobj_PaperTapeLockN", "Mobj_PaperTapeLockOceanA", "Mobj_PaperTapeLockOceanB", "Mobj_PaperTapeLockOceanC", "Mobj_PaperTapeLockOceanD",
        "Mobj_PaperTapeLockOceanE", "Mobj_PaperTapeLockOceanF", "Mobj_PaperTapeLockOceanG", "Mobj_PaperTapeLockP", "Mobj_PaperTapeLockR",
        "Mobj_PaperTapeLockS", "Mobj_PaperTapeLockT", "Mobj_PaperTapeLockTowerA", "Mobj_PaperTapeLockTowerB", "Mobj_PaperTapeLockTowerC",
        "Mobj_PaperTapeLockTowerD", "Mobj_PaperTapeLockTowerE", "Mobj_PaperTapeLockTowerF", "Mobj_PaperTapeLockU", "Mobj_PaperTapeLockV",
        "Mobj_PaperTapeLockW", "Mobj_PaperTapeLockX", "Mobj_PaperTapeLockZ", "Mobj_PeachShip", "Mobj_PeachShipWhitecapsA",
        "Mobj_PoolFloatWhitecapsA", "Mobj_RideA", "Mobj_RingIsland", "Mobj_RingIslandWhitecapsA", "Mobj_RiverA", "Mobj_RiverB", "Mobj_RiverC",
        "Mobj_RiverD", "Mobj_RiverDriftwoodA", "Mobj_RiverDriftwoodB", "Mobj_RiverWhirlingTidesA", "Mobj_RiverWhirlingTidesB", "Mobj_ShipFlagA",
        "Mobj_SmallShipWhitecapsA", "Mobj_SpadeIsland", "Mobj_SpadeIslandWhitecapsA", "Mobj_TreeA", "Mobj_TreeC", "Mobj_TreeCoconutA",
        "Mobj_TreeCoconutE", "Mobj_TreeConiferA", "Mobj_TreeConiferC", "Mobj_TreeConiferD", "Mobj_TreeJungleA", "Mobj_TreeMapleA", "Mobj_TreeMountainA",
        "Mobj_TreeMountainB", "Mobj_TreeMountainC", "Mobj_VolcanoRockA", "Mobj_WaterFallTurnValveA", "Mobj_WaterFlowingC", "Mobj_WaterFlowingSpaD",
        "Mobj_WaterMillA", "Mobj_WaterPondA", "Mobj_WaterSpaA", "Mobj_WaterSpaD", "Mobj_WaterSpaE", "Mobj_WaterSplashA", "Mobj_WaterSplashB",
        "Mobj_WaterSurfaceA", "Mobj_WaterSurfaceB", "Mobj_WaterSurfaceCastleA", "Mobj_WaterSurfaceHelpKinopioA", "Mobj_WaterSurfaceKoopaCastleA",
        "Mobj_WaterSurfaceMomijiA", "Mobj_WaterSurfaceMomijiB", "Mobj_WaterSurfaceNinjaA", "Mobj_WaterSurfaceParkA",
        "Mobj_WaterSurfaceParkB", "Mobj_WaterSurfaceParkC", "Mobj_WaterSurfacePoolA", "Mobj_WaterSurfacePoolB", "Mobj_WaterSurfaceThirdA",
        "Mobj_WaterSurfaceTownA", "Mobj_WaterSurfaceTownB", "Mobj_WaterSurfaceTownC", "Mobj_WaterSurfaceTownD", "Mobj_WaterSurfaceTownE",
        "Mobj_WaterSurfaceTownF", "Mobj_WaterSurfaceTurnValveA", "Mobj_WaterSurfaceTurnValveB", "Mobj_WaterSurfaceWaterCaveC",
        "Mobj_WaterSurfaceWaterCaveD", "Sobj_CloudA", "Sobj_CloudB", "Sobj_CloudC", "Sobj_CloudE", "Sobj_CloudF", "Sobj_CloudI", "Sobj_CloudO",
        "Sobj_CloudShadowA", "Sobj_CloudShadowB", "Sobj_CloudShadowD", "Sobj_CloudR", "Sobj_CloudU", "Sobj_CloudV", "Sobj_CloudW", "Sobj_CloudX",
        "Sobj_CloudJ", "Sobj_CloudZ", "Sobj_FireBlackWaterA", "Sobj_FireBlackWaterB", "Sobj_FireBlackWaterC", "Sobj_FireBlackWaterD",
        "Sobj_FireBlackWaterE", "Sobj_SandStormA", "Sobj_SandStormB", "Sobj_SandStormC", "Sobj_SandStormD", "Sobj_ShootingCloudA", "Sobj_ShootingCloudB",
        "Sobj_StormWindA", "Sobj_TreeConiferB", "Mobj_PelmanismLeaf", "Mobj_TheaterCurtainA", "Mobj_CactusE", "Mobj_CactusA", "Mobj_CactusB",
        "Mobj_CactusC", "Mobj_CactusD"]]
]);

const ORIGAMI_MODEL_CONFIGS: Map<string, OrigamiModelConfig> = new Map<string, OrigamiModelConfig>([
    // boss origamis
    ["B_PEN", { fska: "N_Close_WaitA1" }],
    ["B_PENP", { materialBlacklist: ["Mt_Decal1"] }],
    ["B_SCS_new", { fska: "N_WaitB1" }],
    ["B_STP_new", { fska: "N_WaitB1" }],
    // paper maches
    ["H_GESB_Foot2", { fska: "N_WaitB1" }],
    ["H_HEIMM", { fska: "E_WaitA1" }],
    ["H_KUR", { fska: "N_StandA1" }],
    ["H_PKF", { fska: "N_WaitB1" }],
    ["H_WAN", { fska: "N_RunA1" }],
    // mobjs/aobjs
    ["Mobj_AccordionWallA", { materialBlacklist: ["Mt_Shade"] }],
    ["Mobj_BarrelA", { shapeWhitelist: ["Wood1__Mt_Wood", "Wire1__Mt_Wire", "Metal1__Mt_Metal"] }],
    ["Mobj_BarrelKNP", { shapeWhitelist: ["EdgeA__Mt_Edge", "Metal1__Mt_Metal", "Wood1__Mt_Wood"] }],
    ["Mobj_BlockHatena", { fbvs: C1, texturePattern: C1 }],
    ["Mobj_BlockHatenaOrigami", { fska: "C2" }],
    ["Mobj_BlockPow", { shapeWhitelist: ["BlockL__Mt_PowBlock"] }],
    ["Mobj_BlockRenga", { fbvs: C1 }],
    ["Mobj_BlockSave", { fbvs: C1, texturePattern: "Color", shaderParam: "Color" }],
    ["Mobj_BlockTomeiHatena", { fbvs: "C2", texturePattern: "C2" }],
    ["Mobj_BoatA", { shapeWhitelist: ["Boat__Mt_Boat"] }],
    ["Mobj_ChestnutBur", { fbvs: C1 }],
    ["Mobj_CoffinA", { shapeBlacklist: ["MarkG__Mt_OrnamentGold", "MarkA__Mt_OrnamentGold", "MarkB__Mt_OrnamentGold", "MarkC__Mt_OrnamentGold", "MarkD__Mt_OrnamentGold", "MarkE__Mt_OrnamentGold"] }],
    ["Mobj_CollapseWallFooting", { fska: "C2" }],
    ["Mobj_ElevatorDoorA", { fbvs: C1 }],
    ["Mobj_FallenLeavesA", { fbvs: C1 }],
    ["Mobj_FenceC", { fbvs: C1 }],
    ["Mobj_FloatingPierA", { shapeWhitelist: ["FloatingPierA1__Mt_FloatingPierA"], fska: "C4" }],
    ["Mobj_GearC", { fska: "C2" }],
    ["Mobj_GrassC", { fbvs: C1 }],
    ["Mobj_GrassF", { shapeWhitelist: ["Grass__Mt_Grass"] }],
    ["Mobj_GrassH", { fbvs: C1 }],
    ["Mobj_HangRope", { fska: "C2_End_C1" }],
    ["Mobj_HugeRockA", { materialWhitelist: ["Mt_HugeRockA"], shapeWhitelist: ["Rock__Mt_HugeRockA"] }],
    ["Mobj_IceRockA", { shapeWhitelist: ["IceRock__Mt_Main_Albedo_Blue", "WireBase__Mt_Wire"] }],
    ["Mobj_IndoorPlantB", { fbvs: C1 }],
    ["Mobj_KingSealA1", { fbvs: C1 }],
    ["Mobj_KingSealB7", { fbvs: C1 }],
    ["Mobj_KingSealB8", { fbvs: C1 }],
    ["Mobj_KingSealC1", { fbvs: C1 }],
    ["Mobj_KingSealC2", { fbvs: C1 }],
    ["Mobj_KingSealC3", { fbvs: C1 }],
    ["Mobj_KingSealC4", { fbvs: C1 }],
    ["Mobj_KingSealC6", { fbvs: C1 }],
    ["Mobj_KingSealC7", { fbvs: C1 }],
    ["Mobj_KingSealC8", { fbvs: C1 }],
    ["Mobj_KingSealC9", { fbvs: C1 }],
    ["Mobj_KingSealC10", { fbvs: C1 }],
    ["Mobj_KingSealF1", { fbvs: C1 }],
    ["Mobj_KingSealF2", { fbvs: C1 }],
    ["Mobj_KingSealF3", { fbvs: C1 }],
    ["Mobj_KinopioStatueA", { shapeBlacklist: ["BaseB__Mt_Statue"], fbvs: C1 }],
    ["Mobj_LabMachineA", { fska: "C2" }],
    ["Mobj_LanternD", { materialBlacklist: ["Mt_Shasow"], fska: C1 }],
    ["Mobj_LavaFallA", { fska: C1, shaderParam: C1 }],
    ["Mobj_LavaFallB", { fska: C1, shaderParam: C1 }],
    ["Mobj_LavaFallC", { fska: C1, shaderParam: C1 }],
    ["Mobj_LavaFallD", { fska: C1, shaderParam: C1 }],
    ["Mobj_MirrorBallA", { fska: "C2" }],
    ["Mobj_MoonIsland", { fska: "C2" }],
    ["Mobj_ParasolA", { materialBlacklist: ["Mt_ParasolClose"] }],
    ["Mobj_PotA", { fbvs: C1 }],
    ["Mobj_RiverFallingRocksA", { fska: "C2" }],
    ["Mobj_RockA", { shapeWhitelist: ["PaperAlpha__Mt_RockA", "Wire__Mt_Wire"] }],
    ["Mobj_RockB", { shapeWhitelist: ["Paper__Mt_Rock", "Wire__Mt_Wire"] }],
    ["Mobj_RockC", { shapeWhitelist: ["PaperStatic__Mt_RockC", "WireStatic__Mt_Wire"] }],
    ["Mobj_RubbleA", { fbvs: C1 }],
    ["Mobj_SetWindmill", { fska: "C1_Rotate" }],
    ["Mobj_StallObjectA", { shapeWhitelist: ["Box__Mt_Box"] }],
    ["Mobj_StatueA", { fbvs: C1 }],
    ["Mobj_StatueB", { fbvs: C1 }],
    ["Mobj_StatueBody", { fbvs: C1 }],
    ["Mobj_StretchPassageA", { fska: C1, texturePattern: C1 }],
    ["Mobj_ThirdFloor", { fska: "C2" }],
    ["Mobj_TreeDeku", { fbvs: "C2" }],
    ["Mobj_TreeGirlA", { fska: "N_WaitB1" }],
    ["Mobj_TreePelmanismA", { fska: "C2" }],
    ["Mobj_TurtleStatueA", { fbvs: C1 }],
    ["Mobj_WaterBottleA", { fska: "C4", shaderParam: "C4" }],
    ["Mobj_WaterCaveBoxA", { fbvs: C1 }],
    ["Mobj_WaterCaveTurbineA", { fska: "C2" }],
    ["Mobj_WaterCaveTurbineC", { fska: "C1_Rotation_L1" }],
    ["Mobj_WaterCaveTurbineD", { fska: "C1_Rotation" }],
    ["Mobj_WaterFlowingA", { fska: "C2_Flowing" }],
    ["Mobj_WaterFlowingB", { fska: "C2" }],
    ["Mobj_WaterFlowingE", { fska: "C2" }],
    ["Mobj_WaterFlowingJungleB", { fska: C1, shaderParam: C1 }],
    ["Mobj_WaterFlowingPuzzleA", { fska: "C2" }],
    ["Mobj_WaterFlowingPuzzleB", { fska: "C2" }],
    ["Mobj_WaterFlowingSpaA", { fska: "C2", shaderParam: "C2" }],
    ["Mobj_WaterFlowingSpaB", { fska: C1, shaderParam: C1 }],
    ["Mobj_WaterIceMapA", { materialBlacklist: ["Mt_WaterIceMapA"] }], // hide entire model for now
    ["Mobj_WaterSpaC", { fska: "C3" }],
    ["Mobj_WaterSplashC", { fska: C1, shaderParam: C1 }],
    ["Mobj_WaterSplashD", { fska: "C2" }],
    ["Mobj_WaterSplashE", { fska: "C5" }],
    ["Mobj_WaterSplashF", { fska: "C2" }],
    ["Mobj_WaterSplashRippleA", { fska: "C1_Flow_C2" }],
    ["Mobj_WaterSurfacePoolC", { fska: "C2" }],
    ["Mobj_WaterSurfaceWaterCaveA", { fska: "C2" }],
    ["Mobj_WaterSurfaceWaterCaveB", { fska: "C4" }],
    ["Mobj_WoodBoxA", { fbvs: C1 }],
    ["Mobj_WoodBoxAWaterWay", { materialBlacklist: ["Mt_BG"], fbvs: C1 }],
    ["Mobj_WoodBoxB", { fbvs: C1 }],
    ["Mojb_PotB", { fbvs: C1 }],
    ["Mobj_JapanesePalasolA", { fbvs: "C2" }],
    // origamis
    ["O_BDY_Doll", { fbvs: IDLE2 }],
    ["O_BDY_HMR", { fbvs: IDLE2 }],
    ["O_GBN", { materialBlacklist: ["Mt_GBN_W"], fska: IDLE2 }],
    ["O_GBNI", { materialBlacklist: ["Mt_GBNI_W"], fska: IDLE2 }],
    ["O_GBNR", { materialBlacklist: ["Mt_GBNR_W"], fska: IDLE2 }],
    ["O_KNG_Damage", { fska: "W_TalkA1" }],
    ["O_KNG_Doll", { fbvs: IDLE2 }],
    ["O_KNP_Bonsai", { fska: "N_ActionA1" }],
    ["O_KNP_Cactus", { fska: "N_ActionA1" }],
    ["O_KNP_Chestnut", { fska: "N_ActionA1" }],
    ["O_KNP_Fall", { fska: "N_ActionA1" }],
    ["O_KNP_FishA", { fska: "N_WalkA1" }],
    ["O_KNP_FishB", { fska: "N_WalkA1" }],
    ["O_KNP_FishC", { fska: "N_WalkA1" }],
    ["O_KNP_Flag", { fska: "N_WindA1" }],
    ["O_KNP_Heart", { fska: "N_ActionA1" }],
    ["O_KNP_Locust", { fska: "N_WalkA1" }],
    ["O_KNP_Maple", { fska: "N_MoveA1" }],
    ["O_KNP_Mushroom", { fska: "N_ActionA1" }],
    ["O_KNP_Semi", { fska: "N_WalkA1" }],
    ["O_KNP_Signboard", { fska: "N_ActionA1" }],
    ["O_KNP_Skull", { fska: "N_ActionA1" }],
    ["O_KNP_Tower", { fska: "N_ActionA1" }],
    ["O_KNP_Tyouchin", { fska: "N_ActionA1" }],
    ["O_KNP_Vase", { fska: "N_ActionA1" }],
    ["O_PUK_Ball", { fska: "N_SwimA1" }],
    ["O_PKFP", { fska: "N_WaitB1" }],
    // 2d paper npcs
    ["P_BRSH", { materialBlacklist: ["Mt_HimPera"], shapeWhitelist: PERA_SHAPE, fska: IDLE1, texturePattern: IDLE1 }],
    ["P_BRSM", { materialBlacklist: ["Mt_HmrPera"], shapeWhitelist: PERA_SHAPE, fska: IDLE1, texturePattern: IDLE1 }],
    ["P_CRN_END", { shapeWhitelist: PERA_SHAPE, fska: "HPY_Walk_2", texturePattern: "HPY_Walk_2" }],
    ["P_CRP_Roll", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_CRN_Shop_END", { shapeWhitelist: PERA_SHAPE, fska: "NML_Talk_1", texturePattern: "NML_Talk_1" }],
    ["P_DSN", { fska: "NML_Stand_4", texturePattern: "NML_Stand_4" }],
    ["P_GBN_END", { shapeWhitelist: PERA_SHAPE, fska: "NML_Talk_1", texturePattern: "NML_Talk_1" }],
    ["P_GES_E", { fbvs: IDLE1, texturePattern: IDLE1 }],
    ["P_GES_E", { fska: "Cover_On_1", texturePattern: "Cover_On_1" }],
    ["P_KMK", { materialBlacklist: ["Mt_Decal"], shapeWhitelist: PERA_SHAPE, fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KMK_Division", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KMK_END", { shapeWhitelist: PERA_SHAPE, fska: "CLN_Clean_2", texturePattern: "CLN_Clean_2" }],
    ["P_KNP_Accordion", { fska: "NML_Stand_2", texturePattern: "NML_Stand_2" }],
    ["P_KNP_Ball", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Break", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Bundle", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Bundle2", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Bundle3", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Crew", { fska: "NML_Salute_2", texturePattern: "NML_Salute_2" }],
    ["P_KNP_Cylinder", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Dance", { shapeWhitelist: PERA_SHAPE, fska: "Dance_Disco_1", texturePattern: "Dance_Disco_1" }],
    ["P_KNP_Dead", { shapeWhitelist: PERA_SHAPE, fska: "Dead_Normal_1A", texturePattern: "Dead_Normal_1A" }],
    ["P_KNP_E", { shapeWhitelist: PERA_SHAPE, fska: "NML_Walk_1", texturePattern: "NML_Walk_1" }],
    ["P_KNP_Eat", { shapeWhitelist: PERA_SHAPE, fska: "Eat_Stand_1", texturePattern: "Eat_Stand_1" }],
    ["P_KNP_Factory", { shapeWhitelist: PERA_SHAPE, fska: "EVT_Command_1A", texturePattern: "EVT_Command_1A" }],
    ["P_KNP_Fold", { shapeWhitelist: PERA_SHAPE, fska: "NML_Fold_1", texturePattern: "NML_Fold_1" }],
    ["P_KNP_Foldbox", { fbvs: "NML_Open", texturePattern: "NML_Open" }],
    ["P_KNP_Hide", { fska: "Bury_Stand_1", texturePattern: "Bury_Stand_1" }],
    ["P_KNP_Hole_Dance", { shapeWhitelist: PERA_SHAPE, fska: "Dance_Stand_1", texturePattern: "Dance_Stand_1" }],
    ["P_KNP_HoleHead", { shapeWhitelist: PERA_SHAPE, fska: "NML_Struggle_1", texturePattern: "NML_Struggle_1" }],
    ["P_KNP_HoleBundle", { fska: "NML_Stand_1_1", texturePattern: "NML_Stand_1_1" }],
    ["P_KNP_Keijiban", { fska: "NML_StopA1", texturePattern: "NML_StopA1" }],
    ["P_KNP_L", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_LL", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Mado", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Maki", { shapeWhitelist: PERA_SHAPE, fska: "WRY_Stand_1", texturePattern: "WRY_Stand_1" }],
    ["P_KNP_News", { shapeWhitelist: PERA_SHAPE, fska: "NewsSit_Stand_1", texturePattern: "NewsSit_Stand_1" }],
    ["P_KNP_Paste", { shapeWhitelist: PERA_SHAPE, fska: "Paste_On_1", texturePattern: "Paste_On_1" }],
    ["P_KNP_Roll", { shapeWhitelist: PERA_SHAPE, fska: "Serious_Stand_1", texturePattern: "Serious_Stand_1" }],
    ["P_KNP_Roll", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Tegami", { fbvs: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Telescope", { fbvs: IDLE1, texturePattern: IDLE1 }],
    ["P_KNP_Town", { shapeWhitelist: PERA_SHAPE, fska: "Gallery_Stand_1", texturePattern: "Gallery_Stand_1" }],
    ["P_KNP_Unique", { shapeWhitelist: PERA_SHAPE, fska: "HAT_Stand_1", texturePattern: "HAT_Stand_1" }],
    ["P_KPA_END", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KPAJ", { materialBlacklist: ["Mt_Decal"], shapeWhitelist: PERA_SHAPE, fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KPAJ_END", { shapeWhitelist: PERA_SHAPE, fska: "END_Rantan_1", texturePattern: "END_Rantan_1" }],
    ["P_KPAO", { materialBlacklist: ["Mt_decal"], fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KRN", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_KRN_END", { fska: "EVT_Juggling_1", texturePattern: "EVT_Juggling_1" }],
    ["P_KURC_END", { shapeWhitelist: PERA_SHAPE, fska: "NML_Walk_1", texturePattern: "NML_Walk_1" }],
    ["P_MARF", { shapeWhitelist: PERA_SHAPE, fska: "FIR_Stand_1", texturePattern: "FIR_Stand_1" }],
    ["P_MARI", { shapeWhitelist: PERA_SHAPE, fska: "ICE_Stand_1", texturePattern: "ICE_Stand_1" }],
    ["P_MARS", { shapeWhitelist: PERA_SHAPE, fska: "SPO_Stand_1", texturePattern: "SPO_Stand_1" }],
    ["P_MART", { shapeWhitelist: PERA_SHAPE, fska: "TGE_Stand_1", texturePattern: "TGE_Stand_1" }],
    ["P_MUC", { materialBlacklist: ["Mt_Pera1", "Mt_Pera2"], fska: IDLE1, texturePattern: IDLE1 }],
    ["P_MUC_Big", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_MUC_END", { materialBlacklist: ["Mt_Pera1", "Mt_Pera2"], fska: IDLE1, texturePattern: IDLE1 }],
    ["P_MUC_Shop", { materialBlacklist: ["Mt_Pera1", "Mt_Pera2"], fska: IDLE1, texturePattern: IDLE1 }],
    ["P_MUC_Shop_END", { fska: "NML_Talk_1", texturePattern: "NML_Talk_1" }],
    ["P_POO", { shapeWhitelist: PERA_SHAPE, fska: "PNC_Stand_1", texturePattern: "PNC_Stand_1" }],
    ["P_PUK_E", { fska: "NML_Graspswim_1", texturePattern: "NML_Graspswim_1" }],
    ["P_PUK_Fishing", { fska: IDLE1, texturePattern: IDLE1 }],
    ["P_WAN_END", { shapeWhitelist: PERA_SHAPE, fska: "Head_Stand_1", texturePattern: "Head_Stand_1" }],
    // sobjs
    ["Sobj_BlackWaterBubbleA", { fska: "C1_Expand" }],
    ["Sobj_BlackWaterBubbleB", { fska: "C1_Expand" }],
    ["Sobj_CloudQ", { fbvs: "C4" }],
    ["Sobj_GondolaSceneryA", { fska: "C5" }],
    ["Sobj_WaterfallA", { fska: C1, shaderParam: "C1" }],
    // level models (how many ways can they misspell "shadow"???)
    ["W1G1_KartRoad", { fbvs: C1 }],
    ["W3G2_Desert_0001", { texturePattern: C1, fbvs: C1 }],
    ["W3G2_Desert_0002", { texturePattern: "C2", fbvs: "C2" }],
    ["W3C3_FireJump", { materialBlacklist: ["Mt_Sdw"] }],
    ["W3G3_HouseA", { materialBlacklist: ["Mt_Sahdow"] }],
    ["W3G3_HouseB", { materialBlacklist: ["Mt_Sahdow"] }],
    ["W4C1_GessoArea", { materialBlacklist: ["Mt_Mask"] }],
    ["W4C1_StoreRoom", { shapeBlacklist: ["PipeFlameB__Mt_Pipe"] }],
    ["W6C2_PopUpBox", { materialBlacklist: ["Mt_Shasow"] }],
]);

export function getOrigamiModelConfig(id: string): OrigamiModelConfig | undefined {
    for (const [k, v] of SHARED_ORIGAMI_MODEL_CONFIGS.entries()) {
        if (v.includes(id)) {
            return k;
        }
    }
    return ORIGAMI_MODEL_CONFIGS.get(id);
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTheOrigamiKing/render_data.ts","encoding":"utf8","bytes":23404,"sha256":"0c19fd9e82788fb33908e3ed9fd9510aa2e16f1cf266fd3e3c94b31f3d625b2b"} -->
~~~~~~~~~~~~text
import { mat4 } from "gl-matrix";
import { FVTX, FVTX_VertexAttribute, FVTX_VertexBuffer, FSHP_Mesh, FSHP, FRES, FSKL, FSKA, FBVS, FMAA, FMAT } from "../fres_nx/bfres";
import { AttributeFormat, getChannelFormat, getTypeFormat, IndexFormat } from "../fres_nx/nngfx_enum";
import { createBufferFromData, createBufferFromSlice } from "../gfx/helpers/BufferHelpers";
import { GfxVertexAttributeDescriptor, GfxInputLayoutBufferDescriptor, GfxVertexBufferDescriptor, GfxDevice, GfxVertexBufferFrequency, GfxBufferUsage, GfxBufferFrequencyHint, GfxIndexBufferDescriptor } from "../gfx/platform/GfxPlatform";
import { GfxFormat } from "../gfx/platform/GfxPlatformFormat";
import { GfxInputLayout, GfxBuffer } from "../gfx/platform/GfxPlatformImpl";
import { GfxRenderCache } from "../gfx/render/GfxRenderCache";
import { OrigamiModelConfig } from "./model_config";
import { computeModelMatrixSRT } from "../MathHelpers";
import { AABB } from "../Geometry";
import { Destroyable } from "../SceneBase";

// Adapated code from MK8D/Odyessy for lots of the rendering and NX translation, and TMSFE for some of the animations. Switch Toolbox was a big help too

interface ConvertedVertexAttribute {
    format: GfxFormat;
    data: ArrayBufferLike;
    stride: number;
}

function translateVertexAttributeFormat(attributeFormat: AttributeFormat): GfxFormat {
    switch (attributeFormat) {
        case AttributeFormat._8_Uint:
            return GfxFormat.U8_R;
        case AttributeFormat._8_Unorm:
            return GfxFormat.U8_R_NORM;
        case AttributeFormat._8_8_Uint:
            return GfxFormat.U8_RG;
        case AttributeFormat._8_8_Unorm:
            return GfxFormat.U8_RG_NORM;
        case AttributeFormat._8_8_Snorm:
            return GfxFormat.S8_RG_NORM;
        case AttributeFormat._16_Uint:
            return GfxFormat.U16_R;
        case AttributeFormat._8_8_8_8_Unorm:
            return GfxFormat.U8_RGBA_NORM;
        case AttributeFormat._8_8_8_8_Snorm:
            return GfxFormat.S8_RGBA_NORM;
        case AttributeFormat._8_8_8_8_Uint:
            return GfxFormat.U8_RGBA;
        case AttributeFormat._10_10_10_2_Snorm:
            return GfxFormat.S8_RGBA_NORM;
        case AttributeFormat._16_16_Unorm:
            return GfxFormat.U16_RG_NORM;
        case AttributeFormat._16_16_Snorm:
            return GfxFormat.S16_RG_NORM;
        case AttributeFormat._16_16_Uint:
            return GfxFormat.U16_RG;
        case AttributeFormat._16_16_Float:
            return GfxFormat.F16_RG;
        case AttributeFormat._16_16_16_16_Uint:
            return GfxFormat.U16_RGBA;
        case AttributeFormat._16_16_16_16_Float:
            return GfxFormat.F16_RGBA;
        case AttributeFormat._32_32_Float:
            return GfxFormat.F32_RG;
        case AttributeFormat._32_32_32_Float:
            return GfxFormat.F32_RGB;
        case AttributeFormat._32_32_32_32_Float:
            return GfxFormat.F32_RGBA;
        default:
            throw `Unknown attribute format ${attributeFormat} (${getChannelFormat(attributeFormat)}, ${getTypeFormat(attributeFormat)})`;
    }
}

function translateIndexFormat(indexFormat: IndexFormat): GfxFormat {
    switch (indexFormat) {
        case IndexFormat.Uint8:
            return GfxFormat.U8_R;
        case IndexFormat.Uint16:
            return GfxFormat.U16_R;
        case IndexFormat.Uint32:
            return GfxFormat.U32_R;
        default:
            throw `Unknown index format ${indexFormat}`;
    }
}

/**
 * Processed FVTX for _Paper Mario: The Origami King_
 */
export class OrigamiVertexData implements Destroyable {
    public attributeDescriptors: GfxVertexAttributeDescriptor[] = [];
    public inputLayoutDescriptors: (GfxInputLayoutBufferDescriptor | null)[] = [];
    public bufferDescriptors: GfxVertexBufferDescriptor[] = [];
    public rawAttributes: FVTX_VertexAttribute[] = [];

    constructor(device: GfxDevice, public fvtx: FVTX) {
        this.rawAttributes = fvtx.vertexAttributes;
        let nextBufferIndex = fvtx.vertexBuffers.length;
        for (let i = 0; i < fvtx.vertexAttributes.length; i++) {
            const attribute = fvtx.vertexAttributes[i];
            const bufferIndex = attribute.bufferIndex;
            if (this.inputLayoutDescriptors[bufferIndex] === undefined) {
                this.inputLayoutDescriptors[bufferIndex] = null;
            }
            const buffer = fvtx.vertexBuffers[bufferIndex];
            const convertedAttribute = this.convertAttribute(attribute, buffer);
            if (convertedAttribute !== null) {
                const attribBufferIndex = nextBufferIndex++;
                this.attributeDescriptors.push({
                    location: i,
                    format: convertedAttribute.format,
                    bufferIndex: attribBufferIndex,
                    bufferByteOffset: 0
                });
                this.inputLayoutDescriptors[attribBufferIndex] = { byteStride: convertedAttribute.stride, frequency: GfxVertexBufferFrequency.PerVertex };
                const gfxBuffer = createBufferFromData(device, GfxBufferUsage.Vertex, GfxBufferFrequencyHint.Static, convertedAttribute.data);
                this.bufferDescriptors[attribBufferIndex] = { buffer: gfxBuffer };
            } else {
                this.attributeDescriptors.push({
                    location: i,
                    format: translateVertexAttributeFormat(attribute.format),
                    bufferIndex: bufferIndex,
                    bufferByteOffset: attribute.offset
                });
                if (!this.bufferDescriptors[bufferIndex]) {
                    const gfxBuffer = createBufferFromSlice(device, GfxBufferUsage.Vertex, GfxBufferFrequencyHint.Static, buffer.data);
                    this.inputLayoutDescriptors[bufferIndex] = { byteStride: buffer.stride, frequency: GfxVertexBufferFrequency.PerVertex };
                    this.bufferDescriptors[bufferIndex] = { buffer: gfxBuffer };
                }
            }
        }
    }

    private convertAttribute(attribute: FVTX_VertexAttribute, buffer: FVTX_VertexBuffer): ConvertedVertexAttribute | null {
        switch (attribute.format) {
            case AttributeFormat._10_10_10_2_Snorm:
                return this.convertAttribute_10_10_10_2_Snorm(attribute, buffer);
            default:
                return null;
        }
    }

    private convertAttribute_10_10_10_2_Snorm(attribute: FVTX_VertexAttribute, buffer: FVTX_VertexBuffer): ConvertedVertexAttribute {
        function signExtend10(n: number): number {
            return (n << 22) >> 22;
        }
        const numElements = buffer.data.byteLength / buffer.stride;
        const out = new Int16Array(numElements * 4);
        const stride = out.BYTES_PER_ELEMENT * 4;
        let d = 0;
        let offs = attribute.offset;
        const view = buffer.data.createDataView();
        for (let i = 0; i < numElements; i++) {
            const n = view.getUint32(offs, true);
            out[d++] = signExtend10((n >>> 0) & 0x3FF) << 4;
            out[d++] = signExtend10((n >>> 10) & 0x3FF) << 4;
            out[d++] = signExtend10((n >>> 20) & 0x3FF) << 4;
            out[d++] = ((n >>> 30) & 3) << 14;
            offs += buffer.stride;
        }
        return { format: GfxFormat.S16_RGBA_NORM, data: out.buffer, stride };
    }

    public destroy(device: GfxDevice): void {
        for (const bd of this.bufferDescriptors) {
            if (bd) {
                device.destroyBuffer(bd.buffer);
            }
        }
    }
}

/**
 * Processed FSHP mesh for _Paper Mario: The Origami King_
 */
export class OrigamiMeshData implements Destroyable {
    public vertexBufferDescriptors: GfxVertexBufferDescriptor[];
    public indexBufferDescriptor: GfxIndexBufferDescriptor;
    public indexGfxBuffer: GfxBuffer;
    public inputLayout: GfxInputLayout;

    constructor(cache: GfxRenderCache, public mesh: FSHP_Mesh, vertexData: OrigamiVertexData) {
        const indexBufferFormat = translateIndexFormat(mesh.indexFormat);
        this.inputLayout = cache.createInputLayout({
            indexBufferFormat,
            vertexAttributeDescriptors: vertexData.attributeDescriptors,
            vertexBufferDescriptors: vertexData.inputLayoutDescriptors,
        });
        this.vertexBufferDescriptors = vertexData.bufferDescriptors;
        this.indexGfxBuffer = createBufferFromSlice(cache.device, GfxBufferUsage.Index, GfxBufferFrequencyHint.Static, mesh.indexBufferData);
        this.indexBufferDescriptor = { buffer: this.indexGfxBuffer };
    }

    public destroy(device: GfxDevice): void {
        device.destroyBuffer(this.indexGfxBuffer);
    }
}

/**
 * Processed FSHP for _Paper Mario: The Origami King_
 */
export class OrigamiShapeData implements Destroyable {
    public meshData: OrigamiMeshData;
    public boneMatrixLength: number;
    public visible: boolean = true;
    public vertexSkinWeightCount;

    constructor(cache: GfxRenderCache, public shape: FSHP, public vertexData: OrigamiVertexData, skeleton: FSKL) {
        this.meshData = new OrigamiMeshData(cache, shape.mesh[0], vertexData);
        this.boneMatrixLength = 1;
        if (shape.vertexSkinWeightCount > 0) {
            this.boneMatrixLength = skeleton.smoothRigidIndices.length;
        }
        this.vertexSkinWeightCount = shape.vertexSkinWeightCount;
    }

    public destroy(device: GfxDevice): void {
        this.vertexData.destroy(device);
        this.meshData.destroy(device);
    }
}

/**
 * Processed FMDL for _Paper Mario: The Origami King_
 */
export class OrigamiModelData implements Destroyable {
    public name: string;
    public bbox: AABB = new AABB();
    public skeletonAnimation: FSKA | undefined;
    public boneVisibilityAnimation: FBVS | undefined;
    public texturePatternAnimation: FMAA | undefined;
    public shaderParamAnimation: FMAA | undefined;
    public shapeData: OrigamiShapeData[] = [];
    public skeleton: FSKL;
    public materials: (FMAT | null)[] = [];
    public smoothRigidMatrices: mat4[] = [];
    public animatedBoneIndicies: number[] = [];
    public boneVisibility: Map<number, boolean> = new Map();
    public boneVisibilityFrames: Map<number, Map<number, boolean>> = new Map();
    public baseBoneVisibility: Map<number, boolean> = new Map();
    public texturePatternFrames: Map<number, Map<number, Map<number, string>>> = new Map();
    public texturePatternValidFrameNumbers: number[] = [];
    public texturePatternSetFirstFrame: boolean = false;
    public shaderParamFrames: Map<number, Map<number, Map<number, number[]>>> = new Map();

    constructor(cache: GfxRenderCache, bfres: FRES, public config: OrigamiModelConfig | undefined) {
        const model = bfres.fmdl[0];
        this.name = model.name;
        this.skeleton = model.fskl;

        // set fska
        if (this.config && this.config.fska) {
            this.skeletonAnimation = bfres.fska.find(a => a.name === this.config!.fska);
            if (!this.skeletonAnimation) {
                console.warn("Could not find skeleton animation", this.config.fska, "in", model.name);
            } else {
                this.animatedBoneIndicies = Array(this.skeleton.bones.length);
                for (let i = 0; i < this.skeleton.bones.length; i++) {
                    this.animatedBoneIndicies[i] = this.skeletonAnimation.boneAnimations.findIndex((f) => f.name === this.skeleton.bones[i].name);
                }
            }
        }
        this.computeSmoothRigidMatrices();

        // set fbvs, match name with fska/fbvs/tpa if not set in config
        if (this.config && (this.config.fska || this.config.fbvs || this.config.texturePattern)) {
            const searchName = this.config.fbvs ? this.config.fbvs : (this.config.fska ? this.config.fska : this.config.texturePattern);
            if (searchName) {
                this.boneVisibilityAnimation = bfres.fbvs.find(v => v.name === searchName);
            }

            if (this.boneVisibilityAnimation) {
                const boneNames = this.boneVisibilityAnimation.boneNames;
                // boneNames and baseValues are assumed to have equal length
                for (let i = 0; i < boneNames.length; i++) {
                    const globalBoneIndex = this.skeleton.bones.findIndex(b => b.name === boneNames[i]);
                    if (globalBoneIndex >= 0) {
                        this.baseBoneVisibility.set(globalBoneIndex, this.boneVisibilityAnimation.baseValues[i]);
                    }
                }

                for (const curve of this.boneVisibilityAnimation.curves) {
                    let keyIndex = 0;
                    const keyStepBooleans = Array(curve.keys.length);
                    for (let i = 0; i < curve.keys.length; i++) {
                        if (curve.keys.length <= keyIndex) {
                            break;
                        }
                        let value = curve.keys[i][0];
                        for (let j = 0; j < 32; j++) {
                            if (curve.keys.length <= keyIndex) {
                                break;
                            }
                            const set = (value & 1) !== 0;
                            value >>= 1;
                            keyStepBooleans[keyIndex] = set;
                            keyIndex++;
                        }
                    }
                    const boneName = this.boneVisibilityAnimation.boneNames[curve.targetOffset];
                    const globalBoneIndex = this.skeleton.bones.findIndex(b => b.name === boneName);
                    for (let i = 0; i < curve.frames.length; i++) {
                        const frame = this.boneVisibilityFrames.get(curve.frames[i]);
                        const visibility = frame ? frame : new Map<number, boolean>();
                        visibility.set(globalBoneIndex, keyStepBooleans[i]);
                        if (!frame) {
                            this.boneVisibilityFrames.set(curve.frames[i], visibility);
                        }
                    }
                }

                if (this.boneVisibilityAnimation.curves.length > 0) {
                    this.boneVisibility = this.boneVisibilityFrames.get(0)!;
                }
            } else if (this.config.fbvs) {
                // don't warn if tried to find matching fska name, sometimes there isn't one
                console.warn("Could not find bone visibility animation", this.config.fbvs, "in", model.name);
            }
        }

        // set tpa
        if (this.config && this.config.texturePattern) {
            this.texturePatternAnimation = bfres.fmaa.find(a => a.name === this.config?.texturePattern);
            if (!this.texturePatternAnimation) {
                console.warn("Could not find texture pattern animation", this.config.texturePattern, "in", model.name);
            } else {
                for (let i = 0; i < this.texturePatternAnimation.materialAnimations.length; i++) {
                    const ma = this.texturePatternAnimation.materialAnimations[i];
                    const curves = ma.curves;
                    const constants = ma.constants;
                    const tpas: Map<number, Map<number, string>> = new Map();
                    for (let j = 0; j < ma.texturePatternAnimations.length; j++) {
                        const tpa = ma.texturePatternAnimations[j];
                        const useCurve = tpa.curveIndex < curves.length;
                        const useConstant = tpa.constantIndex < constants.length;
                        const tpaFrames: Map<number, string> = new Map();
                        if (useCurve) {
                            const curve = curves[tpa.curveIndex];
                            for (let k = 0; k < curve.frames.length; k++) {
                                // curve key values are always 1 less than the actual index for some reason
                                const ti = curve.keys[k][0] + 1;
                                const frameNumber = curve.frames[k];
                                tpaFrames.set(frameNumber, model.name + "_" + this.texturePatternAnimation.textureNames[ti]);
                                if (!this.texturePatternValidFrameNumbers.includes(frameNumber)) {
                                    this.texturePatternValidFrameNumbers.push(frameNumber);
                                }
                            }
                        } else if (useConstant) {
                            // always the same texture, basically just a remapping of the sampler
                            tpaFrames.set(0, model.name + "_" + this.texturePatternAnimation.textureNames[constants[tpa.constantIndex].valueInt]);
                            if (!this.texturePatternValidFrameNumbers.includes(0)) {
                                this.texturePatternValidFrameNumbers.push(0);
                            }
                        } else {
                            console.warn("Could not determine texture pattern frames for", this.config.texturePattern, "in", model.name);
                        }
                        tpas.set(j, tpaFrames);
                    }
                    this.texturePatternFrames.set(i, tpas);
                }
            }
        }

        // set spa
        if (this.config && this.config.shaderParam) {
            this.shaderParamAnimation = bfres.fmaa.find(a => a.name === this.config?.shaderParam);
            if (!this.shaderParamAnimation) {
                console.warn("Could not find shader param animation", this.config.shaderParam, "in", model.name);
            } else {
                for (let i = 0; i < this.shaderParamAnimation.materialAnimations.length; i++) {
                    const ma = this.shaderParamAnimation.materialAnimations[i];
                    const curves = ma.curves;
                    const constants = ma.constants;
                    const animationInfo = ma.shaderParamAnimations[0];
                    const spas: Map<number, Map<number, number[]>> = new Map();
                    for (let j = 0; j < ma.shaderParamAnimations.length; j++) {
                        const curve = curves[animationInfo.firstCurveIndex];
                        const constant = constants[animationInfo.firstConstantIndex];
                        const spaFrames: Map<number, number[]> = new Map();
                        for (let k = 0; k < curve.frames.length; k++) {
                            const key = curve.keys[k];
                            spaFrames.set(curve.frames[k], [key[0], key[1], constant.valueFloat, key[2], key[3]]);
                        }
                        spas.set(j, spaFrames);
                    }
                    this.shaderParamFrames.set(i, spas);
                }
            }
        }

        // filter materials with consistent indices
        for (let i = 0; i < model.fmat.length; i++) {
            const material = model.fmat[i];
            const shaderAssignExec = material.userData.get("__ShaderAssignExec");
            let visible = true;
            if (shaderAssignExec) {
                for (const s of shaderAssignExec as string[]) {
                    if (s.includes("SetAttribute('visibility', 'false')")) {
                        visible = false;
                        break;
                    }
                }
            } else if (material.name.toLowerCase().includes("mt_shadow") || material.name.toLowerCase().includes("watershadow") ||
                material.name.toLowerCase().endsWith("_sm") || material.name.toLowerCase().endsWith("_bs") ||
                material.name.toLowerCase().includes("lambert") || material.name.toLowerCase().includes("colorpattern") ||
                (material.samplerInfo.length < 1 && material.name.toLowerCase() !== "mt_mask")) {
                visible = false;
            }
            if (visible && this.config) {
                if (this.config.materialWhitelist && !this.config.materialWhitelist.includes(material.name)) {
                    visible = false;
                }
                if (this.config.materialBlacklist && this.config.materialBlacklist.includes(material.name)) {
                    visible = false;
                }
            }
            if (visible) {
                for (let i = 0; i < material.textureName.length; i++) {
                    if (!material.textureName[i].startsWith("Cmn_")) {
                        material.textureName[i] = `${model.name}_${material.textureName[i]}`;
                    }
                }
                this.materials.push(material);
            } else {
                // append null for consistent indices
                this.materials.push(null);
            }
        }

        // filter shapes and create datas
        for (const shape of model.fshp) {
            if (this.config) {
                if (this.config.shapeWhitelist && !this.config.shapeWhitelist.includes(shape.name)) {
                    continue;
                }
                if (this.config.shapeBlacklist && this.config.shapeBlacklist.includes(shape.name)) {
                    continue;
                }
            }
            const bone = model.fskl.bones[shape.boneIndex];
            if (bone && bone.userData.has("SpecialMask") && bone.userData.get("SpecialMask")![0] === "PaperWaterSurface") {
                // temp ignore water surfaces
                continue;
            }
            const sd = new OrigamiShapeData(cache, shape, new OrigamiVertexData(cache.device, model.fvtx[shape.vertexIndex]), model.fskl);
            if (this.boneVisibilityAnimation) {
                const visibility = this.baseBoneVisibility.get(shape.boneIndex);
                if (visibility !== undefined) {
                    sd.visible = visibility;
                }
            }
            this.shapeData.push(sd);
        }
    }

    private computeShiftMatrix(boneIndex: number): mat4 {
        const bone = this.skeleton.bones[boneIndex];
        const srt: mat4 = mat4.create();
        computeModelMatrixSRT(srt,
            bone.scale[0], bone.scale[1], bone.scale[2],
            bone.rotation[0], bone.rotation[1], bone.rotation[2],
            bone.translation[0], bone.translation[1], bone.translation[2],
        );
        if (bone.parentIndex === -1) {
            return srt;
        } else {
            const shift: mat4 = mat4.create();
            mat4.multiply(shift, this.computeShiftMatrix(bone.parentIndex), srt);
            return shift;
        }
    }

    public computeSmoothRigidMatrices() {
        this.smoothRigidMatrices = Array(this.skeleton.smoothRigidIndices.length);
        for (let i = 0; i < this.skeleton.smoothRigidIndices.length; i++) {
            const shiftMatrix = this.computeShiftMatrix(this.skeleton.smoothRigidIndices[i]);
            if (i < this.skeleton.boneLocalFromBindPoseMatrices.length) {
                const m: mat4 = mat4.create();
                mat4.multiply(m, shiftMatrix, this.skeleton.boneLocalFromBindPoseMatrices[i]);
                this.smoothRigidMatrices[i] = m;
            } else {
                this.smoothRigidMatrices[i] = shiftMatrix;
            }
        }
    }

    public destroy(device: GfxDevice) {
        for (const sd of this.shapeData) {
            sd.destroy(device);
        }
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTheOrigamiKing/render.ts","encoding":"utf8","bytes":32386,"sha256":"6721b921ea33e0da172b8b93b124fa1e22571db0cea67338984d664c42ef2b26"} -->
~~~~~~~~~~~~text
import { mat4, vec3, vec4 } from 'gl-matrix';
import { computeModelMatrixSRT, MathConstants } from '../MathHelpers.js';
import { computeViewSpaceDepthFromWorldSpaceAABB } from '../Camera.js';
import { Curve, FMAT, FMAT_RenderInfo, FMAT_RenderInfoType, FSKL_Bone, parseFMAT_ShaderParam_Float, parseFMAT_ShaderParam_Texsrt } from '../fres_nx/bfres.js';
import { ChannelSource, CompareMode, FilterMode, TextureAddressMode } from '../fres_nx/nngfx_enum.js';
import { fillMatrix4x4, fillMatrix4x3, fillMatrix4x2 } from '../gfx/helpers/UniformBufferHelpers.js';
import { GfxBindingLayoutDescriptor, GfxBlendFactor, GfxBlendMode, GfxCompareMode, GfxCullMode, GfxMegaStateDescriptor, GfxMipFilterMode, GfxProgram, GfxSampler, GfxTexFilterMode, GfxWrapMode } from '../gfx/platform/GfxPlatform.js';
import { GfxRenderCache } from '../gfx/render/GfxRenderCache.js';
import { GfxRenderInst, GfxRenderInstManager, setSortKeyDepth, makeSortKey, GfxRendererLayer } from '../gfx/render/GfxRenderInstManager.js';
import { TextureMapping } from '../TextureHolder.js';
import { assert, nArray } from '../util.js';
import { setAttachmentStateSimple } from '../gfx/helpers/GfxMegaStateDescriptorHelpers.js';
import { OrigamiModelData, OrigamiShapeData } from './render_data.js';
import { ViewerRenderInput } from "../viewer.js";
import { OrigamiTextureHolder } from './texture.js';
import { AABB } from '../Geometry.js';
import { getPointCubic } from '../Spline.js';
import { OrigamiProgram } from './shader.js';

// Adapated code from MK8D/Odyessy for lots of the rendering and NX translation, and TMSFE for some of the animations. Switch Toolbox was a big help too

function translateAddressMode(addrMode: TextureAddressMode): GfxWrapMode {
    switch (addrMode) {
        case TextureAddressMode.Repeat:
            return GfxWrapMode.Repeat;
        case TextureAddressMode.ClampToEdge:
        case TextureAddressMode.ClampToBorder:
            return GfxWrapMode.Clamp;
        case TextureAddressMode.Mirror:
        case TextureAddressMode.MirrorClampToEdge:
            return GfxWrapMode.Mirror;
        default:
            throw `Unknown texture address mode ${addrMode}`;
    }
}

function translateMipFilterMode(filterMode: FilterMode): GfxMipFilterMode {
    switch (filterMode) {
        case FilterMode.Linear:
            return GfxMipFilterMode.Linear;
        case 0:
        case FilterMode.Point:
            return GfxMipFilterMode.Nearest;
        default:
            throw `Unknown mip filter mode ${filterMode}`;
    }
}

function translateTexFilterMode(filterMode: FilterMode): GfxTexFilterMode {
    switch (filterMode) {
        case FilterMode.Linear:
            return GfxTexFilterMode.Bilinear;
        case FilterMode.Point:
            return GfxTexFilterMode.Point;
        default:
            throw `Unknown tex filter mode ${filterMode}`;
    }
}

function translateRenderInfoSingleString(renderInfo: FMAT_RenderInfo): string {
    assert(renderInfo.type === FMAT_RenderInfoType.String);
    if (renderInfo.values.length === 0) {
        // sometimes blend can be empty???
        return "opaque";
    }
    return renderInfo.values[0] as string;
}

function translateCullMode(material: FMAT): GfxCullMode {
    const cullValue = material.renderInfo.get("culling");
    if (!cullValue) {
        return GfxCullMode.None;
    }
    const cullMode = translateRenderInfoSingleString(cullValue);
    switch (cullMode) {
        case "front":
            return GfxCullMode.Front;
        case "back":
            return GfxCullMode.Back;
        case "none":
            return GfxCullMode.None;
        default:
            throw `Unknown cull mode ${cullMode}`;
    }
}

function translateBlendMode(blendMode: string): GfxBlendMode {
    switch (blendMode) {
        case "blend":
        case "trans":
        case "transadd":
            return GfxBlendMode.Add;
        default:
            throw `Unknown blend mode ${blendMode}`;
    }
}

function translateCompareMode(compareMode: CompareMode): GfxCompareMode {
    switch (compareMode) {
        case CompareMode.Never:
            return GfxCompareMode.Never;
        case CompareMode.Less:
            return GfxCompareMode.Less;
        case CompareMode.Equal:
            return GfxCompareMode.Equal;
        case CompareMode.LessOrEqual:
            return GfxCompareMode.LessEqual;
        case CompareMode.Greater:
            return GfxCompareMode.Greater;
        case CompareMode.NotEqual:
            return GfxCompareMode.NotEqual;
        case CompareMode.GreaterOrEqual:
            return GfxCompareMode.GreaterEqual;
        case CompareMode.Always:
            return GfxCompareMode.Always;
        default:
            throw `Unknown compare mode ${compareMode}`;
    }
}

function getMergedAABB(boxes: AABB[]): AABB {
    if (boxes.length === 0) {
        return new AABB();
    }

    let minX = boxes[0].min[0];
    let minY = boxes[0].min[1];
    let minZ = boxes[0].min[2];
    let maxX = boxes[0].max[0];
    let maxY = boxes[0].max[1];
    let maxZ = boxes[0].max[2];

    for (const box of boxes) {
        minX = Math.min(minX, box.min[0]);
        minY = Math.min(minY, box.min[1]);
        minZ = Math.min(minZ, box.min[2]);
        maxX = Math.max(maxX, box.max[0]);
        maxY = Math.max(maxY, box.max[1]);
        maxZ = Math.max(maxZ, box.max[2]);
    }

    return new AABB(minX, minY, minZ, maxX, maxY, maxZ);
}

const FRAME_TIME = 0.03; // game only runs at 30 FPS... needs a S2E...

/**
 * Renderer for an FMDL for _Paper Mario: The Origami King_
 */
export class OrigamiModelRenderer {
    public name: string;
    public visible: boolean;
    public shapeRenderers: ShapeRenderer[] = [];
    private materialInstances: OrigamiMaterialInstance[] = [];
    private instanceMatrices: mat4[] = [];
    private instanceBBoxes: AABB[] = [];
    private isLevelModel: boolean = false;
    private currentSKAFrame: number = 0;
    private currentBVSFrame: number = 0;
    private currentTPAFrame: number = 0;
    private currentSPAFrame: number = 0;
    private lastComputedSKAFrame: number = -1;
    private lastComputedBoneMatrices: mat4[][] = [];
    private sceneBindings: GfxBindingLayoutDescriptor[] = [{ numUniformBuffers: 1, numSamplers: 0 }];

    constructor(cache: GfxRenderCache, private textureHolder: OrigamiTextureHolder, private modelData: OrigamiModelData) {
        this.name = this.modelData.name;
        this.visible = true;
        this.isLevelModel = this.name.startsWith("Btl_") || (this.name.startsWith("W") && this.name.substring(4, 5) === "_");

        for (const shapeData of this.modelData.shapeData) {
            const material = this.modelData.materials[shapeData.shape.materialIndex];
            if (material) {
                let matInstance;
                const mi = this.materialInstances.find(mi => mi.fmat.name === material.name);
                // don't create duplicate material instances for shapes that share the same material
                if (mi) {
                    matInstance = mi;
                } else {
                    matInstance = new OrigamiMaterialInstance(cache, this.textureHolder, material);
                    this.materialInstances.push(matInstance);
                }
                const staticBoneMatrix = this.computeShiftMatrix(shapeData.shape.boneIndex);
                this.shapeRenderers.push(new ShapeRenderer(cache, shapeData, matInstance, this.materialInstances.indexOf(matInstance), staticBoneMatrix, this.modelData.skeletonAnimation !== undefined));
            }
        }

        // patch bbox after computing shapes' static bone matrices
        const shapeBBoxes: AABB[] = [];
        for (const sr of this.shapeRenderers) {
            const shapeData = sr.shapeData;
            if (shapeData.meshData.mesh.bbox) {
                const bbox = shapeData.meshData.mesh.bbox.clone();
                bbox.transform(bbox, sr.staticBoneMatrix);
                shapeBBoxes.push(bbox);
            }
        }
        this.modelData.bbox = getMergedAABB(shapeBBoxes);

        this.lastComputedBoneMatrices = Array(this.shapeRenderers.length).fill([]);
    }

    public setVisible(v: boolean): void {
        this.visible = v;
    }

    public addInstanceMatrix(matrix: mat4) {
        this.instanceMatrices.push(matrix);
        this.instanceBBoxes = Array(this.instanceMatrices.length).fill(undefined);
        for (let i = 0; i < this.instanceMatrices.length; i++) {
            this.instanceBBoxes[i] = this.modelData.bbox.clone();
            this.instanceBBoxes[i].transform(this.instanceBBoxes[i], this.instanceMatrices[i]);
        }
        if (this.isLevelModel) {
            for (const shapeRenderer of this.shapeRenderers) {
                shapeRenderer.instanceBBoxes = Array(this.instanceMatrices.length).fill(undefined);
            }
        }
    }

    public prepareToRender(renderInstManager: GfxRenderInstManager, viewerInput: ViewerRenderInput): void {
        let ranAnimations = false;
        let filledTemplate = false;
        this.lastComputedBoneMatrices = this.lastComputedBoneMatrices.fill([]);

        for (let i = 0; i < this.instanceMatrices.length; i++) {
            if (!viewerInput.camera.frustum.contains(this.instanceBBoxes[i])) {
                continue;
            }

            // only fill template if at least one instance is visible
            if (!filledTemplate) {
                const template = renderInstManager.pushTemplate();
                template.setBindingLayouts(this.sceneBindings);
                let offs = template.allocateUniformBuffer(OrigamiProgram.ub_SceneParams, 28);
                const d = template.mapUniformBufferF32(OrigamiProgram.ub_SceneParams);
                offs += fillMatrix4x4(d, offs, viewerInput.camera.projectionMatrix);
                offs += fillMatrix4x3(d, offs, viewerInput.camera.viewMatrix);

                filledTemplate = true;
            }

            for (let j = 0; j < this.shapeRenderers.length; j++) {
                const shapeRenderer = this.shapeRenderers[j];
                if (!shapeRenderer.shapeData.visible) {
                    continue;
                }

                // only compute bone matrices for this shape once per frame
                if (this.lastComputedBoneMatrices[j].length === 0) {
                    let bm;
                    if (shapeRenderer.shapeData.vertexSkinWeightCount === 0) {
                        if (this.modelData.skeletonAnimation) {
                            bm = [this.computeShiftMatrix(shapeRenderer.shapeData.shape.boneIndex)];
                        } else {
                            bm = [shapeRenderer.staticBoneMatrix];
                        }
                    } else {
                        bm = this.modelData.smoothRigidMatrices;
                    }
                    this.lastComputedBoneMatrices[j] = bm;
                }

                // for now, only levels' base models are given per-shape culling. It's too costly to do with objects
                let shapeBBox: AABB | undefined;
                if (this.isLevelModel) {
                    shapeBBox = this.getShapeBoundingBox(i, shapeRenderer.staticBoneMatrix, shapeRenderer);
                }

                if (!this.isLevelModel || (this.isLevelModel && shapeBBox && viewerInput.camera.frustum.contains(shapeBBox))) {
                    shapeRenderer.fillTemplate(renderInstManager.pushTemplate(), this.materialInstances[shapeRenderer.materialInstanceIndex]);
                    // only run animations once per frame
                    if (!ranAnimations) {
                        if (this.modelData.skeletonAnimation) {
                            this.runSKA(viewerInput);
                        }
                        if (this.modelData.boneVisibilityAnimation) {
                            this.runBVS(viewerInput);
                        }
                        if (this.modelData.texturePatternAnimation) {
                            this.runTPA(viewerInput);
                        }
                        if (this.modelData.shaderParamAnimation) {
                            this.runSPA(viewerInput);
                        }
                        ranAnimations = true;
                    }

                    shapeRenderer.prepareToRender(renderInstManager, this.instanceMatrices[i], this.lastComputedBoneMatrices[j], this.instanceBBoxes[i], viewerInput);

                    renderInstManager.popTemplate();
                }
            }
        }

        // this doesn't work for some reason, will come back to it later. Might need to take into account bone weights?
        // patch instance bboxes after computing first frame of ska
        // if (this.modelData.skeletonAnimation && !this.patchedInstanceBBoxes) {
        //     this.instanceBBoxes = Array(this.instanceMatrices.length).fill(undefined);
        //     const shapeBBoxes: AABB[] = [];
        //     for (const sr of this.shapeRenderers) {
        //         const shapeData = sr.shapeData;
        //         if (shapeData.meshData.mesh.bbox) {
        //             const bbox = shapeData.meshData.mesh.bbox.clone();
        //             bbox.transform(bbox, this.computeShiftMatrix(shapeData.shape.boneIndex));
        //             shapeBBoxes.push(bbox);
        //         }
        //     }
        //     this.modelData.bbox = this.modelData.getMergedAABB(shapeBBoxes);
        //     for (let i = 0; i < this.instanceMatrices.length; i++) {
        //         this.instanceBBoxes[i] = this.modelData.bbox.clone();
        //         this.instanceBBoxes[i].transform(this.instanceBBoxes[i], this.instanceMatrices[i]);
        //     }
        //     this.patchedInstanceBBoxes = true;
        // }

        if (filledTemplate) {
            renderInstManager.popTemplate();
        }
    }

    private getShapeBoundingBox(i: number, boneMatrix: mat4, shapeRenderer: ShapeRenderer): AABB {
        if (shapeRenderer.instanceBBoxes[i]) {
            return shapeRenderer.instanceBBoxes[i];
        } else {
            // set instance bboxes on first call, assumes they won't need to change
            const mat = mat4.create();
            mat4.multiply(mat, this.instanceMatrices[i], boneMatrix);
            shapeRenderer.instanceBBoxes[i] = new AABB();
            shapeRenderer.instanceBBoxes[i].transform(shapeRenderer.shapeData.meshData.mesh.bbox, mat);
            return shapeRenderer.instanceBBoxes[i];
        }
    }

    private computeShiftMatrix(boneIndex: number): mat4 {
        // need to eventually refactor so that common calculations aren't done each frame...
        const bone = this.modelData.skeleton.bones[boneIndex];
        const srt = mat4.create();
        computeModelMatrixSRT(srt,
            bone.scale[0], bone.scale[1], bone.scale[2],
            bone.rotation[0], bone.rotation[1], bone.rotation[2],
            bone.translation[0], bone.translation[1], bone.translation[2],
        );
        if (bone.parentIndex === -1) {
            return srt;
        } else {
            const shift = mat4.create();
            mat4.multiply(shift, this.computeShiftMatrix(bone.parentIndex), srt);
            return shift;
        }
    }

    private runSKA(viewerInput: ViewerRenderInput) {
        this.currentSKAFrame += viewerInput.deltaTime * FRAME_TIME;
        this.currentSKAFrame %= this.modelData.skeletonAnimation!.frameCount;
        const currentFrameInt = Math.trunc(this.currentSKAFrame);
        // only compute bones and matrices on integer frame number changes
        if (this.lastComputedSKAFrame !== currentFrameInt) {
            this.computeBonesSRT(this.currentSKAFrame);
            this.modelData.computeSmoothRigidMatrices();
            this.lastComputedSKAFrame = currentFrameInt;
        }
    }

    private runBVS(viewerInput: ViewerRenderInput) {
        this.currentBVSFrame += viewerInput.deltaTime * FRAME_TIME;
        this.currentBVSFrame %= this.modelData.boneVisibilityAnimation!.frameCount;
        const visibilities = this.modelData.boneVisibilityFrames.get(Math.trunc(this.currentBVSFrame));
        // only update visibilities when the current frame has values (not possible to interpolate)
        if (visibilities) {
            for (const shapeRenderer of this.shapeRenderers) {
                const sd = shapeRenderer.shapeData;
                const visibility = visibilities.get(sd.shape.boneIndex);
                if (visibility !== undefined) {
                    sd.visible = visibility;
                }
            }
        }
    }

    private runTPA(viewerInput: ViewerRenderInput) {
        this.currentTPAFrame += viewerInput.deltaTime * FRAME_TIME;
        this.currentTPAFrame %= this.modelData.texturePatternAnimation!.frameCount;
        const currentFrameInt = Math.trunc(this.currentTPAFrame);
        if (this.modelData.texturePatternValidFrameNumbers.includes(currentFrameInt) || !this.modelData.texturePatternSetFirstFrame) {
            for (let i = 0; i < this.modelData.texturePatternAnimation!.materialAnimations.length; i++) {
                const ma = this.modelData.texturePatternAnimation!.materialAnimations[i];
                for (let j = 0; j < ma.texturePatternAnimations.length; j++) {
                    const newTextureName = this.modelData.texturePatternFrames.get(i)!.get(j)!.get(this.modelData.texturePatternSetFirstFrame ? currentFrameInt : 0);
                    if (newTextureName) {
                        const tpa = ma.texturePatternAnimations[j];
                        const material = this.modelData.materials.find(m => m?.name === ma.name);
                        if (material) {
                            const mi = this.materialInstances.find(mi => mi.fmat.name === ma.name);
                            if (mi) {
                                let textureMappingIndex = -1;
                                let tmi = 0;
                                for (const samplerName of material.shaderAssign.samplerAssign.values()) {
                                    if (samplerName === tpa.samplerName) {
                                        textureMappingIndex = tmi;
                                        break;
                                    }
                                    tmi++;
                                }
                                const samplerMapping = mi.textureMapping[textureMappingIndex];
                                this.textureHolder.fillTextureMapping(samplerMapping, newTextureName);
                            } else {
                                console.warn("Could not find material", ma.name, "for", this.name);
                            }
                        } else {
                            console.warn("Target material for texture pattern animation", ma.name, "in", this.name, "has invalid index or null material at index");
                        }
                    }
                }
            }
            this.modelData.texturePatternSetFirstFrame = true;
        }
    }

    // crude implementation of shadar param animations for now, only supports a single texsrt value
    private runSPA(viewerInput: ViewerRenderInput) {
        this.currentSPAFrame += viewerInput.deltaTime * FRAME_TIME;
        this.currentSPAFrame %= this.modelData.shaderParamAnimation!.frameCount;
        const currentFrameInt = Math.trunc(this.currentSPAFrame);
        // only check frames on integer increases instead of every draw frame (might be a better way to check instead of epsilon)
        if (Math.abs(currentFrameInt - this.currentSPAFrame) < 0.1) {
            for (let i = 0; i < this.modelData.shaderParamAnimation!.materialAnimations.length; i++) {
                const ma = this.modelData.shaderParamAnimation!.materialAnimations[i];
                for (let j = 0; j < ma.shaderParamAnimations.length; j++) {
                    const spa = ma.shaderParamAnimations[j];
                    let frameValues = this.modelData.shaderParamFrames.get(i)!.get(j)!.get(currentFrameInt);
                    if (!frameValues) {
                        // interpolate
                        const fci = spa.firstCurveIndex;
                        const frames = ma.curves[fci].frames;
                        const prevFrameIndex = frames.findIndex(f => f < currentFrameInt);
                        const nextFrameIndex = prevFrameIndex === frames.length ? 0 : prevFrameIndex + 1;
                        const interPerc = (currentFrameInt - frames[prevFrameIndex]) / Math.abs(frames[nextFrameIndex] - frames[prevFrameIndex]);
                        frameValues = [0, 0, ma.constants[spa.firstConstantIndex].valueFloat, 0, 0];
                        for (const k of [0, 1, 3, 4]) {
                            const prevValue = ma.curves[fci].keys[prevFrameIndex][k < 3 ? k : k - 1];
                            const nextValue = ma.curves[fci].keys[nextFrameIndex][k < 3 ? k : k - 1];
                            frameValues[k] = prevValue + (interPerc * Math.abs(nextValue - prevValue));
                        }
                    }
                    const materialInstance = this.materialInstances.find(mi => mi.fmat.name === ma.name)!;
                    switch (spa.paramName) {
                        case "texsrt0":
                            materialInstance.texCoordSRT0.translationT = -frameValues[1];
                            materialInstance.texCoordSRT0.compute();
                            break;
                        case "texsrt1":
                            materialInstance.texCoordSRT1.translationT = -frameValues[1];
                            materialInstance.texCoordSRT1.compute();
                            break;
                        case "texsrt2":
                            // materialInstance.texCoordSRT2.translationT = -frameValues[1];
                            // materialInstance.texCoordSRT2.compute();
                            break;
                        default:
                            console.warn("Unimplemented shader param name", spa.paramName, "for", this.name);
                            break;
                    }
                }
            }
        }
    }

    private computeBonesSRT(frame: number) {
        for (let i = 0; i < this.modelData.skeleton.bones.length; i++) {
            const animationIndex = this.modelData.animatedBoneIndicies[i];
            if (animationIndex === -1) {
                continue;
            }
            const srt: number[] = Array(10);
            const animation = this.modelData.skeletonAnimation!.boneAnimations[animationIndex];
            let curveIndex = 0;
            let flags = animation.flags >> 6;
            for (let j = 0; j < 10; j++) {
                if (flags & 1) {
                    srt[j] = this.getKeyframe(animation.curves[curveIndex++], frame);
                } else {
                    srt[j] = animation.initialValues[j];
                }
                flags >>= 1;
            }
            this.modelData.skeleton.bones[i].scale = vec3.fromValues(srt[0], srt[1], srt[2]);
            this.modelData.skeleton.bones[i].rotation = vec4.fromValues(srt[3], srt[4], srt[5], 1.0);
            this.modelData.skeleton.bones[i].translation = vec3.fromValues(srt[7], srt[8], srt[9]);
        }
    }

    private getKeyframe(curve: Curve, currentFrame: number): number {
        for (let i = 0; i < curve.frames.length; i++) {
            if (currentFrame === curve.frames[i]) {
                return curve.keys[i][0];
            } else if (currentFrame < curve.frames[i]) {
                const previousFrame = curve.frames[i - 1];
                const keys = curve.keys[i - 1];
                if (keys) {
                    return getPointCubic(vec4.fromValues(keys[3], keys[2], keys[1], keys[0]), (currentFrame - previousFrame) / (curve.frames[i] - previousFrame));
                } else {
                    // some animations can have undefined keys at the end for whatever reason, but it's rare
                    return 0;
                }
            }
        }
        return 0;
    }
}

class TexSRT {
    public mode = 1;
    public scaleS = 1.0;
    public scaleT = 1.0;
    public rotation = 0.0;
    public translationS = 0.0;
    public translationT = 0.0;
    private matrix: mat4 = mat4.create();

    public compute(): void {
        const theta = this.rotation * MathConstants.DEG_TO_RAD;
        const sinR = Math.sin(theta);
        const cosR = Math.cos(theta);
        // hardcoded to Maya, can't find any other SRT modes in the files
        this.matrix[0] = this.scaleS * cosR;
        this.matrix[4] = this.scaleS * sinR;
        this.matrix[12] = this.scaleS * ((-0.5 * cosR) - (0.5 * sinR - 0.5) - this.translationS);
        this.matrix[1] = this.scaleT * -sinR;
        this.matrix[5] = this.scaleT * cosR;
        this.matrix[13] = this.scaleT * ((-0.5 * cosR) + (0.5 * sinR - 0.5) + this.translationT) + 1.0;
    }

    public fillMatrix4x2(d: Float32Array, offs: number): number {
        return fillMatrix4x2(d, offs, this.matrix);
    }
}

/**
 * Render-ready instance of an FMAT for _Paper Mario: The Origami King_
 */
export class OrigamiMaterialInstance {
    public gfxSamplers: GfxSampler[] = [];
    public textureMapping: TextureMapping[] = [];
    public samplerChannels: Map<string, ChannelSource[]> = new Map();
    public isTranslucent: boolean;
    public sortKey: number;
    public megaStateFlags: Partial<GfxMegaStateDescriptor>;
    public texCoordSRT0 = new TexSRT();
    public texCoordSRT1 = new TexSRT();
    // private texCoordSRT2 = new TexSRT();
    private alphaRef = 1.0;

    constructor(cache: GfxRenderCache, textureHolder: OrigamiTextureHolder, public fmat: FMAT) {
        for (let i = 0; i < fmat.samplerInfo.length; i++) {
            const samplerInfo = fmat.samplerInfo[i];
            const gfxSampler = cache.createSampler({
                wrapS: translateAddressMode(samplerInfo.addrModeU),
                wrapT: translateAddressMode(samplerInfo.addrModeV),
                mipFilter: translateMipFilterMode((samplerInfo.filterMode >>> FilterMode.MipShift) & 3),
                minFilter: translateTexFilterMode((samplerInfo.filterMode >>> FilterMode.MinShift) & 3),
                magFilter: translateTexFilterMode((samplerInfo.filterMode >>> FilterMode.MagShift) & 3),
                maxLOD: samplerInfo.maxLOD,
                minLOD: samplerInfo.minLOD,
                compareMode: translateCompareMode(samplerInfo.compareMode),
                maxAnisotropy: samplerInfo.maxAnisotropy
            });
            this.gfxSamplers.push(gfxSampler);
        }

        assert(fmat.samplerInfo.length === fmat.textureName.length);
        this.textureMapping = nArray(fmat.shaderAssign.samplerAssign.size, () => new TextureMapping());
        let i = 0;
        for (const samplerName of fmat.shaderAssign.samplerAssign.values()) {
            const samplerIndex = fmat.samplerInfo.findIndex((samplerInfo) => samplerInfo.name === samplerName);
            if (samplerIndex < 0) {
                assert(false);
            }
            const shaderMapping = this.textureMapping[i++];
            textureHolder.fillTextureMapping(shaderMapping, fmat.textureName[samplerIndex]);
            shaderMapping.gfxSampler = this.gfxSamplers[samplerIndex];

            const cs = textureHolder.channelSources.get(fmat.textureName[samplerIndex])!;
            this.samplerChannels.set(samplerName, cs);
        }

        let npcPaper = false;
        if (fmat.renderInfo.get("alphat_func")) {
            const renderPass = fmat.renderInfo.get("render_pass");
            const depthTestEqual = fmat.shaderAssign.shaderOption.get("depth_test_equal") === "0";
            // heuristic for NPC pera (paper) material, usually Mt_Pera but not always
            npcPaper = depthTestEqual && renderPass !== undefined;
        }
        const blend = fmat.renderInfo.get("blend");
        const blendString = blend ? translateRenderInfoSingleString(blend) : "opaque";
        const blendMode = blendString !== "opaque" ? translateBlendMode(blendString) : null;
        const additiveBlend = blendString === "transadd";
        this.isTranslucent =
            fmat.name.toLowerCase() === "mt_mask" ||
            blendMode !== null ||
            fmat.shaderAssign.shaderOption.get("paste_type") === "0" ||
            npcPaper;
        this.sortKey = makeSortKey(this.isTranslucent ? GfxRendererLayer.TRANSLUCENT : GfxRendererLayer.OPAQUE, 0);

        this.megaStateFlags = {
            cullMode: translateCullMode(fmat),
            depthWrite: !this.isTranslucent,
        };
        if (this.isTranslucent) {
            setAttachmentStateSimple(this.megaStateFlags, {
                blendMode: GfxBlendMode.Add, blendSrcFactor: GfxBlendFactor.SrcAlpha,
                blendDstFactor: additiveBlend ? GfxBlendFactor.One : GfxBlendFactor.OneMinusSrcAlpha,
            });
        }

        const srt0 = fmat.shaderParam.find((p) => p.name === "texsrt0");
        const srt1 = fmat.shaderParam.find((p) => p.name === "texsrt1");
        // const srt2 = material.shaderParam.find((p) => p.name === "texsrt2");
        const alphaRef = fmat.shaderParam.find((p) => p.name === "alpha_ref");

        if (srt0) {
            parseFMAT_ShaderParam_Texsrt(this.texCoordSRT0, srt0);
            this.texCoordSRT0.compute();
        }
        if (srt1) {
            parseFMAT_ShaderParam_Texsrt(this.texCoordSRT1, srt1);
            this.texCoordSRT1.compute();
        }
        // if (srt2) {
        //     parseFMAT_ShaderParam_Texsrt(this.texCoordSRT2, srt2);
        //     this.texCoordSRT2.compute();
        // }
        if (alphaRef) this.alphaRef = parseFMAT_ShaderParam_Float(alphaRef);
    }

    public fillTemplate(template: GfxRenderInst): void {
        template.setBindingLayouts([{ numUniformBuffers: 3, numSamplers: this.gfxSamplers.length }]);
        template.sortKey = this.sortKey;
        template.setSamplerBindingsFromTextureMappings(this.textureMapping);
        template.setMegaStateFlags(this.megaStateFlags);

        let offs = template.allocateUniformBuffer(OrigamiProgram.ub_MaterialParams, 20);
        const d = template.mapUniformBufferF32(OrigamiProgram.ub_MaterialParams);
        offs += this.texCoordSRT0.fillMatrix4x2(d, offs);
        offs += this.texCoordSRT1.fillMatrix4x2(d, offs);
        // offs += this.texCoordSRT2.fillMatrix(d, offs);
        d[offs++] = this.alphaRef;
    }
}

class ShapeRenderer {
    public instanceBBoxes: (AABB | undefined)[] = [];
    private gfxProgram: GfxProgram;

    constructor(cache: GfxRenderCache, public shapeData: OrigamiShapeData, material: OrigamiMaterialInstance, public materialInstanceIndex: number, public staticBoneMatrix: mat4, isAnimated: boolean = false) {
        let program;
        program = new OrigamiProgram(
            material, shapeData.boneMatrixLength,
            isAnimated ? shapeData.vertexSkinWeightCount : -1,
            shapeData.vertexData.rawAttributes
        );
        this.gfxProgram = cache.createProgram(program);
    }

    public fillTemplate(template: GfxRenderInst, material: OrigamiMaterialInstance) {
        template.setGfxProgram(this.gfxProgram);
        material.fillTemplate(template);
    }

    public prepareToRender(renderInstManager: GfxRenderInstManager, instanceMatrix: mat4, boneMatrices: mat4[], bbox: AABB, viewerInput: ViewerRenderInput) {
        const renderInst = renderInstManager.newRenderInst();

        let offs = renderInst.allocateUniformBuffer(OrigamiProgram.ub_ShapeParams, 12 + (12 * boneMatrices.length));
        const d = renderInst.mapUniformBufferF32(OrigamiProgram.ub_ShapeParams);
        offs += fillMatrix4x3(d, offs, instanceMatrix);
        for (const bm of boneMatrices) {
            offs += fillMatrix4x3(d, offs, bm);
        }

        renderInst.setDrawCount(this.shapeData.meshData.mesh.count);
        renderInst.setVertexInput(this.shapeData.meshData.inputLayout, this.shapeData.meshData.vertexBufferDescriptors, this.shapeData.meshData.indexBufferDescriptor);
        renderInst.sortKey = setSortKeyDepth(renderInst.sortKey, computeViewSpaceDepthFromWorldSpaceAABB(viewerInput.camera.viewMatrix, bbox));
        renderInstManager.submitRenderInst(renderInst);
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"noclip/src/PaperMarioTheOrigamiKing/shader.ts","encoding":"utf8","bytes":11358,"sha256":"038e7bb096d3ad81a1432a666990bade960ddd18686406e4f49fed69170bf30c"} -->
~~~~~~~~~~~~text
import { FMAT_ShaderAssign, FVTX_VertexAttribute } from "../fres_nx/bfres";
import { ChannelSource } from "../fres_nx/nngfx_enum";
import { GfxShaderLibrary } from "../gfx/helpers/GfxShaderLibrary";
import { DeviceProgram } from "../Program";
import { assert } from "../util";
import { OrigamiMaterialInstance } from "./render";

// Adapated code from MK8D/Odyessy and TMSFE. Switch Toolbox was a big help too

const ATTRIBUTE_MAP: Map<string, string> = new Map<string, string>([
    ["_p0", "vec3"], // position
    ["_n0", "vec4"], // normal
    ["_c0", "vec4"], // color, this is always black (???) and extremely rare, just use albedo instead
    ["_t0", "vec4"], // tangent
    ["_b0", "vec4"], // bitangent
    ["_u0", "vec2"], // uv 1
    ["_u1", "vec2"], // uv 2
    ["_u2", "vec2"], // uv 3
    ["_i0", ""], // index, dynamic type
    ["_w0", ""], // weight, dynamic type
    ["albedo", "vec2"], // same format as UVs but doesn't have any data (???)
    ["detail", "vec2"], // same format as UVs but doesn't have any data (???)
    ["lightmap", "vec2"], // same format as UVs but doesn't have any data (???)
    ["paper", "vec4"] // need to investigate this more, very rare (toad town ending npc)
]);

function getVertAttributeDefs(shaderName: string, vertexSkinWeightCount: number, vertexAttributes: FVTX_VertexAttribute[]): string {
    let s = "";
    for (let i = 0; i < vertexAttributes.length; i++) {
        const attribute = vertexAttributes[i].name;
        let type = ATTRIBUTE_MAP.get(attribute);

        // override type for index/weight based on skin weights
        if (["_i0", "_w0"].includes(attribute)) {
            switch (vertexSkinWeightCount) {
                case 1:
                    type = attribute === "_i0" ? "uint" : "int";
                    break;
                case 2:
                    type = attribute === "_i0" ? "uvec2" : "vec2";
                    break;
                case 3:
                    type = attribute === "_i0" ? "uvec3" : "vec3";
                    break;
                case 4:
                case -1:
                default:
                    type = attribute === "_i0" ? "uvec4" : "vec4";
                    break;
            }
        }

        if (type === undefined) {
            console.warn("Unknown attribute", attribute, "in", shaderName);
        } else if (type.length > 0) {
            s += `layout(location = ${i}) in ${type} ${attribute};\n`;
        } else {
            console.warn("Could not determine type for", attribute, "in", shaderName);
        }
    }
    return s;
}

/**
 * Main shader for _Paper Mario: The Origami King_. Supports amibent occlusion, baked shadow maps and material detail.
 */
export class OrigamiProgram extends DeviceProgram {
    public static ub_SceneParams = 0;
    public static ub_MaterialParams = 1;
    public static ub_ShapeParams = 2;
    private shaderAssign: FMAT_ShaderAssign;
    private samplers: Map<string, ChannelSource[]>;

    constructor(material: OrigamiMaterialInstance, private boneMatricesCount: number, private vertexSkinWeightCount: number, private vertexAttributes: FVTX_VertexAttribute[]) {
        super();
        this.name = "OrigamiProgram_" + material.fmat.name;
        this.shaderAssign = material.fmat.shaderAssign;
        this.samplers = material.samplerChannels;
        this.setBoth();
    }

    private getSamplerDefs(): string {
        let s = "";
        for (const sampler of this.samplers.keys()) {
            s += `uniform sampler2D u${sampler};\n`;
        }
        return s;
    }

    private getRemappedColor(name: string, channels: ChannelSource[]): string {
        let s = "vec4(";
        for (const cs of channels) {
            switch (cs) {
                case ChannelSource.Red:
                    s += name + ".r" + ", ";
                    break;
                case ChannelSource.Green:
                    s += name + ".g" + ", ";
                    break;
                case ChannelSource.Blue:
                    s += name + ".b" + ", ";
                    break;
                case ChannelSource.Alpha:
                    s += name + ".a" + ", ";
                    break;
                case ChannelSource.One:
                    s += "1.0, ";
                    break;
                default:
                    s += "0.0, ";
                    break;
            }
        }
        return s.substring(0, s.length - 2) + ")";
    }

    private getTextureColor(samplerName: string, outName: string, uv: string): string {
        let s = "texture(SAMPLER_2D(u" + samplerName + "), " + uv + ")";
        const channels = this.samplers.get(samplerName);
        if (!channels) {
            console.warn("Could not find sampler", samplerName, "for", this.name);
            return "vec4 " + outName + " = vec4(1.0, 1.0, 1.0, 1.0)";
        }
        assert(channels.length === 4);
        if (channels[0] === ChannelSource.Red && channels[1] === ChannelSource.Green &&
            channels[2] === ChannelSource.Blue && channels[3] === ChannelSource.Alpha) {
            // don't remap if already rgba, most textures are
            return "vec4 " + outName + " = " + s;
        } else {
            const remap = this.getRemappedColor("t" + samplerName, channels);
            return "vec4 t" + samplerName + " = " + s + ";\nvec4 " + outName + " = " + remap;
        }
    }

    private getOptionBoolean(optionName: string, dneValue: boolean = false): boolean {
        const optionValue = this.shaderAssign.shaderOption.get(optionName);
        if (optionValue === undefined) {
            return dneValue;
        }
        assert(optionValue === "0" || optionValue === "1");
        return optionValue === "1";
    }

    private getAttribute(name: string, dneValue: string): string {
        for (const a of this.vertexAttributes) {
            if (a.name === name) {
                return name;
            }
        }
        return dneValue;
    }

    private getPositionWorld(): string {
        let s = "";
        switch (this.vertexSkinWeightCount) {
            case 1:
                s = "vec3 PositionWorld = UnpackMatrix(u_BoneMatrices[_i0]) * vec4(_p0, 1.0)";
                break;
            case 2:
                s = `mat4x3 LocalToWorld = mat4x3(0.0);
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.x]) * _w0.x;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.y]) * _w0.y;
                vec3 PositionWorld = LocalToWorld * vec4(_p0, 1.0)`;
                break;
            case 3:
                s = `mat4x3 LocalToWorld = mat4x3(0.0);
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.x]) * _w0.x;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.y]) * _w0.y;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.z]) * _w0.z;
                vec3 PositionWorld = LocalToWorld * vec4(_p0, 1.0)`;
                break;
            case 4:
                s = `mat4x3 LocalToWorld = mat4x3(0.0);
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.x]) * _w0.x;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.y]) * _w0.y;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.z]) * _w0.z;
                LocalToWorld += UnpackMatrix(u_BoneMatrices[_i0.w]) * _w0.w;
                vec3 PositionWorld = LocalToWorld * vec4(_p0, 1.0)`;
                break;
            case 0:
            case -1:
            default:
                s = "vec3 PositionWorld = UnpackMatrix(u_BoneMatrices[0]) * vec4(_p0, 1.0)";
                break;
        }
        return s;
    }

    private setBoth() {
        this.both = `
precision highp float;

${GfxShaderLibrary.MatrixLibrary}

layout(std140) uniform ub_SceneParams {
    Mat4x4 u_Projection;
    Mat3x4 u_View;
};

layout(std140) uniform ub_MaterialParams {
    Mat2x4 u_TexCoordSRT0;
    Mat2x4 u_TexCoordSRT1;
    float u_AlphaRef;
};

layout(std140) uniform ub_ShapeParams {
    Mat3x4 u_Shift;
    Mat3x4 u_BoneMatrices[${this.boneMatricesCount}];
};

${this.getSamplerDefs()}

#ifdef VERT
${getVertAttributeDefs(this.name, this.vertexSkinWeightCount, this.vertexAttributes)}

out vec4 v_NormalWorld;
out vec4 v_TangentWorld;
out vec4 v_BitangentWorld;
out vec2 v_TexCoord0;
out vec2 v_TexCoord1;
out vec2 v_TexCoord2;
out float v_AlphaRef;

void main() {
    ${this.getPositionWorld()};
    PositionWorld = UnpackMatrix(u_Shift) * vec4(PositionWorld, 1.0);
    gl_Position = UnpackMatrix(u_Projection) * vec4(UnpackMatrix(u_View) * vec4(PositionWorld, 1.0), 1.0);
    v_NormalWorld = _n0;
    v_TangentWorld = ${this.getAttribute('_t0', 'vec4(0.0)')};
    v_BitangentWorld = ${this.getAttribute('_b0', 'vec4(0.0)')};
    v_TexCoord0 = UnpackMatrix(u_TexCoordSRT0) * vec4(${this.getAttribute('_u0', 'vec2(0.0)')}, 1.0, 1.0);
    v_TexCoord1 = ${this.getAttribute('_u1', this.getAttribute('_u0', 'vec2(0.0)'))};
    v_TexCoord2 = UnpackMatrix(u_TexCoordSRT1) * vec4(v_TexCoord1, 1.0, 1.0);
    v_AlphaRef = u_AlphaRef;
}
#endif

#ifdef FRAG
in vec4 v_NormalWorld;
in vec4 v_TangentWorld;
in vec4 v_BitangentWorld;
in vec2 v_TexCoord0;
in vec2 v_TexCoord1;
in vec2 v_TexCoord2;
in float v_AlphaRef;

void main() {
    ${this.getTextureColor('_a0', 'color', 'v_TexCoord0')};

    ${this.getOptionBoolean('alpha_test') ? `
    if (color.a < v_AlphaRef) {
        discard;
    }` : ``}

    ${this.getOptionBoolean('use_normal_map') ? `
    vec3 t_LightDir = vec3(-0.5, -0.5, -1);
    ${this.getOptionBoolean('metal_mask') ? /* Crude attempt at foil effect */`
    ${this.getTextureColor('_n0', 'normalColor', 'v_TexCoord1')};
    vec3 normal = normalize(vec3(normalColor.rg * 2.0 - 1.0, normalColor.b));
    float diffuse = max(dot(normal, normalize(t_LightDir)), 0.0);
    float spec = pow(max(dot(normal, normalize(t_LightDir + vec3(0.0, 0.0, 1.0))), 0.0), 64.0);
    color.rgb *= (diffuse + 0.3) + (spec * 0.8);
    `: /* Adapted from Odyssey's shader */`
    ${this.getTextureColor('_n0', 'normalColor', 'v_TexCoord0')};
    vec3 t_LocalNormal = vec3(normalColor.rg, 0);
    t_LocalNormal.z = sqrt(clamp(1.0 - t_LocalNormal.x*t_LocalNormal.x - t_LocalNormal.y*t_LocalNormal.y, 0.0, 1.0));
    vec3 t_NormalDir = (t_LocalNormal.x * normalize(v_TangentWorld.xyz) + t_LocalNormal.y * normalize(v_BitangentWorld.xyz) + t_LocalNormal.z * v_NormalWorld.xyz);
    float t_LightIntensity = clamp(dot(normalize(t_LightDir), -t_NormalDir), 0.0, 1.0);
    t_LightIntensity = mix(0.6, 1.0, t_LightIntensity);
    color.rgb *= t_LightIntensity;`}
    ` : ''}

    ${this.getOptionBoolean('use_occlusion_map') || this.getOptionBoolean('use_bakeshadow_map') ? `
    ${this.getTextureColor('_m0', 'materialColor', 'v_TexCoord1')};
    ` : ''}
    
    float ambientOcclusion = 1.0;
    ${this.getOptionBoolean('use_occlusion_map') ? `
    ambientOcclusion = mix(1.0, materialColor.r, 0.7);
    ` : ''}

    float bakedShadow = 1.0;
    ${this.getOptionBoolean('use_bakeshadow_map') ? `
    bakedShadow = mix(1.0, materialColor.g, 0.55);
    ` : ''}

    ${this.samplers.get('_d0') ? this.getTextureColor('_d0', 'detailColor', 'v_TexCoord2') : ''};

    color.rgb *= ambientOcclusion * bakedShadow${this.samplers.get('_d0') ? ' * mix(1.0, detailColor.b, 0.55)' : ''};
    color.rgb = pow(color.rgb, vec3(1.0 / 2.2));
    gl_FragColor = color;
}
#endif
`;
    }
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"ducktyper/packages/rigging/src/schema.ts","encoding":"utf8","bytes":8924,"sha256":"2584dd9e07f68d757c2b503c55b8ce85219841b59310e306cc756d734ad4d9b8"} -->
~~~~~~~~~~~~text
import { z } from "zod";

const id = z
  .string()
  .regex(/^[A-Za-z0-9][A-Za-z0-9_.:-]*$/)
  .max(160);
const finite = z.number().finite();
const positive = finite.positive();
const safeInteger = z.number().int().safe();
export const TickSchema = z.union([
  safeInteger,
  z
    .string()
    .regex(/^-?(0|[1-9][0-9]*)$/)
    .max(4096),
]);
export const RationalSchema = z
  .object({
    num: z
      .string()
      .regex(/^-?(0|[1-9][0-9]*)$/)
      .max(4096),
    den: z
      .string()
      .regex(/^[1-9][0-9]*$/)
      .max(4096),
  })
  .strict();
export const PointSchema = z.tuple([finite, finite]);
export const MatrixSchema = z.tuple([
  finite,
  finite,
  finite,
  finite,
  finite,
  finite,
]);
const interval = z.tuple([TickSchema, TickSchema]);
const digest = z.string().regex(/^sha256:[0-9a-f]{64}$/);
export const SupportedCapabilitySchema = z.enum([
  "rigid-polygon",
  "rigid-raster",
  "lbs-mesh",
  "pointing",
  "kinematicContact",
  "planar2R",
]);
export const TransformSchema = z
  .object({
    translation: PointSchema,
    rotationRad: finite,
    scale: z.tuple([positive, positive]),
    reflection: z.enum(["none", "x"]),
  })
  .strict();
const bone = z
  .object({
    id,
    parent: id.nullable(),
    bind: TransformSchema,
  })
  .strict();
const anchor = z.object({ id, bone: id, point: PointSchema }).strict();
const channel = z
  .object({
    id,
    bone: id,
    angleDomain: z.enum(["unwrapped", "shortestArc"]),
    windingReferenceRad: finite,
  })
  .strict();

const weight = z.object({ bone: id, weight: finite.nonnegative() }).strict();
const partCommon = {
  id,
  role: id,
  drawOrder: safeInteger,
  visible: z.boolean(),
  fill: z.string().regex(/^#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?$/),
};
const rigidPart = z
  .object({
    ...partCommon,
    kind: z.literal("rigid-polygon"),
    bone: id,
    attachment: MatrixSchema,
    vertices: z.array(PointSchema).min(3).max(10000),
  })
  .strict();
const meshPart = z
  .object({
    ...partCommon,
    kind: z.literal("lbs-mesh"),
    vertices: z.array(PointSchema).min(3).max(10000),
    weights: z.array(z.array(weight).min(1)).min(3),
    triangles: z
      .array(
        z.tuple([
          safeInteger.nonnegative(),
          safeInteger.nonnegative(),
          safeInteger.nonnegative(),
        ]),
      )
      .min(1),
    preSkinDeltas: z.array(PointSchema).optional(),
  })
  .strict();
const rasterPart = z
  .object({
    ...partCommon,
    kind: z.literal("rigid-raster"),
    bone: id,
    attachment: MatrixSchema,
    assetRef: id,
    assetDigest: digest,
    width: positive,
    height: positive,
  })
  .strict();
export const RigSchema = z
  .object({
    id,
    revision: safeInteger.positive(),
    morphology: id,
    units: z.literal("rig-unit"),
    capabilities: z.array(SupportedCapabilitySchema),
    bones: z.array(bone).min(1).max(1024),
    parts: z
      .array(z.discriminatedUnion("kind", [rigidPart, meshPart, rasterPart]))
      .min(1),
    anchors: z.array(anchor),
    rotationChannels: z.array(channel),
  })
  .strict();
export type RigDefinition = z.infer<typeof RigSchema>;
export type ArtPart = RigDefinition["parts"][number];

const key = z
  .object({
    id,
    tick: TickSchema,
    value: z.array(finite).min(1).max(2),
  })
  .strict();
const interpolation = z.union([
  z.enum(["linear", "stepAfter"]),
  z
    .object({
      kind: z.literal("cubicBezier"),
      controls: z.tuple([
        finite.min(0).max(1),
        finite,
        finite.min(0).max(1),
        finite,
      ]),
    })
    .strict(),
]);
export const TrackSchema = z
  .object({
    id,
    bone: id,
    channel: z.enum(["translationDelta", "rotationDelta", "scaleRatio"]),
    rotationChannelRef: id.optional(),
    operation: z.enum(["replace", "blend", "addDelta", "multiplyRatio"]),
    weight: finite.min(0).max(1),
    priority: safeInteger,
    interpolation,
    referenceValue: z.array(finite).min(1).max(2).optional(),
    keys: z.array(key),
  })
  .strict();
export type Track = z.infer<typeof TrackSchema>;

const play = z
  .object({
    id,
    kind: z.literal("play"),
    destination: interval,
    sourceTrim: interval,
    rate: RationalSchema,
    repeatCount: safeInteger.positive(),
  })
  .strict();
const hold = z
  .object({
    id,
    kind: z.literal("hold"),
    destination: interval,
    sourceTick: TickSchema,
  })
  .strict();
const ik = z
  .object({
    id,
    kind: z.literal("planar2R"),
    upperBone: id,
    lowerBone: id,
    lengths: z.tuple([positive, positive]),
    targetRef: id,
    bendSign: z.union([z.literal(-1), z.literal(1)]),
    reachPolicy: z.enum(["refuse", "clampToReachKeepDirection"]),
    windingReferenceRad: PointSchema,
    order: safeInteger,
    jointLimits: z.tuple([PointSchema, PointSchema]).optional(),
  })
  .strict();
export const PerformanceSchema = z
  .object({
    id,
    interval,
    segments: z.array(z.discriminatedUnion("kind", [play, hold])).min(1),
    tracks: z.array(TrackSchema),
    constraints: z.array(ik),
    events: z.array(
      z.discriminatedUnion("kind", [
        z
          .object({
            id,
            kind: z.literal("key"),
            trackRef: id,
            keyRef: id,
            segmentRef: id,
            cycle: safeInteger.nonnegative(),
          })
          .strict(),
        z
          .object({
            id,
            kind: z.literal("boundary"),
            edge: z.enum(["start", "end"]),
          })
          .strict(),
        z.object({ id, kind: z.literal("time"), tick: TickSchema }).strict(),
      ]),
    ),
    intervals: z.array(z.object({ id, startEvent: id, endEvent: id }).strict()),
  })
  .strict();
export type Performance = z.infer<typeof PerformanceSchema>;
export type Segment = Performance["segments"][number];

export const ActorSchema = z
  .object({
    id,
    actorToScene: MatrixSchema,
    facing: id,
    mirrorPermission: z.boolean(),
    rig: RigSchema,
    performances: z.array(PerformanceSchema),
  })
  .strict();
export type Actor = z.infer<typeof ActorSchema>;

export const DeliverySchema = z
  .object({
    id,
    width: safeInteger.positive().max(16384),
    height: safeInteger.positive().max(16384),
    fps: RationalSchema,
    interval,
    originTick: TickSchema,
    sampleOffset: RationalSchema,
    sceneToDelivery: MatrixSchema,
    shutter: z.literal("none"),
  })
  .strict();

const intervalScope = z
  .object({
    kind: z.literal("interval"),
    actorRef: id,
    performanceRef: id,
    intervalRef: id,
    coverage: z.literal("every-presented-sample-plus-start"),
  })
  .strict();
const eventScope = z
  .object({
    kind: z.literal("event"),
    actorRef: id,
    performanceRef: id,
    eventRef: id,
    reason: z.string().trim().min(1),
  })
  .strict();
const scope = z.discriminatedUnion("kind", [intervalScope, eventScope]);
const assertionBase = { id, scope, space: z.literal("delivery-pixel") };
const pointing = z
  .object({
    ...assertionBase,
    kind: z.literal("pointing"),
    originAnchor: id,
    throughAnchor: id,
    targetRef: id,
    maxAngleErrorRad: finite.nonnegative().max(Math.PI),
    forwardOnly: z.boolean(),
  })
  .strict();
const contact = z
  .object({
    ...assertionBase,
    kind: z.literal("kinematicContact"),
    sourceAnchor: id,
    targetRef: id,
    maxDistance: finite.nonnegative(),
  })
  .strict();
const crop = z
  .object({
    ...assertionBase,
    kind: z.literal("noUnpermittedCrop"),
    partRef: id,
    viewport: z.tuple([finite, finite, finite, finite]),
  })
  .strict();
export const EvaluationContractSchema = z
  .object({
    id,
    revision: safeInteger.positive(),
    assertions: z.array(
      z.discriminatedUnion("kind", [pointing, contact, crop]),
    ),
    patchAuthority: z.array(
      z
        .object({
          operation: z.literal("replace"),
          path: z.string().startsWith("/actors/"),
          expected: finite,
          range: PointSchema,
        })
        .strict(),
    ),
    requiredPaintQualification: z.boolean(),
  })
  .strict();
export type EvaluationContract = z.infer<typeof EvaluationContractSchema>;
export type Assertion = EvaluationContract["assertions"][number];

export const AuthoredProductionSchema = z
  .object({
    schemaVersion: z.literal("ducktyper-articulated-production/1"),
    profile: z.literal("DT-2D-1"),
    id,
    revision: safeInteger.positive(),
    tenantId: id,
    projectId: id,
    ticksPerSecond: safeInteger.positive(),
    delivery: DeliverySchema,
    actors: z.array(ActorSchema).min(1),
    targets: z.array(
      z
        .object({
          id,
          point: PointSchema,
          segment: z.tuple([PointSchema, PointSchema]).optional(),
        })
        .strict(),
    ),
    evaluationContract: EvaluationContractSchema,
  })
  .strict();
export type AuthoredProduction = z.infer<typeof AuthoredProductionSchema>;

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"ducktyper/packages/rigging/src/channels.ts","encoding":"utf8","bytes":4886,"sha256":"2dea093b4e82e107d2fd51079d0295fdeb3d73fc07852272d653dc594034e4d7"} -->
~~~~~~~~~~~~text
import { finite, type PoseDelta, type Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import { compare, normalizeTime, tick, type Rational } from "./rational.js";
import type { RigDefinition, Track } from "./schema.js";

export function wrapAngle(value: number): number {
  const full = 2 * Math.PI;
  const wrapped = ((((value + Math.PI) % full) + full) % full) - Math.PI;
  return wrapped <= -Math.PI ? Math.PI : wrapped;
}

function cubic(t: number, first: number, second: number): number {
  return 3 * (1 - t) ** 2 * t * first + 3 * (1 - t) * t ** 2 * second + t ** 3;
}
function ease(alpha: number, interpolation: Track["interpolation"]): number {
  if (typeof interpolation === "string") return alpha;
  if (alpha === 0 || alpha === 1) return alpha;
  const [x1, y1, x2, y2] = interpolation.controls;
  let low = 0;
  let high = 1;
  for (let n = 0; n < 60; n++) {
    const middle = (low + high) / 2;
    if (cubic(middle, x1, x2) <= alpha) low = middle;
    else high = middle;
  }
  return cubic((low + high) / 2, y1, y2);
}

export function liftedKeys(track: Track, rig: RigDefinition): number[][] {
  const values = track.keys.map((key) => [...key.value]);
  if (track.channel !== "rotationDelta" || values.length === 0) return values;
  const policy = rig.rotationChannels.find(
    (channel) => channel.id === track.rotationChannelRef,
  );
  requireCondition(
    policy && policy.bone === track.bone,
    "ROTATION_CHANNEL_POLICY_MISMATCH",
    "Rotation track must reference its bone's channel policy",
    track.id,
  );
  if (policy.angleDomain === "unwrapped") return values;
  values[0][0] =
    policy.windingReferenceRad +
    wrapAngle(values[0][0] - policy.windingReferenceRad);
  for (let i = 1; i < values.length; i++) {
    values[i][0] =
      values[i - 1][0] +
      wrapAngle(track.keys[i].value[0] - track.keys[i - 1].value[0]);
  }
  return values;
}

export function sampleTrack(
  track: Track,
  rig: RigDefinition,
  time: Rational,
): number[] | null {
  if (track.keys.length === 0) return null;
  const values = liftedKeys(track, rig);
  if (compare(time, tick(track.keys[0].tick)) <= 0) return values[0];
  for (let i = 1; i < track.keys.length; i++) {
    const end = tick(track.keys[i].tick);
    const comparison = compare(time, end);
    if (comparison === 0) return values[i];
    if (comparison < 0) {
      if (track.interpolation === "stepAfter") return values[i - 1];
      const alpha = ease(
        normalizeTime(time, track.keys[i - 1].tick, track.keys[i].tick),
        track.interpolation,
      );
      return values[i - 1].map((value, j) =>
        finite(value + (values[i][j] - value) * alpha),
      );
    }
  }
  return values[values.length - 1];
}

export function applyLayer(
  current: readonly number[],
  value: readonly number[],
  track: Track,
  rig: RigDefinition,
): number[] {
  const w = track.weight;
  requireCondition(
    track.operation !== "replace" || w === 1,
    "REPLACE_WEIGHT_INVALID",
    "Replace requires weight 1",
    track.id,
  );
  requireCondition(
    track.channel !== "scaleRatio" || value.every((v) => v > 0),
    "SCALE_INVALID",
    "Sampled scale must be positive",
    track.id,
  );
  let reference = track.referenceValue;
  if (track.channel === "rotationDelta" && reference) {
    const policy = rig.rotationChannels.find(
      (channel) => channel.id === track.rotationChannelRef,
    );
    if (policy?.angleDomain === "shortestArc") {
      reference = [
        policy.windingReferenceRad +
          wrapAngle(reference[0] - policy.windingReferenceRad),
      ];
    }
  }
  return current.map((x, i) => {
    const v = value[i];
    if (track.operation === "replace") return finite(v);
    if (track.operation === "blend") {
      return finite(
        track.channel === "scaleRatio"
          ? Math.exp((1 - w) * Math.log(x) + w * Math.log(v))
          : (1 - w) * x + w * v,
      );
    }
    requireCondition(
      reference,
      "REFERENCE_POSE_MISSING",
      "Delta layers require explicit reference values",
      track.id,
    );
    if (track.operation === "addDelta") {
      requireCondition(
        track.channel !== "scaleRatio",
        "CHANNEL_OPERATION_INVALID",
        "Scale cannot use addDelta",
      );
      return finite(x + w * (v - reference[i]));
    }
    requireCondition(
      track.channel === "scaleRatio" && reference[i] > 0,
      "CHANNEL_OPERATION_INVALID",
      "multiplyRatio requires a positive scale reference",
    );
    return finite(x * Math.exp(w * Math.log(v / reference[i])));
  });
}

export function poseFromChannels(
  channels: Record<string, number[]>,
): PoseDelta {
  return {
    translation: (channels.translationDelta ?? [0, 0]) as unknown as Point,
    rotationRad: (channels.rotationDelta ?? [0])[0],
    scale: (channels.scaleRatio ?? [1, 1]) as unknown as Point,
  };
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"ducktyper/packages/rigging/src/resolve.ts","encoding":"utf8","bytes":13592,"sha256":"7d68b32f1dbc174badc77f4b96ebd0be68684e4f8609f589e0592d01c2f22848"} -->
~~~~~~~~~~~~text
import { admitProduction, boneOrder } from "./admit.js";
import {
  bounds,
  compose,
  finite,
  IDENTITY,
  inverse,
  localTransform,
  REST_DELTA,
  transform,
  type Box,
  type Matrix,
  type Point,
  type PoseDelta,
} from "./affine.js";
import {
  applyLayer,
  poseFromChannels,
  sampleTrack,
  wrapAngle,
} from "./channels.js";
import { requireCondition } from "./errors.js";
import { toJson, type Rational, type RationalJson } from "./rational.js";
import type {
  Actor,
  ArtPart,
  AuthoredProduction,
  Performance,
  RigDefinition,
  Track,
} from "./schema.js";
import { mapTime } from "./time-map.js";

export interface ResolvedPart {
  readonly id: string;
  readonly role: string;
  readonly drawOrder: number;
  readonly visible: boolean;
  readonly fill: string;
  readonly kind: ArtPart["kind"];
  readonly polygons: readonly (readonly Point[])[];
  readonly preViewportBounds: Box | null;
  readonly attachmentToDelivery?: Matrix;
  readonly assetRef?: string;
  readonly assetDigest?: string;
  readonly width?: number;
  readonly height?: number;
  readonly paintQualification: "UNKNOWN";
}
export interface ResolvedActor {
  readonly id: string;
  readonly morphology: string;
  readonly facing: string;
  readonly boneMatrices: Readonly<Record<string, Matrix>>;
  readonly anchors: Readonly<Record<string, Point>>;
  readonly parts: readonly ResolvedPart[];
  readonly diagnostics: readonly { code: string; subject: string }[];
}
export interface ResolvedFrame {
  readonly schemaVersion: "ducktyper-resolved-frame/1";
  readonly profile: "DT-2D-1";
  readonly source: {
    id: string;
    revision: number;
    tenantId: string;
    projectId: string;
  };
  readonly delivery: { id: string; width: number; height: number };
  readonly time: RationalJson;
  readonly actors: readonly ResolvedActor[];
  readonly targets: readonly {
    id: string;
    point: Point;
    segment?: readonly [Point, Point];
  }[];
}

function worlds(
  rig: RigDefinition,
  order: readonly string[],
  poses: ReadonlyMap<string, PoseDelta>,
): Map<string, Matrix> {
  const result = new Map<string, Matrix>();
  for (const id of order) {
    const bone = rig.bones.find((item) => item.id === id)!;
    const local = localTransform(bone.bind, poses.get(id) ?? REST_DELTA);
    const world =
      bone.parent === null ? local : compose(result.get(bone.parent)!, local);
    inverse(world);
    result.set(id, world);
  }
  return result;
}

interface Layer {
  track: Track;
  source: Rational;
}
function samplePoses(
  actor: Actor,
  active: readonly { performance: Performance; source: Rational }[],
): Map<string, PoseDelta> {
  const layers: Layer[] = active.flatMap(({ performance, source }) =>
    performance.tracks
      .filter((track) => track.keys.length > 0)
      .map((track) => ({ track, source })),
  );
  layers.sort((a, b) => a.track.priority - b.track.priority);
  const writes = new Set<string>();
  const channels = new Map<string, Record<string, number[]>>();
  for (const { track, source } of layers) {
    const key = [track.bone, track.channel, track.priority].join("/");
    requireCondition(
      !writes.has(key),
      "CHANNEL_PRIORITY_COLLISION",
      "Active layers cannot have equal priorities on the same channel",
      track.id,
    );
    writes.add(key);
    const value = sampleTrack(track, actor.rig, source)!;
    const current = channels.get(track.bone) ?? {};
    const initial =
      track.channel === "scaleRatio"
        ? [1, 1]
        : track.channel === "rotationDelta"
          ? [0]
          : [0, 0];
    current[track.channel] = applyLayer(
      current[track.channel] ?? initial,
      value,
      track,
      actor.rig,
    );
    channels.set(track.bone, current);
  }
  return new Map(
    [...channels].map(([id, values]) => [id, poseFromChannels(values)]),
  );
}

function assertSimilarity(frame: Matrix, subject: string): void {
  const first = Math.hypot(frame[0], frame[1]);
  const second = Math.hypot(frame[2], frame[3]);
  const dot = frame[0] * frame[2] + frame[1] * frame[3];
  requireCondition(
    first > 0 &&
      Math.abs(first - second) <= 1e-12 * Math.max(first, second) &&
      Math.abs(dot) <= 1e-12 * first * second,
    "IK_FRAME_UNSUPPORTED",
    "planar2R requires a similarity-transform solver frame",
    subject,
  );
}

function solveConstraints(
  actor: Actor,
  active: readonly { performance: Performance; source: Rational }[],
  poses: Map<string, PoseDelta>,
  order: readonly string[],
  targets: AuthoredProduction["targets"],
): {
  matrices: Map<string, Matrix>;
  diagnostics: { code: string; subject: string }[];
} {
  let matrices = worlds(actor.rig, order, poses);
  const diagnostics: { code: string; subject: string }[] = [];
  const constraints = active
    .flatMap(({ performance }) => performance.constraints)
    .sort((a, b) => a.order - b.order);
  const orders = new Set<number>();
  const writes = new Set<string>();
  for (const constraint of constraints) {
    requireCondition(
      !orders.has(constraint.order),
      "CONSTRAINT_ORDER_COLLISION",
      "Active constraint order collision",
      constraint.id,
    );
    orders.add(constraint.order);
    requireCondition(
      !writes.has(constraint.upperBone) && !writes.has(constraint.lowerBone),
      "CONSTRAINT_WRITE_COLLISION",
      "Coupled independent writes require a separate solver profile",
      constraint.id,
    );
    writes.add(constraint.upperBone);
    writes.add(constraint.lowerBone);
    const upper = actor.rig.bones.find(
      (bone) => bone.id === constraint.upperBone,
    )!;
    const lower = actor.rig.bones.find(
      (bone) => bone.id === constraint.lowerBone,
    )!;
    const upperPose = poses.get(upper.id) ?? REST_DELTA;
    const lowerPose = poses.get(lower.id) ?? REST_DELTA;
    requireCondition(
      [
        ...upper.bind.scale,
        ...lower.bind.scale,
        ...upperPose.scale,
        ...lowerPose.scale,
      ].every((value) => value === 1) &&
        upper.bind.reflection === "none" &&
        lower.bind.reflection === "none",
      "IK_LINK_TRANSFORM_UNSUPPORTED",
      "planar2R has unit-scale unreflected links",
      constraint.id,
    );
    const [l1, l2] = constraint.lengths;
    requireCondition(
      lower.bind.translation[0] + lowerPose.translation[0] === l1 &&
        lower.bind.translation[1] + lowerPose.translation[1] === 0,
      "IK_LINK_GEOMETRY_INVALID",
      "Lower joint must lie at first link length on +x",
      constraint.id,
    );
    const parent =
      upper.parent === null ? IDENTITY : matrices.get(upper.parent)!;
    const frame = compose(
      actor.actorToScene,
      compose(parent, [
        1,
        0,
        0,
        1,
        upper.bind.translation[0] + upperPose.translation[0],
        upper.bind.translation[1] + upperPose.translation[1],
      ]),
    );
    assertSimilarity(frame, constraint.id);
    const target = targets.find((item) => item.id === constraint.targetRef)!;
    let [x, y] = transform(inverse(frame), target.point);
    let distance = Math.hypot(x, y);
    requireCondition(
      distance !== 0,
      "IK_DIRECTION_UNDERDETERMINED",
      "Zero distance needs a separately authored fold direction",
      constraint.id,
    );
    const low = Math.abs(l1 - l2);
    const high = l1 + l2;
    if (distance < low || distance > high) {
      requireCondition(
        constraint.reachPolicy === "clampToReachKeepDirection",
        "IK_UNREACHABLE",
        "Target is outside the reachable annulus",
        constraint.id,
      );
      const clamped = Math.max(low, Math.min(high, distance));
      x *= clamped / distance;
      y *= clamped / distance;
      distance = clamped;
      diagnostics.push({ code: "IK_REACH_CLAMPED", subject: constraint.id });
    }
    const cosine = finite(
      (distance * distance - l1 * l1 - l2 * l2) / (2 * l1 * l2),
    );
    requireCondition(
      cosine >= -1 - 1e-12 && cosine <= 1 + 1e-12,
      "IK_NUMERIC_RANGE",
      "Cosine outside roundoff-only tolerance",
      constraint.id,
    );
    const theta2 =
      constraint.bendSign * Math.acos(Math.max(-1, Math.min(1, cosine)));
    const theta1 =
      Math.atan2(y, x) -
      Math.atan2(l2 * Math.sin(theta2), l1 + l2 * Math.cos(theta2));
    const angles = [theta1, theta2].map(
      (value, i) =>
        constraint.windingReferenceRad[i] +
        wrapAngle(value - constraint.windingReferenceRad[i]),
    );
    if (constraint.jointLimits) {
      requireCondition(
        angles.every(
          (value, i) =>
            value >= constraint.jointLimits![i][0] &&
            value <= constraint.jointLimits![i][1],
        ),
        "IK_JOINT_LIMIT",
        "Chosen bend branch violates an authored joint limit",
        constraint.id,
      );
    }
    poses.set(upper.id, {
      ...upperPose,
      rotationRad: angles[0] - upper.bind.rotationRad,
    });
    poses.set(lower.id, {
      ...lowerPose,
      rotationRad: angles[1] - lower.bind.rotationRad,
    });
    matrices = worlds(actor.rig, order, poses);
  }
  return { matrices, diagnostics };
}

function resolvePart(
  part: ArtPart,
  matrices: ReadonlyMap<string, Matrix>,
  bindMatrices: ReadonlyMap<string, Matrix>,
  actorToDelivery: Matrix,
): ResolvedPart {
  let polygons: Point[][];
  let attachmentToDelivery: Matrix | undefined;
  if (part.kind === "lbs-mesh") {
    const vertices = part.vertices.map((point, i): Point => {
      const delta = part.preSkinDeltas?.[i] ?? [0, 0];
      const original: Point = [point[0] + delta[0], point[1] + delta[1]];
      let x = 0;
      let y = 0;
      for (const influence of part.weights[i]) {
        const p = transform(
          compose(
            matrices.get(influence.bone)!,
            inverse(bindMatrices.get(influence.bone)!),
          ),
          original,
        );
        x += influence.weight * p[0];
        y += influence.weight * p[1];
      }
      return transform(actorToDelivery, [finite(x), finite(y)]);
    });
    polygons = part.triangles.map((triangle) =>
      triangle.map((index) => vertices[index]),
    );
  } else {
    attachmentToDelivery = compose(
      actorToDelivery,
      compose(matrices.get(part.bone)!, part.attachment),
    );
    const points: Point[] =
      part.kind === "rigid-raster"
        ? [
            [0, 0],
            [part.width, 0],
            [part.width, part.height],
            [0, part.height],
          ]
        : part.vertices;
    polygons = [points.map((point) => transform(attachmentToDelivery!, point))];
  }
  return {
    id: part.id,
    role: part.role,
    kind: part.kind,
    fill: part.fill,
    visible: part.visible,
    drawOrder: part.drawOrder,
    polygons,
    preViewportBounds: bounds(polygons.flat()),
    paintQualification: "UNKNOWN",
    ...(part.kind === "rigid-raster"
      ? {
          attachmentToDelivery,
          assetRef: part.assetRef,
          assetDigest: part.assetDigest,
          width: part.width,
          height: part.height,
        }
      : {}),
  };
}

/** Internal admitted-input path shared by render/evaluation batch operations. */
export function resolveAdmitted(
  production: AuthoredProduction,
  time: Rational,
): ResolvedFrame {
  const actors = production.actors.map((actor): ResolvedActor => {
    const order = boneOrder(actor.rig);
    const active = actor.performances.flatMap((performance) => {
      const mapped = mapTime(performance, time);
      return mapped ? [{ performance, source: mapped.source }] : [];
    });
    const poses = samplePoses(actor, active);
    const { matrices, diagnostics } = solveConstraints(
      actor,
      active,
      poses,
      order,
      production.targets,
    );
    const bindMatrices = worlds(actor.rig, order, new Map());
    const actorToDelivery = compose(
      production.delivery.sceneToDelivery,
      actor.actorToScene,
    );
    return {
      id: actor.id,
      morphology: actor.rig.morphology,
      facing: actor.facing,
      boneMatrices: Object.fromEntries(
        [...matrices].map(([id, value]) => [
          id,
          compose(actorToDelivery, value),
        ]),
      ),
      anchors: Object.fromEntries(
        actor.rig.anchors.map((anchor) => [
          anchor.id,
          transform(
            compose(actorToDelivery, matrices.get(anchor.bone)!),
            anchor.point,
          ),
        ]),
      ),
      parts: actor.rig.parts
        .map((part) =>
          resolvePart(part, matrices, bindMatrices, actorToDelivery),
        )
        .sort((a, b) => a.drawOrder - b.drawOrder),
      diagnostics,
    };
  });
  return {
    schemaVersion: "ducktyper-resolved-frame/1",
    profile: "DT-2D-1",
    source: {
      id: production.id,
      revision: production.revision,
      tenantId: production.tenantId,
      projectId: production.projectId,
    },
    delivery: {
      id: production.delivery.id,
      width: production.delivery.width,
      height: production.delivery.height,
    },
    time: toJson(time),
    actors,
    targets: production.targets.map((target) => ({
      id: target.id,
      point: transform(production.delivery.sceneToDelivery, target.point),
      ...(target.segment
        ? {
            segment: target.segment.map((point) =>
              transform(production.delivery.sceneToDelivery, point),
            ) as unknown as readonly [Point, Point],
          }
        : {}),
    })),
  };
}

export function resolveFrame(input: unknown, time: Rational): ResolvedFrame {
  return resolveAdmitted(admitProduction(input), time);
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"ducktyper/packages/rigging/src/render.ts","encoding":"utf8","bytes":3394,"sha256":"677acd0b4ef4b89df30b4bf43e31e871bb59e5ebb667a487888abd91eae2a52f"} -->
~~~~~~~~~~~~text
import type { Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import type { ResolvedFrame, ResolvedPart } from "./resolve.js";

export interface RasterBinding {
  readonly digest: string;
  readonly dataUrl: string;
}
export interface RenderOptions {
  readonly rasterAssets?: ReadonlyMap<string, RasterBinding>;
  readonly background?: string;
  readonly showAnchors?: boolean;
}

function escape(value: string): string {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll('"', "&quot;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;");
}
const coordinates = (polygon: readonly Point[]): string =>
  polygon.map((point) => point.join(",")).join(" ");

/** No rig math here: the renderer consumes the evaluator's exact resolved artifact. */
export function renderResolvedSvg(
  frame: ResolvedFrame,
  options: RenderOptions = {},
): string {
  const { width, height } = frame.delivery;
  const output = [
    '<svg xmlns="http://www.w3.org/2000/svg" width="' +
      width +
      '" height="' +
      height +
      '" viewBox="0 0 ' +
      width +
      " " +
      height +
      '" overflow="hidden">',
    "<title>" + escape(frame.source.id) + "</title>",
  ];
  if (options.background) {
    requireCondition(
      /^#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?$/.test(options.background),
      "COLOR_INVALID",
      "Background must be a hex color",
    );
    output.push(
      '<rect width="100%" height="100%" fill="' + options.background + '"/>',
    );
  }
  for (const actor of frame.actors) {
    output.push('<g data-actor="' + escape(actor.id) + '">');
    for (const part of actor.parts) {
      if (!part.visible) continue;
      output.push('<g data-part="' + escape(part.id) + '">');
      output.push(...renderPart(part, options));
      output.push("</g>");
    }
    if (options.showAnchors) {
      for (const [id, point] of Object.entries(actor.anchors)) {
        output.push(
          '<circle data-anchor="' +
            escape(id) +
            '" cx="' +
            point[0] +
            '" cy="' +
            point[1] +
            '" r="1.5" fill="#ff00ff"/>',
        );
      }
    }
    output.push("</g>");
  }
  output.push("</svg>");
  return output.join("\n");
}

function renderPart(part: ResolvedPart, options: RenderOptions): string[] {
  const output: string[] = [];
  if (part.kind === "rigid-raster") {
    const binding = options.rasterAssets?.get(part.assetRef!);
    requireCondition(
      binding && binding.digest === part.assetDigest,
      "RASTER_ASSET_MISSING_OR_STALE",
      "Renderer needs a verified asset binding",
      part.assetRef,
    );
    requireCondition(
      /^data:image\/(png|jpeg|webp);base64,[A-Za-z0-9+/=]+$/.test(
        binding.dataUrl,
      ),
      "RASTER_ASSET_UNSAFE",
      "Raster bindings must be inline supported image bytes",
      part.assetRef,
    );
    output.push(
      '<image width="' +
        part.width +
        '" height="' +
        part.height +
        '" transform="matrix(' +
        part.attachmentToDelivery!.join(" ") +
        ')" href="' +
        binding.dataUrl +
        '"/>',
    );
  } else {
    for (const polygon of part.polygons) {
      output.push(
        '<polygon points="' +
          coordinates(polygon) +
          '" fill="' +
          escape(part.fill) +
          '"/>',
      );
    }
  }
  return output;
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"ducktyper/packages/rigging/src/evaluate.ts","encoding":"utf8","bytes":10477,"sha256":"603d12dd5b2017afbc0bb60bbcc618b5b3b2265437471ad3f49118dad19fef2d"} -->
~~~~~~~~~~~~text
import { admitProduction } from "./admit.js";
import type { Point } from "./affine.js";
import { requireCondition } from "./errors.js";
import {
  compare,
  frameTime,
  tick,
  toJson,
  type Rational,
  type RationalJson,
} from "./rational.js";
import { resolveAdmitted, type ResolvedFrame } from "./resolve.js";
import type { Assertion, AuthoredProduction } from "./schema.js";
import { eventTime, intervalTimes } from "./time-map.js";

export type Verdict =
  "PASS" | "FAIL" | "UNKNOWN" | "EVIDENCE_UNAVAILABLE" | "EVIDENCE_INVALID";
export interface AssertionSample {
  readonly time: RationalJson;
  readonly verdict: Verdict;
  readonly code: string;
  readonly observed: number | null;
}
export interface AssertionResult {
  readonly assertionId: string;
  readonly verdict: Verdict;
  readonly coverage: {
    presentedSamples: number;
    evaluatedSamples: number;
    method: string;
  };
  readonly samples: readonly AssertionSample[];
}
export interface EvaluationResult {
  readonly schemaVersion: "ducktyper-articulated-evaluation/1";
  readonly source: { id: string; revision: number };
  readonly contract: { id: string; revision: number };
  readonly verdict: Verdict;
  readonly assertions: readonly AssertionResult[];
  readonly productionPaintQualification: "UNKNOWN";
}

export function combineVerdicts(values: readonly Verdict[]): Verdict {
  if (values.includes("FAIL")) return "FAIL";
  if (values.includes("EVIDENCE_INVALID")) return "EVIDENCE_INVALID";
  if (values.includes("EVIDENCE_UNAVAILABLE")) return "EVIDENCE_UNAVAILABLE";
  if (values.length === 0 || values.includes("UNKNOWN")) return "UNKNOWN";
  return "PASS";
}

export function timingVerdict(
  possible: readonly [number, number] | null,
  allowed: readonly [number, number],
): Verdict {
  if (possible === null) return "EVIDENCE_UNAVAILABLE";
  if (
    ![...possible, ...allowed].every(Number.isFinite) ||
    possible[0] > possible[1] ||
    allowed[0] > allowed[1]
  )
    return "EVIDENCE_INVALID";
  if (possible[0] >= allowed[0] && possible[1] <= allowed[1]) return "PASS";
  if (possible[1] < allowed[0] || possible[0] > allowed[1]) return "FAIL";
  return "UNKNOWN";
}

export function presentedTimes(
  production: AuthoredProduction,
  maximumFrames = 100000,
): Rational[] {
  const result: Rational[] = [];
  const delivery = production.delivery;
  const [start, end] = delivery.interval.map(tick);
  for (let index = 0; index < maximumFrames; index++) {
    const time = frameTime(
      index,
      production.ticksPerSecond,
      delivery.fps,
      delivery.originTick,
      delivery.sampleOffset,
    );
    if (compare(time, end) >= 0) return result;
    if (compare(time, start) >= 0) result.push(time);
  }
  requireCondition(
    false,
    "FRAME_BUDGET_EXCEEDED",
    "Requested delivery exceeds the explicit frame budget; no partial success returned",
  );
}

function distanceToSegment(point: Point, a: Point, b: Point): number {
  const dx = b[0] - a[0];
  const dy = b[1] - a[1];
  const lengthSquared = dx * dx + dy * dy;
  if (lengthSquared === 0) return Math.hypot(point[0] - a[0], point[1] - a[1]);
  const t = Math.max(
    0,
    Math.min(
      1,
      ((point[0] - a[0]) * dx + (point[1] - a[1]) * dy) / lengthSquared,
    ),
  );
  return Math.hypot(point[0] - (a[0] + t * dx), point[1] - (a[1] + t * dy));
}

type Measurement = Omit<AssertionSample, "time">;

function measurePointing(
  assertion: Extract<Assertion, { kind: "pointing" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const origin = actor.anchors[assertion.originAnchor];
  const through = actor.anchors[assertion.throughAnchor];
  const target = frame.targets.find(
    (item) => item.id === assertion.targetRef,
  )!.point;
  const ray = [through[0] - origin[0], through[1] - origin[1]];
  const direction = [target[0] - origin[0], target[1] - origin[1]];
  // Independent scaling preserves atan2(cross,dot) and the forward sign without
  // overflowing/underflowing the products. Nonfinite subtraction refuses.
  if (![...ray, ...direction].every(Number.isFinite))
    return {
      verdict: "EVIDENCE_INVALID",
      code: "POINTING_NUMERIC_RANGE",
      observed: null,
    };
  const rayLength = Math.max(...ray.map(Math.abs));
  const targetLength = Math.max(...direction.map(Math.abs));
  if (rayLength === 0 || targetLength === 0) {
    verdict = "EVIDENCE_INVALID";
    code = "POINTING_DIRECTION_UNDEFINED";
  } else {
    for (let i = 0; i < 2; i++) {
      ray[i] /= rayLength;
      direction[i] /= targetLength;
    }
    const dot = ray[0] * direction[0] + ray[1] * direction[1];
    const cross = ray[0] * direction[1] - ray[1] * direction[0];
    observed = Math.abs(Math.atan2(cross, dot));
    if (
      observed > assertion.maxAngleErrorRad ||
      (assertion.forwardOnly && dot <= 0)
    ) {
      verdict = "FAIL";
      code = "POINTING_OUTSIDE_CONTRACT";
    }
  }
  return { verdict, code, observed };
}

function measureContact(
  assertion: Extract<Assertion, { kind: "kinematicContact" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const source = actor.anchors[assertion.sourceAnchor];
  const target = frame.targets.find((item) => item.id === assertion.targetRef)!;
  observed = target.segment
    ? distanceToSegment(source, target.segment[0], target.segment[1])
    : Math.hypot(source[0] - target.point[0], source[1] - target.point[1]);
  if (observed > assertion.maxDistance) {
    verdict = "FAIL";
    code = "CONTACT_OUTSIDE_CONTRACT";
  }
  return { verdict, code, observed };
}

function measureCrop(
  assertion: Extract<Assertion, { kind: "noUnpermittedCrop" }>,
  frame: ResolvedFrame,
): Measurement {
  const actor = frame.actors.find(
    (item) => item.id === assertion.scope.actorRef,
  )!;
  let verdict: Verdict = "PASS";
  let code = "WITHIN_CONTRACT";
  let observed: number | null = null;
  const part = actor.parts.find((item) => item.id === assertion.partRef)!;
  if (!part.visible) {
    verdict = "FAIL";
    code = "REQUIRED_PART_HIDDEN";
  } else if (part.kind === "rigid-raster") {
    verdict = "UNKNOWN";
    code = "RASTER_PAINT_SUPPORT_UNQUALIFIED";
  } else {
    const box = part.preViewportBounds!;
    // An authored permitted region cannot enlarge the actual renderer viewport.
    const left = Math.max(0, assertion.viewport[0]);
    const top = Math.max(0, assertion.viewport[1]);
    const right = Math.min(frame.delivery.width, assertion.viewport[2]);
    const bottom = Math.min(frame.delivery.height, assertion.viewport[3]);
    observed = Math.max(
      0,
      left - box[0],
      top - box[1],
      box[2] - right,
      box[3] - bottom,
    );
    if (observed > 0) {
      verdict = "FAIL";
      code = "UNPERMITTED_CROP";
    }
  }
  return { verdict, code, observed };
}

function checkSample(
  assertion: Assertion,
  frame: ResolvedFrame,
): AssertionSample {
  const result =
    assertion.kind === "pointing"
      ? measurePointing(assertion, frame)
      : assertion.kind === "kinematicContact"
        ? measureContact(assertion, frame)
        : measureCrop(assertion, frame);
  if (result.observed !== null && !Number.isFinite(result.observed)) {
    return {
      time: frame.time,
      verdict: "EVIDENCE_INVALID",
      code: "MEASUREMENT_NONFINITE",
      observed: null,
    };
  }
  return { time: frame.time, ...result };
}

export function evaluateProduction(input: unknown): EvaluationResult {
  const production = admitProduction(input);
  const presented = presentedTimes(production);
  const cache = new Map<string, ResolvedFrame>();
  const frameAt = (time: Rational): ResolvedFrame => {
    const key = time.num.toString() + "/" + time.den.toString();
    if (!cache.has(key)) cache.set(key, resolveAdmitted(production, time));
    return cache.get(key)!;
  };
  const assertions = production.evaluationContract.assertions.map(
    (assertion): AssertionResult => {
      const actor = production.actors.find(
        (item) => item.id === assertion.scope.actorRef,
      )!;
      const performance = actor.performances.find(
        (item) => item.id === assertion.scope.performanceRef,
      )!;
      if (assertion.scope.kind === "event") {
        const sample = checkSample(
          assertion,
          frameAt(eventTime(performance, assertion.scope.eventRef)),
        );
        return {
          assertionId: assertion.id,
          verdict: sample.verdict,
          coverage: {
            presentedSamples: 0,
            evaluatedSamples: 1,
            method: "authorized-event-only",
          },
          samples: [sample],
        };
      }
      const [start, end] = intervalTimes(
        performance,
        assertion.scope.intervalRef,
      );
      const times = presented.filter(
        (time) => compare(time, start) >= 0 && compare(time, end) < 0,
      );
      const count = times.length;
      if (!times.some((time) => compare(time, start) === 0))
        times.unshift(start);
      const samples = times.map((time) =>
        checkSample(assertion, frameAt(time)),
      );
      if (count === 0)
        samples.push({
          time: toJson(start),
          verdict: "EVIDENCE_UNAVAILABLE",
          code: "NO_PRESENTED_COVERAGE",
          observed: null,
        });
      return {
        assertionId: assertion.id,
        verdict: combineVerdicts(samples.map((sample) => sample.verdict)),
        coverage: {
          presentedSamples: count,
          evaluatedSamples: times.length,
          method: assertion.scope.coverage,
        },
        samples,
      };
    },
  );
  return {
    schemaVersion: "ducktyper-articulated-evaluation/1",
    source: { id: production.id, revision: production.revision },
    contract: {
      id: production.evaluationContract.id,
      revision: production.evaluationContract.revision,
    },
    verdict: combineVerdicts([
      ...assertions.map((assertion) => assertion.verdict),
      ...(production.evaluationContract.requiredPaintQualification
        ? ["UNKNOWN" as const]
        : []),
    ]),
    assertions,
    productionPaintQualification: "UNKNOWN",
  };
}

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"research/paper-cutout-recon-v1.md","encoding":"utf8","bytes":18949,"sha256":"1c9add91710a97cde6db9558496160054f08281d38e3e348edb6464adf7cbac3"} -->
~~~~~~~~~~~~text
**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

# Paper Mario evidence and a paper-cutout performance profile for DuckTyper

This is a self-contained research addendum to the DuckTyper IR Bible v4, prepared for the
operator before another elder review. It changes the proposed visual evaluation target;
it does not claim a new runtime capability or production-qualified animation.

## Decision and scope

The operator's target is believable 2D sticker construction. Anatomically seamless,
continuously deforming limbs are not the default success criterion. Adopt deliberate paper
articulation as the next comparison hypothesis: rigid pieces, designed overlap, readable
poses, controlled replacements and purposeful timing. Visible construction is a valid art
direction to test, not a license to pass accidental gaps or broken outlines.

Paper Mario provides evidence for combining component animation with changing drawings.
It does **not** establish that every game uses one rig, that everything is stepped, that
all characters expose their joints, or that a particular low frame rate makes animation
look like paper. The strongest transferable lesson is selective control of representation
and motion. A smoothly rotating stiff paper piece can remain convincing paper.

This recon inspected public source code and first-party interviews. No Nintendo assets,
ROMs or proprietary implementation were imported. No game was rebuilt or played for this
audit; no authored retail animation sequence was extracted or frame-counted. Engine
capability and developer intent are evidence; exact shipped choreography remains unknown.

## What the sources actually establish

### Paper Mario on Nintendo 64: component drawings and timed commands

The community decompilation identifies itself as work in progress and lists target ROM
hashes. It is reverse-engineered source, not an official Nintendo source release; this
audit did not independently verify a matching ROM build.

`SpriteComponent` stores a selected raster and palette, waiting time, position, rotation,
and scale. A sprite owns a component list. The command interpreter supports waiting,
changing or hiding the image, changing palette, position/rotation/scale, jumps and loops.
Drawing consumes the component's selected image and transforms. This supports a hybrid
of replacement drawings and transformed components, rather than requiring one complete
character bitmap for every output frame.

An important limit: the inspected parenting operation adds the parent's component
position. It is not evidence of full skeletal affine inheritance. We should retain our
specified transform semantics, not imitate a vaguely remembered Nintendo bone system.
The interpreter's waits do not establish an artistic exposure rate such as 12 fps.

Sources: [project provenance](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/README.md),
[component structures](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h#L41-L93),
[drawing](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c#L433-L470),
[commands and parent position](https://github.com/pmret/papermario/blob/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c#L494-L698).

### The Thousand-Year Door: evidence against an all-stepped rule

The independent noclip.website viewer's TTYD animation parser/player provides another
inspectable implementation, not Nintendo's original engine. Its node data includes
translation, rotation, scale and pivots. Playback interpolates vertex updates and node
values, while texture-selection and visibility changes apply at discrete boundaries.
Rendering composes group transforms through a hierarchy. These bytes support a mixture
of continuous motion and discrete visual changes; they do not establish how frequently
each mechanism appears in any particular character's animation.

The viewer's time conversion is not proof of a retail game's drawing exposure rate.
This finding also does not establish the implementation of the Switch remake, Sticker
Star, Color Splash or The Origami King. We do not need a series-wide engine claim to use
the demonstrated hybrid as a design reference.

Sources: [node transforms](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L734-L797),
[continuous and discrete updates](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L874-L965),
[hierarchical rendering](https://github.com/magcius/noclip.website/blob/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts#L967-L993).

### First-party intent: flatness is expressive material

Nintendo's Super Paper Mario interview describes designing the game around switching
between 2D and 3D perspectives. Flatness is a meaningful property of its world and play,
not merely an inferior approximation to a volumetric character.
[Nintendo interview, 30 August 2007](https://www.nintendo.com/en-gb/News/2007/Interview-Super-Paper-Mario-249673.html).

In Nintendo's Paper Jam developer Q&A, the team describes the contrast between solid and
flat characters and the effort needed to express Paper Mario's paper qualities across
settings. Paper Jam is a crossover, not evidence that every main-series game shares an
animation implementation. It supports treating material identity as an explicit design
goal. [Nintendo developer Q&A](https://play.nintendo.com/news-tips/news/mario-luigi-paper-jam-developer-questions-answers/).

The English Iwata Asks Sticker Star pages failed retrieval during this audit. Search
snippets and fan explanations were not promoted into technical findings. No claim here
depends on a guessed internal Nintendo authoring workflow.

## DuckTyper art direction to test

These are our proposals, not claims about Nintendo's exact production recipes.

| Element | Proposed paper behavior | Failure to distinguish from style |
|---|---|---|
| Limbs and accessories | Move complete flat pieces around named pivots; optional visible overlap or hinge construction | A finger fragment left on the torso; a hand detached from its intended joint |
| Piece edges | Choose outer sticker border, internal seam treatment and overlap policy per piece | Inconsistent doubled outlines or background slivers appearing only during motion |
| Faces and hands | Replace selected drawings for blink, mouth, grip or silhouette changes | Stretching one drawing until its identity or anatomy becomes illegible |
| Timing | Hold readable poses; choose brief transitions and settling; preserve pauses for acting | Uniform strobing, random jitter or missed speech and gesture timing |
| Turns | Author discrete facing/pose replacements; consider a separately specified paper-turn effect later | Stretching through a singular scale or mirroring asymmetric design without permission |
| Layering | Deliberate overlap; optional restrained, consistent contact-shadow treatment | Automatic heavy shadows that turn stickers into plastic volume |
| Deformation | Allow a declared bend/fold or squash when it serves the material and gag | Unbounded rubbery skinning applied because the engine supports it |

Make visibly assembled stickers one comparison condition. It needs designed seams and
complete underlying pieces, not simply the current masks with more outlines. Also test
a restrained condition with joints concealed by overlap. Compare both using the same
identity, poses and timing before selecting the cast's shared visual language.

A sprite sheet is storage for part or pose drawings. Its layout alone supplies neither
a rig nor acting. Nano Banana candidates should be requested as registered, complete
parts or named replacement poses with consistent scale, border treatment and overlap
allowance. Keep part extraction, hidden completion, new artwork and rig binding distinct
in provenance. A newly drawn paper edge can be desirable while deliberately differing
from the canonical source; it must not be reported as an exact pixel extraction.

## What the current IR can actually express

Code inspected at DuckTyper commit `24fd0e8721804f32bc55a38464564fecae5cc50a`.
The Bible remains `ducktyper-ir-bible-review-draft-v4-2026-09-07.md`; this addendum does not
silently rewrite it or change its numeric contracts.

| Control | Implemented evidence | Consequence |
|---|---|---|
| Independently attached cutouts | `schema.ts:119`, `resolve.ts:330`, `render.ts:82`: rigid raster binding resolves to a matrix and verified inline image | Existing basis for paper components; actual rigidity still depends on the admitted transforms |
| Held transform poses | `channels.ts:61`: `stepAfter` selects the previous key between keys, the new value at its key | Pose exposure can differ from delivery fps without a new interpolation primitive |
| Smooth transforms | `schema.ts:154`, `channels.ts:72`: linear and cubic-Bezier interpolation | Selective smooth movement is already available |
| Static stacking and visibility | `schema.ts:80`, `resolve.ts:351,410`, `render.ts:56` | Existing part order and visibility are resolved and consumed by rendering |
| Whole-clip cel sampling | `tests/prepared-consumer.test.ts:133`: exact 12-to-30 sample-and-hold behavior | Prepared cel playback exists; it is not a component attachment-swap track |
| Animated part images, visibility and ordering | `TrackSchema` at `schema.ts:167` only admits transform channels | A real implementation gap, despite the broader Bible describing these operations |
| Paper-specific acceptance | Current raster crop evaluation returns UNKNOWN at `evaluate.ts:194` | Existing geometric or hash checks cannot certify the desired paper appearance |

All code paths above are under `packages/rigging/`. Resolve-to-render data flow was read,
not inferred from a type alone. The existing nine-file rigging suite ran on Node24:
90 tests passed. That is implementation regression evidence, not a perceptual verdict.

Bible v4 already requires atomic attachment/order changes at exact stepAfter event times
(around line1124), allows deliberately discontinuous loop styles (line242), and distinguishes
representation capabilities (line129). Complete those contracts when implementing the
controls. Do not present this recon as discovering entirely absent concepts in the Bible.

## Proposed Bible addendum contract: paper performance

Expose authorial intent as reviewable data. The following are conceptual fields for the
next schema proposal, **not accepted JSON keys in today's runtime**:

1. **Material and construction:** piece IDs, rigid/cut/fold policy, pivot and overlap
   relationships, approved internal seams, border treatment, front/back/facing applicability,
   and which pixels are canonical, hidden completion or newly authored artwork.
2. **Drawing selections:** a finite set of hashed images per attachment, registration and
   semantic pose IDs. Exact-time, atomic drawing/visibility/draw-list changes must validate
   the whole resulting state. Refuse missing images, conflicting writes and duplicate order.
3. **Performance style:** held versus interpolated channels, explicit pose exposure times,
   transition policy and approved motion envelope. Do not impose a global low fps or add
   undocumented resampling. Reuse exact rational time and the existing stepAfter semantics.
4. **Material restrictions:** keep full affine inheritance specified. A paper profile can
   constrain effective scale/shear or require a separately specified compensation method;
   it cannot silently reinterpret the bone equations. Turning through zero scale remains
   inadmissible; front/back swaps need their own admitted representation.
5. **Evidence and judgment:** track identity, silhouette, edge completeness, intended overlap,
   anchor/contact behavior, prop grip and pose readability separately. An intentional pose
   discontinuity is judged against the declared transition policy, not a universal smoothness
   score. Freeze the evaluated profile, art and render hashes with the result.

Boundaries to specify before implementation: no replacement keys means the static binding;
a missing referenced image refuses; simultaneous edits are one validated transaction;
empty/repeated exposure states have explicit semantics; loop endpoints follow the declared
pose/contact policy. Preserve required part visibility and narrative timing during holds.
No policy may silently downgrade an existing assertion to improve the score.

Through ZEO Runtime, Codex should inspect the same resolved draw list, selected images,
times and contacts that the renderer consumed. Optimizable leaves can include approved
pose timings, pivot offsets within declared bounds and drawing choices. Material identity,
asset provenance and protected assertions remain constraints. Before/after renders at
delivery size are essential: scalar metrics can narrow candidates but cannot independently
certify a believable sticker character. Record UNKNOWN when evidence is insufficient.

## Reinterpret the three-character experiment without rewriting its receipts

SOW20's six builds and 54 frames remain valid evidence of canonical partition, transforms
and rendering. They did not certify fluid acting or establish that cloth deformation was
necessary. SOW21's next-act emphasis on garment continuity is refined by this operator
direction: first decide whether that boundary should be a visible paper joint.

| Character | Next paper-specific question |
|---|---|
| Mator | Does a designed forearm/hand overlap make the hinge read as intentional construction while preserving the outline? |
| ProfRod | Can a complete sleeve and hand act as readable paper pieces without cloth simulation? Compare exposed seam and concealed overlap. |
| Quackster | Can complete wing/sleeve pieces preserve the layered robe design? Evaluate staff/grip binding separately; it was not animated in the prior comparison. |

Do not relabel all prior seam defects as aesthetic success. Unassigned chips, unexpected
holes and lost grip remain defects unless a specific intentional separation is authored.
Conversely, do not reject a designed joint just because it is visible. All three characters
remain unqualified for production paint and the complete motion envelope.

The next experiment should compare existing extraction, concealed paper overlaps and
visible assembled pieces across all three characters. Separate construction from timing:
first use identical poses/exposures; then compare held and selectively interpolated acting
with the selected construction fixed. Include rest, anticipation, gesture, held apex,
return and a loop boundary at actual delivery size. Proposed exposure counts are experiment
parameters, never claims about Nintendo's frame rates. No provider call is needed until
the required complete-piece inventory and reference registration are explicit.

## Reproducibility and limits

Source bytes were fetched from the two exact commits linked above on 2026-09-08.
The embedded JSON ledger records source URL, byte count and SHA256, plus hashes of the
inspected local runtime files. It lets a reviewer verify the referenced revisions without
bundling Nintendo artwork or copying the decompilation into our product.

This is a research finding and a proposed paper-performance contract. No runtime schema,
production asset, animation qualification or elder approval changed in this recon.
The source viewer was inspected, not executed against a game asset. Deliberately visible
joint construction remains our hypothesis for the next rendered comparison.

### Embedded source ledger

```json
{
  "accessed": "2026-09-08",
  "method": "Static source inspection; no ROM build or gameplay capture",
  "sources": [
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/README.md",
      "bytes": 2105,
      "sha256": "d44a9a4acfc76af145628a8aa5f5b3aa07989ebc1172a3f88d08757c0088f4cc"
    },
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.h",
      "bytes": 5435,
      "sha256": "6e5ade78735a77a6e3010f90ae50338af2ec35a197479ac995187720a2356e8d"
    },
    {
      "url": "https://raw.githubusercontent.com/pmret/papermario/3fcff7b4c5917d42379da34110349f23207a2288/src/sprite.c",
      "bytes": 45765,
      "sha256": "745ee7697e8302e6a2074b1827b551789269d7301e211e4fec5398061ceb844f"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/README.md",
      "bytes": 4244,
      "sha256": "4b8a5a1be6dde9847f75350acfe357789f076b2878815dc5a46e6aa5bcf0db7b"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/LICENSE",
      "bytes": 1610,
      "sha256": "5f97160a2f8c09e33a329540c9dbc7333b5ce951c7cca70b28017d2ffdf9602a"
    },
    {
      "url": "https://raw.githubusercontent.com/magcius/noclip.website/6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6/src/PaperMarioTTYD/AnimGroup.ts",
      "bytes": 49089,
      "sha256": "b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/schema.ts",
      "bytes": 8924,
      "sha256": "2584dd9e07f68d757c2b503c55b8ce85219841b59310e306cc756d734ad4d9b8"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/channels.ts",
      "bytes": 4886,
      "sha256": "2dea093b4e82e107d2fd51079d0295fdeb3d73fc07852272d653dc594034e4d7"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/resolve.ts",
      "bytes": 13592,
      "sha256": "7d68b32f1dbc174badc77f4b96ebd0be68684e4f8609f589e0592d01c2f22848"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/render.ts",
      "bytes": 3394,
      "sha256": "677acd0b4ef4b89df30b4bf43e31e871bb59e5ebb667a487888abd91eae2a52f"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/src/evaluate.ts",
      "bytes": 10477,
      "sha256": "603d12dd5b2017afbc0bb60bbcc618b5b3b2265437471ad3f49118dad19fef2d"
    },
    {
      "url": "https://raw.githubusercontent.com/rodriveracom/ducktyper/24fd0e8721804f32bc55a38464564fecae5cc50a/packages/rigging/tests/prepared-consumer.test.ts",
      "bytes": 10430,
      "sha256": "fbf8f246114577a697858a5730200ea32ddda3038c857a1e22ee837b8b01c5eb"
    }
  ]
}
```

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"probe/dtp3-noclip-timing-probe-v1.cjs","encoding":"utf8","bytes":6170,"sha256":"cdb23ae7b8c806b0fdd3b8300d3900822a3c7b92cae364a9813fe3798047c161"} -->
~~~~~~~~~~~~text
// PROVES: Selected original noclip methods have the reported history dependence on synthetic inputs, without a GPU or game assets.
// PAID-FAILURE: DTP3 SOW23 source recon found exact-frame mutation and integer-frame caching unsuitable for arbitrary-time production resolution.
// proven-at: magcius/noclip.website@6b16cfda00ef5af3ee2a66d8b928bb0bf700e5b6
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const crypto = require('node:crypto');
const assert = require('node:assert/strict');
const [root, compiler] = process.argv.slice(2);
assert(root && compiler, 'Usage: node probe.cjs NOCLIP_ROOT EXISTING_TYPESCRIPT_MODULE');
const ts = require(path.resolve(compiler));
const hashes = {};
function read(relative) {
  const bytes = fs.readFileSync(path.join(root, relative));
  hashes[relative] = crypto.createHash('sha256').update(bytes).digest('hex');
  return ts.createSourceFile(relative, bytes.toString('utf8'), ts.ScriptTarget.Latest, true);
}
function member(source, className, name) {
  const classes = source.statements.filter(n => ts.isClassDeclaration(n) && n.name.text === className);
  assert.equal(classes.length, 1);
  const matches = classes[0].members.filter(n => n.name?.getText(source) === name);
  assert.equal(matches.length, 1);
  return matches[0].getText(source);
}
function compile(source, bindings = {}) {
  const context = vm.createContext(bindings);
  vm.runInContext(ts.transpileModule(source, {compilerOptions: {target: ts.ScriptTarget.ES2022}}).outputText, context);
  return context.Probe;
}
const origami = read('src/PaperMarioTheOrigamiKing/render.ts');
const constants = origami.statements.filter(ts.isVariableStatement).flatMap(n => [...n.declarationList.declarations]);
const frameTime = constants.filter(n => n.name.getText(origami) === 'FRAME_TIME');
assert.equal(frameTime.length, 1);
const frameTimeValue = Number(frameTime[0].initializer.getText(origami));
assert.equal(frameTimeValue, 0.03);
const Origami = compile(`class Probe {${member(origami, 'OrigamiModelRenderer', 'runBVS')}\n${member(origami, 'OrigamiModelRenderer', 'runSKA')}}; globalThis.Probe = Probe;`, {FRAME_TIME: frameTimeValue});
function runVisibility(deltas) {
  const x = new Origami();
  x.currentBVSFrame = 0;
  x.modelData = {boneVisibilityAnimation: {frameCount: 10}, boneVisibilityFrames: new Map([[1, new Map([[0, true]])]])};
  x.shapeRenderers = [{shapeData: {shape: {boneIndex: 0}, visible: false}}];
  for (const deltaTime of deltas) x.runBVS({deltaTime});
  return {time: x.currentBVSFrame, visible: x.shapeRenderers[0].shapeData.visible};
}
const directVisibility = runVisibility([80]);
const visitedVisibility = runVisibility([40, 40]);
assert.equal(directVisibility.time, visitedVisibility.time);
assert.equal(directVisibility.visible, false);
assert.equal(visitedVisibility.visible, true);
function runSkeleton(deltas) {
  const x = new Origami();
  x.currentSKAFrame = 0;
  x.lastComputedSKAFrame = -1;
  x.modelData = {skeletonAnimation: {frameCount: 10}, computeSmoothRigidMatrices() {}};
  const sampled = [];
  x.computeBonesSRT = t => sampled.push(t);
  for (const deltaTime of deltas) x.runSKA({deltaTime});
  return {time: x.currentSKAFrame, sampled};
}
const directSkeleton = runSkeleton([50]);
const visitedSkeleton = runSkeleton([40, 10]);
assert.equal(directSkeleton.time, visitedSkeleton.time);
assert.deepEqual(directSkeleton.sampled, [1.5]);
assert.deepEqual(visitedSkeleton.sampled, [1.2]);

const ttyd = read('src/PaperMarioTTYD/AnimGroup.ts');
assert.equal(hashes['src/PaperMarioTTYD/AnimGroup.ts'], 'b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1');
const find = ttyd.statements.filter(n => ts.isFunctionDeclaration(n) && n.name.text === 'findKeyframe');
assert.equal(find.length, 1);
const TTYD = compile(`${find[0].getText(ttyd)}\nclass Probe {${['animReset', 'animUpdFrame', 'animUpd'].map(name => member(ttyd, 'AnimGroupInstance', name)).join('\n')}}; globalThis.Probe = Probe;`);
function blank(time) {return {time, vtxPosUpd: [], vtxNrmUpd: [], texMtxUpd: [], visUpd: [], nodeUpd: []};}
function runTTYD(times) {
  const x = new TTYD();
  x.animVtxPos = null;
  x.animVtxNrm = null;
  x.animGroupData = {animGroup: {texMtxs: [{textureIdxAdd: 0, transS: 0, transT: 0}], vis: false, node: new Float32Array([0])}};
  x.animTexMtx = [{copy(o) {Object.assign(this, o);}}];
  x.animVis = {value: false, copy(value) {this.value = value;}, setBit(index, value) {assert.equal(index, 0); this.value = value;}};
  x.animNode = new Float32Array(1);
  const changed = blank(1);
  changed.visUpd.push({indexDelta: 0, value: true});
  changed.texMtxUpd.push({indexDelta: 0, textureIdxDelta: 1, transSDelta: 0, transTDelta: 0});
  const anim = {loop: false, timeStart: 0, timeEnd: 3, keyframes: [blank(0), changed, blank(3)]};
  for (const time of times) x.animUpd(anim, time);
  return {time: times.at(-1), visible: x.animVis.value, textureIndex: x.animTexMtx[0].textureIdxAdd};
}
const ttydDirect = runTTYD([2]);
const ttydVisited = runTTYD([0, 0.5, 1, 2]);
const ttydReverse = runTTYD([2, 0.5, 2]);
assert.deepEqual(ttydDirect, {time: 2, visible: true, textureIndex: 1});
assert.deepEqual(ttydDirect, ttydVisited);
assert.deepEqual(ttydDirect, ttydReverse);
assert.deepEqual(runTTYD([2, 0.5]), {time: 0.5, visible: false, textureIndex: 0});
console.log(JSON.stringify({
  method: 'AST-extracted original methods transpiled with installed TypeScript; synthetic model/keyframe state; no constructor, GPU or game assets',
  compilerVersion: ts.version,
  hashes,
  origamiVisibility: {direct: directVisibility, visited: visitedVisibility, sameTargetDifferentState: true},
  origamiSkeletonSampling: {direct: directSkeleton, visited: visitedSkeleton, sameTargetDifferentSample: true},
  ttydDiscreteReplay: {direct: ttydDirect, visited: ttydVisited, reverse: ttydReverse, rewind: runTTYD([2, 0.5]), testedHistoryIndependent: true},
  limitations: ['Method-level behavior only, not rendered gameplay', 'Synthetic keys do not establish prevalence in retail assets', 'Selected TTYD discrete replay cases do not certify every channel, loop or endpoint'],
}, null, 2));

~~~~~~~~~~~~
<!-- PAPER_END -->

<!-- PAPER_RECORD {"path":"evidence/timing-probe-v1.json","encoding":"utf8","bytes":1515,"sha256":"8909b95605fef241580c93dda17abfe8018c9a697120b834b238997a4048b94a"} -->
~~~~~~~~~~~~text
{
  "method": "AST-extracted original methods transpiled with installed TypeScript; synthetic model/keyframe state; no constructor, GPU or game assets",
  "compilerVersion": "5.9.3",
  "hashes": {
    "src/PaperMarioTheOrigamiKing/render.ts": "6721b921ea33e0da172b8b93b124fa1e22571db0cea67338984d664c42ef2b26",
    "src/PaperMarioTTYD/AnimGroup.ts": "b1afb69ec7d07b4418a7ef523e997fee38a34a9030c663a77db1e2ad895e09c1"
  },
  "origamiVisibility": {
    "direct": {
      "time": 2.4,
      "visible": false
    },
    "visited": {
      "time": 2.4,
      "visible": true
    },
    "sameTargetDifferentState": true
  },
  "origamiSkeletonSampling": {
    "direct": {
      "time": 1.5,
      "sampled": [
        1.5
      ]
    },
    "visited": {
      "time": 1.5,
      "sampled": [
        1.2
      ]
    },
    "sameTargetDifferentSample": true
  },
  "ttydDiscreteReplay": {
    "direct": {
      "time": 2,
      "visible": true,
      "textureIndex": 1
    },
    "visited": {
      "time": 2,
      "visible": true,
      "textureIndex": 1
    },
    "reverse": {
      "time": 2,
      "visible": true,
      "textureIndex": 1
    },
    "rewind": {
      "time": 0.5,
      "visible": false,
      "textureIndex": 0
    },
    "testedHistoryIndependent": true
  },
  "limitations": [
    "Method-level behavior only, not rendered gameplay",
    "Synthetic keys do not establish prevalence in retail assets",
    "Selected TTYD discrete replay cases do not certify every channel, loop or endpoint"
  ]
}

~~~~~~~~~~~~
<!-- PAPER_END -->
