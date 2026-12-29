function cutsceneTreasure() {
	with obj_player {
		hsp = 0
		vsp = 0
		useCollision = false
		states.set(actorState)
		image_speed = 0.2
		anim_set(spr.gottreasure)
	}
	fmod_play_quick("event:/SFX/misc/gottreasure")
	variables.time = 151
	add_scene(function() {
		variables.time--
		if variables.time == 0 {
			instance_destroy(obj_treasure)
			with obj_player {
				image_speed = 0.35
				useCollision = true
				states.set(normalState)
			}
			return true;	
		}

	})
}