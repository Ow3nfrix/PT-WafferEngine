function playerBall() {
	ballSpeed = 10
	ballState = new am_statemachineState("ball")
	with ballState {
		start = function() {
			inTransfo = true
			anim_set(spr.tumble)
			hit_H = function() {
				fmod_play_quick3D("event:/SFX/player/bump");
				states.set(bumpState)
				anim_set(spr.tumbleend)
				hsp = -xscale * 2;
				vsp = -3;
			}
			step_H = function() {
				destroy_blocks(xscale, 0, [obj_destroyable, obj_ratblock, obj_rattumbleblock])
			}
		}
		step = function() {
			image_speed = abs(movespeed) / 14
			blureffect = true
			var _move = right.held - left.held
			hsp = movespeed * xscale
			var _targetmovespeed = ballSpeed
			if _move != 0
				_targetmovespeed += _move == -xscale ? -2 : 2
			movespeed = approach(movespeed, _targetmovespeed, 0.25)
			if scr_can_uncrouch() {
				if doJump() {
					vsp = -11	
					create_particle(x, bbox_bottom, PARTICLE.HIGHJUMP, xscale)
					fmod_instance_play(sounds.jump)
				}
			}
		}
		finish = function() {
			inTransfo = false
			hit_H = -1
			step_H = -1
		}


	}
}