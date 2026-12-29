function debugCommands(){
	debugConsole = {
		text : "",
		active : false,
		textpos : string_length(""),
		commands : ds_map_create(),	
		history : [],
		history_select : 0,
		command_arr : [],
	}
	function add_command(_identifier, _args, _func) constructor {
		arguments = _args
		func = method(other.id, _func)
		array_push(other.debugConsole.command_arr, _identifier)
		other.debugConsole.commands[? _identifier] = self
	}
	new add_command("state", "", function() {
		with obj_player
			states.set(ballState)
	})
	new add_command("room", "targetRoom - door", function(_rm, _dr) {
		var _prevrm = _rm
		_rm = asset_get_index(_rm)
		if !room_exists(_rm)
			return _prevrm + " doesnt exist" 
		with instance_create_depth(0, 0, -999, obj_roomTrans)
			targetRoom = _rm
	})
	new add_command("panic", "", function(_mins, _secs) {
		if global.escape.active {
			global.escape.active = false
			return "pizza time deactivated"
		} else {
			global.escape.active = true
			if _mins != undefined && _secs != undefined {
				global.escape.time = ((real(_secs) * 60) + ((real(_mins) * 60) * 60))
				global.escape.maxTime = global.escape.time
			}
			return "pizza time activated"
		}
	})
	new add_command("testsuperattack", "", function() {
		global.debug_superattack = !global.debug_superattack
		return "super attack " + (global.debug_superattack  ? "enabled" : "disabled")
	})	
	new add_command("testprank", "", function() {
		global.combo.time = global.combo.timeMax
		global.combo.count = 99
		global.combo.dropped = false
		global.toppins = TOPPINS.ALL
		global.laps = 2
		global.secrets = 3
		global.treasure = true
	})
}