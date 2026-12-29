if (global.escape.active && sprite_index != spr_pizzaportal_outline) {
	image_alpha = 1;
	if visible {
		
		if other.playerid == noone && place_meeting(x, y, obj_player) {
			fmod_play_quick("event:/SFX/secretportal/enter")
			playerid = instance_place(x, y, obj_player)
			obj_camera.lock = true
			visible = false
			fmod_play_quick("event:/SFX/misc/lapenter")
			
			if ds_list_find_index(global.saveroom, id) == -1 {
				addToSaveroom()
				global.points += 3000;
				global.combo.time = 60;
				with instance_create_depth(x, y, -100, obj_smallnumber)
					number = string(3000);
			}
			
			with playerid {
				flash = false
				flashTime = 0
				states.set(actorState)
				anim_set(spr.enterlapportal)
				xscale = sign(other.image_xscale)
				hsp = 0
				movespeed = 0
				image_speed = 0.35
				vsp = 0
				useCollision = false
				x = other.x
				y = other.y
			}
		}		
	} else {
		with playerid {
			if animationEnd() {
				image_index = image_number - 1;
				image_speed = 0;
				if !instance_exists(obj_roomTrans) {
					ds_queue_enqueue(obj_game.roomstartQueue, function() {
						with obj_player {
							obj_camera.lock = false
							x = obj_lapportal_exit.x
							y = obj_lapportal_exit.y
							with obj_pizzaface {
								x = other.x
								y = other.y
							}
							with obj_camera
								event_perform(ev_step, ev_step_end)
							xscale = sign(obj_lapportal_exit.image_xscale)
							image_speed = 0.35
							image_index = 0
							anim_set(spr_pizzaportal_appear)
						}
					})
					room_transition(other.targetRoom, noone)
					ds_list_clear(global.escaperoom)
					global.laps = max(global.laps + 1, 2)
				}
			}
		}
	}
} else {
	image_alpha = 0.5;
}
