menus = ds_map_create()
current_menu = "main"
backgrounds = []
keys = []
bg_scroll = {
	x : 0,
	y : 0,
}
create_menu = function(_name) constructor {
	if _name != "main"
		array_push(other.keys, _name)
	select = 0
	inside = false
	xpad = 132 + 18
	backgroundIx = noone
	backgroundAlpha = 0
	gobackto = noone
	yoffset = 0
	ypad = 8
	options = []
	update = noone
	static add_press = function(_name, _func) {
		var q = {
			name : _name,
			align : 1,
			type : "press",
			func : method(obj_options.id, _func),
			sprite_index : noone,
			image_index : 0,
			iconAlpha : 0,
		}
		array_push(options, q)
		return q;
	}
	static add_toggle = function(_name, _at_toggle) {
		var q = {
			name : _name,
			type : "toggle",
			toggled : false,
			func : method(obj_options.id, _at_toggle),
		}
		array_push(options, q)
		return q;
	}
	static add_slider = function(_name, _at_slide, _at_stop) {
		var q = {
			name : _name,
			type : "slider",
			value : 0,
			maxValue : 100,
			moving : false,
			moved : true,
			at_slide : _at_slide,
			at_stop : _at_stop,
			sound : noone,
		}
		array_push(options, q)
		return q;
	}
	static add_multiple = function(_name, _multiple, _at_switch) {
		var q = {
			name : _name,
			type : "multiple",
			value_select : 0,
			values : _multiple,
			find_value : function(_val) {
				for (var i = 0; i < array_length(values); i++) {
					if _val == values[i][1] {
						value_select = i
						break;
					}
				}
			},
			func : method(obj_options.id, _at_switch),
		}
		array_push(options, q)
		return q;
	}
	other.menus[? _name] = self
	return self;
}
go_to_menu = function(_name) {
	var _prev_menu = current_menu
	current_menu = _name
	if _prev_menu == "main" && current_menu != "main" {
		menus[? current_menu].inside = true	
	} else if current_menu == "main" && _prev_menu != "main" {
		menus[? _prev_menu].inside = false		
	}
}
with new create_menu("main") {
	gobackto = "DESTROY"
	with add_press(lang_get("options_audio"), function () { fmod_play_quick("event:/SFX/ui/changemenu") go_to_menu("audio") }) {
		sprite_index = spr_pauseicons
		image_index = 4
		iconAlpha = 1
	}
	with add_press(lang_get("options_video"), function () { fmod_play_quick("event:/SFX/ui/changemenu") go_to_menu("video") }) {
		sprite_index = spr_pauseicons
		image_index = 5
	}
	with add_press(lang_get("options_game"), function () { fmod_play_quick("event:/SFX/ui/changemenu") go_to_menu("game") }) {
		sprite_index = spr_pauseicons
		image_index = 6
	}
	with add_press(lang_get("options_controls"), function () { fmod_play_quick("event:/SFX/ui/changemenu") go_to_menu("controls") })	{
		sprite_index = spr_pauseicons
		image_index = 7
	}
}
with new create_menu("audio") {
	ypad = 0
	backgroundIx = 1
	gobackto = "main"
	add_press(lang_get("options_back"), function () {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("main")
	}).align = 0
	with add_slider(lang_get("options_audio_master"), function (_value) { global.volume.master = _value / 100}, function (_value) {
		options_write("masterVolume", _value / 100)
	}) {
		value = global.volume.master * 100
		sound = fmod_instance_create("event:/SFX/ui/slider")
	}
	with add_slider(lang_get("options_audio_music"), function (_value) { global.volume.music = _value / 100 }, function (_value) {
		options_write("musicVolume", _value / 100)
	}) {
		value = global.volume.music * 100
		sound = fmod_instance_create("event:/SFX/ui/sliderMusic")
	}
	with add_slider(lang_get("options_audio_sfx"), function (_value) { global.volume.sfx = _value / 100 }, function (_value) {
		options_write("sfxVolume", _value / 100)
	}) {
		value = global.volume.sfx * 100
		sound = fmod_instance_create("event:/SFX/ui/slider")
	}
	add_toggle(lang_get("options_audio_unfocused"), function(_toggle) {
		
	})
	
}
with new create_menu("video") {
	ypad = 0
	backgroundIx = 2
	gobackto = "main"
	add_press(lang_get("options_back"), function () {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("main")
	}).align = 0
	add_press(lang_get("options_video_windowmode"), function() {
		go_to_menu("windowmode")	
		fmod_play_quick("event:/SFX/ui/changemenu")
	}).align = 0
	add_multiple(lang_get("options_video_windowres"),
		[["480X270", 0],
		["960X540", 1],
		["1024X576", 2],
		["1280X720", 3],
		["1600X900", 4],
		["1920X1080", 5]],
	function (_val) {	
		global.prev_res = global.windowRes
		global.windowRes = _val
		screen_apply_size()
		options_write("windowres", global.windowRes)
		//with instance_create_depth(0, 0, obj_options.depth - 1, obj_screenconfirm) {
		//	postDestroy = function() {
		//		global.windowRes = global.prev_res
		//		options_write("windowres", global.windowRes)
		//		screen_apply_size()
		//	}
		//}
		//inputClear(inputVerb.MENU_ACCEPT)
	}).value_select = global.windowRes
	add_toggle(lang_get("options_video_vsync"), function(_toggled) {
		global.options.vsync = _toggled
		options_write("vsync", _toggled)
	}).toggled = global.options.vsync
	add_toggle(lang_get("options_video_texfilter"), function(_toggled) {
		global.texfilter = _toggled
		options_write("texfilter", _toggled)
	}).toggled = global.texfilter
	add_toggle(lang_get("options_video_hud"), function(_toggled) {
		global.options.hud = _toggled
		options_write("showhud", _toggled)
	}).toggled = global.options.hud
}
with new create_menu("windowmode") {
	ypad = 0
	gobackto = "video"
	add_press(lang_get("options_back"), function() {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("video")
	}).align = 0	
	add_press(lang_get("options_video_windowed"), function() {
		global.prev_fullscreen = global.fullscreen
		global.fullscreen = 0
		screen_apply_fullscreen(global.fullscreen)
		options_write("fullscreen", global.fullscreen)
		with instance_create_depth(0, 0, obj_options.depth - 1, obj_screenconfirm) {
			postDestroy = function() {
				global.fullscreen = global.prev_fullscreen
				options_write("fullscreen", global.fullscreen)
				screen_apply_fullscreen(global.fullscreen)
			}
		}
		inputClear(inputVerb.MENU_ACCEPT)
	}).align = 0
	add_press(lang_get("options_video_fullscreen"), function() {
		global.prev_fullscreen = global.fullscreen
		global.fullscreen = 1
		screen_apply_fullscreen(global.fullscreen)
		options_write("fullscreen", global.fullscreen)
		with instance_create_depth(0, 0, obj_options.depth - 1, obj_screenconfirm) {
			postDestroy = function() {
				global.fullscreen = global.prev_fullscreen
				options_write("fullscreen", global.fullscreen)
				screen_apply_fullscreen(global.fullscreen)
			}
		}
		inputClear(inputVerb.MENU_ACCEPT)
	}).align = 0	
	add_press(lang_get("options_video_borderless"), function() {
		global.prev_fullscreen = global.fullscreen
		global.fullscreen = 2
		screen_apply_fullscreen(global.fullscreen)
		options_write("fullscreen", global.fullscreen)
		with instance_create_depth(0, 0, obj_options.depth - 1, obj_screenconfirm) {
			postDestroy = function() {
				global.fullscreen = global.prev_fullscreen
				options_write("fullscreen", global.fullscreen)
				screen_apply_fullscreen(global.fullscreen)
			}
		}
		inputClear(inputVerb.MENU_ACCEPT)
	}).align = 0
}	

with new create_menu("game") {
	ypad = 0
	backgroundIx = 3
	gobackto = "main"
	add_press(lang_get("options_back"), function() {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("main")
	}).align = 0	
	//add_toggle(lang_get("options_game_rumble"), function(_toggled) {
	//		
	//})
	add_toggle(lang_get("options_game_shake"), function(_toggled) {
		global.options.camshake = _toggled
		options_write("camshake", _toggled)
	}).toggled = global.options.camshake
	
	add_toggle(lang_get("options_game_timer"), function(_toggled) {
		global.options.timer = _toggled
		options_write("timer", _toggled)
	}).toggled = global.options.timer
	
	add_multiple(lang_get("options_game_timertype"), [["PER LEVEL", 0], ["PER SAVE", 1], ["BOTH", 2]], function(_value) {
		global.options.timertype = _value
		options_write("timertype", _value)
	}).value_select = global.options.timertype
	
	add_toggle(lang_get("options_game_speedrun"), function(_toggled) {
		global.options.speedruntimer = _toggled
		options_write("speedruntimer", _toggled)
	}).toggled = global.options.speedruntimer

}	
with new create_menu("controls") {
	ypad = 0
	backgroundIx = 4
	gobackto = "main"
	add_press(lang_get("options_back"), function() {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("main")
	}).align = 0	
	add_press("KEYBOARD", function() {
		fmod_play_quick("event:/SFX/ui/changemenu")
		go_to_menu("keyboard")
	}).align = 0
	add_press("CONTROLLER", function() {
		fmod_play_quick("event:/SFX/ui/changemenu")
		go_to_menu("gamepad")
	}).align = 0	
	add_press("RESET CONFIG", function() {
		with obj_options {
			with menus[? "deadzones"] {
				for (var j = 0; j < array_length(options); j++) {
					with options[j] {
						if type != "slider"
							continue;
						var val = noone
						var _gen = lang_get("options_controls_generaldeadzone")
						var _horiz = lang_get("options_controls_horizdeadzone")
						var _vert = lang_get("options_controls_vertdeadzone")
						var _pres = lang_get("options_controls_pressdeadzone")
						var _sj = lang_get("options_controls_superjumpwalkdz")
						var _cr = lang_get("options_controls_crouchwalkdz")
						switch name {
							case _gen:
								global.gamepad_deadzone = 0.4
								options_write("deadzone", global.gamepad_deadzone)
								val = 0.4
								break;
							case _horiz:
							case _vert:
								global.gamepad_deadzone_H = 0.1
								global.gamepad_deadzone_V = 0.1
								options_write("deadzone_H", global.gamepad_deadzone_H)
								options_write("deadzone_V", global.gamepad_deadzone_V)
								val = 0.1
								break;
							case _pres:
								global.gamepad_deadzone_press = 0.15
								options_write("deadzone_press", global.gamepad_deadzone_press)
								val = 0.15
								break;
							case _sj:
								global.gamepad_deadzone_sjump = 0.85
								options_write("deadzone_sj", global.gamepad_deadzone_sjump)
								val = 0.85
								break;
							case _cr:
								global.gamepad_deadzone_crouch = 0.65
								options_write("deadzone_cr", global.gamepad_deadzone_crouch)	
								val = 0.65
								break;
						}
						if val != noone
							value = val * maxValue
					}
				}
			}
		}
		for (var i = 0; i < array_length(global.inputVerbs); i++) {
			inputResetToDefault(i, true)
			inputResetToDefault(i, false)
			with create_transformation_tip(lang_get("options_resetconfig")) {
				depth = -700;
				alarm[1] = 100;
			}
		}
		
	}).align = 0	
}	
with new create_menu("keyboard") {
	ypad = 0
	gobackto = "controls"
	add_press("BACK", function() {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("controls")
	}).align = 0	
	add_press("BINDINGS", function() {
		instance_create_depth(0, 0, depth - 1, obj_keyconfig)
		inputClear(inputVerb.MENU_ACCEPT)
	}).align = 0
	add_toggle("DIR. SUPERJUMP", function(_val) {
		 global.keyboard_sjump = _val
		 options_write("keyboard_sj", _val)
	}).toggled = global.keyboard_sjump
	add_toggle("DIR. GROUNDPOUND", function(_val) {
		 global.keyboard_groundpound = _val
		 options_write("keyboard_gp", _val)
	}).toggled = global.keyboard_groundpound
}	
with new create_menu("gamepad") {
	ypad = 0
	gobackto = "controls"
	add_press("BACK", function() {
		go_to_menu("controls")
		fmod_play_quick("event:/SFX/ui/menuback")
	}).align = 0	
	add_press("BINDINGS", function() {
		instance_create_depth(0, 0, depth - 1, obj_keyconfig).controller = true
		inputClear(inputVerb.MENU_ACCEPT)
	}).align = 0
	add_press("DEADZONES", function() {
		go_to_menu("deadzones")
		fmod_play_quick("event:/SFX/ui/changemenu")
	}).align = 0
	
	add_toggle("JOYSTICK SUPERJUMP", function(_val) {
		global.joystick_sjump = _val
		options_write("joystick_sj", _val)
	}).toggled = global.joystick_sjump
	
	add_toggle("JOYSTICK GROUNDPOUND", function(_val) {
		global.joystick_groundpound = _val
		options_write("joystick_gp", _val)
	}).toggled = global.joystick_groundpound
}	
with new create_menu("deadzones") {
	ypad = 0
	gobackto = "gamepad"
	add_press("BACK", function() {
		fmod_play_quick("event:/SFX/ui/menuback")
		go_to_menu("gamepad")
	}).align = 0
	with add_slider(lang_get("options_controls_generaldeadzone"), function (_value) { }, function (_value) {
		global.gamepad_deadzone = _value / 100
		options_write("deadzone", global.gamepad_deadzone)
	}) {
		maxValue = 90
		value = global.gamepad_deadzone * maxValue
	}
	with add_slider(lang_get("options_controls_horizdeadzone"), function (_value) { }, function (_value) {
		global.gamepad_deadzone_H = _value / 100
		options_write("deadzone_H", global.gamepad_deadzone_H)
	}) {
		maxValue = 90
		value = global.gamepad_deadzone_H * maxValue
	}
	with add_slider("VERT. DEADZONE", function (_value) { }, function (_value) {
		global.gamepad_deadzone_V = _value / 100
		options_write("deadzone_V", global.gamepad_deadzone_V)
	}) {
		maxValue = 90
		value = global.gamepad_deadzone_V * maxValue
	}
	with add_slider("PRESS DEADZONE", function (_value) { }, function (_value) {
		global.gamepad_deadzone_press = _value / 100
		options_write("deadzone_press", global.gamepad_deadzone_press)
	}) {
		maxValue = 90
		value = global.gamepad_deadzone_press * maxValue
	}
	with add_slider("SUPERJUMP WALK DZ", function (_value) { }, function (_value) {
		global.gamepad_deadzone_sjump = _value / 100
		options_write("deadzone_sj", global.gamepad_deadzone_sjump)
	}) {
		value = global.gamepad_deadzone_sjump * 100	
	}
	with add_slider("CROUCH WALK DZ", function (_value) { }, function (_value) {
		global.gamepad_deadzone_crouch = _value / 100
		options_write("deadzone_cr", global.gamepad_deadzone_crouch)
	}) {
		value = global.gamepad_deadzone_crouch* 100	
	}



}	
