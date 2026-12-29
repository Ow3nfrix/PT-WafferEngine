key_select = -1;
select_visual = 0;
selecting = false;
player = 0;
stickpressed = false;
key_back = false;
startbuffer = 2;
addbuffer = 0;
tip = new dynamicTextElement(lang_get("options_changebinds"), global.creditsfont);
input = [
	[inputVerb.UP],
	[inputVerb.DOWN],
	[inputVerb.RIGHT],
	[inputVerb.LEFT],
	[inputVerb.JUMP], 
	[inputVerb.GRAB],
	[inputVerb.MACH],
	[inputVerb.TAUNT],
	[inputVerb.PAUSE],
	[inputVerb.SUPERJUMP],
	[inputVerb.GROUNDPOUND],
	
	[inputVerb.MENU_ACCEPT, lang_get("menu_accept")],
	[inputVerb.MENU_UP,	 lang_get("menu_up")],
	[inputVerb.MENU_DOWN, lang_get("menu_down")], 
	[inputVerb.MENU_LEFT, lang_get("menu_left")], 
	[inputVerb.MENU_RIGHT, 	lang_get("menu_right") ],
	[inputVerb.MENU_BACK, 	lang_get("menu_back") ], 
	[inputVerb.MENU_QUIT, 	lang_get("menu_quit") ], 
	[inputVerb.MENU_CLEAR, 	 lang_get("menu_clear")],
	[inputVerb.MENU_RESET, lang_get("menu_reset")]
];
menu = false;
controller = false;
check_for_menu_repeats = function(_verb, _input, _controller) {
    if !_controller && _input == 27 && (_verb == inputVerb.MENU_BACK || _verb == inputVerb.PAUSE)
        return true;
    var query = [];
    for (var i = 0; i < array_length(input); i++) {
        var in = input[i][0];
        if in != inputVerb.MENU_QUIT && in != _verb && string_starts_with(inputGetVerb(in).name, "menu_")
            array_push(query, in);
    }
    for (var i = 0; i < array_length(query); i++) {
		with inputGetVerb(query[i]) {
	        if !_controller {
				if array_contains(keyboard, _input)
					return false;
	        } else {
				if array_contains(gamepad, _input)
					return false;	
			}
		}
    }
    return true;
}
check_for_buttons = function(_device) {
	for (var i = 69; i <= 84; i++) {
		if gamepad_button_check_pressed(_device, 32700 + i)
			return 32700 + i;
	}
	return noone;
}
check_for_joystick = function(_device) {
	var _axis_array = [gp_axislh, gp_axislv, gp_axisrh, gp_axisrv]
	for (var i = 0; i < array_length(_axis_array); i++) {
		var _axis = _axis_array[i]
		if gamepad_axis_value(_device, _axis) > 0.5
			return _axis;
		if gamepad_axis_value(_device, _axis) < -0.5
			return -_axis;		
	}
	return noone;
}
