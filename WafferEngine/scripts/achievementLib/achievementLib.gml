
function paletteUnlock(_character, _name) : createAchievement("palette_" + _name, noone, 0) constructor {
	char = _character
}
function createAchievement(_name, _spr, _ix, _constant_functon = noone) constructor {
	name = _name
	
	sprite = _spr
	ix = _ix
	
	title = lang_get(_name)
	desc = lang_get(_name + "_desc")
	
	unlocked = false
	
	char = 0
	palette = noone
	atReset = noone
	
	info = {}
	constantFunction = _constant_functon
	
	if is_callable(_constant_functon)
		array_push(global.achievementConstants, self)
		
	static read_variables = function() {
		info = savefile_read("achievement_info_" + name, {})
		if is_string(info)
			info = json_parse(info	)
	}
	static save_variables = function() {
		savefile_write("achievement_info_" + name, json_stringify(info))	
	}
	static unlock = function() {
		if unlocked 
			exit;
		unlocked = true	
		with (obj_achievementviewer) {
			if achievement == other
				event_perform(ev_other, ev_room_start)
		}	
		if string_pos("palette_", name) {
			options_write(name, true)
			with getPalette(char, name)
				unlocked = true
			options_save()
			with instance_create_depth(0, 0, -600, obj_cheftask) {
				sprite_index = spr_player_newclothes
				image_speed = 0.1
			}
		} else {
			notification_push(NOTIF.ACHIEVEMENT_UNLOCKED, name);
			savefile_write("achievement_" + name, true)
			show_debug_message("Achievement unlocked! " + name);
			with instance_create_depth(0, 0, -600, obj_cheftask) {
				achievement_spr = other.sprite;
				achievement_index = other.ix + 1;
			}
			obj_game.alarm[0] = 2
		}
		repeat (10)
			instance_create_depth(960 - 100, 540 - 50, -100, obj_confettieffect);
		
	}
	global.achievements[$ _name] = self
	return self;
}
function notification_push(_notif, arg1 = undefined, arg2 = undefined, arg3 = undefined, arg4 = undefined, arg5 = undefined, arg6 = undefined, arg7 = undefined, arg8 = undefined, arg9 = undefined, arg10 = undefined) {
	var _found = noone
	with global.achievements {
		switch _notif {
			case undefined: show_debug_message("EMPTY NOTIF PUSHED") break;
			case NOTIF.COMBO_DONE:
				var _count = arg1
				break;
			case NOTIF.LEVEL_DONE:
				var _level = arg1
				var _secrets = arg2
				var _leveltime = arg2
				if _level == "testlevel"
					_found = ach_testlevel1
				break;
			case NOTIF.KILL_PIZZAFACE:
				break;
			case NOTIF.HURT:
				var _state = arg1
				var _obj = arg2
				break;
			case NOTIF.TAUNT:
				var _room = arg1
				if _room == test_1 {
					ach_testlevel2.tauntcount++
					if ach_testlevel2.tauntcount >= 5
						_found = ach_testlevel2
				}
					
				break;
			case NOTIF.SECRET_ENTER:
				var _room = arg1
				break;
			case NOTIF.SECRET_EXIT:
				var _room = arg1
				var _targetroom = arg2
				break;
			case NOTIF.GROUNDPOUND_START:
				var _room = arg1
				break;
			case NOTIF.GROUNDPOUND_END:
				var _room = arg1
				break;
			case NOTIF.GENERIC_DEATH:
				var _room = arg1
				var _id = arg2
				var _obj = arg3
				break;
			case NOTIF.TECHNICALDEIFFICULTY:
				var _state_name = arg1
				break;
			case NOTIF.PIZZABOY:
				var _room = arg1
				break;
			case NOTIF.SUPERJUMP_END:
				var _sjumptime = arg1
				var _room = arg2
				break;
			case NOTIF.START_BREAKDANCE:
				break;
			case NOTIF.GATE_TAUNT:
				break;
			case NOTIF.BOSS_DEFEAT:
				var _room = arg1
				if room == rm_bosstest
					_found = "palette_tester"
				break
			case NOTIF.RATBLOCK:
				break;
		}
		if _found == noone
			exit;
		if is_string(_found) {
			with struct_get(self, _found)
				unlock()
		} else if is_struct(_found) {
			_found.unlock()	
		}
	}

}
enum NOTIF {
	COMBO_DONE,
	HURT,
	LEVEL_DONE,
	ACHIEVEMENT_UNLOCKED,
	TAUNT, 
	PILLAR_DEAD,
	GROUNDPOUND_START,
	GROUNDPOUND_END,
	GENERIC_DEATH,
	KILL_PIZZAFACE,
	SECRET_ENTER, 
	SECRET_EXIT,	
	TECHNICALDEIFFICULTY,
	PIZZABOY,
	SUPERJUMP_END,
	START_BREAKDANCE,
	BOSS_DEFEAT,
	GATE_TAUNT,
	PRIEST,
	PARRIED_ENEMY,
	DESTROYABLE_DESTROYED,  // code these urself, its easy trust me
	RATBLOCK,
	GRANNY_INTERACTION,
	GAME_BEATEN, // in case if a fangame ever gets done
	ENDING_RANK, // ditto
}