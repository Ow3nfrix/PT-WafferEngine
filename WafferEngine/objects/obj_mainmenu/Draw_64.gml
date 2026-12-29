if deletewarning {
	draw_set_alpha(0.5)
	draw_set_colour(c_black)
	draw_rectangle(0, 0, 960, 540, false)
	draw_reset_props()
	draw_set_props(1, 1, global.creditsfont, c_white, 1)
	var _offset_mult = 0.4
	draw_text(960 * 0.5, 540 * 0.35, "Are you sure?")
	draw_set_colour(deletewarning_select == 0 ? c_white : c_gray)
	draw_text(960 * _offset_mult, 540 * 0.5, "PLEASE")
	draw_set_color(c_red)
	
	draw_set_mask_begin()
	color_swap(c_white, c_white, 0, 1)
	draw_text(960 * _offset_mult, 540 * 0.5, "PLEASE")
	shader_reset()
	draw_set_mask_end(false)
	draw_rectangle(
		(960 * _offset_mult) - (string_width("PLEASE") * 0.5),
		(540 * 0.5) - string_height("A"),
		(960 * _offset_mult) - (string_width("PLEASE") * 0.5) + (remap(deletewarning_hold, 0, deletewarning_holdMax, 0, string_width("PLEASE"))),
		(540 * 0.5) + string_height("A"), false)
	draw_reset_mask()

	draw_set_colour(deletewarning_select == 1 ? c_white : c_gray)
	draw_text(960 * (1 -_offset_mult), 540 * 0.5, "DONT")
	draw_reset_props()
	exit;
}
var _offset = (200 * (array_length(files) - 1)) * 0.5
draw_set_props(1, 1, global.creditsfont, c_white, 1)
for (var i = 0; i < array_length(files); i++) {
	draw_set_colour(i == file_select ? c_white : c_gray)
	draw_text((960 * 0.5) - _offset + (200 * i), 540 * 0.5, "FILE " + string(i + 1))	
	draw_set_colour(c_white)
}
draw_text(960 * 0.5, 540 * 0.425, string(round(lerp_percent)))
draw_reset_props()