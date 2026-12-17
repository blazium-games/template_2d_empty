# Review: Empty 2D (phase 2)

## What was missing or weak

- Readability: Play showed a plain grey window. Nothing told a new user that the emptiness and the missing-camera error were on purpose, or what to do next. The Space-then-F rule had no visible feedback: an early F did nothing, silently.
- Art: none. `scenes/sheet.tscn` was a flat grey `Polygon2D` with a camera, so the "follow-on" scene gave no hint of how a 2D scene is usually put together (tiles, sprites, a zoomed pixel camera).
- Audio: none.
- Feedback: pause had no on-screen state; the capture driver had to print state itself.
- Docs: README media used relative paths that break in the release zip; no credits or publishing section.

## What changed

- Opener stays an empty, camera-free `Node2D`. A `Welcome` overlay (`scenes/welcome.tscn`) on its own `CanvasLayer` explains the next step ("Add a Camera2D to scenes/opener.tscn and tick Enabled"), shows live camera status (amber "none yet", green once a camera is current), ticks the Space step, and answers an early F/click with "Not yet: press Space first", a soft error tone, and a small sideways nudge. All its controls ignore the mouse, so clicks still reach the presenter. The presenter only calls `react()` if the node exists, so deleting it is safe.
- Shared pause veil (`scenes/pause_veil.tscn`) with "Paused / Esc to resume" and a soft click, used on both scenes.
- `scenes/sheet.tscn`: purple tiled backdrop, a `TileMapLayer` grass island and floating platform (Pixel Adventure terrain), animated Ninja Frog idle, cherries and checkpoint flag, `SheetLens` at zoom 3, a HUD card that names the current camera, a confirm sound on arrival, "Made with Blazium".
- Project: nearest canvas filtering, dark clear colour (#16111F), m5x7 pixel font with antialiasing off, Hub colours (#231C37 panels, #AD41DE accents) in `assets/hub_theme.tres`.
- Capture driver: Hub-styled caption bar; `DEMO_NO_CAPTIONS=1` hides it for header frames.
- README: absolute media URLs, header image, updated play steps and files, "Publish on Blazium Games", "Credits". `docs/engineer.md` lists the new files. `assets/CREDITS.md` added. `docs/.gdignore` added.
- Gameplay rules, node names (`Opener`, `Follow`, `SheetLens`, `Field`), tests and MCP tools are unchanged.

## Still left

- The missing-camera `ERROR` lines on the opener are intentional and still print on every boot.
- No music: a blank starter should stay quiet.
- The sheet is scenery only. There is no player controller (by design; WASD is mapped but unused).
- The overlay text is English only.
