function scr_get_timer_string(_time, _hours = true, _miliseconds = true) {
	var secs = _time
	var hours = 0
	var minutes = 0
	while secs > 3600 {
		secs -= 3600
		hours++	
	}
	while secs > 60 {
		secs -= 60
		minutes++
	}
	var output = ""
	if _hours
		output += string_replace(string_format(hours, 2, 0), " ", "0") + ":"
	output += string_replace(string_format(minutes, 2, 0), " ", "0") + ":"

	if _miliseconds
		output += string_replace(string_format(secs, 2, 3), " ", "0")
	else
		output += string_replace(string_format(secs, 2, 0), " ", "0")
	return output;
}