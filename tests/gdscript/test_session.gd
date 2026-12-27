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

func test_unlinked_and_partial_launch_ids() -> void:
	var app_key := "application/crash_reporter/app_id"
	var build_key := "application/crash_reporter/build_id"
	var old_app = ProjectSettings.get_setting(app_key)
	var old_build = ProjectSettings.get_setting(build_key)
	for ids in [["", ""], ["  ", "  "], ["game", " "], ["", "build"]]:
		ProjectSettings.set_setting(app_key, ids[0])
		ProjectSettings.set_setting(build_key, ids[1])
		var events = load("res://autoload/launch_events.gd").new()
		assert_false(events.ids_ready(), "Both IDs are required")
		assert_false(events.warned_missing_ids, "Checking IDs should be silent")
		events._try_emit("session_start", {})
		events._try_emit("boot_ok", {})
		var partial: bool = ids[0] == "game" or ids[1] == "build"
		assert_eq(events.warned_missing_ids, partial, "Only a partial configuration should warn")
		assert_eq(events.get_child_count(), 0, "No HTTP request should be created without both IDs")
		events.free()
	ProjectSettings.set_setting(app_key, "game")
	ProjectSettings.set_setting(build_key, "build")
	var linked = load("res://autoload/launch_events.gd").new()
	assert_true(linked.ids_ready(), "A linked project can report launch events")
	linked.free()
	ProjectSettings.set_setting(app_key, old_app)
	ProjectSettings.set_setting(build_key, old_build)
