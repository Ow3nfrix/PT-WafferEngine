collectremove = max(collectremove - 1, 0)
if global.points >= 5 && global.escape.active && !isSecret() && !collectremove && global.escape.time % 60 == 0 && global.escape.time > 0 {
	if global.currentLevel != "tutorial" && !instance_exists(obj_tutorialbook) {
		global.points -= 5;
		instance_create_depth(121, 60, -200, obj_negativenumber).number = "-5";
	}
}
if fmod_instance_isplaying(escapetheme) {
	if global.escape.active && global.escape.time < (30 * 60) && global.laps < 2
		fmod_instance_set_parameter(escapetheme, "state", 1, false)
	else if global.escape.active && global.laps == 2
		fmod_instance_set_parameter(escapetheme, "state", 2, false)
} else {
	fmod_instance_set_parameter(escapetheme, "state", 0, true)	
}
with debugConsole {
	if keyboard_check_pressed(vk_f5)
		active = !active	
	if !active {
		keyboard_lastchar = ""
		continue;
	}
	if keyboard_lastkey == vk_left {
		textpos = max(0, textpos - 1)
	} else if keyboard_lastkey == vk_right {
		textpos = min(string_length(text), textpos + 1)

	} else if keyboard_lastkey == vk_up {

	} else if keyboard_lastkey == vk_down {

	} else if keyboard_lastkey == vk_enter  {
		var _final_str = string_trim(text)
		var _color = c_red
		var _to_push = ds_queue_create()
		if text != "" {
			var _split = string_split(_final_str, " ", true)
			show_debug_message(string(_split))
			var _find_func = ds_map_find_value(commands, _split[0])
			if _find_func != undefined {
				try {
					_color = c_yellow
					var _result = script_execute_ext(_find_func.func, _split, 1)
					if is_string(_result) {
						ds_queue_enqueue(_to_push, { 
							text : string(_result),
							color : c_white,
						})
					}
				} catch (e) {
				    show_debug_message(e.message);
					ds_queue_enqueue(_to_push, { 
						text : "[ERROR]:\n" + e.message,
						color : c_white,
					})
					_color = c_red
				}
			}
			array_push(history, {
				text : _final_str,
				color : _color,	
			})
			while ds_queue_size(_to_push) > 0  {
				var _val = ds_queue_dequeue(_to_push)
				array_push(history, {
					text : _val.text,
					color : _val.color,	
				})
			}
			text = ""
			history_select = 0
			textpos = string_length(text)
		}
		
	} else if keyboard_lastkey == vk_backspace {
		if textpos != 0 {
			text = string_delete(text, textpos, 1)
			textpos = max(0, textpos - 1)
		}
	} else if keyboard_lastchar != "" {
		if string_letters(keyboard_lastchar) != "" || string_pos(keyboard_lastchar, "._ ") || string_digits(keyboard_lastchar) != "" {
			history_select = -1
			text = string_insert(keyboard_lastchar, text, textpos + 1)  
			textpos++
		}
		keyboard_lastchar  = ""
	}
	keyboard_lastkey = vk_nokey
}

cycle++
var s = 0.016666666666666666;
if !obj_pause.pause || global.options.speedruntimer {
	if room != rank_room && !instance_exists(obj_endlevelfade) {
		global.filetime += s
		global.leveltime += s;
	}
}
array_foreach(global.achievementConstants, function(_val, _in) {
	with _val {
		if constantFunc()
			unlock()
	}
})
global.combotimepause = max(global.combotimepause - 1, 0)
with global.combo {
	if time > 0
		ended = false
	if time > 0 && !instance_exists(obj_cutscene) && !global.combotimepause
		time = max(time - 0.15, 0)
	if time == 0 && count > 0 && !ended {
	    if count >= 1
	        fmod_play_quick("event:/SFX/ui/combokashing");
	    
		with (obj_comboend) {
		    for (var i = 0; i < comboscore; i += comboscore)
		        create_collect(obj_player.x + irandom_range(-60, 60), (obj_player.y - 100) + irandom_range(-60, 60), choose(spr_shroomcollect, spr_tomatocollect, spr_cheesecollect, spr_sausagecollect, spr_pineapplecollect), 0);
		    comboscore = 0;
		    
		}
		with obj_player {
		    if !place_meeting(x, y, obj_exitgate)
		        other.dropped = true;
		}
		instance_destroy(obj_comboend);
		with instance_create_depth(0, 0, -300, obj_comboend) {
		    combo = other.count;
		    comboscore = other.score;
		    comboscoremax = comboscore;
		    combominus = round(comboscore / 50);
		}
		global.combo.score = 0;
		global.savedcombo = 0;
		notification_push(NOTIF.COMBO_DONE, count);
		count = 0;
		ended = true
	}
    if count != prev {
		highest = max(count, highest)
		prev = count;
        if (count % 5) == 0 && count > 0 {
            instance_destroy(obj_combotitle);
            with instance_create_depth(obj_player.x, obj_player.y - 80, -100, obj_combotitle) {
                title = floor(other.count / 5);
                event_perform(ev_step, ev_step_normal);
            }
        }
    }	
}
with global.escape {
	if active && !other.isSecret()
		time = max(time - 1, 0)	
	if time == 0 && !instance_exists(obj_pizzaface) && active && global.currentLevel != "tutorial" && !other.isSecret() {
        with obj_player {
			instance_create_depth(x, y, -5, obj_pizzaface);
			fmod_play_quick3D("event:/SFX/pizzaface/laugh");
		}
	}
}
var _pillarfound = false
with obj_hungrypillar {
	if bbox_in_camera(view_camera[0], 0)
		_pillarfound = true;
}



if (obj_player.sprite_index == obj_player.spr.breakdance && !_pillarfound) || obj_player.sprite_index == obj_player.spr.gottreasure
	fmod_studio_system_set_parameter_by_name("musicFocus", 1)
else if _pillarfound
	fmod_studio_system_set_parameter_by_name("musicFocus", 2)
else
	fmod_studio_system_set_parameter_by_name("musicFocus", 0)









