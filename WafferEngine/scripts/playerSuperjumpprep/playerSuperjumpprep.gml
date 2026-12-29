function playerSuperjumpprep() {	
superjumpprepState = new am_statemachineState("playerSuperjump")
superjumpprepState.start = function() {
	fmod_instance_play(sounds.superjumpprep)
	mask_index = spr_player_crouchmask
}
superjumpprepState.step = function() { 
	var _move = right.held - left.held
	if anim_is(spr.superjumpprep) {
		movespeed = approach(movespeed, 0, 1)
		hsp = movespeed * xscale
	} else {
		movespeed = 2	
		hsp = movespeed * _move
	}
	if (sprite_index != spr.superjumpprep && _move != 0) {
        var _forwards_sprite = xscale == 1 ? spr.superjumpright : spr.superjumpleft
        var _backwards_sprite = xscale == 1 ? spr.superjumpleft : spr.superjumpright
		anim_set(_move == xscale ? _forwards_sprite : _backwards_sprite) 
	} else if _move == 0 && sprite_index != spr.superjumpprep {
		anim_set(spr.superjumppreplight)	
	}
	anim_set_if_ended(spr.superjumpprep, spr.superjumppreplight)
	if !superjump_input() && grounded {
		create_particle(x, bbox_bottom, PARTICLE.SUPERJUMP)
		fmod_instance_play(sounds.superjumprelease)
		hsp = 0
		anim_set(spr.superjump)
		states.set(superjumpState)
	}
}		 
superjumpprepState.finish = function() {
		mask_index = spr_player_mask
}
}
