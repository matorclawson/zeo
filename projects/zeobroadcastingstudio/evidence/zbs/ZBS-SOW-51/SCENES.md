# Ecamm follows the cues

You press **→** in the Director. The card goes on air **and** Ecamm switches to the camera scene that card needs. You never touch Ecamm while you talk.

| When this is on air | Ecamm shows the scene | What the viewer sees |
|---|---|---|
| You, a question, a title, a takeaway, a panel | **Studio Camera** | you, full frame, with the card over you |
| A wide diagram, code, paper, transcript, comparison or simulation | **Studio Stage** | the card fills the frame; you are live in the little circle bottom left |
| A SCREEN cue (optional scene) | **Studio Screen** | the shared screen inside the window frame |

It comes from `server/ecamm.ts`, through Ecamm Live's own Remote Control API (the one the Stream Deck plugin and Bitfocus Companion use). The switch lands about half a second after the card.

## The one line in the Director

Under the Director's header there is one line that starts with **ECAMM**:

- **Green, "on Studio Camera · follows the cues":** all good. Just talk.
- **Amber:** it says the one thing to do, in words: open Ecamm, approve the studio, or add a missing scene. **The graphics work anyway**; only the automatic scene switch waits.
- The buttons on the right, **Camera · Stage · Screen**, switch Ecamm by hand and pause following. **Auto** turns following back on.

If Ecamm ever does something you don't want mid-take, click the scene you want. Following stops until you click **Auto**. Keep talking.

## Set up once (15 minutes, on the Mac that runs Ecamm)

Menu names follow Ecamm's help center; your version may word one slightly differently.

### 1. Let the studio control Ecamm

1. Open **Ecamm Live**.
2. Open the Director. Within a few seconds the ECAMM line says **Approve "ZBS Studio" once in Ecamm Live**.
3. In Ecamm, allow **ZBS Studio**: in the prompt if one appears, otherwise under **Ecamm Live → Settings → Remote Control**.
4. The line turns green, or tells you which scene to add next.

You approve once. The studio keeps its identity in `data/ecamm-client.json`. Do not delete that file, or Ecamm asks again.

### 2. Scene "Studio Camera"

This is the scene you already have: your main camera full frame, with the overlay widget on top.

- Rename it **Studio Camera**, exactly like that (double-click the scene's name in Ecamm's Scenes list).
- The overlay widget is in **SHOW IN ALL SCENES** (SHOW-DAY B5). Leave it there, and every scene gets the graphics.

### 3. Scene "Studio Stage": the little camera in the circle

1. In the Scenes list, **duplicate** Studio Camera and name the copy **Studio Stage**.
2. Keep the full-frame camera as the background. Then any split second before the card covers the frame still shows you, never black.
3. Add a camera **again, as a second, small source** (picture in picture). Use the same camera, or a second camera for a closer shot, and it will be "the little camera rolling" in the circle.
4. Select the small source and type its position and size in the inspector.

   | Ecamm output | Position | Size |
   |---|---|---|
   | 4K (3840 × 2160) | x **260**, y **1400** | **600 × 600** |
   | 1080p | x **130**, y **700** | **300 × 300** |

5. Crop or zoom the small source so your **face fills the square**. The card hides everything outside the circle, so the square's corners never show.
6. **Check it:** in the Director, go to any diagram card. Your face must sit inside the blue ring. If it is off, nudge the small source, not the card.

### 4. Optional: scene "Studio Screen"

1. Duplicate **Studio Stage** and name the copy **Studio Screen**.
2. Add **Screen Share** as the background source, sized to the SCREEN frame's hole (SHOW-DAY Part E has the numbers).
3. Keep the small camera.

Without this scene, SCREEN cues stay on Studio Camera and you switch the screen share by hand, as before.

### 5. Test it (2 minutes)

In the Director, step through a question, then a diagram, then a question again. Watch Ecamm's picture: camera, then the circle, then camera. The ECAMM line names each scene as it lands.

## When something is off

| The line says | Do |
|---|---|
| Ecamm Live not found on the network | Open Ecamm on its Mac. Both Macs must be on the same network. |
| Approve "ZBS Studio"… / Ecamm refused… | Step 1. |
| Ecamm has no scene named "…" | Name the scene exactly as quoted. Capital letters count. |
| Lost Ecamm… looking again | Nothing: it reconnects by itself. Ecamm picks a new port every launch, and the studio finds it again. |
| last switch failed | Click the scene button you want. Following resumes with **Auto**. |

**For the person running the studio:**

- `ECAMM=off` turns the bridge off.
- `ECAMM_HOST=host:port` skips Bonjour discovery.
- `ECAMM_CAMERA_SCENE`, `ECAMM_STAGE_SCENE` and `ECAMM_SCREEN_SCENE` rename the scenes it looks for.
- The Director reads the bridge's state at `GET /api/ecamm`, and sets it with `POST /api/ecamm {auto | layout}`, which needs the control header.
