function playerBossgrab() {
	bossgrabID = noone
	bossgrabState = new am_statemachineState("bossgrab")
	bossgrabSubstate = ""
	bossgrabHitstun = 0
	bossgrabHitstunMax = 5
	bossgrabFinisher = false
	punchcount = 0
	bossgrabOffset = {
		x : 0,
		y : 0,
	}
	bossgrabFinishingblow = function() {
		bossgrabOffset.x = bossgrabID.x - x;
		bossgrabOffset.y = bossgrabID.y - y;
		var midpoint =  {
			x : x + (bossgrabOffset.x * 1.15),
			y : y + (bossgrabOffset.y * 0.5)
		}
		fmod_play_quick3D("event:/SFX/player/punch")	
		fmod_play_quick3D("event:/SFX/enemy/killingblow")
		movespeed = -xscale * 8;
		bossgrabSubstate = "finishingblow"
		states.set(bossgrabState)
		anim_set(spr_player_lungehit)
		with bossgrabID {
			repeat 2 {
				with create_debris(x, y, spr_slapstar) {
					vsp = -irandom_range(8, 11);
					hsp = -irandom_range(-11, 11);
				}
				with create_debris(x, y, spr_baddiegibs) {
					vsp = -irandom_range(8, 11);
					hsp = -irandom_range(-11, 11);
				}
			}
			create_particle(midpoint.x, midpoint.y, PARTICLE.BOSSHIT)
			xscale = -other.xscale
			hsp = -xscale * 25
			states.set(blownState)
		}
		
		bossgrabID = -4
	}
	invtime = 0
	with bossgrabState {
		start = function() {
			image_speed = 0.35
		}
		finish = function() {
			obj_camera.targetzoom = 1
			with obj_camera {
				x_offset = 0
				y_offset = 0
			}
			bossgrabFinisher = false	
		}
		step = function() {
			var midpoint =  {
				x : x + (bossgrabOffset.x * 1.15),
				y : y + (bossgrabOffset.y * 0.5)
			}
			with obj_camera {
				x_offset = other.bossgrabOffset.x * 0.5
				y_offset = other.bossgrabOffset.y * 0.5
			}
			switch bossgrabSubstate {
				case "punch":
					image_speed = 1
					hsp = approach(hsp, 0, 0.2);
					vsp = 0;
					bossgrabID.image_speed = 0.35;
					bossgrabID.x = x + bossgrabOffset.x;
					bossgrabID.y = y + bossgrabOffset.y;
					var _dmg
					with bossgrabID {
						_dmg = superattackdamage
						while superattack_stored_hp - _dmg < 0
							_dmg++
					}
					bossgrabID.hp = bossgrabID.superattack_stored_hp - remap(punchcount, 20, 0, 0, _dmg - 1)
					if animationEnd() {
						var tx = xscale * 60, ty = 0;
						bossgrabOffset.x = lerp(bossgrabOffset.x, tx, 0.5);
						bossgrabOffset.y = lerp(bossgrabOffset.y, ty, 0.5);
						/*
						if (hiteffect)
						{
							with (instance_create(midpointX + irandom_range(-5, 5), midpointY + irandom_range(-5, 5), obj_explosioneffect))
							{
								image_speed = 0.4;
								depth = -20;
								sprite_index = choose(spr_pizzaface_hiteffect1, spr_pizzaface_hiteffect2, spr_pizzaface_hiteffect3, spr_pizzaface_hiteffect4);
							}
						}
						
						*/
						if punchcount > 0 {
							//GamepadSetVibration(0, 0.8, 0.8, 0.65)
							var _reposition = false
							if (xscale > 0 && x > (room_width - 100)) || (xscale < 0 && x < 100)
								_reposition = true;
							if _reposition
								x = lerp(x, room_width / 2, 0.05);
								
							fmod_play_quick3D("event:/SFX/player/punch")
							
							hsp = xscale * 3;
							punchcount--;
							hitstun = 2
							bossgrabID.hitstun = 2
							atHitstun = noone
							bossgrabID.atHitstun = noone
							with bossgrabID {
								
								image_speed = 0;
								with create_debris(x, y, spr_slapstar) {
									vsp = -irandom_range(8, 11);
									hsp = -irandom_range(-11, 11);
								}
								with create_debris(x, y, spr_baddiegibs) {
									vsp = -irandom_range(8, 11);
									hsp = -irandom_range(-11, 11);
								}
								create_particle_front(midpoint.x + irandom_range(-5, 5), midpoint.y + irandom_range(-5, 5), PARTICLE.PARRY);
							}
							image_index = 1;
							anim_set(choose(spr.suplexmash1, spr.suplexmash2, spr.suplexmash3, spr.suplexmash4, spr.suplexmash5, spr.suplexmash6, spr.suplexmash7, spr.punch));
							/*
							repeat (4 + irandom(6))
							{
								var _spd = 5 + irandom(6);
								with (create_blur_afterimage(x, y, sprite_index, image_index - 1, xscale))
								{
									hsp = choose(-_spd, _spd);
									vsp = choose(-_spd, _spd);
									playerid = other.id;
								}
							}
							*/
						} else {
							bossgrabFinishingblow()
						}
					}
					break;
				case "hitstun":
				
					break;
				case "finishingblow":
					hsp = xscale * movespeed;
					invtime = 30
					movespeed = approach(movespeed, 0, 0.2);
					if movespeed == 0 && grounded {
						states.set(normalState)
						exit;
					}
					if animationEnd()  {
						image_index = image_number - 1
					    image_speed = 0;
					} else {
						image_speed = 0.35	
					}			
					break;
			}

		}
	}
}