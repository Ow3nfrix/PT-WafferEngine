for (var i = 0; i < gamepad_get_device_count(); i++;) {
	if !gamepad_is_connected(i)
		continue;	
	gamepad_connect(i)
}
for (var i = 0; i < array_length(global.inputControllers); i++;) {
	with global.inputControllers[i] {
		gamepad_set_axis_deadzone(device, global.gamepad_deadzone)
		if !gamepad_is_connected(device) {
			gamepad_at_controller_disconnect(i)
			array_delete(global.inputControllers, i, 1)
			i--
			continue;
		}
	}
}
if instance_exists(obj_game) {
	if obj_game.debugConsole.active {
		for (var i = 0; i < array_length(global.inputVerbs); i++)
			inputClear(i)
		exit;
	}
}
for (var i = 0; i < array_length(global.inputVerbs); i++) {
	global.inputVerbs[i].update()
	if global.inputVerbs[i].blocked
		continue;
}
with obj_player {
	global.inputVerbs[inputVerb.UP].deadzone = states.state == superjumpState ? global.gamepad_deadzone_sjump : global.gamepad_deadzone_V
	global.inputVerbs[inputVerb.DOWN].deadzone = states.state == crouchState ? global.gamepad_deadzone_crouch : global.gamepad_deadzone_V
	global.inputVerbs[inputVerb.LEFT].deadzone = global.gamepad_deadzone_H
	global.inputVerbs[inputVerb.RIGHT].deadzone = global.gamepad_deadzone_H

}