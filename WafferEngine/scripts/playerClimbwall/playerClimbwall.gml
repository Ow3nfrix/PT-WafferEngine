function playerClimbwall() {	
	wallspeed = 0
	walloffset = 0
	grabclimbbuffer = 10
	climbwallState = new am_statemachineState("climbwall")
	with climbwallState {
		start = function() {
			grabclimbbuffer = 10
			wallspeed = movespeed
			step_V = function() {
				if vsp < 0
					destroy_blocks(0, -1)
			}
			hit_V = function() {
				if vsp < 0 {
					movespeed = 0
					anim_set(spr.superjumpland)
					states.set(bumpState)
				}	
			}
		}
		step = function() {
			hsp = 0
			vsp = -movespeed
			if movespeed < 20
				movespeed += 0.15
			if grabclimbbuffer > 0
				grabclimbbuffer--

		   if jump.buffer {
			   jump.buffer = 0
			   movespeed = 10
			   states.set(machState)
			   vsp = -11
			   xscale *= -1
			   anim_set(spr.walljumpstart)
			   jumpstop = false
			   exit;
		   }
		   if grabclimbbuffer == 0 && !mach.held {
				vsp = 0
				walloffset = 6 * -xscale
				movespeed = 0
				states.set(normalState)
				exit;
		   }
			if !scr_solid(x + xscale, y) {
				vsp = 0
		        var old_x = x, old_y = y, i = 0;    
		        while !scr_solid(x + xscale, y) {
		            i++;
		            y++;    
		            if scr_solid(x + xscale, y) {
		                y--;      
		                if grab.pressed
		                    y -= 11;   
		                break;
		            }      
		            if i > 40 {
		                x = old_x;
		                y = old_y;
		                break;
		            }
		        }
				states.set(machState)
				exit;
			}
		}
		finish = function() {
			step_V = -1
			step_H = -1
			hit_V = -1
		}
	}
}