enum TOPPINS {
	A = 1,
	B = 2,
	C = 4,
	D = 8,
	E = 16,
	ALL = 31
}
#macro STEAMDECK environment_get_variable("SteamDeck") == "1" 

global.compiled = GM_build_type == "run"
global.showcollisions = global.compiled
global.instancelist = ds_list_create()
global.saveroom = ds_list_create()
global.escaperoom = ds_list_create()
global.followerlist = ds_list_create()
global.baddieroom = ds_list_create()
global.bigfont = font_add_sprite_ext(spr_font, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ!¡¿?.1234567890:ÁÄÃÀÂÉÈÊËÍÌÎÏÓÖÕÔÒÚÙÛÜÇ+", true, 0);
global.combofont = font_add_sprite_ext(spr_tv_combobubbletext, "0123456789", true, 0);
global.collectfont =font_add_sprite_ext(spr_font_collect, "0123456789", true, 0);
global.smallnumberfont =font_add_sprite_ext(spr_smallnumber, "1234567890-+", true, 0);
global.smallfont = font_add_sprite_ext(spr_smallerfont, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ!¡.:?¿1234567890ÁÄÃÀÂÉÈÊËÍÌÎÏÓÖÕÔÒÚÙÛÜÇ+", true, 0);
global.tutorialfont = font_add_sprite_ext(spr_tutorialfont, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZabcdefghijklmnñopqrstuvwxyz!¡,.:0123456789'?¿-áäãàâæéèêëíìîïóöõôòúùûüÿŸÁÄÃÀÂÉÈÊËÍÌÎÏÓÖÕÔÒÚÙÛÜÇçœß;«»+", true, 2);
global.creditsfont = font_add_sprite_ext(spr_creditsfont, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZabcdefghijklmnñopqrstuvwxyz.:!¡0123456789?'\"ÁÄÃÀÂÉÈÊËÍÌÎÏÓÖÕÔÒÚÙÛÜáäãàâéèêëíìîïóöõôòúùûüÇç_-[]▼()&#风雨廊桥전태양*яиБжидГзвбнльœ«»+ß", true, 2);
global.moneyfont = font_add_sprite_ext(spr_stickmoney_font, "0123456789$-", true, 0);
global.srank = 10000
global.arank = global.srank - (global.srank / 4);
global.brank = global.srank - ((global.srank / 4) * 2);
global.crank = global.srank - ((global.srank / 4) * 3);
global.lastgate = noone
global.currentLevel = ""
global.savefile = noone
global.filetime = 0
global.option_timer_type = 0
global.hubroom = noone
global.hurtcount_general = 0
global.offload_tex = noone

global.levelattempts = 0

global.currency_total = 0
global.currency_reduction = 0
global.currency_total_add = 0

resetGameplayVariables()
function resetGameplayVariables() { // actually an init function but also used for reset, so smart
	if room != loadingroom {
		fmod_instance_stop(global.snd_escaperumble)
		instance_destroy(par_follower)	
		instance_destroy(obj_pizzaface, false)
		instance_destroy(obj_combotitle)
		ds_list_clear(global.followerlist)
		ds_list_clear(global.saveroom)
		ds_list_clear(global.escaperoom)
		ds_list_clear(global.baddieroom)
		shake_cam(0, 0)
		with obj_camera {
			event_perform(ev_step, ev_step_end)
			zoom = 1
			targetzoom = 1
			lock = false	
		}
		with obj_game {
			if fmod_instance_isplaying(escapetheme) || fmod_instance_ispaused(escapetheme)
				fmod_instance_stop(escapetheme)
			with current_music {
				if fmod_instance_isplaying(event) || fmod_instance_ispaused(event)
					fmod_instance_stop(event)
			}
			current_music = -4
		}
		obj_hud.hud_posY = 0
		obj_hud.tv_posY = 0
		obj_hud.timer.showtime = 100
		obj_hud.timer.pizzaface_sprite = spr_timer_pizzaface1
		with obj_hud.tv {
			state = 0
			sprite_index = spr_player_tv_off
			image_index = 0
			whitenoise_img = 0
			queuedExpression = noone
			expressionTime = 0
		}
		with obj_player {
			windingAnim = 0
			states.set(templateState)
			hurted = false
			supercharged = 0
			superchargecount = 0
			visible = true
			alarm[0] = -1
			alarm[7] = -1
			alarm[10] = -1
			movespeed = 0
			hsp = 0
			vsp = 0
			gatetaunts = 0
		}
		struct_foreach(global.achievements, function(_name, _value) {
			with global.achievements[$ _name] {
				if is_callable(atReset)
					atReset()
			}
		})
	}
	show_debug_message("'resetGameplayVariables' at : " + room_get_name(room))
	global.combotimepause = 0
	global.laps = 0
	global.debug_superattack = false
	global.enemykills = 0
	global.roombeforetreasure = noone
	global.hurtcount_ingame = 0
	global.leveltime = 0
	global.prankstarted = false
	global.prankstart = false
	global.hp = 6
	global.maxhp = 6
	global.extrahp = 0
	global.rank = "d"
	global.prevtoppins = noone
	global.treasure = 0
	global.points = 0
	global.toppins = 0
	global.gotkey = false
	global.secrets = 0
	global.janitor = 0
	global.prankstarted = false
	global.combo = { // managed in obj_game step event
		count : 0,
		dropped : false,
		timeMax : 60,
		time : 0,
		highest : 0,
		prev : 0,
		ended : false,
		score : 0,
	}
	global.escape = { // managed in obj_game step event
		active : false,
		time : 60 * 5,
		maxTime : 60 * 5,
	}	

	
}
function draw_paletted_from_player(_sprite = sprite_index, _ix = image_index, _x = x, _y = y, _xsc = 1, _ysc = 1, _angle = 0, _color = c_white, _alpha = 1) {
	player_draw_pattern(_sprite, _ix, _x, _y, _xsc, _ysc, _angle, _color, _alpha)
	set_playerpalette()
	draw_sprite_ext(_sprite, _ix, _x, _y, _xsc, _ysc, _angle, _color, _alpha)
	pal_swap_reset()
}
function set_playerpalette() {
	with obj_player
		pal_swap_set(spr.palette, paletteselect, false)
}
function got_p_rank() {
	if is_boss()
		return !global.hurtcount_ingame
	var _lvl = global.currentLevel // yknow what i mean by adding this, go creative
	return global.secrets >= 3 && global.toppins >= TOPPINS.ALL && global.treasure && !global.combo.dropped && global.laps >= 2
}
function is_hubroom() {
	return room == rm_test || room == rm_test2
}
function scr_visiblehud() {
	var _rooms = is(room, rm_mainmenu, rank_room, timesuproom)
	var _hussrooms = is_hubroom()
	return !_rooms && !_hussrooms && !is_boss() && global.currentLevel != "tutorial" && global.options.hud
}
function get_level_data(_level) {
	return savefile_read(_level + "_info", {
		rank : "d",
		highscore : 0,
		treasure : false,
		secrets : 0,
		toppins : 0,
	})
}
function get_boss_data(_level) {
	return savefile_read(_level + "_info", {
		rank : "d",
		hp : 0,
		extrahp : 0,
	})
}

function has_level_data(_level) {
	return struct_exists(global.savefile.info, _level + "_info")
}
function has_boss_data(_level) {
	return struct_exists(global.savefile.info, _level + "_info")
}
function get_rank() {
	with global {
		if is_boss() {
			var maxhats = 6 + srank;
			var currhats = extrahp + hp;
			if currhats >= maxhats && !hurtcount_ingame
				return"p";
			else if currhats >= (maxhats - 2) {
				return "s";
			} else if currhats >= (maxhats - 4) {
				return "a";
			} else if currhats >= (maxhats - 6) {
				return "b";
			} else if currhats >= (maxhats - 8) {
				return "c";
			}
			return "d"
		} else {
			if points >= srank {
				if secrets >= 3 && toppins == TOPPINS.ALL && treasure && !combo.dropped
					return "p"
				return "s"
			} else if points > arank {
				return "a";
			} else if points > brank {
				return "b";
			} else if points > crank {
				return "c";
			}
			return "d"
		}
	}
	
}
function scr_play_rank_music() {
	fmod_instance_set_parameter(global.music_rank, "state", string_pos(get_rank(), "dcbasp") - 1, true)
	fmod_instance_play(global.music_rank)
}
function scr_do_rank(_showtoppins = true, _isboss = false) {
	var _rank_pos = {
		x : self.x - CX,
		y : self.y - CY
	}
	if global.currentLevel != "tutorial" {
		scr_play_rank_music()
		if !_isboss {
			var _level_info = get_level_data(global.currentLevel)
			savefile_write(global.currentLevel + "_attempts", global.levelattempts + 1)
			global.levelattempts = 0;
			global.prevtoppins = variable_clone(_level_info.toppins)
			
			_level_info.highscore = max(_level_info.highscore, global.points)
			options_write("enemykills", options_read("enemykills", 0) + global.enemykills)
			if global.treasure && !_level_info.treasure
				_level_info.treasure = true
		
			if global.secrets > _level_info.secrets
				_level_info.secrets = global.secrets
		
			if has_bit(global.toppins, TOPPINS.A) && !has_bit(_level_info.toppins, TOPPINS.A)
				_level_info.toppins = add_bit(_level_info.toppins, TOPPINS.A)
			if has_bit(global.toppins, TOPPINS.B) && !has_bit(_level_info.toppins, TOPPINS.B)
				_level_info.toppins = add_bit(_level_info.toppins, TOPPINS.B)
			if has_bit(global.toppins, TOPPINS.C) && !has_bit(_level_info.toppins, TOPPINS.C)
				_level_info.toppins = add_bit(_level_info.toppins, TOPPINS.C)
			if has_bit(global.toppins, TOPPINS.D) && !has_bit(_level_info.toppins, TOPPINS.D)
				_level_info.toppins = add_bit(_level_info.toppins, TOPPINS.D)
			if has_bit(global.toppins, TOPPINS.E) && !has_bit(_level_info.toppins, TOPPINS.E)
				_level_info.toppins = add_bit(_level_info.toppins, TOPPINS.E)
			_level_info.rank = string_char_at("dcbasp", max(string_pos(get_rank(), "dcbasp"), string_pos(_level_info.rank, "dcbasp")))
			
			savefile_write(global.currentLevel + "_info", _level_info)
			savefile_write("game_enemies", 0)
			savefile_write("game_damage", 0)
			savefile_save()
			options_save()
		} else {
			var _boss_info = get_boss_data(global.currentLevel)
			
			_boss_info.hp = max(_boss_info.hp, global.hp)
			_boss_info.extrahp = max(_boss_info.extrahp, global.extrahp)
			_boss_info.rank = string_char_at("dcbasp", max(string_pos(get_rank(), "dcbasp"), string_pos(_boss_info.rank, "dcbasp")))

			savefile_write(global.currentLevel + "_info", _boss_info)
		}
		notification_push(NOTIF.LEVEL_DONE, global.currentLevel, global.secrets, global.leveltime);
	} else {
		var _unlock_time = [1, 40]
		savefile_write("tutorial", true)
		if global.leveltime <= ((60 * _unlock_time[0]) + _unlock_time[1]) && !savefile_read("tutorial_lapunlocked", false) {
			savefile_write("tutorial_lapunlocked", true);
			create_transformation_tip(lang_get("lap2unlocked"))
		}		
	}
	if global.combo.count > 0 {
		global.combo.time = 0;
		global.combo.count = 0;
		for (var i = 0; i < global.combo.score; i += 10)
			create_collect(obj_player.x + irandom_range(-60, 60), (obj_player.y - 100) + irandom_range(-60, 60), choose(spr_shroomcollect, spr_tomatocollect, spr_cheesecollect, spr_sausagecollect, spr_pineapplecollect), 10);
		global.combo.score = 0;
	}
	if !instance_exists(obj_endlevelfade) {
		with instance_create_depth(x, y, -600, obj_endlevelfade) {
			alarm[0] = 235;
			do_rank = true;
			toppinvisible = _showtoppins;
			with obj_pizzaface {
				if bbox_in_camera(view_camera[0])
					notification_push(NOTIF.KILL_PIZZAFACE);
			}
			if global.currentLevel == "tutorial"
				do_rank = false;
			//else if (room == tower_entrancehall)
			//{
			//	with (obj_followcharacter)
			//	{
			//		persistent = false;
			//	}
			//	if (!global.exitrank)
			//	{
			//		do_rank = false;
			//		targetRoom = Endingroom;
			//		targetDoor = "A";
			//		instance_destroy(obj_pigtotal);
			//		audio_stop_all();
			//		stop_music();
			//		fmod_event_instance_stop(global.snd_rank);
			//		fmod_event_one_shot("event:/sfx/ending/towercollapsetrack");
			//	}
			//	else
			//	{
			//		toppinvisible = false;
			//	}
			//}
		}
	}
	states.set(actorState)
	grav = 0
	vsp = 0
	hsp = 0
	movespeed = 0
	anim_set(spr.lookdoor)
	image_index = 0;
	global.escape.active = false;
	savefile_save();
}
