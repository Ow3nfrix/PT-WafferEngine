bg_scroll.x--
bg_scroll.y--
bg_scroll.x %= sprite_get_width(bg_options)
bg_scroll.y %= sprite_get_height(bg_options)
draw_sprite_tiled_ext(bg_options, 0, bg_scroll.x,  bg_scroll.y, 1, 1, c_white, 1)
for (var i = 0; i < array_length(keys); i++) {
	with menus[? keys[i]] {
		backgroundAlpha = approach(backgroundAlpha, inside, 0.1)
		if backgroundIx != noone
			draw_sprite_tiled_ext(bg_options, backgroundIx, other.bg_scroll.x,  other.bg_scroll.y, 1, 1, c_white, backgroundAlpha)
	}
}
if instance_exists(obj_keyconfig)  || instance_exists(obj_screenconfirm)
	exit;
var _curr_menu = current_menu
with menus[? current_menu] {
	
	draw_set_props(1, 0, global.bigfont, c_white, 1)
	
	var _text_jump = string_height("A")
	_text_jump += ypad
	var _yoffset = round(((array_length(options)) * (_text_jump)) *  0.5)
	
	for (var i = 0; i < array_length(options); i++) {
		draw_set_colour(i == select ? c_white : c_gray)
		var _text_y = (540 * 0.5) + (_text_jump * i) - _yoffset
		var _text_x
		with options[i] {
			switch type {
				case "press":
					iconAlpha = approach(iconAlpha, i == other.select, 0.1)
					var _prev_halign = draw_get_halign()
					if align == 1 {
						_text_x = 960 * 0.5
						draw_text(_text_x, _text_y, name)
						if sprite_exists(sprite_index)
							draw_sprite_ext(sprite_index, image_index, _text_x + round(string_width(name) * 0.5) + irandom_range(-1, 1), _text_y + (string_height("A") * 0.5) + irandom_range(-1, 1), 1, 1, 0, c_white, iconAlpha)
					} else if align == 0 {
						_text_x = other.xpad
						draw_set_halign(0)
						draw_text(_text_x, _text_y, name)	
					}
					break;
				case "multiple":
					_prev_halign = draw_get_halign()
				
					_text_x = other.xpad
					draw_set_halign(0)
					draw_text(_text_x, _text_y, name)
					_text_x = 960 - other.xpad
					
					draw_set_halign(2)
					draw_text(_text_x, _text_y, values[value_select][0])
					draw_set_halign(_prev_halign)
					break;
				case "toggle":
					_prev_halign = draw_get_halign()
					_text_x = other.xpad
					draw_set_halign(0)
					draw_text(_text_x, _text_y, name)
					_text_x = 960 - other.xpad
					_prev_halign = draw_get_halign()
					draw_set_halign(2)
					draw_text(_text_x, _text_y, toggled ? "ON" : "OFF")
					draw_set_halign(_prev_halign)
					break;
				case "slider":
					_prev_halign = draw_get_halign()
					_text_x = other.xpad
					draw_set_halign(0)
					draw_text(_text_x, _text_y, name)
                    var w = 200;
                    var aw = (200 * (value / 100));
                    var spr = _curr_menu == "deadzones" ? spr_slidericon2 : spr_slidericon;
					_text_x = 960 - other.xpad
					_text_x -= 200
					_text_y += string_height("A") * 0.5
                    draw_sprite_ext(spr_slider, 0, _text_x, _text_y, 1, 1, 0, draw_get_color(), 1);
                    draw_sprite(spr, moving ? 1 : 0, _text_x + aw, _text_y);
					draw_set_halign(_prev_halign)
					break;
			}
		}
		
	}
	
	draw_reset_props()
}
// if room != mainmenu
with obj_transfotip
	event_perform(ev_draw, ev_draw_normal)