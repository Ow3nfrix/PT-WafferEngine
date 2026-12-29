function player_init_utils() {
	inTransfo = false
	prev_intransfo = false
	bumpIntoRat = function() {
		if states.check(grabdashState, mach3State, machState) || states.state == machrollState && anim_is(spr.crouchslip) {
			with collision_check(x + xscale, y, noone, true) {
				if object_index != obj_ratblock && object_get_parent(object_index) != obj_ratblock
					return false;
				anim_set(spr_bump)
				with other {
					anim_set(spr.bump)
					states.set(bumpState)
					hsp = xscale * -5
					vsp = -2
					fmod_play_quick3D("event:/SFX/player/bump");
				}
				return true;
			}
		}
		return false;
	}
}