var _old_perc = lerp_percent
var _target_perc = floor(save_get_percent(files[file_select]))
var _perc_accel = 0.15
lerp_percent = lerp(lerp_percent, _target_perc, _perc_accel)
if lerp_percent != _target_perc {
	var _min = 0.1
	if _old_perc > lerp_percent && frac(lerp_percent) <= _min
		lerp_percent = _target_perc
	if _old_perc < lerp_percent && frac(lerp_percent) >= (1 - _min)
		lerp_percent = _target_perc
}
if !active
	exit;
if deletewarning {
	var _move_h = inputIsPressed(inputVerb.RIGHT) - inputIsPressed(inputVerb.LEFT)
	deletewarning_select = clamp(deletewarning_select + _move_h, 0, 1)
	if inputIsPressed(inputVerb.GRAB) || (inputIsPressed(inputVerb.JUMP) && deletewarning_select == 1) {
		deletewarning = false
		exit;	
	}
	if !inputIsHeld(inputVerb.JUMP)
		deletewarning_hold = 0
	if inputIsHeld(inputVerb.JUMP) && deletewarning_select == 0 {
		deletewarning_hold++
		if deletewarning_hold >= deletewarning_holdMax {
			fmod_play_quick3D("event:/SFX/player/groundpound/hit", 960 * 0.5, 540 * 0.5)
			
			// delete file info and file itself
			file_delete(files[file_select].location)
			files[file_select].info = {}
			
			deletewarning = false
			deletewarning_hold = 0
		}
	}
	exit;
}
var _move_h = inputIsPressed(inputVerb.RIGHT) - inputIsPressed(inputVerb.LEFT)
	
var old_file_select = file_select
file_select = clamp(file_select + _move_h, 0, array_length(files) - 1)
if old_file_select != file_select {
			
}
if inputIsHeld(inputVerb.TAUNT) {
	deletewarning = true
	deletewarning_hold = 0
	deletewarning_select = 1
	exit;
}
if inputIsPressed(inputVerb.JUMP) {
	global.savefile = files[file_select]
	ds_queue_enqueue(obj_game.roomstartQueue, function() {
		global.filetime = savefile_read("filetime", 0)
		var _names = struct_get_names(global.achievements)
		for (var i = 0; i < array_length(_names); i++) {
			if string_pos("palette", _names[i])
				continue;	
			global.achievements[$ _names[i]].unlocked = savefile_read("achievement_" + global.achievements[$ _names[i]].name, false)	
		}
	})
	room_transition(rm_test, obj_doorA, "tg_mainmenu")
}