function cutsceneUnlockdoor() {
	with obj_player {
		hsp = 0
		movespeed = 0
		image_speed = 0.35
		states.set(actorState)
		anim_set(spr.victory)
	}
	add_scene(function() {
		var _rm = variables.targetroom
		var _dr = variables.targetdoor
		with obj_player {
			if animationEnd() {
				targetDoor = _dr
				with instance_create_depth(0, 0, -999, obj_roomTrans)
					targetRoom = _rm
				other.waitingForRoomstart = true
				return true;
			}
		}
	})
	add_scene(function() {
		with obj_player {
			anim_set(spr.walkfront)
			states.set(animState)
			return true;
		}
	})
}