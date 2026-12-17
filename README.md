# Empty 2D

![Empty 2D](https://raw.githubusercontent.com/blazium-games/template_2d_empty/master/docs/media/header.png)

![Empty 2D screenshot](https://raw.githubusercontent.com/blazium-games/template_2d_empty/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_2d_empty/blob/master/docs/media/preview.mp4)

A blank 2D root. Add a camera and make it current before you build on this.

Follow-on scene: `scenes/sheet.tscn`.

## What you get

- `scenes/opener.tscn`, an empty `Node2D` main scene with no camera. Use it when you want to start a 2D game from nothing but still keep the shared input map, pause, crash reporting, and tests.
- A `Welcome` overlay on the opener (`scenes/welcome.tscn`, `scripts/welcome.gd`). It sits on its own `CanvasLayer`, so the root stays empty. It explains the next step, shows live whether a camera is current, and gives feedback (text, a soft sound, a small shake) for each rule. Delete the `Welcome` node when you start building; the rules keep working without it.
- A shared pause veil (`scenes/pause_veil.tscn`): "Paused / Esc to resume" with a soft click, in both scenes.
- One small rule to copy: the follow-on sheet stays shut until you press Space. F or a left click before that does nothing.
- `scenes/sheet.tscn`, a follow-on example: a current `Camera2D` (`SheetLens`, zoom 3), a small `TileMapLayer` island (`Field`), a few animated pixel sprites, and a HUD card (`scenes/sheet_hud.tscn`). It is scenery to replace, not a game.
- Pixel-art defaults: nearest texture filtering, the m5x7 pixel font in `assets/hub_theme.tres`, and a dark clear colour.
- A missing-camera error on purpose. On the opener, `BootGuard` and the presenter both report that there is no current camera. That is the reminder to add one, not a broken build.

## How to play

1. Press Play. Behind the welcome card the window is empty: that is the blank root.
2. Press F or left click first: the card says "Not yet: press Space first" and the sheet stays shut.
3. Press Space to mark the sheet ready (a soft confirm sound plays).
4. Press F or left click to open `scenes/sheet.tscn`.
5. Escape pauses and resumes. Input does not reach the opener while paused.

WASD is in the input map for you to use, but this starter has nothing to move yet.

To watch a scripted run of those steps with a caption bar, run `tools/capture/capture.tscn`. It prints `DEMO ok` lines for each check and quits after about 14 seconds. Set `DEMO_NO_CAPTIONS=1` to hide the captions.

## Where to start editing

- `scripts/rules.gd` holds the rules (`may_sheet`, `zoom_ready`, `lens_ready`). Change these first.
- `scenes/opener.tscn` is the main scene. Add your `Camera2D` here and tick Enabled. The welcome card turns green when it sees a current camera.
- `scripts/presenter.gd` reads input and switches to the sheet.
- `scenes/sheet.tscn` is where the follow-on content goes. Paint more tiles on `Field` with the TileMap editor.
- `assets/hub_theme.tres` holds the font and panel style used by every overlay.
- `tests/gdscript/test_loop.gd` tests the rules. Add a test for each new reject.
- `docs/engineer.md` has the longer guide.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD or the left stick moves. Space or the south gamepad button leaps. Escape or Start pauses. F, left click, or the west gamepad button is the primary action.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_empty2d, reset_empty2d, set_halt, exercise_empty2d`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). Docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur`, the `@blazium-games/cli` package. The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

The pixel art, font, and sounds are CC0. See [assets/CREDITS.md](assets/CREDITS.md).

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).
