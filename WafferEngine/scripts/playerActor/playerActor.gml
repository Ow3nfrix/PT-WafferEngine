function playerActor() {	
	canenterdoor = function() {
		return states.check(machState, mach3State, normalState, superjumpprepState)	
	}
	actorState = new am_statemachineState("actor")
	with actorState {
		start = function() {
			image_speed = 0.35
		}
		step = function() {
			if anim_ended(spr.lookdoor, spr.timesup, spr.victory) {
				image_speed = 0
			 	image_index = image_number - 1
			}
			if anim_ended(spr.defeated1)
				anim_set(spr.defeated2)
			if anim_ended(spr.defeated3)
				anim_set(spr.defeated4)

			if anim_ended(spr.walkfront, spr.intro3end)
				states.set(normalState)
			
		}
		finish = function() {
		}
	}
	animState = new am_statemachineState("anim")
	with animState {
		start = function() {
			image_speed = 0.35
			movespeed = 0
			hsp = 0
		}
		step = function() {
			if anim_is(spr.keyget) {
				vsp = 0
				global.combo.time = 60
			}
			if anim_ended(spr.keyget, spr.intro3end, spr.timesup, spr.walkfront) 
				states.set(normalState)
		}
		finish = function() {
			if sprite_index == spr.keyget
				instance_create_depth(x, y, 0, obj_keyfollow)
		}
	}
}