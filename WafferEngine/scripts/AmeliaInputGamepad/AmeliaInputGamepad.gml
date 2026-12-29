#macro gamepadlisttextfile "gamecontrollerdb.txt"
function gamepad_at_controller_disconnect(_index) {
	show_debug_message("controller disconnected")
}
function gamepad_at_controller_connect(_index) {
	show_debug_message("controller connected")
}

function gamepad_connect(_device) {
	for (var i = 0; i < array_length(global.inputControllers); ++i) {
	    with global.inputControllers[i] {
			if _device == device
				exit;
		}
	}
	var file = file_text_open_read(gamepadlisttextfile)
	var guid = gamepad_get_guid(_device)

	while !file_text_eof(file) {
		var line = file_text_readln(file)
		if !string_starts_with(line, guid)
			continue;
		var dih = { }		
		gamepad_test_mapping(_device, line)
		with dih {
			device = _device
			deadzone = global.gamepad_deadzone
			type = controllerType.unknown
			if string_pos("Nintendo", line)
				type = controllerType.nintendo
			if string_pos("Xbox", line)
				type = controllerType.xbox
			if string_pos("PS1", line) || string_pos("PS2", line) || string_pos("PS3", line) ||string_pos("PS4", line)|| string_pos("PS5", line) || string_pos("Playstation", line)
				type = controllerType.playstation
			array_push(global.inputControllers, self)
			gamepad_at_controller_connect(array_length(global.inputControllers) - 1)
		}
		
		break;
	}
	file_text_close(file)
}
