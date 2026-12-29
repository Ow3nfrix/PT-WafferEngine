draw_timers()
with debugConsole {
	if !active 
		continue;
	draw_set_alpha(0.75)
	draw_rectangle_colour(0, 0, 960, 540, c_black, c_black, c_black, c_black, false)
	draw_set_alpha(1)
	draw_set_props(0, 0)
	var _total_height = 0
	for (var i = 0; i < array_length(history); i++) 
		_total_height += string_height(history[i].text)
	var _h = 0
	for (var i = 0; i < array_length(history); i++) {
		with history[i] {
			draw_text_colour(8, 540 - 8 - _total_height + _h, text, color, color, color, color, 1)
			_h += string_height(text)
		}
	}
	draw_set_props(1, 1, -1, c_white, 1)
	draw_text(960 * 0.5, 540 * 0.5, text)
	var xx = 960 * 0.5 - (string_width(text) * 0.5)
	for (var i = 1; i < textpos + 1; i++)
		xx += string_width(string_char_at(text, i))
	if round(current_time / 100) % 6 < 3
		draw_line_width_colour(xx, (540 * 0.5) - 16, xx , (540 * 0.5) + 16, 2, c_white, c_white)
}