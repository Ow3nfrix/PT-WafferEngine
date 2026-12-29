function playerTackle() {
	tackleState = new am_statemachineState("tackle")
	invtime = 0
	with tackleState {
		step = function() {
			hsp = -xscale * movespeed;
			invtime = 30
			movespeed = approach(movespeed, 0, 0.1);
			if animationEnd() && grounded
			    states.set(normalState)
		    if !animationEnd()  {
		        image_speed = 0.35;
		    } else {
				image_index = image_number - 1
		        image_speed = 0;
		    }
		}
	}
}
