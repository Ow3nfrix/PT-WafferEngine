function bossBlown() {
	blownState = new am_statemachineState("blown")
	with blownState {
		start = function() {
			grav = 0
			vsp = 0
			hurt = false
			anim_set(spr.stun)
			hit_H = function () {
				if x != obj_player.x
					xscale = -sign(x - obj_player.x)
				states.set(hurtState)
				hp--
				if hp == 0 && array_length(phases) == 0
					instance_destroy()
			}
		}
		step = function() {
			
		}
		finish = function() {
			hit_H = -1
			grav = 0.5
		}
	}	
}