function playerAttack() {	
	attackState = new am_statemachineState("attack")
	with attackState {
		start = function() {
			if sprite_index == spr.uppercut
				fmod_instance_play(sounds.uppercut)
			hit_H = function() { }
			hit_V = function() { }
			step_V = function() {
				if anim_is(spr.uppercut, spr.uppercutend) && vsp < 0
					destroy_blocks(0, -1)
			}
			step_H = function() {
				if anim_is(spr.uppercut, spr.uppercutend)
					destroy_blocks(sign(hsp), 0)
			}		
		}
		step = function() {
		    if anim_is(spr.uppercut, spr.uppercutend) {
				if vsp < 0
					mach3effect = true
				instakill = vsp < 0
				anim_set_if_ended(spr.uppercut, spr.uppercutend)
		        var _move = right.held - left.held;
		        image_speed = 0.4;
		        hsp = movespeed;
		        movespeed = approach(movespeed, _move * 4, 0.5)
				if grounded && vsp >= 0 {
					movespeed = abs(movespeed)
					states.set(normalState)
				}
				exit;
		    }
		}
		finish = function() {
			hit_H = -4
			hit_V = -4
			step_V = -4
			step_H = -4
			instakill = false
		}
	}
}