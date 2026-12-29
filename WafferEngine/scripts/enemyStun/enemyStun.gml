function enemyStun() {
	stunState = new am_statemachineState("stun")
	with stunState {
		start = function() {
			image_speed = 0.35
			sprite_index = spr.stun
		}
		step = function() {
			if grounded {
				hsp = hsp > 0 ? max(hsp - 0.3, 0) : min(hsp + 0.3, 0)
				stunned = max(stunned - 1, 0)
				if stunned == 0 {
					states.set(normalState)	
				}
			}
		}
	}

}