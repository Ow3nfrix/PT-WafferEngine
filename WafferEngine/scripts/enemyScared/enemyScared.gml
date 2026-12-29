function enemyScared() {
	scaredState = new am_statemachineState("scared")
	with scaredState {
		start = function() {
			sprite_index = spr.scared	
		}
		step = function() {
			hsp = 0
			scared = max(scared - 1, 0)
			if scared == 0
				states.set(normalState)	
		}
	}
}