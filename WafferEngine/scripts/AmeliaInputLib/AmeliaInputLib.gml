
function inputIsPressed(inp) { return inputGetVerb(inp).pressed }
function inputIsHeld(inp) { return inputGetVerb(inp).held }
function inputIsReleased(inp) { return inputGetVerb(inp).released }
function inputBlock(inp, block) { inputGetVerb(inp).blocked = block }
function inputOpposingPressed(negative, positive) { return inputGetVerb(positive).pressed - inputGetVerb(negative).pressed }
function inputOpposingHeld(negative, positive) { return inputGetVerb(positive).held - inputGetVerb(negative).held }
function inputGroupBlock(group, _block, _clear) { // helpfull for pausing ur game
	for (var i = 0; i < array_length(global.inputGroups[group]); i++) {
		with inputGetVerb(global.inputGroups[group][i]) {
			blocked = _block
			if _clear
				clear()
		}
	}
}
function inputGetType(inp) {
	if inp >= 0 && inp <= 165
		return inputType.key;
	if inp >= 32769 && inp <= 32784
		return inputType.gamepad_button;
	if ((inp >= 32785 && inp <= 32788) || (inp ==  -gp_axislh) || (inp == -gp_axislv) || (inp ==  -gp_axisrh) || (inp == -gp_axisrv))
		return inputType.gamepad_stick;
	return noone;
}
function inputGetVerb(_verb) {
	if _verb < 0 || _verb > array_length(global.inputVerbs) - 1
		throw "tried to get an input verb is outside of the verb array"
	return global.inputVerbs[_verb]
}
function inputGroupDo(_group, _func) {
	for (var i = 0; i < array_length(global.inputGroups[_group]); i++) {
		with inputGetVerb(global.inputGroups[_group]) {
			_func = method(self, _func)
			_func()
		}
	}
}
function inputResetToDefault(verb, controllr) {
	with inputGetVerb(verb) {
		if controllr {
			gamepad = variable_clone(gamepad_defaults)	
			exit;
		}
		keyboard = variable_clone(keyboard_defaults)		
	}
}
function inputSaveProfile() {
	var buff = buffer_create(1, buffer_grow, 1)
	buffer_write(buff, buffer_string, json_stringify(global.inputData))
	buffer_save(buff, inputdata_filename)
	buffer_delete(buff)
	buff = -1
}
function inputWrite(_verb, _controller_inputs) {
	with inputGetVerb(_verb)
		struct_set(global.inputData, name + (_controller_inputs ? "_g" : "_k"), (_controller_inputs ? gamepad : keyboard))
}
function inputAdd(_verb, _input) {
	with inputGetVerb(_verb) {
		var _is_controller = inputGetType(_input) != inputType.key
		if array_contains(_is_controller ? gamepad : keyboard, _input)
			return false;
		array_insert(_is_controller ? gamepad : keyboard, 0, _input)
		return true;	
	}
}
function inputClear(_verb) {
	with inputGetVerb(_verb) {
		for (var i = 0; i < array_length(keyboard); i++) {
			keyboard_clear(keyboard[i])
			held = false
			pressed = false
		}
		for (var i = 0; i < array_length(gamepad); i++) {
			held = false
			pressed = false
		}
	}
}
function inputVerbBuild(player, num, nm) constructor {
	
	keyboard_defaults = []
	gamepad_defaults = []
	controller = -1
	player_index = player
	keyboard = struct_exists(global.inputData, nm + "_k") ? struct_get(global.inputData, nm + "_k")  : []
	gamepad = struct_exists(global.inputData, nm + "_g") ? struct_get(global.inputData, nm + "_g")  : []
	for (var i = 0; i < array_length(keyboard); i++)
		keyboard[i] = real(string(keyboard[i]))
	for (var i = 0; i < array_length(gamepad); i++)
		gamepad[i] = real(string(gamepad[i]))			
	if argument_count > 3 {
		var keyboard_empty = array_length(keyboard) == 0
		var gamepad_empty = array_length(gamepad) == 0
		for (var i = 3; i < argument_count; i++) {
			var val = argument[i]
			if is_string(val)
				val = ord(val)
			if inputGetType(val) == inputType.key {
				if keyboard_empty
					array_push(keyboard, val)
				array_push(keyboard_defaults, val)
			} else {
				if gamepad_empty
					array_push(gamepad, val)
				array_push(gamepad_defaults, val)
			}
		}
	}
	
	
	name = nm
	verb = num
	
	held = false
	blocked = false
	pressed = false
	released = false
	
	buffer = 0
	deadzone = 0
	

	static clear = function() {
		for (var i = 0; i < array_length(keyboard); i++) {
			keyboard_clear(keyboard[i])
			held = false
			pressed = false
		}
		for (var i = 0; i < array_length(gamepad); i++) {
			held = false
			pressed = false
		}
	}
	static update = function() {
		
		controller = player_index != noone && array_length(global.inputControllers) >= player_index + 1 ? global.inputControllers[player_index].device : -1
		var _controllerType = noone
		if gamepad_is_connected(controller)
			_controllerType = global.inputControllers[player_index].type	
			
		if blocked
			exit;
		var prev_held = held, prev_pressed = pressed
		held = false
		pressed = false
		buffer = max(buffer - 1, 0)
		for (var i = 0; i < array_length(keyboard); i++) {
			var inp = keyboard[i]
			var _held = keyboard_check(inp)
			var _pressed = keyboard_check_pressed(inp)
			var _released = !held && !prev_held
			held |= _held
			pressed |= _pressed
			released |= _released
			if _held + _pressed + _released > 0
				InputControllerObj.lastInput = input_profile.keyboard
		}
		for (var i = 0; i < array_length(gamepad); i++) {
			var inp = gamepad[i]	
			var type = inputGetType(inp)
			switch type {
				case inputType.gamepad_button:
					if _controllerType == noone
						continue;
					if _controllerType == controllerType.nintendo { // swap buttons for some fucking reason
						
						if inp == gp_A
							inp = gp_B
						else if inp == gp_B
							inp = gp_A
						
						if inp == gp_X
							inp = gp_Y
						else if inp == gp_Y
							inp = gp_X
						
					}
					var _pressed = gamepad_button_check_pressed(controller, inp)
					var _held = gamepad_button_check(controller, inp)
					var _released = gamepad_button_check_released(controller, inp)
					held |= gamepad_button_check(controller, inp)
					pressed |= gamepad_button_check_pressed(controller, inp)
					released |= gamepad_button_check_released(controller, inp)
					if _held + _pressed + _released > 0
						InputControllerObj.lastInput = input_profile.controller
					break;
				case inputType.gamepad_stick:
					if _controllerType == noone
						continue;
					var axis = gamepad_axis_value(controller, abs(inp))
					var _pressed = (inp < 0 ? axis < -global.gamepad_deadzone_press : axis > global.gamepad_deadzone_press) && !prev_held
					var _held = inp < 0 ? axis < -deadzone : axis > deadzone
					var _released = !held && !prev_held
					held |= _held
					pressed |= _pressed
					released |= _released
					if _held + _pressed + _released > 0
						InputControllerObj.lastInput = input_profile.controller
					break;
			}
		}
		if pressed
			buffer = 8
	}
	global.inputVerbs[verb] = self
}
