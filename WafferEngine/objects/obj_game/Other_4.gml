var _mus = global.musicrooms[? room]
if !is_undefined(_mus) {
	if _mus != current_music
		_mus.roomstart()
}
with current_music {
	if is_callable(atRoomstart) {
		var _parameter = atRoomstart()
		if _parameter != noone && event != -1
			fmod_instance_set_parameter(event, "state", _parameter, false)	
	}
}
if isSecret() {
	if fmod_instance_isplaying(global.snd_escaperumble) && !fmod_instance_ispaused(global.snd_escaperumble)
		fmod_instance_stop(global.snd_escaperumble);
	create_transformation_tip(lang_replace_values(global.secrets == 1 ? "secret_entered_singular" : "secret_entered", global.secrets))
	instance_create_depth(0, 0, 20, obj_ghostcollect);
	if fmod_instance_isplaying(escapetheme)
		fmod_instance_pause(escapetheme)
		
	with current_music {
		if event > -1 {
			if fmod_instance_isplaying(event)
				fmod_instance_pause(event)
		}
		if secret_event > -1 {
			if fmod_instance_ispaused(secret_event)
				fmod_instance_unpause(secret_event)	
		}
	}
} else {
	if fmod_instance_ispaused(global.snd_escaperumble)
		fmod_instance_unpause(global.snd_escaperumble);
	if fmod_instance_ispaused(escapetheme)
		fmod_instance_unpause(escapetheme)	
		
	with current_music {
		if event > -1 {
			if fmod_instance_ispaused(event)
				fmod_instance_unpause(event)
		}
		if secret_event > -1 {
			if !fmod_instance_ispaused(secret_event)
				fmod_instance_pause(secret_event)
		}
	}
}

for (var i = 0; i < ds_list_size(global.saveroom); i++) {
	if !instance_exists(global.saveroom[| i])
		continue;
	with global.saveroom[| i] {
		var _obj = object_index
		var _parent = object_get_parent(object_index)
		var _do_destroy = true
		switch _parent {
			default:
				switch _obj {
					case obj_secretbigblock:
					case obj_secretblock:
					case obj_secretmetalblock:
						destroyTiles()
						break;
					case obj_priest:
						_do_destroy = false
						break;
					case obj_geromedoor:
					case obj_exitgate:
					case obj_keydoor:
						_do_destroy = false
						image_index++
						break;
				}
				break;
		}
		if _do_destroy
			instance_destroy(self, false)	
	}
}
for (var i = 0; i < ds_list_size(global.escaperoom); i++) {
	if !instance_exists(global.escaperoom[| i])
		continue;
	with global.escaperoom[| i] {
		var _obj = object_index
		var _parent = object_get_parent(object_index)
		var _do_destroy = true
		switch _parent {
			default:
				break;
		}
		if _do_destroy
			instance_destroy(self, false)	
	}
}

ensure_layer_depths(200, ["Tiles_BG", "Tiles_BG2", "Tiles_BG3"])
ensure_layer_depths(100, ["Tiles_1", "Tiles_2", "Tiles_3", "Tile_4"])
ensure_layer_depths(99, ["Tiles_Foreground1", "Tiles_Foreground2", "Tiles_Foreground3"])
ensure_layer_depths(201, ["Assets_BG", "Assets_BG1", "Assets_BG2"])
ensure_layer_depths(-350, ["Assets_FG", "Assets_FG1", "Assets_FG2"])
toggle_debug_object_visibility(global.showcollisions)

while !ds_queue_empty(roomstartQueue)
	ds_queue_dequeue(roomstartQueue)()