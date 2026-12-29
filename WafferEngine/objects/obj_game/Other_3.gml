if array_length(debugConsole.history) == 0
	exit;
if array_length(debugConsole.history) >= 35 {
	file_delete("consolehistory.dat")
	exit;
}


var _story_info = {
	info : debugConsole.history,	
}
var _buff = buffer_create(1, buffer_grow, 1)
buffer_write(_buff, buffer_string, json_stringify(_story_info))
buffer_save(_buff, "consolehistory.dat")
buffer_delete(_buff)
_buff = -1