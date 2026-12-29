function playerMachroll() {	
	machDiveSpeed = 10
	machrollState = new am_statemachineState("machroll")
	crouchSlipTime = 25
	with machrollState {
		start = function() { 
			if bumpIntoRat()
				exit;
			flash = false
			create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale)
			fmod_instance_play(sounds.dive)
			mask_index = spr_player_crouchmask
			if grounded {
				if states.prevstate == grabdashState {
					anim_set(spr.crouchslip)
					movespeed = 12
					crouchSlipTime = 25
				} else
					anim_set(spr.machroll)
			} else {
				anim_set(spr.dive)
				vsp = machDiveSpeed	
			}
			step_H = function() {
				destroy_blocks(xscale, 0)	
			}
			step_V = function() {
				if !grounded
					destroy_blocks(0, sign(vsp))	
			}
			hit_V = function() { }
			hit_H = function() {
				if bumpIntoRat()
					exit;
				anim_set(spr.wallsplat)
				states.set(bumpState)
			}
		}
		finish = function() {
			hit_H = -4
			hit_V = -4	
		}
		step = function() {
			dashcloudImg += 0.4
			if dashcloudImg > sprite_get_number(spr_dashcloud) - 1 && grounded {
				create_particle(x, bbox_bottom, PARTICLE.DASHCLOUD, xscale)
				dashcloudImg = 0
			}
			if movespeed > 12
				anim_set_if_ended(spr.machroll, spr.machrollend)
			anim_set_if_ended(spr.machrollend, spr.machrollendloop)
			blureffect = true
			hsp = movespeed * xscale
			if grounded && vsp >= 0 && anim_is(spr.dive) && !anim_is(spr.machrollend, spr.machrollendloop) {
				anim_set(spr.machroll)
			} else if !grounded && !anim_is(spr.dive) {
				anim_set(spr.dive)
				vsp = machDiveSpeed
			}
			if crouchSlipTime > 0
				crouchSlipTime--
			if jump.pressed && !grounded {
				vsp = -6;
				states.set(groundpoundState)
			    dir = xscale;
				anim_set(spr.poundcancel1)
				exit;
			}
			if !down.held && grounded && !crouchSlipTime && scr_can_uncrouch() {
				if mach.held {
					create_particle(x, bbox_bottom, PARTICLE.JUMPDUST, xscale)
				    if (movespeed >= 12)
				        states.set(mach3State)
				    else
				        states.set(machState)
				    image_index = 0;
				    anim_set(spr.rollgetup)
				    fmod_instance_play(sounds.rollgetup);
				}  else {
					if movespeed > 6 {
						fmod_play_quick3D("event:/SFX/player/break")
						states.set(machslideState)
						anim_set(spr.machslidestart)
					} else {
						states.set(normalState)	
					}		
				}
			}
			if anim_is(spr.machrollend, spr.machrollendloop)
				image_speed = 0.35
			else
				image_speed = abs(movespeed) / 15;
		}
		finish = function() {
			mask_index = spr_player_mask
			step_H = function() { }
			step_V = function() { }
		}
	}
}