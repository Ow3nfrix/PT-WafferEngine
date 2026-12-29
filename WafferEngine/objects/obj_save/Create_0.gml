icon_index = 0
depth = -2000
make_savefile = function(_location) constructor {
	location = _location
	owner = other.id
	saveid = noone
	loadid = noone
	atLoad = noone
	atSave = noone
	loadbuffer = noone
	savebuffer = noone
	info = {}
	static ensureLoad = function() {
		if !file_exists(location) && is_callable(atLoad){
			atLoad()
			exit;
		}
		load()
	}
	static write = function(_entry, _value) { info[$ _entry] = _value }	
	static read = function(_entry, _default) { return !struct_exists(info, _entry) ? _default : info[$ _entry] }
	static save = function() {
		buffer_async_group_begin("")
		savebuffer = buffer_create(1, buffer_grow, 1)
		buffer_write(savebuffer, buffer_string, json_stringify(info))
		buffer_save_async(savebuffer, location, 0, -1)
		saveid = buffer_async_group_end()
		buffer_delete(savebuffer)
		savebuffer = noone
	}
	static load = function() {
		if loadbuffer == noone
			loadbuffer = buffer_create(1, buffer_grow, 1)
		loadid = buffer_load_async(loadbuffer, location, 0, -1)		
	}
}
iconAlpha = 0
load_map = ds_map_create()

game1 = new make_savefile("saves/savefile1.sav")
game2 = new make_savefile("saves/savefile2.sav")
game3 = new make_savefile("saves/savefile3.sav")
var _arr = [game1, game2, game3]
for (var i = 0; i < array_length(_arr); i++) {
	with _arr[i] {
		atLoad = function() {
			if location == "saves/savefile3.sav"
				room = rm_initobjects
			else if location == "saves/savefile2.sav"
				obj_save.game3.ensureLoad() 
			else {
				obj_save.game2.ensureLoad()	
			}
		}
	}
}

options = new make_savefile("savedata.sav")
with options {
	atLoad = function() {
		
		get_options()
		screen_apply_fullscreen(global.fullscreen)	
		screen_apply_size_delayed()
		
		var _names = struct_get_names(global.characterPalettes)
		for (var i = 0; i < array_length(_names); i++) {
			var _name = _names[i]
			for (var j = 0; j < array_length(global.characterPalettes[$ _name]); j++) {
				with global.characterPalettes[$ _name][j] {
					if !unlocked {
						global.achievements[$ "palette_" + name].unlocked = true
						unlocked = other.read("palette_" + name, false)
						show_debug_message("palette_" + name + ", unlocked: " + string(unlocked))
					}
				}
			}
		}		
		obj_save.game1.ensureLoad()
	}
}