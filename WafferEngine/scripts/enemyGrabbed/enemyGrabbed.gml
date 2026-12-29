function enemyGrabbed() {
	grabbedState = new am_statemachineState("grabbed")
	with grabbedState {
		start = function() {
			anim_set(spr.stun)
			useCollision = false	
		}
		step = function() {
		
		}
		finish = function() {
			useCollision = true	
		}
	}
}