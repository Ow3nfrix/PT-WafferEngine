function playerGroundpound() {	
dir = 0
groundpoundState = new am_statemachineState("groundpound")
groundpound_input_pressed = function() {
	var _dir = global.keyboard_groundpound
	if InputControllerObj.lastInput == input_profile.controller
		_dir = global.joystick_groundpound
	return (_dir && down.pressed) || groundpound.pressed
}
groundpound_input_held = function() {
	var _dir = global.keyboard_groundpound
	if InputControllerObj.lastInput == input_profile.controller
		_dir = global.joystick_groundpound
	return (_dir && down.held) || groundpound.held
}
groundpoundState.start = function() {
	
	notification_push(NOTIF.GROUNDPOUND_START, room)
	instakill = true
	vspCap = infinity
	groundpoundcharge = 0
	if sprite_index == spr.rockethitwall
		movespeed = 0
	if vsp < 0
		fmod_play_quick3D("event:/SFX/player/groundpound/prep")
		
	hit_H = function() { movespeed = 0 }
	step_V = function() {
		if vsp >= 0
			destroy_blocks(0, max(vsp, 1))
	}
	hit_V = function() {
		if vsp >= 0 {
			var _down_hill = scr_slope_downhill()
			if _down_hill != 0 {
				xscale = _down_hill
				movespeed = groundpoundcharge >= 34 ? 12 : 8
				states.set(machrollState)
			}  else {
				if groundpoundcharge >= 24 {
					with par_enemy {
						if can.shakestun && point_in_camera(x, y, view_camera[0]) && grounded /*&& groundpound*/ && states.state != grabbedState {
							states.set(stunState)
						    stunned = max(stunned, 60);
						    vsp = -11;
						    xscale *= -1;
						    hsp = 0;
						}
					}
					destroy_blocks(0, 1, obj_metalblock)
				}
				hsp = 0
				movespeed = 0
				mediumCamShake
				fmod_play_quick3D("event:/SFX/player/groundpound/hit")
				anim_set(sprite_index == spr.poundcancel1 ? spr.poundcancel2 : spr.bodyslamland)
				states.set(bumpState)	
				create_particle(x, bbox_bottom, PARTICLE.GROUNDPOUNDEFFECT)
			}
			
		}	
	}
	
}
groundpoundState.step = function() {

	var _move = right.held - left.held 
    image_speed = 0.35;
    hsp = movespeed * _move

	if (vsp >= 2) {
		if cloudeffect > 0 {
			cloudeffect--
		} else {	
			create_particle_ranged(x, y, PARTICLE.CLOUDEFFECT, 50, 20)
			cloudeffect = 8
		}
        mach3effect = vsp > 17
		blureffect = true
		if mach3effect {
			if piledrivereffect > 0 {
			    piledrivereffect--;
			} else {
				create_particle_front(x, y + 20, PARTICLE.PILEDRIVER)
			    piledrivereffect = 15;
			}
		}
        vsp += 0.5;
    }
    if (sprite_index == spr.bodyslamstart)
        image_speed = 0.5;
	
    if (_move != dir && _move != 0) {
        dir = _move;
        movespeed = 0;
    }
        
    if _move == 0
        movespeed = 0;
    if !anim_is(spr.rockethitwall) {
	    if (_move != 0 && movespeed < 7)
	        movespeed += 0.25;
        
	    if (movespeed > 7)
	        movespeed -= 0.05;
	}
	if _move != 0 && sprite_index != spr.poundcancel1
		xscale = _move

	if (vsp > 0)
		groundpoundcharge++;
	
	if anim_is(spr.bodyslamstart) {
		if animationEnd()
			anim_set(spr.bodyslamfall)
	}
}
groundpoundState.finish = function() { 
	step_V = function() { }
	vspCap = 20
	hit_H = -1
	momemtum = false	
	hit_V = -4
	groundpoundcharge = 0
	instakill = false
	notification_push(NOTIF.GROUNDPOUND_END, room)
}
}