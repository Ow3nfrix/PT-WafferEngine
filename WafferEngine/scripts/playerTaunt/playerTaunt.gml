function playerTaunt() {	
	tauntTimer = 20
	supercharged = false
	superchargecount = 0
	supertaunting = false
	parry_lethal = 0
	parry_count = 0
	parry_count_max = 8
	parrytimer = 0
	doParry = function(_other) {
		//parry_lethal = other.lethal
		anim_set(spr.parry1)
		movespeed = 8
		states.set(parryState)
		parry_count = parry_max;
		fmod_instance_stop(sounds.taunt)
		fmod_instance_play(sounds.parry)
		create_particle(x, y, PARTICLE.PARRY, xscale)
		flash = true
		if object_get_parent(_other.object_index) == par_enemy
			parryID = _other.id
	}
	parryHitbox = attachHitbox(spr_parryhitbox, function() {
		return states.state == tauntState && parrytimer > 0
	})
	parryHitbox.persistent = true
	array_push(parryHitbox.targets, [par_boss, doParry])
	array_push(parryHitbox.targets, [obj_hitbox, doParry])
	
	
	taunt_to_parry_max = 8
	parry_inst = noone
	parryID = noone
	parry_time = 0
	gatetaunts = 0
	gatetauntsMax = 10
	tauntStored = {
		movespeed : 0,
		x : 0,
		y : 0,
		hsp : 0,
		vsp : 0,
		sprite_index : sprite_index,
		image_index : image_index,
		state : noone
	}
	doTaunt = function() {
		if taunt.pressed {
			tauntTimer = 20
			tauntStored.sprite_index = sprite_index
			tauntStored.image_index = image_index
			tauntStored.hsp = hsp
			tauntStored.vsp = vsp
			tauntStored.state = states.state
			anim_set(up.held && supercharged ? choose(spr.supertaunt1, spr.supertaunt2, spr.supertaunt3, spr.supertaunt4) : spr.taunt)
			if anim_is(spr.taunt)
				image_index = irandom(image_number - 1)
			states.set(tauntState)

			return true;
		}
		return false;
	}
	
	tauntState = new am_statemachineState("taunt")
	tauntState.start = function() {
		tauntImg = 0
		instance_create_depth(x, y, -3, obj_taunteffect)
		if anim_is(spr.supertaunt1, spr.supertaunt2, spr.supertaunt3, spr.supertaunt4) {
			savefile_write("game_supertaunt", true)
			fmod_play_quick3D("event:/SFX/player/supertaunt")
			image_speed = 0.35
			with par_enemy {
				if point_in_camera(x, y, view_camera[0]) {
					supertaunted = true
					states.set(stunState)
					hitstun = 999
				}
			}
			superchargecount = 0
			supercharged = false
			supertaunting = true
			with par_follower {
				if !lock {
					tauntID = instance_create_depth(x, y, 1, obj_tinytaunteffect)
					tauntID.baddieID = id
					lock = true
					anim_set(spr_intro)
				}
			}
		} else {
			if gatetaunts < gatetauntsMax && place_meeting(x, y, obj_exitgate) && global.escape.active && global.combo.time > 0 {
				gatetaunts++;
				notification_push(NOTIF.GATE_TAUNT);
				global.points += 25;
				with instance_create_depth(x + 16, y, -100, obj_smallnumber)
					number = string(25);
				create_collect(x, y, spr_taunteffect, 25);
				fmod_play_quick3D("event:/SFX/misc/collect", x, y);
			}
			notification_push(NOTIF.TAUNT, room)
			parrytimer = 8
			with par_follower {
				
				if !lock {
					tauntID = instance_create_depth(x, y, 1, obj_tinytaunteffect)
					tauntID.baddieID = id
					lock = true
					tauntImg = 0
					anim_set(spr_taunt)
					image_index = irandom(image_number - 1)
					image_speed = 0
				}
			}
		}
		fmod_instance_play(sounds.taunt)
	}
	tauntState.step = function() {
		hsp = 0
		vsp = 0
		parrytimer = max(parrytimer - 1, 0);
		if tauntTimer > 0 
			tauntTimer--
		else if !supertaunting || animationEnd() {
			if supertaunting {
				with par_enemy {
					if hitstun && supertaunted {
						instance_destroy()
					}
				}
			}
			states.set(tauntStored.state)
			sprite_index = tauntStored.sprite_index
			image_index = tauntStored.image_index
			hsp = tauntStored.hsp
			vsp = tauntStored.vsp
		}
	}
	tauntState.finish = function() {
		instance_destroy(obj_taunteffect)
		if !supertaunting {
			with par_follower {
				if lock {
					if instance_exists(tauntID)
						instance_destroy(tauntID)
					lock = false
					anim_set(spr_idle)
					image_speed = 0.35
				}
			}
		}
		supertaunting = false	
	}
}