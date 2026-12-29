var cx = camera_get_view_x(view_camera[0])
var cy = camera_get_view_y(view_camera[0])
// These are base
var _normal_parallax_1 = { x : cx * 0.2, y : cy * 0.2, }
var _normal_parallax_2 = { x : cx * 0.25, y : cy * 0.25, }
var _normal_parallax_3 = { x : cx * 0.3, y : cy * 0.3, }
var _still_parallax = function(_spr) {
	var cx = camera_get_view_x(view_camera[0])
	var cy = camera_get_view_y(view_camera[0])
	return {
		x : remap(cx, 0, room_width - 960, 0, -(sprite_get_width(_spr) - 960)),
		y : remap(cy, 0, room_height - 540, 0, -(sprite_get_height(_spr) - 540)),
	}
}
cycle++ // use this for scrolling bgs, like this '(cycle * scrollingSpeed)
// Presets
if string_ends_with(room_get_name(room), "_secret") && global.currentLevel != "" {
	draw_parallax_scroll(bg_secret, 0, -0.5, -0.5)
} else {
	switch room {
		case rank_room:
			draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
			break;
		case timesuproom:
			draw_rectangle_colour(0, 0, 960, 540, c_black, c_black, c_black, c_black, false)
			break;
		default:
			switch global.currentLevel {
				case "tutorial":
					draw_parallax_scroll(bg_tutorial, 0, 0.1, 0.1)
					draw_parallax_scroll(bg_tutorial2, 0, 0.15, 0.15)
					break;
				case "testlevel":
					draw_parallax(bg_tower, 0, 0.25, 0.25)
					draw_parallax(bg_johnentrance, 0, 0.2, 0.2)
					break;
				default:
					draw_sprite_stretched_ext(spr_pixel, 0, 0, 0, room_width, room_height, merge_colour(#977ad9, #30a8f8, wave(0.2, 0.8, 6, 0)), 1)
					draw_set_props(1, 1, global.tutorialfont, c_black, 0.625)
					draw_text_transformed(
						CX + (CW * 0.5) + irandom_range(-1, 1),
						CY + (CH * 0.5) + irandom_range(-1, 1),
						"NO BACKGROUNDS SET FOR THIS ROOM\nCHECK OBJ GAME (DRAW BEGIN EVENT)",
					1.2, 1.2, 0)
					draw_reset_props()	
					break;
			}
			break;
	}
}		

flash = max(flash - 0.05, 0)
if flash > 0 {
	draw_set_alpha(flash)
	draw_rectangle_colour(0, 0, 960, 540, c_white, c_white, c_white, c_white, false)
	draw_set_alpha(1)
}
