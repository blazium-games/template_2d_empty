extends AutoworkTest

func test_loudness_range() -> void:
	var guard = load("res://autoload/boot_guard.gd").new()
	assert_false(guard.set_loudness(-0.01), "below zero rejected")
	assert_false(guard.set_loudness(1.01), "above one rejected")
	assert_true(guard.set_loudness(0.4), "mid volume kept")
	assert_almost_eq(guard.loudness, 0.4, 0.001, "stored loudness")
	guard.free()

func test_launch_ids_and_clamps() -> void:
	var events = load("res://autoload/launch_events.gd").new()
	assert_false(events.ids_ready(), "empty ids do not post")
	assert_eq(events.clamp_span_ms(700000), 600000, "ms cap")
	assert_eq(events.clamp_span_ms(-4), 0, "ms floor")
	assert_eq(events.clamp_span_sec(90000), 86400, "seconds cap")
	assert_eq(events.clamp_span_sec(-1), 0, "seconds floor")
	events.free()

func test_camera_requirement() -> void:
	var guard = load("res://autoload/boot_guard.gd").new()
	assert_false(guard.requires_camera(null), "no gameplay scene in the test runner")
	var opener = load("res://scenes/opener.tscn").instantiate()
	assert_false(guard.requires_camera(opener), "stock welcome screen")
	var content := Node.new()
	opener.add_child(content)
	assert_true(guard.requires_camera(opener), "new content needs a camera")
	content.free()
	var welcome = opener.get_node("Welcome")
	var lens := Camera2D.new()
	welcome.add_child(lens)
	assert_true(guard.requires_camera(opener), "a nested camera must be current")
	lens.free()
	welcome.free()
	assert_true(guard.requires_camera(opener), "removing the welcome card restores validation")
	opener.free()
	guard.free()
