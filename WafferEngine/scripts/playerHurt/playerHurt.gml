function playerHurt() {
	debugState = -4
	hurted = false
	deathspeed = 10
	receiveDamage = method(id, function() {
		if states.check(animState, actorState, hurtState, parryState, debugState, slipState, bossgrabState)
			exit;
		if instance_exists(obj_endlevelfade)
			exit;
		if states.state == tauntState && supertaunting
			exit;
		if hitstun || hurted || invtime
			exit;
			
		var _old_xscale = xscale;
		
		notification_push(NOTIF.HURT, states.state.name, other.object_index)
		
		if x != other.x
			xscale = sign(other.x - x)
		//scr_sleep(100);
		fmod_play_quick3D("event:/SFX/player/hurt")
		if (irandom(100) <= 50)
			fmod_instance_play(sounds.hurt)
		
		create_particle(x, y, PARTICLE.BANG)
		create_particle(x, y, PARTICLE.SPIKEHURT)
		repeat 5
			create_particle(x, y, PARTICLE.HURTSTARS)
			
		global.hurtcount_ingame++
		if is_boss() {
			global.hp--
			if global.hp == 0 {
				cutscene_create(cutsceneBossloss)
				exit;	
			}
		} else {
			flash = true
			global.combo.time = min(global.combo.time - 25, 0);	
			if global.hurtcount_ingame % 10 == 0 && global.hurtcount_ingame > 0 {
				create_transformation_tip(lang_replace_values("player_hurt", global.hurtcount_ingame))
				with obj_hud
					tv_do_expression(other.spr[$ "tv_exprhurt" + string(floor(remap(global.hurtcount_ingame, 10, 100, 1, 10)))], 100)
			} else {
				with obj_hud
					tv_do_expression(other.spr.tv_exprhurt, 100);		
			}
	
		}
		anim_set((xscale == -_old_xscale) ? spr.hurtjump : spr.hurt)
		movespeed = 8
		vsp = -14
		states.set(hurtState)
		image_index = 0
		flash = true
		hurted = true;


		var loseamount = 50 * real(!instance_exists(par_boss));
		global.points = max(global.points - loseamount, 0);
		repeat 10 * (global.points != 0)
			create_debris(x, y, choose(spr_shroomcollect, spr_tomatocollect, spr_cheesecollect, spr_sausagecollect, spr_pineapplecollect)).image_angle = 0

		if !instance_exists(obj_bosscontroller) && global.points > 0 
			instance_create_depth(121, 60, -200, obj_negativenumber).number = string_concat("-", loseamount);
	})
	hurtState = new am_statemachineState("hurt")
	with hurtState {
		start = function() {
			hit_H = function() {
				movespeed = 0	
			}
		}
		step = function() {
			if (sprite_index == spr.hurtjump)
				hsp = xscale * movespeed;
			if (sprite_index == spr.hurt)
				hsp = -xscale * movespeed;
			
			alarm[7] = 80;
			if grounded && vsp >= 0 {
				movespeed = 0;
				states.set(normalState)
			}
			image_speed = 0.35;	
		}
		finish = function() {
			hit_H = -1	
		}
	}
}
