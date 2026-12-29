function bossVulnerable() {
	vulnerableState = new am_statemachineState("vulnerable")
	with vulnerableState {
		start = function() {
			vulnerable = true
			parryable = false
			hurt = false
		}
		step = function() {
			hsp = approach(hsp, 0, 0.3)
			sprite_index = spr.stun
			image_speed = 0.35
			hurt = false
			vulnerabletime = max(vulnerabletime - 1, 0)
			if vulnerabletime == 0 {
				vulnerable = false
				choose_next_attack()
			}
		}
		finish = function() {
			parryable = true
			vulnerable = false	
			hurt = true
		}
	}
}