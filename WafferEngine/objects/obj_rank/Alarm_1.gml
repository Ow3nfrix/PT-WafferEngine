textures_offload("tg_hub", function() {
	global.currentLevel = ""
	room = global.hubroom;
	resetGameplayVariables();
	ds_queue_enqueue(obj_game.roomstartQueue, function() {
		instance_destroy(obj_endlevelfade)
		with obj_player {
			x = global.lastgate.x
			y = global.lastgate.bbox_bottom
			var _bottom = bbox_bottom
			while _bottom != global.lastgate.bbox_bottom {
				y--
				_bottom--
			}
			grav = 0.5
			anim_set(spr.walkfront)
			states.set(animState)
			image_speed = 0.35
			visible = true		
		}	
	})
})
