function enemyNormal() {
	normalState = new am_statemachineState("move")
	with normalState {
		start = function() {
			sprite_index = spr.move
			image_speed = 0.35
			hit_H = function() {
				if grounded
					xscale *= -1	
			}
		}
		step = function() {
			hsp = movespeed * xscale	
			movespeed = targetMovespeed
		    if ((x + hsp) > (room_width + 50)) || (x + hsp < -50) || ((!(scr_solid(x + (xscale * 15), y + 31) || place_meeting(x + (xscale * 15), y + 31, obj_platform)))) || place_meeting(x + hsp, y, obj_hallway) {
				if grounded
					xscale *= -1	
			}
		}
		finish = function() {
			hit_H = -4
		}
	}
}