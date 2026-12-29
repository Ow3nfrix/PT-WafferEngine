function cutsceneLeaveLevel() {
	variables.fade = room == timesuproom ? 0 : 1
	draw = function() {
		if room != timesuproom
			fade = approach(fade, 0, 0.03)
		draw_set_alpha(fade)
		draw_set_colour(c_black)
		draw_rectangle(0, 0, 960, 540, false)
		draw_set_alpha(1)
		draw_set_colour(c_white)
	}

	variables.backtohubbuffer = 25
	if variables.fade == 0 {
		add_scene(function() {
			variables.fade = approach(variables.fade, 1, 0.03);
			if variables.fade == 1 {
				resetGameplayVariables()
				room_goto(global.hubroom);
				waitingForRoomstart = true
				return true;
			}
		})
	} else {
		waitingForRoomstart = true
		resetGameplayVariables()
		room_goto(global.hubroom);
	}
	add_scene(function() {
		global.currentLevel = ""
		with obj_player {
			useCollision = false
			grounded = false
			x = global.lastgate.x
			y = global.lastgate.bbox_bottom
			var _bottom = bbox_bottom
			while _bottom != global.lastgate.bbox_bottom {
				_bottom--
				y--
			}
			global.lastgate = noone
			other.variables.landY = y
			states.set(actorState)	
			anim_set(spr.slipbanan1)
			with obj_camera {
				event_perform(ev_step, ev_step_end)
				lock = true
			}
			y -= 540 * 2
			vsp = 0
		}
		return true;
	})
	add_scene(function() {
		with obj_player {
			y += 20
			if y + 20 > other.variables.landY {
				sprite_index = spr.rockethitwall
				y = other.variables.landY
				create_particle(x, y, PARTICLE.BANG)
				fmod_play_quick3D("event:/SFX/player/groundpound/hit")
				vsp = -14
				useCollision = true
				return true;
			}
		}
	})
	add_scene(function() {
		with obj_player {
			if grounded {
				obj_camera.lock = false
				anim_set(spr.slipbanan2)
				return true;
			}
		}
	})
	add_scene(function() {
		with obj_player {
			if animationEnd() {
				image_speed = 0
				image_index = image_number - 1
				return true;
			}
		}
	})
	add_scene(function() {	
		if variables.backtohubbuffer > 0
			variables.backtohubbuffer--
		else {
			obj_player.states.set(obj_player.normalState)
			return true;
		}
	})
	
	//

}