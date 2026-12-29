function cutsceneBossloss() {
	with obj_player {
		states.set(actorState)
		anim_set(spr.defeated1)
		vsp = -12
	}
	variables = {
		behindfade : 0,
		
		time : 150,
		time_start : false,
		
		gobacktohubtime : 201,
		gobacktohubtime_start : false,
		
		fade : 0,
	}
	draw = function() {
		behindfade = approach(behindfade, 1, 0.05)
		if gobacktohubtime_start
			gobacktohubtime--
		if time_start
			time--
			show_debug_message(string(time))
		draw_set_alpha(behindfade)
		draw_rectangle_colour(0, 0, 960, 540, c_black, c_black, c_black, c_black, false)
		draw_set_alpha(1)
		with obj_player
			event_perform(ev_draw, ev_draw_normal)
		if time <= 0 {
			fade = approach(fade, 1, 0.06)
			draw_set_alpha(fade)
			draw_rectangle_colour(0, 0, 960, 540, c_black, c_black, c_black, c_black, false)
			draw_set_alpha(1)
		}
	}
	add_scene(function() {
		with obj_player {
			if grounded && vsp >= 0 {
				fmod_play_quick("event:/SFX/misc/defeattonk")
				anim_set(spr.defeated3)
				other.variables.time_start = true
				other.variables.gobacktohubtime_start = true
				return true;
			}
		}
	})
	add_scene(function() {
		with obj_player {
			hsp = approach(hsp, 0, 0.1);	
			if other.variables.gobacktohubtime <= 0 {
				textures_offload("tg_hub", function() {
					cutscene_create(cutsceneLeaveLevel)
				})
				return true;
			}
		}
	})	
}