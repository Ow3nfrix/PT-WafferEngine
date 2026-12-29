function playerSuperjump() {	
	superjumpVsp = -17
	superjumptime = 0
	superjump_input = function() {
		var _dir = global.keyboard_sjump
		if InputControllerObj.lastInput == input_profile.controller
			_dir = global.joystick_sjump
		return (_dir && up.held) || superjump.held
	}
	superjumpState = new am_statemachineState("playerSuperjump")
	with superjumpState {
		start = function() {
			movespeed = 0
			hsp = 0
			superjumpVsp = -17
			superjumptime = 0
			instakill = true
			step_V = function() {
				if vsp < 0
					destroy_blocks(0, -2)	
			}
			hit_V = function() {
				if vsp < 0 {
					mediumCamShake
					anim_set(spr.superjumpland)
					states.set(bumpState)		
					fmod_play_quick3D("event:/SFX/player/groundpound/hit")
					with par_enemy {
						if (can.shakestun && point_in_camera(x, y, view_camera[0]) && grounded) {
							image_index = 0;
							if grounded
								vsp = -7
						}
					}
				}
			}
		}
		step = function() {
			superjumptime++
			if vsp < 0 {
				
				blureffect = true
				mach3effect = true
				if cloudeffect > 0 {
					cloudeffect--
				} else {	
					create_particle_ranged(x, y, PARTICLE.CLOUDEFFECT, 50, 20)
					cloudeffect = 8
				}
				if piledrivereffect > 0 {
				    piledrivereffect--;
				} else {
					create_particle_front(x, y, PARTICLE.PILEDRIVER, 1, -1)
				    piledrivereffect = 15;
				}
			}
			image_speed = anim_is(spr.Sjumpcancelstart) ? 0.475 : 0.35
			vsp = anim_is(spr.Sjumpcancelstart) ? 0 : superjumpVsp
			superjumpVsp -= 0.1
			if mach.pressed && !anim_is(spr.Sjumpcancelstart) && anim_is(spr.superjump) {
				anim_set(spr.Sjumpcancelstart)
				fmod_instance_play(sounds.superjumpcancel)	
			}
			if anim_is(spr.Sjumpcancelstart) {
				var _move = right.held - left.held
				if _move != 0
					xscale = _move
			}
			if anim_ended(spr.Sjumpcancelstart) {
				movespeed = 13
				vsp = -4
				anim_set(spr.Sjumpcancel)
				flash = true
				states.set(mach3State)
				exit;
			}
		}
		finish = function() {
			
			notification_push(NOTIF.SUPERJUMP_END, superjumptime, room)
			superjumptime = 0
			instakill = false
			step_V = function() { }
			hit_V = function() { }
		}		
	}
}
