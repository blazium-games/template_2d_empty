# Empty 2D

A blank 2D root. Add a camera and make it current before you build on this.

This is a starter, not a full game. The opener stays the main scene. The follow-on scene is scenes/sheet.tscn. Advance only when the new rule allows it.

## Files

- scenes/opener.tscn is the main scene. The layout lives here so the editor is not empty.
- scenes/sheet.tscn is the follow-on scene: a current Camera2D (SheetLens), a TileMapLayer island (Field), animated pixel sprites, and scenes/sheet_hud.tscn.
- scenes/welcome.tscn and scripts/welcome.gd are the opener's welcome card on its own CanvasLayer. The presenter calls react("marked") or react("shut") on it if the node exists. Delete the Welcome node when you start building.
- scenes/pause_veil.tscn and scripts/pause_veil.gd show "Paused" whenever the tree is paused.
- assets/ holds the CC0 art, font, and sounds (see assets/CREDITS.md) and hub_theme.tres.
- scripts/rules.gd holds the loop and the reject. Autowork tests this file. It does not need a window.
- scripts/presenter.gd reads input and calls the rules. It looks up nodes in the scene.
- autoload/boot_guard.gd checks the input map, clamps volume to 0..1, and pauses on halt.
- autoload/launch_events.gd sends session_start, boot_ok, first_input, session_end, and quit only after app_id and build_id are both set.
- mcp/register.gd registers the game MCP tools.
- tests/gdscript holds the Autowork tests.
- tools/check_names.py fails if a gameplay declaration matches the source template.
- docs/crash-reporting.md explains the sidecar.

## Extend

`zoom_ready(zoom)` rejects a zoom at or below 0. `scenes/sheet.tscn` requires a positive zoom. The sheet already has sprites and a tile island; replace them with your own.

Change the rule first, then the scene, then the presenter. Add an Autowork test for the new reject. Run the name check before you save a new declaration.

## Editor MCP

http://127.0.0.1:6506/mcp

This is the engine catalog. Use it to inspect the scene, scripts, and Autowork tools. The project sets blazium/justamcp/server_enabled and override_editor_settings so the editor listens on 6506. Autowork tools are enabled. Headless Autowork still needs --enable-mcp or the editor host stays off. Do not dump the whole catalog. Call blazium_list_toolsets, then one toolset.

## Game MCP

http://127.0.0.1:6507/mcp

This host only exposes tools from res://mcp/register.gd:

- read_empty2d reads the live rules on /root/Opener. If the scene is not running, the tool returns scene_down.
- reset_empty2d resets those live rules.
- set_halt pauses through BootGuard. Pass halted, or omit it to toggle.
- exercise_empty2d calls one rule function. Pass action and an args array. Actions: sheet_label_ok, lens_ready. Names that start with an underscore are rejected. This is not eval.
- starter_brief is a prompt with this same guidance.

.cursor/mcp.json points Cursor at both hosts when this folder is the workspace.

Only one starter can listen at a time. Every starter uses ports 6506 and 6507.

## Tests

```
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

The welcome card explains how to add a camera. BootGuard checks for a current camera on startup when the opener has other children or the welcome card is removed.
