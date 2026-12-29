if instance_exists(obj_keyconfig) || instance_exists(obj_screenconfirm)
	exit;
with menus[? current_menu] {
	var _move_v = inputIsPressed(inputVerb.MENU_DOWN) - inputIsPressed(inputVerb.MENU_UP) 
	var _move_h = inputIsHeld(inputVerb.MENU_RIGHT) - inputIsHeld(inputVerb.MENU_LEFT) 
	var _move_h_pressed = inputIsPressed(inputVerb.MENU_RIGHT) - inputIsPressed(inputVerb.MENU_LEFT) 
	
	if _move_v != 0 {
		var _prev_select = select
		select = clamp(select + _move_v, 0, array_length(options) - 1)	
		if _prev_select != select {
			fmod_play_quick("event:/SFX/ui/optionmove")
			with options[_prev_select] {
				if type == "slider" && sound != noone  {
					moving = false
					if fmod_instance_isplaying(sound)
						fmod_instance_stop(sound)	
				}
			}
		}
	}
	if is_string(gobackto) {
		if inputIsPressed(inputVerb.MENU_QUIT) {
			with options[select] {
				if type == "slider" && sound != noone 
					_move_h = 0
			}
			if gobackto == "DESTROY" {
				fmod_play_quick("event:/SFX/ui/menuback")
				instance_destroy(other)
			} else {
				fmod_play_quick("event:/SFX/ui/menuback")
				with other
					go_to_menu(other.gobackto)	
			}
			inputClear(inputVerb.GRAB)
		}
	}
	with options[select] {
		switch type {
			case "press":
				if inputIsPressed(inputVerb.MENU_ACCEPT)
					func()		
				break;
			case "toggle":
				if inputIsPressed(inputVerb.MENU_ACCEPT) {
					toggled = !toggled
					func(toggled)	
				}				
				break;	
			case "multiple":
				if _move_h_pressed != 0 {
					value_select += _move_h_pressed
					if value_select < 0
						value_select = array_length(values) - 1
					if value_select > array_length(values) - 1
						value_select = 0
					func(values[value_select][1])
				}				
				break;	
			case "slider":
		        if _move_h != 0 {
		            moved = true;
		            value = clamp(value + _move_h, 0, maxValue);
					at_slide(value)
		        }
				var _prevmoving = moving
		        moving = _move_h != 0;
				if _prevmoving != moving && _prevmoving && !moving {
					at_stop(value)
					if sound != noone
						fmod_instance_stop(sound)
				}
				if _prevmoving != moving && !_prevmoving && moving && sound != noone {
					if moving & !fmod_instance_isplaying(sound)
						fmod_instance_play(sound)
				}
				break;
		}
	}
	

}