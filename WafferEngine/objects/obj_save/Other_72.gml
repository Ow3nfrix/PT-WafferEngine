if async_load[? "status"] == false {
	show_debug_message("SAVE / LOAD FAILED")
	exit;	
}
var _load_id = async_load[?"id"]
var _arr = [game1, game2, game3, options]
for (var i = 0; i < array_length(_arr); i++) {
	with _arr[i] {
		if loadid == _load_id {
			show_debug_message("FILE LOADED FOR: " + location)
			info = json_parse(buffer_read(loadbuffer, buffer_string))
			loadbuffer = noone
			if is_callable(atLoad)
				atLoad()
		} else if saveid == _load_id {
			other.iconAlpha = 2
			show_debug_message("FILE SAVED FOR: " + location)
		}	
	}
}