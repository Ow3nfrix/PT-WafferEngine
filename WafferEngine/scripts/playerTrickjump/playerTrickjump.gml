function playerTrickjump() {
	ramp_buffer = 0
	
	trickjumpState = new am_statemachineState("trickjump")
	with trickjumpState {
		start = function() {
			ramp_buffer = 16
			step_H = function() {
				destroy_blocks(xscale, 0)	
			}
			step_V = function() {
				destroy_blocks(0, sign(vsp) * 2)	
			}
			hit_V = function() {
				
			}
			hit_H = function() {
				states.set(bumpState)
				anim_set(spr.wallsplat)
				fmod_play_quick3D("event:/SFX/player/wallsplat")
			}
		}
		step = function() {
			hsp = movespeed * xscale
			image_speed = 0.35;
			if sprite_index == spr.trickjump && animationEnd() {
				image_index = image_number - 1;
				image_speed = 0
			}
			if ramp_buffer > 0
				ramp_buffer--;
			if (grounded && ramp_buffer <= 0) {
				image_speed = 0.5;
				states.set(machState)
				anim_set(spr.rollgetup)
			}	
		}
		finish = function() {
			step_H = -1
			step_V = -1
			hit_V = -1
			hit_H = -1
		}
	}


}