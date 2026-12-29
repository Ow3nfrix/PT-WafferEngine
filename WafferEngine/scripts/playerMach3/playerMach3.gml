function playerMach3() {
	crazyruneffect_img = 0
	flamecloud_img = 0
	mach3State = new am_statemachineState("mach3")
	with mach3State {
		start = function() {
			if bumpIntoRat()
				exit;
			crazyruneffect_img = sprite_get_number(spr_crazyrunothereffect)
			instakill = true
			step_H = function() {
				destroy_blocks(xscale, 0, [obj_destroyable, obj_metalblock])	
			}
			hit_V = function() {
			}
			hit_H = function() {
				if bumpIntoRat()
					exit;
				if !grounded {
					states.set(climbwallState)
					anim_set(spr.climbwall)
				} else {
					mediumCamShake
					anim_set(spr.mach3hitwall)
					fmod_play_quick3D("event:/SFX/player/bump")
					fmod_play_quick3D("event:/SFX/player/groundpound/hit")
		            flash = false;
					hsp = -6 * xscale;
					vsp = -6;
					states.set(bumpState)
				}	
			}	
			dashcloudImg = sprite_get_number(spr_superdashcloud)
		}
		finish = function() {
			hit_H = -4
			instakill = false
			step_H = -4
		}
		step = function() {
			mach3effect = true

			var mach3_spr;
	        var slopeaccel = 0.1;
	        var slopedeccel = 0.2;
	        var mach4movespeed = 20;
	        var mach3movespeed = 16;
	        var accel = 0.025;
	        var mach4accel = 0.1;
	        var jumpspeed = -11;
	        var machrollspeed = 10;
	        mach3_spr = spr.mach3;
            
	        var _move = right.held - left.held
			
			dashcloudImg += 0.4
			if dashcloudImg > sprite_get_number(spr_superdashcloud) - 1 && grounded {
				create_particle(x, bbox_bottom, PARTICLE.SUPERDASHCLOUD, xscale)
				dashcloudImg = 0
			}
			
			crazyruneffect_img += 0.5
			if crazyruneffect_img > sprite_get_number(spr_crazyrunothereffect) - 1 && anim_is(spr.mach4) {
				create_particle(x, y, PARTICLE.CRAZYRUN, xscale)
				crazyruneffect_img = 0
			}
			
			if anim_is(spr.mach4) {
				if flamecloud_img > 0 {
					flamecloud_img--;
				} else {
					flamecloud_img = 10;
					create_particle(x, bbox_bottom, PARTICLE.FLAME, xscale)
				}
			}
			

	        hsp = (xscale * movespeed)
            
	        if (groundedSlope && movespeed > 10 && movespeed < 18)
				movespeed += get_slope_momentum()
        
	        if _move == xscale && grounded && movespeed < mach4movespeed
	               movespeed += accel;
            
			if grounded && anim_is(spr.Sjumpcancel)
				anim_set(spr.mach3)
			if !anim_is(spr.rollgetup, spr.mach3, spr.mach4, spr.mach3hit, spr.mach3jump, spr.Sjumpcancel, spr.dashpad)
				anim_set(spr.mach3)
			anim_set_if_ended(spr.rollgetup, spr.mach3hit, spr.mach3jump, spr.dashpad, spr.mach3)
            
            
	        if doJump() {
	            fmod_instance_play(sounds.jump)
				create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale)
	            anim_set(spr.mach3jump)
	            vsp = jumpspeed;

	        }
	        doJumpStop()

	        if (movespeed > mach3movespeed && sprite_index != spr.mach4) {
	            anim_set(spr.mach4)
				flash = true
	        } else if (movespeed <= mach3movespeed && sprite_index == spr.mach4) {
	            sprite_index = spr.mach3;
	        }
            
	        if (sprite_index == spr.mach3)
	            image_speed = 0.4;
	        else if (sprite_index == spr.mach4)
	            image_speed = 0.75;
	        else if (sprite_index == spr.rollgetup || sprite_index == spr.mach3hit || sprite_index == spr.dashpad)
	            image_speed = 0.4;
				
		 	if check_mach_dive()  && !anim_is(spr.dashpad) {
				states.set(machrollState)
				exit;
			}   
			if doTaunt()
				exit;
	        if !anim_is(spr.dashpad) && grounded && vsp >= 0 && !mach.held {
	            anim_set(spr.machslidestart)
	            states.set(machslideState)
				fmod_play_quick3D("event:/SFX/player/break")
	            exit;      
	        }		
			if doGrab()
				exit;
			if superjump_input() && grounded {
				anim_set(spr.superjumpprep)
				states.set(superjumpprepState)
				exit;
			}
	        if _move == -xscale && grounded && vsp >= 0 && !anim_is(spr.dashpad) {
	            fmod_play_quick3D("event:/SFX/player/machslideboost")
				anim_set(spr.machslideboost3)
				states.set(machslideState)
				
          
	        }
 
            
            
	    }
	}

}