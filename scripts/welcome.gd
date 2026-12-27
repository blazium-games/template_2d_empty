extends CanvasLayer

# Friendly first screen for the blank root. It draws on its own CanvasLayer,
# so the opener itself stays empty and camera-free. It only reads state and
# plays feedback: delete the Welcome node when you start building.

const GOOD := Color(0.5, 0.88, 0.63)
const WARN := Color(0.95, 0.72, 0.38)
const ACCENT := Color(0.678, 0.255, 0.871)

@onready var card: Control = $Screen/Card
@onready var lens_line: Label = $Screen/Card/Rows/Lens
@onready var step_mark: Label = $Screen/Card/Rows/StepMark
@onready var step_open: Label = $Screen/Card/Rows/StepOpen
@onready var notice: Label = $Screen/Card/Rows/Notice
@onready var confirm_sound: AudioStreamPlayer = $ConfirmSound
@onready var reject_sound: AudioStreamPlayer = $RejectSound

func _ready() -> void:
	offset = Vector2(0, 24)
	card.modulate.a = 0.0
	var tween := create_tween().set_parallel().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "offset", Vector2.ZERO, 0.5)
	tween.tween_property(card, "modulate:a", 1.0, 0.5)

func _process(_delta: float) -> void:
	var lens := get_viewport().get_camera_2d()
	if lens == null:
		lens_line.text = "No camera yet. Add a Camera2D and enable it."
		lens_line.modulate = WARN
	else:
		lens_line.text = "Camera: %s is current. Nice!" % lens.name
		lens_line.modulate = GOOD

# Called by the presenter: "marked" after Space, "shut" for F/click too early.
func react(kind: String) -> void:
	match kind:
		"marked":
			step_mark.text = "[x] Space: the sheet is marked ready"
			step_mark.modulate = GOOD
			step_open.modulate = Color.WHITE
			_say("Ready. Press F or click to open the sheet.", GOOD)
			_pop(step_mark)
			confirm_sound.play()
		"shut":
			_say("Not yet: press Space first. The sheet stays shut.", WARN)
			_shake()
			reject_sound.play()

func _say(text: String, tint: Color) -> void:
	notice.text = text
	notice.modulate = tint
	notice.modulate.a = 0.0
	create_tween().tween_property(notice, "modulate:a", 1.0, 0.15)

func _pop(target: Control) -> void:
	target.pivot_offset = Vector2(0, target.size.y * 0.5)
	target.scale = Vector2(1.08, 1.08)
	create_tween().tween_property(target, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK)

# A gentle sideways nudge of the whole overlay. There is no camera to shake.
func _shake() -> void:
	var tween := create_tween()
	for step in [8.0, -6.0, 4.0, -2.0, 0.0]:
		tween.tween_property(self, "offset", Vector2(step, 0), 0.04)
