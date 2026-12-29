function playerGrabdash() {
	uppercutHeight = -14
	uppercutHeightAir = -10
	grabdashSpeed = 8 
	doGrab = function() {
		if grab.buffer {
			flash = true
			if up.held {
				create_particle(x, bbox_bottom, PARTICLE.HIGHJUMP)
				anim_set(spr.uppercut)
				movespeed = hsp
				vsp = grounded ? uppercutHeight : uppercutHeightAir
				states.set(attackState)
			} else {
				grab.buffer = 0
				movespeed = max(movespeed, grabdashSpeed)
				states.set(grabdashState)
			}
			return true;
		}
		return false;
	}	
	grabdashState = new am_statemachineState("grabdash")
	grabdashState.start = function() {
		fmod_instance_play(sounds.grabdash)
		image_speed = 0.35
		create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale)
		step_H = function() { destroy_blocks(xscale, 0) }
		hit_H = function() {
			if bumpIntoRat()
				exit;
			if !grounded {
				states.set(climbwallState)
				anim_set(spr.climbwall)
			} else {
				states.set(normalState)
				jumpstop = true
				vsp = -4
				hsp = 0
				movespeed = 0
				grounded = false
				anim_set(spr.grabbump)
			}
		}
		if grounded {
			anim_set(spr.grabdash)	
		} else {
			anim_set(spr.grabdashairstart)
		}
	}
	grabdashState.finish = function() {
		hit_H = -4	
		step_H = -4
		fmod_instance_stop(sounds.grabdash)
	}
	grabdashState.step = function() {
		hsp = xscale * movespeed
		blureffect = true
		if anim_ended(spr.grabdashairstart)
			anim_set(spr.grabdashair)
		if movespeed < 10
			movespeed = min(movespeed + 0.5, 10)
		doJumpStop()
		if (anim_is(spr.grabdashair, spr.grabdashairstart) && grounded) || anim_ended(spr.grabdash) {
			if mach.held 
				states.set(machState)
			else
				states.set(normalState)
			exit;
		}
		if (right.held - left.held) == -xscale {
			movespeed = 2
			if !grounded {
				jumpstop = true
				flash = true
				xscale *= -1
				anim_set(spr.grabcancel)
			}
			states.set(normalState)
			exit;
		}
		if down.pressed {
			states.set(machrollState)
			exit;
		}
		if doJump() {
			fmod_instance_play(sounds.rollgetup)
			jumpstop = false
			states.set(machState)
			anim_set(spr.longjump)
			vsp = -11
			exit;
		}
	}
	
}