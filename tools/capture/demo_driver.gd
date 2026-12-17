extends Node

# Scripted demo for Empty 2D. Run tools/capture/capture.tscn to watch it, or
# record it with --write-movie. It loads the real opener, presses the real
# keys, and prints DEMO lines so a run doubles as a smoke test.

const OPENER := "res://scenes/opener.tscn"
# Each step is [seconds, action, caption]. Input is applied on the next
# frame, so every check_* step sits a little after the press it verifies.
const STEPS := [
	[1.5, "primary_key", "F before Space: the sheet stays shut"],
	[2.2, "check_shut", "F before Space: the sheet stays shut"],
	[3.0, "primary_click", "Left click before Space: still shut"],
	[3.7, "check_shut", "Left click before Space: still shut"],
	[4.5, "halt", "Escape pauses the starter"],
	[5.0, "check_paused", "Escape pauses the starter"],
	[5.5, "leap", "Space while paused: ignored"],
	[6.2, "check_unmarked", "Space while paused: ignored"],
	[7.0, "halt", "Escape again resumes"],
	[7.5, "check_resumed", "Escape again resumes"],
	[8.5, "leap", "Space marks the sheet ready"],
	[9.2, "check_marked", "Space marks the sheet ready"],
	[10.0, "primary_click", "Left click opens scenes/sheet.tscn"],
	[11.0, "check_sheet", "scenes/sheet.tscn has a current camera"],
	[14.0, "finish", "Done: blank root, one gate, one camera"],
]

var clock := 0.0
var step_at := 0
var caption := "scenes/opener.tscn: a blank 2D root with no camera"
var failures: PackedStringArray = []
var hud: Label

# DEMO_NO_CAPTIONS=1 hides the caption bar for clean header frames.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var layer := CanvasLayer.new()
	layer.layer = 30
	layer.visible = OS.get_environment("DEMO_NO_CAPTIONS") != "1"
	add_child(layer)
	var bar := PanelContainer.new()
	bar.theme = load("res://assets/hub_theme.tres")
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.position = Vector2(300, 640)
	bar.custom_minimum_size = Vector2(680, 0)
	layer.add_child(bar)
	hud = Label.new()
	hud.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bar.add_child(hud)
	_open_opener.call_deferred()

# Keep this node alive across scene changes: the opener becomes the current
# scene, so the presenter's change_scene_to_file frees it, not the driver.
func _open_opener() -> void:
	var opener: Node = load(OPENER).instantiate()
	get_tree().root.add_child(opener)
	get_tree().current_scene = opener

func _process(delta: float) -> void:
	clock += delta
	while step_at < STEPS.size() and clock >= STEPS[step_at][0]:
		_run(STEPS[step_at][1])
		caption = STEPS[step_at][2]
		step_at += 1
	hud.text = caption

func _run(kind: String) -> void:
	var rules := _rules()
	match kind:
		"primary_key":
			_tap(KEY_F)
		"primary_click":
			_click()
		"halt", "leap":
			_tap(KEY_ESCAPE if kind == "halt" else KEY_SPACE)
		"check_shut":
			_expect_scene("Opener", "primary before leap is rejected")
		"check_paused":
			_check(get_tree().paused, "halt pauses the tree")
		"check_unmarked":
			_check(rules != null and not rules.sheet_marked, "leap while paused is ignored")
		"check_resumed":
			_check(not get_tree().paused, "halt again resumes")
		"check_marked":
			_check(rules != null and rules.may_sheet(), "leap marks the sheet ready")
		"check_sheet":
			_expect_scene("Follow", "primary after leap opens the sheet")
			_check(get_viewport().get_camera_2d() != null, "sheet camera is current")
		"finish":
			_finish()

func _tap(code: Key) -> void:
	for down in [true, false]:
		var key := InputEventKey.new()
		key.physical_keycode = code
		key.keycode = code
		key.pressed = down
		Input.parse_input_event(key)

func _click() -> void:
	for down in [true, false]:
		var press := InputEventMouseButton.new()
		press.button_index = MOUSE_BUTTON_LEFT
		press.position = Vector2(640, 360)
		press.global_position = press.position
		press.pressed = down
		Input.parse_input_event(press)

func _rules() -> Object:
	var scene := get_tree().current_scene
	if scene != null and "rules" in scene:
		return scene.rules
	return null

func _expect_scene(wanted: String, label: String) -> void:
	var scene := get_tree().current_scene
	_check(scene != null and scene.name == wanted, "%s -> %s" % [label, wanted])

func _check(ok: bool, label: String) -> void:
	print("DEMO %s: %s" % ["ok" if ok else "FAIL", label])
	if not ok:
		failures.append(label)

func _finish() -> void:
	print("DEMO done: fail=%d" % failures.size())
	get_tree().quit(failures.size())
