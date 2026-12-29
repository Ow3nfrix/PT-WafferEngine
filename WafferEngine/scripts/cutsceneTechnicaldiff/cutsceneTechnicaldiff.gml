function cutsceneTechnicaldiiff() {
	with obj_player {
		hsp = 0
		movespeed = 0
		vsp = 0
		states.set(templateState)
		visible = false
		useCollision = false
	}
	fmod_play_quick("event:/SFX/misc/TVswitch")
	with variables {
		static_img = 0
		state = 0
		static_visible = true
		waittime = 100
		image_index = irandom(sprite_get_number(obj_player.spr.technicaldifficulty))
	}
	draw = function() {
		switch state {
			case 0:
				static_img += 0.35
				if static_img > sprite_get_number(spr_tvstatic) - 1 {
					static_img = sprite_get_number(spr_tvstatic) - 1
					state++	
					
				}
				break;
			case 1:
				static_img -= 0.35
				if static_img < 0 {
					static_img = 0
					state++
					static_visible = false
				}
				break;
			case 2:
				if waittime > 0
					waittime--
				if waittime == 0 {
					fmod_play_quick("event:/SFX/misc/TVswitchback")
					state++	
					static_visible = true
				}
				break;
			case 3:
				static_img += 0.35
				if static_img > sprite_get_number(spr_tvstatic) - 1 {
					static_img = sprite_get_number(spr_tvstatic) - 1
					with obj_player {
						visible = true
						useCollision = true
						x = roomstartPos.x
						y = roomstartPos.y
						grounded = true
						states.set(normalState)
						instance_create_depth(0, 0, obj_cutscene.depth - 1, obj_technicaldifficultyEnd)
						instance_destroy(obj_cutscene)
					}
				}
				
		}

		if state >= 1 && state <= 3 {
			draw_sprite(spr_technicaldifficulty_bg, 0, 0, 0)	
			draw_paletted_from_player(obj_player.spr.technicaldifficulty, image_index, 300, 352)
			draw_sprite(spr_technicaldifficulty_text, 0, 0, 0)	
		}
		if  static_visible
			draw_sprite(spr_tvstatic, static_img, 0, 0)
	}
	add_scene(function() {
			
	})
}