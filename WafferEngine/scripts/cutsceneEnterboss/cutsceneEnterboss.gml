function cutsceneEnterboss() {
	with variables {
		fakedade = 0
		nukeflash = 0
		bossreveal = false
		shake = 0
		revealtime = 200
		bossguidone = false
		animtime = 0
		playerx = -sprite_get_width(spr_player_vs)
		bosssprite = get_level(level).vsspr
		bosstitle = get_level(level).vstitlespr
		bossx = 960 + sprite_get_width(bosssprite)
	}
	depth = -999
	draw = function() {
		if room != targetRoom || bossguidone
			exit;
		shake = max(shake - 0.5, 0)
		var _shake_x = irandom_range(-shake, shake)
		var _shake_y = irandom_range(-shake, shake)
		draw_sprite_tiled(bg_versusflame, 0, 0, obj_game.cycle * -0.5)
		if !bossreveal
			draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
		if !bossreveal
			gpu_set_fog(true, c_black, 0, 0)
		else {
			player_draw_pattern(spr_player_vs, 0, playerx + _shake_x, 540 + _shake_y, 1, 1, 0, c_white, 1)
			set_playerpalette()	
		}
		draw_sprite(spr_player_vs, 0, playerx + _shake_x, 540 + _shake_y)
		if bossreveal
			pal_swap_reset()
		draw_sprite(bosssprite, 0, bossx + _shake_x, 540 + _shake_y)
		if !bossreveal
			gpu_set_fog(false, c_white, 0, 1)			
		if !bossreveal {
			draw_set_alpha(nukeflash)
			draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
			draw_set_alpha(1)
		}
		if bossreveal {
			draw_sprite(obj_player.spr.vstitle, 0, irandom_range(-1, 1) + _shake_x, irandom_range(-1, 1) + _shake_y)
			draw_sprite(bosstitle, 0, irandom_range(-1, 1) + _shake_x, irandom_range(-1, 1) + _shake_y)
		}
	}
	add_scene(function() {
		with obj_player {
			if animationEnd() {
				with other.variables
					room_transition(targetRoom, obj_doorA, texturegroups)
				global.lastgate = other.variables.gate
				image_speed = 0
				image_index = image_number - 1
				other.waitingForRoomstart = true
				return true;	
			}
		}
	})
	add_scene(function() {
		with obj_player {
			global.currentLevel = other.variables.level
			global.srank = get_level(global.currentLevel).srank
			states.set(actorState)
			xscale = 1
			image_speed = 0.35
			anim_set(spr.intro1)
			with par_boss
				anim_set(spr.intro1)
			return true;
		}
	})
	add_scene(function() {
		with variables {
			playerx = lerp(playerx, 0, 0.1)
			if (abs(playerx) <= 10)
				return true;	
		}
	})
	add_scene(function() {
		with variables {
			bossx = lerp(bossx, 960, 0.1)
			if (bossx - 960) <= 10 {
				fmod_play_quick("event:/SFX/boss/intro")
				return true;	
			}
		}
		
	})
	add_scene(function() {
		with variables {
			nukeflash = approach(nukeflash, 2, 0.02)
			if nukeflash == 2 {
				bossreveal = true
				shake = 20
				return true;
			}
		}
	})
	add_scene(function() {
		with variables {
			revealtime = approach(revealtime, 0, 1)
			if revealtime == 0 {
				play_music()
				return true;
			}
		}	
	})
}