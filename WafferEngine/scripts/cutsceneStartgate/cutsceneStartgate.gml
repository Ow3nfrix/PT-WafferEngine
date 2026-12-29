function cutsceneStartgate() {
	with obj_player {
		hsp = 0
		movespeed = 0
		states.set(actorState)
		anim_set(spr.entergate)
		stop_music()
	}
	with variables {
		fade = 0
		state = 0
	}
	draw = function() {
		switch state {
			case 1:
				fade = approach(fade, 1, 0.1)
				if fade == 1
					state++
				break;
			case 2:
				fade = approach(fade, 0, 0.1)
				break;
		}
		if state == 2 && targetRoom != room && sprite_exists(titlecard) {
			draw_sprite(titlecard, 0, 0, 0)
			draw_sprite(titlecard, 1, irandom_range(-2, 2), irandom_range(-2, 2))
		}
		if targetRoom != room && sprite_exists(titlecard) {
			draw_set_alpha(fade)
			draw_rectangle_colour(0, 0, 960, 540, c_black, c_black, c_black, c_black, false)
			draw_set_alpha(1)
		}
	}
	global.hubroom = room
	if variables.boss {
		cutsceneEnterboss()
	} else {
		add_scene(function() {
			with obj_player {
				if animationEnd() {
					image_speed = 0
					image_index = image_number - 1
					other.variables.state++
					if other.variables.jingle != noone
						fmod_instance_play(other.variables.jingle)
					return true;	
				}
			}
		})
		add_scene(function() {
			var _target_room = variables.targetRoom
			var _tg = variables.texturegroups
			if other.variables.jingle != noone {
				if inputIsPressed(inputVerb.JUMP) && GM_build_type == "run"
					fmod_instance_stop(other.variables.jingle)	
				if fmod_instance_isstopped(variables.jingle) {
					other.waitingForRoomstart = true
					room_transition(_target_room, noone, _tg)

					return true;
				}
			} else {
				other.waitingForRoomstart = true
				with instance_create_depth(0, 0, -998, obj_roomTrans)
					targetRoom = _target_room	
				return true;	
			}

		})
		add_scene(function() {
			global.srank = get_level(variables.level).srank
			global.arank = global.srank - (global.srank / 4);
			global.brank = global.srank - ((global.srank / 4) * 2);
			global.crank = global.srank - ((global.srank / 4) * 3);
			global.lastgate = variables.gate
			global.currentLevel = variables.level
			global.prankstart = true
			global.levelattempts = 0
			with obj_player {
				image_speed = 0.35
				anim_set(spr.walkfront)
				x = obj_exitgate.x
				y = obj_exitgate.bbox_bottom
				var _bottom = bbox_bottom
				while _bottom != obj_exitgate.bbox_bottom {
					y--
					_bottom--
				}
			}
			return true;
		})	
	}
}