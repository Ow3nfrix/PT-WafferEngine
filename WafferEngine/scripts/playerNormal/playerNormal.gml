function playerNormal() {	
	var _cloudeffect = function() {
		fmod_instance_play(sounds.step)
		create_particle(x, bbox_bottom, PARTICLE.CLOUDEFFECT)	
	}	
	eventFrames.set_event(spr.move, [3, 8], _cloudeffect)
	breakdanceSpeed = 0.25
	breakdanceHeld = 0
	breakdanceHeldMax = 10
	breakdancenotes = 0
	fallinganim = 0
	normalState = new am_statemachineState("normal")
	normalState.finish = function() {
		hit_H = -4
		hit_V = -4
	}
	normalState.start = function() {
		hit_V = function() {
			if vsp < 0  {
				if destroy_blocks(0, vsp)
					vsp = max(vsp, 0)
			} else if anim_is(spr.facestomp, spr.freefall) {
				states.set(bumpState)
				anim_set(spr.bodyslamland)
				fmod_play_quick3D("event:/SFX/player/groundpound/hit")
				with par_enemy {
					if can.shakestun && point_in_camera(x, y, view_camera[0]) && grounded  {
						vsp = -7;
						hsp = 0;
					}
				}
				mediumCamShake		
			}
		}
		hit_H = function() {
			movespeed = 0	
		}
		fallingaim = 0
		breakdanceSpeed = 0.25
		breakdanceHeld = 0
		breakdanceHeldMax = 10
		if grounded && !prevgrounded {
			create_particle(x, bbox_bottom, PARTICLE.LANDCLOUD)	
			anim_set(spr.land)
		} else if grounded && prevgrounded {
		
		} else if !grounded {
			
		}
	}
	normalState.step = function() {
		
		var _move = (right.held - left.held)
		
		var maxmovespeed = 8;
		
		var maxmovespeed2 = maxmovespeed - 2;
		
		var accel = 0.5;
		var deccel = 0.1;
		var jumpspeed = -11;
		
		var _idle_spr = spr.idle
		var _move_spr = spr.move
		var _jump_spr = spr.jump
		var _fall_spr = spr.fall
		if windingAnim >= 1800
			_idle_spr = spr.winding
		
		if anim_is(spr.facehurtup) {
			windingAnim = 0
			_idle_spr = spr.facehurtup
		}
		if anim_ended(spr.facehurtup) || anim_is(spr.facehurt)
			_idle_spr = spr.facehurt
		
		if anim_is(spr.stompprep, spr.stomp) {
			_fall_spr = spr.stomp
			_jump_spr = spr.stompprep
		}
		if anim_is(spr.grabcancel, spr.backflip)
			_jump_spr = sprite_index
		if anim_is(spr.grabbump, spr.machfreefall) {
			_jump_spr = sprite_index
			_fall_spr = sprite_index
		}
		if !grounded {
			if vsp < 0
				fallingaim = 0
			if vsp > 5
				fallingaim++
			if fallingaim >= 40 && fallingaim < 80
				_fall_spr = spr.facestomp
			else if fallingaim >= 80
				_fall_spr = spr.freefall
		}

		if doTaunt()
			exit;

		// Movement
		if (_move != 0) {
			xscale = _move
			if dir != xscale {
				dir = xscale;
				movespeed = 2;
			}
			if (movespeed < maxmovespeed)
				movespeed += accel
			else if (floor(movespeed) == maxmovespeed)
				movespeed = maxmovespeed2
			if (movespeed > maxmovespeed)
				movespeed -= deccel;		
		} else {
			windingAnim = max(windingAnim - 1, 0)
			movespeed = 0	
			dir = 0
		}
		if scr_wall(x + xscale, y) && movespeed > 0
			movespeed = 0
		if grounded {
			if anim_is(_jump_spr, _fall_spr) {
				create_particle(x, bbox_bottom, PARTICLE.LANDCLOUD)
				anim_set(spr.land)
			}
			if taunt.held && (anim_is(_idle_spr, spr.breakdance, spr.land, spr.land2, spr.machslideend)) {
				breakdanceHeld = approach(breakdanceHeld, breakdanceHeldMax, 1)
				if breakdanceHeld == breakdanceHeldMax {
					notification_push(NOTIF.START_BREAKDANCE)
					_move_spr = spr.breakdance
					_idle_spr = _move_spr
					if !anim_is(spr.breakdance)
						anim_set(spr.breakdance)
					breakdanceSpeed = approach(breakdanceSpeed, 0.6, 0.005);
					if breakdanceSpeed >= 0.5 {
						blureffect = true
					    if !instance_exists(obj_beatbox) {
					        create_particle(x, y, PARTICLE.POOFEFFECT)
					        instance_create_depth(x, y, -3, obj_beatbox)
					    }
						if breakdancenotes > 0
							breakdancenotes--
						else {
							create_particle_front_ranged(x, y, PARTICLE.BREAKDANCE_NOTE, 70)
							breakdancenotes = 10
						}
					}
				}
			}
			if !anim_is(spr.land, spr.land2, spr.breakdance, spr.machslideend) || !taunt.held && anim_is(spr.breakdance)
				anim_set(movespeed != 0 ? _move_spr : _idle_spr)
			if anim_ended(spr.land, spr.machslideend)
				anim_set(_idle_spr)
			if anim_ended(spr.land2)
				anim_set(_move_spr)
			if anim_is(spr.land) && _move != 0
				anim_set(spr.land2, image_index)
			if anim_is(spr.land2) && _move == 0
				anim_set(spr.land, image_index)				
		} else {
			breakdanceHeld = 0
			breakdanceSpeed = 0.25			
			if !anim_is(_jump_spr, spr.jump)
				anim_set(_fall_spr)
			if anim_ended(spr.jump)
				anim_set(_fall_spr)
			if anim_ended(_jump_spr)
				anim_set(_fall_spr)
		}
		if doJump() {
			fmod_instance_play(sounds.jump)
			vsp = -11
			create_particle(x, bbox_bottom, PARTICLE.HIGHJUMP)
			anim_set(spr.jump)
		}
		doJumpStop()


		hsp = movespeed * xscale
		
		if anim_is(_move_spr) && sprite_index != spr.breakdance
			image_speed = remap(movespeed, floor(maxmovespeed2) * 0.5, maxmovespeed2, 0.35, 0.45)
		else if anim_is(spr.grabcancel)
			image_speed = 0.4
		else if anim_is(spr.breakdance)
			image_speed = breakdanceSpeed
		else
			image_speed = 0.35
		if doGrab()
			exit;
		if down.pressed && place_meeting(x, y + 1, obj_ladder) && place_meeting(x, y + 5, obj_platform) {
			var _lad = instance_place(x, y + 5, obj_ladder)
			y += 5;
			states.set(ladderState)
			x = _lad.x + 16;
			y = floor(y);
			if (y % 2) == 1
				y -= 1;
			exit;
		}
		if (down.pressed && grounded) || scr_solid(x, y) {
			states.set(crouchState)	
			exit;
		}
		if groundpound_input_pressed() && !grounded {
			vsp = -6
			anim_set(spr.bodyslamstart)
			states.set(groundpoundState)
			exit;
		}
		if mach.held && grounded && !scr_wall(x + xscale, y) {
			
			states.set(machState)
			anim_set(spr.mach1)
			movespeed = max(movespeed, 6)
			exit;	
		}

	}
}