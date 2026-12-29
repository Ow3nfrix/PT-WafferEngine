depth = -1200
escapetheme = fmod_instance_create("event:/Music/escape")
prev_escape = false

roomstartQueue = ds_queue_create()
cycle = 0
flash = 0

isSecret = function() {
	var _rm = room_get_name(room)
	return string_ends_with(_rm, "_secret1") || string_ends_with(_rm, "_secret2") || string_ends_with(_rm, "_secret3")
}
collectremove = 0
prev_secret = false
current_music = noone

draw_timers = function() {
	if !global.options.timer || room == rank_room || !global.options.hud || debugConsole.active
		exit;
	if instance_exists(obj_pause) {
		if obj_pause.pause && !global.options.speedruntimer
			exit;
	}

	var seconds = 0;
	var minutes = 0;
	var _time = global.leveltime
	if is(global.options.timertype, 1, 2)
		_time = global.filetime
	var str = [scr_get_timer_string(_time, true, true)];
	if global.options.timertype == 2
		array_push(str, scr_get_timer_string(global.leveltime, true, true));
	
	draw_set_props(0, 2, global.smallfont, c_white, 1)
	var yy = 0;
	var i = array_length(str) - 1;
	while i > -1 {
		var b = str[i];
		if !global.options.speedruntimer
			b = string_copy(b, 0, string_length(b) - 2);
		var len = string_length(b) - 1;
		draw_text(960 - (len * string_width("A")), 540 - 8 - (string_height("A") * yy), b);
		yy++;
		i--;
	}	
	draw_reset_props()
}
unlock_queue = ds_queue_create();
debug = GM_build_type == "run"
debug_objects = [
	obj_solid,
	obj_slope,
	obj_slope_platform,
	obj_movingPlatform,
	obj_movingPlatformTrigger,
	obj_platform,
	obj_secretblock,
	obj_secretbigblock,
	obj_secretmetalblock,
]

debugCommands()

toggle_debug_object_visibility = function(_vis) {
	for (var i = 0; i < array_length(debug_objects); i++) {
		with debug_objects[i] {
			if object_index == other.debug_objects[i]
				visible = _vis
		}
	}
}
ensure_layer_depths = function(_initial_depth, _layer_arr) {
	for (var i = 0; i < array_length(_layer_arr); i++) {
		if layer_exists(_layer_arr[i])
			layer_depth(_layer_arr[i], _initial_depth - i);
	}
}