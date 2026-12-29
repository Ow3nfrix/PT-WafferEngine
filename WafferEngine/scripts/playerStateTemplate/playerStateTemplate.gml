function playerNothing() {	
	templateState = new am_statemachineState("nothing")
	with templateState {
		start = function() {
			visible = false
			useCollision = false
			hsp = 0
			movespeed = 0
			grav = 0.5
			image_speed = 0.35
		}
		step = function() {
		
		}
		finish = function() {
			visible = true
			useCollision = true
		}
	}
}