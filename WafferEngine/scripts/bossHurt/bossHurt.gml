function bossHurt() {
	hurtState = new am_statemachineState("hurt")
	with hurtState {
		start = function() {
			vsp = -6
			anim_set(spr.hurt)
			movespeed = -6
			hurt = false
			vulnerable = false
			hit_H = function() { xscale *= -1 }
		}
		step = function() {
			hsp = movespeed * xscale
			movespeed = approach(movespeed, 0, 0.1)
			if grounded {
				if hsp == 0 {
					if hp == 0 {
						obj_game.flash = 0.8
						phases[0]()	
						array_delete(phases, 0, 1)
					}
					choose_next_attack()	
					exit;
				}
				vsp = -6	
			}

		}
		finish = function() {
			hurt = true
			hit_H = -1
		}
	}
}