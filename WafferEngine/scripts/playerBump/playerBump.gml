function playerBump() {
	bumpState = new am_statemachineState("bump")
	bumpState.start = function() {
		image_speed = 0.35	
	}
	bumpState.step = function() {
		if anim_is(spr.wallsplat, spr.bodyslamland) {
			hsp = 0
			vsp = 0
			movespeed = 0
		}
		image_speed = 0.35
		if sprite_index == spr.tumbleend && !grounded
			image_speed = 0
		if anim_is(spr.mach3hitwall, spr.bump, spr.tumbleend) {
			if grounded && vsp == 0
				hsp = 0
		}
		if anim_is(spr.superjumpland)
			vsp = 0
		
		if animationEnd() {
			movespeed = 0
			states.set(normalState)
			if anim_is(spr.bodyslamland)
				anim_set(spr.facehurtup)
			if anim_is(spr.superjumpland)
				anim_set(spr.machfreefall)
		}
	}
}
