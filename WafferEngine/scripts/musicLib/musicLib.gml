function add_music(_rm, _event_name, _secret_event_name = noone, _at_room_start = noone) constructor {
	
	event_name = _event_name
	event_name_secret = _secret_event_name
	event = -1
	secret_event = -1
	playAtStart = true
	atRoomstart = _at_room_start
	if is_callable(atRoomstart)
		atRoomstart = method(self, atRoomstart)

	static roomstart = function() {
		with obj_game {
			with current_music {
				if event != -1 {
					fmod_instance_kill(event)
					event = -1
				}
			}
			current_music = other
			with other {
				if event == -1 && is_string(event_name)
					event = fmod_instance_create(event_name)
				if secret_event == -1 && is_string(event_name_secret)
					secret_event = fmod_instance_create(event_name_secret)
				if playAtStart
					fmod_instance_play(event)
					
				fmod_instance_play(secret_event)
				fmod_instance_pause(secret_event)
			}
		}
	}
	if is_array(_rm) {
		for (var i = 0; i < array_length(_rm); i++) 
			ds_map_set(global.musicrooms, _rm[i], self)
	} else {
		ds_map_set(global.musicrooms, _rm, self)
	}
	return self;
}
function stop_music() {
	with obj_game {
		if fmod_instance_isplaying(escapetheme)
			fmod_instance_stop(escapetheme)
		with current_music {
			if event > -1 {
				if fmod_instance_isplaying(event)
					fmod_instance_stop(event, false)	
				if fmod_instance_isplaying(secret_event)
					fmod_instance_stop(secret_event, false)
				
			}
		}
	}
}
function play_music() {
	with obj_game {
		with current_music {
			if event > -1 {
				if !fmod_instance_isplaying(event)
					fmod_instance_play(event)				
			}
		}
	}	
}