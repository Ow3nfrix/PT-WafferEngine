function enemyBlown() {
	blownSpeed = new vec2(0, 0)
	blownState = new am_statemachineState("blown")
	with blownState {
		start = function() {
			event_perform(ev_alarm, 0)
			image_speed = 0.35
			sprite_index = spr.stun
			step_H = function() {
				destroy_blocks(sign(hsp), 0)
			}
			step_V = function() {
				destroy_blocks(0, sign(vsp))
			}
			hit_H = function() {			
				receiveDamage()
			}
			hit_V = function() {	
				receiveDamage()
			}
		}
		step = function() {
			hsp = blownSpeed.x
			vsp = blownSpeed.y
		}
		finish = function() {
			alarm[0] = -1
			step_H = -1
			step_V = -1
			hit_H = -1
			hit_V = -1
		}
	}
}