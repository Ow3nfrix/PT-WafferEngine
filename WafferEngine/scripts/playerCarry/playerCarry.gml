function playerCarry() {
	groundpoundcharge = 0
	swingdingcooldown = 0
	carryID = noone
	superslamImg = 0
	superslamVisible = false
	carryState = new am_statemachineState("carry")
	carryEnemyPos = method(id, function() {
		if states.state == carryState && anim_is(spr.finishingblow1, spr.finishingblow2, spr.finishingblow3, spr.finishingblow4, spr.finishingblow5)
			return new vec2(60, 0)
		return new vec2(0, -30);
	})
	carryLetGo = function() {
		with carryID {
			if object_get_parent(object_index) == par_enemy || object_index == par_enemy {
				if other.grounded {
					x = other.x
					y = other.y
				}
				states.set(stunState)
				stunned = 200
			}
		}
		carryID = noone
	}
	atHitstun = noone
	carryEnemyIsInFront = method(id, function() {
		return false;	
	})
	throwenemy = function() {
		vsp = -6
		fmod_play_quick3D("event:/SFX/player/punch")
		with carryID {
			if object_get_parent(object_index) == par_boss {
				repeat 4 {
					with create_debris(x + random_range(-64, 64), y + random_range(-64, 64), spr_flashdots) {
						hsp = random_range(-5, 5)
						vsp = random_range(-10, 10)
						image_speed = 0.4;
					}
				}
				states.set(blownState)
				xscale = -other.xscale
				hsp = -xscale * 25
			} else {
				states.set(blownState)
				if other.sprite_index == other.spr.uppercutfinishingblow {
					blownSpeed.x = 0
					blownSpeed.y = -25					
				} else {
					blownSpeed.x = 25 * other.xscale
					blownSpeed.y = 0			
				}
			}
		}
		carryID = noone
	}
	eventFrames.set_event(spr.swingding, 0, function() { fmod_play_quick3D("event:/SFX/player/spin") })	
	eventFrames.set_event([spr.uppercutfinishingblow, spr.finishingblow1, spr.finishingblow2, spr.finishingblow3, spr.finishingblow4, spr.finishingblow5], 4, throwenemy)
	
	with carryState {
		start = function() {
			swingdingcooldown = 0
			step_V = function() {
				if vsp >= 0 && anim_is(spr.piledriver)
					destroy_blocks(0, max(vsp, 1))	
			}
			hit_H = function() {
				if sprite_index == spr.swingding {
					fmod_play_quick3D("event:/SFX/player/punch")
					movespeed = 0
					vsp = -6
					anim_set(spr.swingdingend)
					with carryID
						receiveDamage()
				}
			}
			hit_V = function() {
				if vsp >= 0 && anim_is(spr.haulingfall, spr.haulingjump)
					anim_set(hsp != 0 ? spr.haulingwalk : spr.haulingland)
				if vsp >= 0 && sprite_index == spr.piledriver {
					if groundpoundcharge >= 24
						destroy_blocks(0, max(sign(vsp), 1), obj_metalblock)
					hsp = 0;
					anim_set(spr.piledriverland)
					shake_cam(20, 0.5)
					fmod_play_quick3D("event:/SFX/player/groundpound/hit")
					create_particle(x, bbox_bottom, PARTICLE.GROUNDPOUNDEFFECT)
					create_particle(x, y + 35, PARTICLE.BANG, xscale)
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
						shake_cam(10, 0.5)
					}			
				}
			}			
		}
		step = function() {
			static _do_piledriver = function() {
				if groundpound_input_held() && !grounded {	
			        sprite_index = spr.piledriver;
			        dir = xscale;
			        vsp = -5;
					fmod_play_quick3D("event:/SFX/player/groundpound/prep")
					return true;
				}
				return false;
			}
			instakill = false
			var _move = (right.held - left.held)
			if anim_is(spr.piledriverland) {
				hsp = 0
				movespeed = 0
				vsp = 0
				if animationEnd() {
					carryID.hitstun = 5
					hitstun = 5
					atHitstun = function() {
						vsp = -11
						states.set(normalState)
						jumpstop = false
						anim_set(spr.backflip)					
					}
					carryID = noone
				}
				exit;
			}
			if anim_is(spr.piledriver) {
				instakill = true
		        hsp = _move * movespeed;
				
		        if (_move != dir && _move != 0) {
		            dir = _move;
		            movespeed = 0
		        }
			    if (_move != 0) {
			        if (movespeed < 6)
			            movespeed += 0.5;
			        else if (floor(movespeed) == 6)
			            movespeed = 6;
			    } else {
			        movespeed = 0;
			    }
			    if movespeed > 6
			        movespeed -= 0.1
				
				// Turn spr, meant for noise
				var _turn_spr = false
				if _move != 0 && _turn_spr
			       xscale = move;
				  
			    image_speed = (vsp < 0) ? 0.35 : 0.5;
			    if vsp > 0 {
			        groundpoundcharge++;
					mach3effect = true
				} else {
					groundpoundcharge = 0
				}
				if vsp >= 0 {
					if cloudeffect > 0 {
						cloudeffect--
					} else {	
						create_particle_ranged(x, y, PARTICLE.CLOUDEFFECT, 50, 20)
						cloudeffect = 8
					}
			        if vsp > 17 {
			            if piledrivereffect > 0 {
			                piledrivereffect--;
			            } else {
							create_particle_front(x, y, PARTICLE.PILEDRIVER)
			                piledrivereffect = 15;
			            }
			        }
			        vsp += 0.5;	
					
				}
				exit;
			}
			if anim_is(spr.finishingblow1, spr.finishingblow2, spr.finishingblow3, spr.finishingblow4, spr.finishingblow5, spr.uppercutfinishingblow, spr.swingdingend) {
				image_speed = 0.4
				mach3effect = true
				if floor(image_index) < 4 && !anim_is(spr.swingdingend) {
					movespeed = approach(movespeed, 0, 1)
				} else {
					movespeed = approach(movespeed, -xscale * 4, 0.5)
				}
				hsp = movespeed
				if animationEnd() {
					movespeed = 0
					pushHsp = -xscale * 4
					states.set(normalState)
				}
				exit;
			}
			if sprite_index == spr.swingding {
				instakill = true
				image_speed = 0.5
				hsp = xscale * movespeed
		        if grounded
		            movespeed = approach(movespeed, 0, 0.25)
		        if movespeed <= 2 {
		            sprite_index = spr.haulingidle;
					exit;
				}
				swingdingcooldown++
				if grab.buffer > 0 && swingdingcooldown > 20 {
					if move != 0
						move = xscale;
					movespeed = 0
					vsp = -6
					grab.buffer = 0
					throwenemy()
					anim_set(spr.swingdingend)	
					exit;
				}
				if _do_piledriver()
					exit;
				exit;
			}
			image_speed = 0.35
			if _move != dir && _move != 0 {
				movespeed = 2
				dir = _move
				xscale = dir
			} 
			if _move == 0 {
				dir = 0
				movespeed = 0
			}
			doJumpStop()
			hsp = xscale * movespeed           
            if _move != 0 {
                if movespeed < 8
                    movespeed += 0.5
                else if floor(movespeed) == 8
                    movespeed = 6
            }
            if movespeed > 6
                movespeed -= 0.1
			
			if doJump() {
				anim_set(spr.haulingjump)
				fmod_instance_play(sounds.jump)
				vsp = -11
				create_particle(x, bbox_bottom, PARTICLE.HIGHJUMP)
				exit;
			}
			if grab.pressed {
				movespeed = hsp
				anim_set(up.held ? spr.uppercutfinishingblow : choose(spr.finishingblow1, spr.finishingblow2, spr.finishingblow3, spr.finishingblow4, spr.finishingblow5))
				exit;
			}
			if down.pressed && grounded {
				states.set(crouchState)
				exit;
			}
			if _do_piledriver()
				exit;
			if !grounded && !anim_is(spr.haulingjump, spr.haulingstart)
				anim_set(spr.haulingfall)
			anim_set_if_ended(spr.haulingjump, spr.haulingfall)	
			anim_set_if_ended(spr.haulingland, spr.haulingstart, spr.haulingidle)
			if hsp == 0 && anim_is(spr.haulingwalk) && grounded
				anim_set(spr.haulingidle)
			if hsp != 0 && anim_is(spr.haulingidle) && grounded
				anim_set(spr.haulingwalk)		
		}
		finish = function() {
			
			carryLetGo()
			vspCap = 20
			groundpoundcharge = 0
			instakill = false
			hit_H = -4
			hit_V = -4
			step_V = -4
			
		}	
	}
}