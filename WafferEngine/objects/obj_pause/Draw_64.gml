
if pause {
	if sprite_exists(screenshot)
		draw_sprite(screenshot, 0, 0, 0)
	if sprite_exists(GUIscreenshot)
		draw_sprite(GUIscreenshot, 0, 0, 0)
}

draw_set_alpha(pausealpha * 0.35)
draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
draw_set_alpha(1)	
draw_set_props(1, 0, global.bigfont, c_white, pausealpha)
var _padd = 16
var _yoff = round((array_length(optionArray)) * (string_height("A") + _padd) * 0.5)
for (var i = 0; i < array_length(optionArray); ++i) {
	var _text_y = 540 * 0.5 + ((string_height("A") + _padd) * i) - _yoff 
	var _text_x = (960 * 0.5)
	var _str = lang_get(optionArray[i].text)
    if optionSelect == i {
		if pause {
	        cursorPos.target_x = _text_x - (string_width(_str) * 0.5) - 60;
	        cursorPos.target_y = _text_y + 20; 
		} else {
			cursorPos.target_x = _text_x - (string_width(_str) * 0.5) - 60;
			cursorPos.target_x += 25
			cursorPos.target_y = _text_y + 20;
			cursorPos.target_y -= 80
		}
	}
	draw_set_colour(i == optionSelect ? c_white : c_gray)
    draw_text(_text_x, _text_y, _str)
}
draw_reset_props()
draw_sprite_ext(spr_pizzaangel, 0, cursorPos.x, cursorPos.y, 1, 1, 0, c_white, pausealpha);
draw_sprite(spr_pause_vine, 0, vines.x, vines.y)
draw_sprite(spr_pause_border, 0, border.x, border.y);
draw_sprite_ext(spr_pause_border, 0, (border.x * -1) + 960, border.y, -1, 1, 0, c_white, 1);
