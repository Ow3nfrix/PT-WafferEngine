// REMINDER TO SAVE YOUR CSV FILES UTF-8 ENCODED SO NEWLINE COMMANDS WORK
#macro LANG_DIRECTORY "Lang"

// Prevent replacing non related sprites
// IF ONE OF YOUR LANG SPRITES DONT GET REPLACED MAKE SURE IT MATCHES THE ASSETS LISTED HERE OR ADD IT INSIDE THE ARRAY
function lang_get_replacing_sprites_array() {
	return [
		spr_tv_combobubble,
		spr_lap2warning,
		spr_itspizzatime,
	];
}
function lang_init() {
	// Get the grids
	global.language_entry_grids = []
	var csv = file_find_first(LANG_DIRECTORY + "/*.csv", fa_none)
	while csv != "" {
		array_push(global.language_entry_grids, LANG_DIRECTORY + "/" + csv)
		csv = file_find_next()
	}
	file_find_close()
	
	// Store the data and delete said grids
	global.language_map = ds_map_create()
	while array_length(global.language_entry_grids) > 0 {
		var grid = load_csv(array_pop(global.language_entry_grids))
		for (var xx = 1; xx < ds_grid_width(grid); xx++) {
			var lang = grid[# xx, 0]	
			if is_undefined(global.language_map[? lang])
				global.language_map[? lang] = ds_map_create()	
		    for (var yy = 1; yy < ds_grid_height(grid); yy++) {
				var entry = grid[# 0, yy]
				var value = grid[# xx, yy]
				global.language_map[? lang][? entry] = value
			}
		}
		ds_grid_destroy(grid)
	}
	
	// Init languages
	global.lang_select = 0
	global.language_array = []
	var folder = file_find_first(LANG_DIRECTORY + "/*", fa_directory | fa_archive | fa_readonly) // shit was driving me crazy
	while folder != "" {
		if !directory_exists(LANG_DIRECTORY + "/" + folder)  { // Just making sure
			folder = file_find_next()
			continue;
		}
		
		// Push language
		var languageSystem = new sm_language(string_upper(folder))
		array_push(global.language_array, languageSystem)
		//print("LOADING LANGUAGE:", folder)
		
		// Load the language if it matches thecurrent one
		with languageSystem {
			index = array_length(global.language_array) - 1
			if langEntry == global.currentLanguage && langEntry != "EN" { // english already in lmao
				load()
				global.lang_select = index
			}
		}
		folder = file_find_next()
	}
	file_find_close()
}
function get_lang(LANG) {
	for (var i = 0; i < array_length(global.language_array); i++) {
		with global.language_array[i] {
			if langEntry == LANG
				return self;
		}
	}
}
function lang_load(LANG) { 
	with get_lang(LANG)
		load()
}
function sm_language(LANG) constructor { 
	
	langEntry = LANG
	directory = LANG_DIRECTORY + "/" + LANG + "/"
	strings = {}
	
	// Get flag sprite for the lang select menu
	flag = spr_langFlag_default
	var flagDirectory = directory + "flag.png"
	if file_exists(flagDirectory)
		flag = sprite_add(flagDirectory, 1, false, false, sprite_get_xoffset(spr_langFlag_default), sprite_get_yoffset(spr_langFlag_default))

	// Get sprite directories
	sprites = {}
	var arr = lang_get_replacing_sprites_array()
	var dir = directory + "sprites/"
	if LANG == "EN" {
		for (var i = 0; i < array_length(arr); i++)
			struct_set(sprites, sprite_get_name(arr[i]), sprite_duplicate(arr[i]))
		global.lang_backup_sprites = variable_clone(sprites)
	} else if directory_exists(dir) {	
		var fname = file_find_first(dir + "*.png", fa_none);
		if fname != "" {
			while fname != "" {
				var spr_name = string_delete(fname, string_length(fname) - 3, 4)
				var spr = asset_get_index(spr_name)
				if !array_contains(arr, spr) {
					fname = file_find_next()
					continue;
				}
				struct_set(sprites, spr_name, dir + fname)

				fname = file_find_next()
			}
			file_find_close();
		}
	}
	
	static get_value = function(val) {
		if !is_undefined(global.language_map[? langEntry])
			return global.language_map[? langEntry][? val] ?? val
		return global.language_map[? "EN"][? val] ?? val
	}
	
	static load = function() {
		//if langEntry != "EN" 
		//	log(logType.normal, "Loading language: " + langEntry + ", loaded sprites = " + string(array_length(struct_get_names(sprites))))
		//else
		//	log(logType.normal, "Loading default langage")
		struct_foreach(global.lang_backup_sprites, function(_name, _element) { sprite_assign(asset_get_index(_name), _element) })
		if langEntry != "EN" {
			struct_foreach(sprites, function(_name, _element) {
				var spr = asset_get_index(_name)
				sprite_replace(spr, _element, sprite_get_number(spr), false, false, sprite_get_xoffset(spr), sprite_get_yoffset(spr))	
			})
		}

		
	}
	return self;
}
function lang_get(val) {
	with global.language_array[global.lang_select]
		return get_value(val);
}
function lang_replace_values() {
	var str = lang_get(argument0)
	for (var i = 1; i < argument_count; i++)
		str = string_replace(str, string_concat("{", i - 1,"}"), string(argument[i]))
	return str;
}