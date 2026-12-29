function playerMach() {
	machState = new am_statemachineState("mach2")
	with machState {
		start = function() {
			if bumpIntoRat()
				exit;
			dashcloudImg = sprite_get_number(spr_dashcloud)
			step_H = function() {
				destroy_blocks(hsp, 0)	
			}
			hit_H = function() {
				if bumpIntoRat()
					exit;
				if !grounded {
					states.set(climbwallState)
					anim_set(spr.climbwall)
				} else {
					fmod_play_quick3D("event:/SFX/player/wallsplat")
					anim_set(spr.wallsplat)
					states.set(bumpState)
				}	
			}
			if !anim_is(spr.mach1)
				anim_set(spr.mach2)	
			if movespeed >= 12 && states.prevstate != grabdashState {
				anim_set(spr.mach3)
				states.set(mach3State)	
			}
		}
		finish = function() {
			hit_H = -4	
			step_H = function() { }
		}
		step = function() {
			mach3effect = true
		    var maxmovespeed = 12;
		    var jumpspeed = -11;
		    var slopeaccel = 0.1;
		    var slopedeccel = 0.2;
		    var accel = 0.1;
		    var mach4accel = 0.4;
		    var machrollvsp = 10;
			hsp = movespeed * xscale
			dashcloudImg += 0.4
			if dashcloudImg > sprite_get_number(spr_dashcloud) - 1 && grounded {
				create_particle(x, bbox_bottom, PARTICLE.DASHCLOUD, xscale)
				dashcloudImg = 0
			}

		   var _move = right.held - left.held;

    
		    if doJump() {
				fmod_instance_play(sounds.jump)
				create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale)
				anim_set(spr.mach2jump)
				vsp = jumpspeed;
		    }
		    doJumpStop()
    
			var _groundcheck = grounded && vsp >= 0
		    if _groundcheck {
		        if !anim_is(spr.rollgetup, spr.mach1)
					anim_set(spr.mach2)
				anim_set_if_ended(spr.mach1, spr.rollgetup, spr.mach2)
		
		    } else {
		        if !anim_is(spr.mach2jump, spr.walljumpstart, spr.walljumpend, spr.longjump, spr.longjumpend)
					anim_set(spr.mach2fall)		
				anim_set_if_ended(spr.mach2jump, spr.mach2fall)
				anim_set_if_ended(spr.longjump, spr.longjumpend)
				anim_set_if_ended(spr.walljumpstart, spr.walljumpend)
			}
			if check_mach_dive() && !place_meeting(x, y, obj_dashpad) {
				states.set(machrollState)
				exit;
			}
			
			if doGrab()
				exit;
		    if _groundcheck {
				 if (groundedSlope && hsp != 0 && movespeed > 8)
					movespeed += get_slope_momentum()
        
		        if movespeed < maxmovespeed
					movespeed += accel;
			
		        if abs(hsp) >= maxmovespeed {
					flash = true
					states.set(mach3State)
		            if sprite_index != spr.rollgetup
		                sprite_index = spr.mach3;
					create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale);
					exit;
		        }
		    } else {
			
			}
			if doTaunt()
				exit;
		    if _groundcheck {
			    if !mach.held  {
					if movespeed >= 8 {
					   anim_set(spr.machslidestart)
					   states.set(machslideState)
					   fmod_play_quick3D("event:/SFX/player/break")
					} else {
						states.set(normalState)
					}
					exit;

			    }
			    if _move == -xscale {
					if movespeed >= 8 {	
					   fmod_play_quick3D("event:/SFX/player/machslideboost")
					   states.set(machslideState)
					   anim_set(spr.machslideboost)
					   exit;
					} else {
				      xscale *= -1
				      movespeed = 6			
					}
			    }
			}

		    if anim_is(spr.rollgetup, spr.longjumpend, spr.longjump)
		        image_speed = 0.4;
		    else
		        image_speed = abs(movespeed) / 15;
	
		}
	}
}