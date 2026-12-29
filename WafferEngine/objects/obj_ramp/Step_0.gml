
var s = 16;
with obj_player {
	if collision_check(x, y + 1, noone, true) == other.id {
		if bbox_bottom <= other.bbox_top + 16 && !ramp_buffer && grounded && states.check(mach3State, machState, machrollState, ballState, trickjumpState) && xscale == sign(other.image_xscale) {
			vsp = -12;
			movespeed = 14;
			if (sprite_index != spr.trickjump) {
				fmod_play_quick("event:/SFX/player/trickjump")
				anim_set(spr.trickjump)
				states.set(trickjumpState)
			}
		}
	}
}