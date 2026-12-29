function cutsceneBossdefeat() {
	with obj_player {
		hsp = 0
		movespeed = 0
		image_speed = 0.35
		states.set(actorState)
		anim_set(spr.levelcomplete)
	}
	add_scene(function() {
		with obj_player {
			if animationEnd() {
				image_index = image_number - 1
				image_speed = 0
				return true;
			}
		}
	})
}