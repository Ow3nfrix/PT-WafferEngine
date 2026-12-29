with obj_player {
	if anim_ended(spr_pizzaportal_appear) {
		fmod_play_quick("event:/SFX/secretportal/exit")
		anim_set(spr.exitlapportal)
	} else if anim_ended(spr.exitlapportal) {
		with obj_player {
			useCollision = true
			states.set(normalState)
			visible = true;
		}
		with other {
			anim_set(spr_pizzaportal_disappear)
			image_speed = 0.35
		}
	}
}
if anim_ended(spr_pizzaportal_disappear) {
	instance_create_depth(0, 0, -100, obj_lap2visual)
	instance_destroy()
}