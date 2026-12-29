if !selecting {
	var _move_v = sign(inputIsPressed(inputVerb.MENU_DOWN) + mouse_wheel_down()) - sign(inputIsPressed(inputVerb.MENU_UP) + mouse_wheel_up())
	key_select = clamp(key_select + _move_v, -1, array_length(input) - 1);
	
    if key_select != -1 && inputIsPressed(inputVerb.MENU_LEFT)
        key_select = -1;
    else if key_select == -1 && inputIsPressed(inputVerb.MENU_RIGHT)
        key_select = 0;
	if inputIsPressed(inputVerb.MENU_RESET) {
		for (var i = 0; i < array_length(global.inputVerbs); i++)
			inputResetToDefault(i, controller)
	}
    
    if (((inputIsPressed(inputVerb.MENU_ACCEPT) || inputIsPressed(inputVerb.MENU_BACK)) && key_select <= -1) || (key_select > -1 && inputIsPressed(inputVerb.MENU_BACK))) {
        fmod_play_quick("event:/SFX/ui/optionmove");
        for (var i = 0; i < array_length(input); i++) {
            var _v = input[i][0];
            inputWrite(_v, false)
        }
		inputSaveProfile()		
        with create_transformation_tip(lang_get("options_saved")) {
            depth = -700;
            alarm[1] = 100;
        }
        instance_destroy();
		inputClear(inputVerb.MENU_ACCEPT)
    } else if (key_select > -1) {
        if inputIsPressed(inputVerb.MENU_ACCEPT) {
            selecting = true;
            inputClear(inputVerb.MENU_ACCEPT)
        } else if inputIsPressed(inputVerb.MENU_CLEAR) {
            if !controller
                inputGetVerb(input[key_select][0]).keyboard = []
            else
                inputGetVerb(input[key_select][0]).gamepad = []
            var name = input[key_select][0];
            if (input[key_select][0] == inputVerb.MENU_ACCEPT)  {
                selecting = true;
                inputClear(inputVerb.MENU_ACCEPT)
            }
        }
        if selecting
            menu = string_starts_with(inputGetVerb(input[key_select][0]).name, "menu_");
    }
} else if !controller {
    if keyboard_check_pressed(vk_anykey) && keyboard_key != vk_f1 {
        if (!menu || check_for_menu_repeats(input[key_select][0], keyboard_key, false)) {
			inputAdd(input[key_select][0], keyboard_key)
			keyboard_clear(keyboard_key)
			selecting = false
        } else if (input[key_select][0] != inputVerb.MENU_ACCEPT || array_length(inputGetVerb(input[key_select][0]).keyboard) > 0) {
			selecting = false
		}
    }
}
else {
    if keyboard_check_pressed(vk_anykey) {
        selecting = false;
		keyboard_clear(vk_anykey)
        exit;
    }
	var _device = array_length(global.inputControllers) > 0 ? global.inputControllers[0].device : noone
    var val = check_for_buttons(_device);
    if val == noone
        val = check_for_joystick(_device);
    if (val != noone && val != 32777) {
        if (!menu || check_for_menu_repeats(input[key_select][0], val, true)) {
            with inputGetVerb(input[key_select][0])
				array_push(gamepad, val)
            selecting = false;
        } else if input[key_select][0] != inputVerb.MENU_ACCEPT || array_length(inputGetVerb(input[key_select][0]).gamepad) > 0 {
            selecting = false;
        }
    }
}
