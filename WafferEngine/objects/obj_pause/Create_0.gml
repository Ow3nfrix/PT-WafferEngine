pause = false
optionSelect = 0
screenshot = noone
GUIscreenshot = noone
pausealpha = 0
pausetheme = fmod_instance_create("event:/Music/pause")
depth = -500

doResume = { text : "pause_resume",
	func : function() {
		inputGroupBlock(inputGroup.PLAYER, false, false)
		fmod_instance_stop(pausetheme)
		fmod_studio_bus_set_paused(fmod_studio_system_get_bus("bus:/music"), false)
		fmod_studio_bus_set_paused(fmod_studio_system_get_bus("bus:/sfx"), false)
		pause = false
		
		scr_toggle_gameplay_objects(true)
	}
}
doRetry = { text : "pause_restart", 
	func : function() {
		doResume.func()
		resetGameplayVariables()
		if is_boss() {
			obj_player.targetDoor = obj_doorA
			ds_queue_enqueue(obj_game.roomstartQueue, function() {
				par_boss.skipintro = true				
			})
		} else {
			ds_queue_enqueue(obj_game.roomstartQueue, function() {
				global.prankstart = true
				with obj_player {
					x = obj_exitgate.x
					y = obj_exitgate.bbox_bottom
					vsp = 0
					sprite_index = spr.walkfront
					image_index = 0
					states.set(animState)
					var _bottom = bbox_bottom
					while _bottom != obj_exitgate.bbox_bottom {
						y--
						_bottom--
					}
				}			
			})
		}
		room_goto(get_level(global.currentLevel).targetRoom)
	}
}
exitLevel = { text : "pause_exit",
	func : function() {
		doResume.func()
		textures_offload("tg_hub", function() {
			if global.currentLevel != "tutorial" 
				savefile_save()
			cutscene_create(cutsceneLeaveLevel)
		})
	}
}
goToOptions = { text : "pause_options",
	func : function() {
		instance_create_depth(0, 0, obj_pause.depth - 1, obj_options)
	}
}
goToCheftasks = { text : "pause_cheftasks",
	func : function() {
		instance_create_depth(0, 0, obj_pause.depth - 1, obj_achievement_pause)
	}
}
goToTitlescreen = { text : "pause_mainmenu",
	func : function() {
		doResume.func()
		stop_music()
		textures_offload("tg_mainmenu", function() {
			resetGameplayVariables()
			obj_player.states.set(obj_player.templateState)
			obj_player.targetDoor = obj_doorA
			with obj_player
				anim_set(spr.idle)
			room = rm_mainmenu
		})
	}
}
optionArray = [doResume]

cursorPos = {
	target_x : -1000,
	target_y : -1000,
	x : -99,
	y : -99
}
border = {
	x : 960 + sprite_get_width(spr_pause_border),
	y : 540,
}
vines = {
	x : 960 * 0.5,
	y : -sprite_get_height(spr_pause_vine)
}