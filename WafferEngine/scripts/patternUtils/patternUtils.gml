function player_draw_pattern(_sprite = sprite_index, _ix = image_index, _x = x, _y = y, _xsc = image_xscale, _ysc = image_yscale, _angle = image_angle, _color = image_blend, _alpha = image_alpha) {
	with obj_player
		draw_pattern(spr.palette, 1, paletteselect, pattern, pattern_ix, _sprite, _ix, _x, _y, _xsc, _ysc, _angle, _color, _alpha)
}
function pattern_draw_on_colors(_sprite, _ix, _palette) {
	shader_set(shd_palcolors)
	
	var _UVs = sprite_get_uvs(_sprite, _ix)
	var _tex = sprite_get_texture(_sprite, _ix)
	var _texel_x = texture_get_texel_width(_tex)
	var _texel_y = texture_get_texel_height(_tex)
	var _texel_hx = _texel_x * 0.5
	var _texel_hy = _texel_y * 0.5
	
	texture_set_stage(shader_get_sampler_index(shd_palcolors, "u_palTexture"), _tex);
	shader_set_uniform_f(shader_get_uniform(shd_palcolors, "u_pixelSize"), _texel_x, _texel_y)
	shader_set_uniform_f(shader_get_uniform(shd_palcolors, "u_Uvs"), _UVs[0] + _texel_hx, _UVs[1] + _texel_hy, _UVs[2], _UVs[3])
}
function draw_pattern(_palette, _colors_index, _index, _patt, _patt_img, _sprite, _ix, _x, _y, _xsc = 1, _ysc = 1, _angle = 0, _color = c_white, _alpha = 1) {
	if !sprite_exists(_patt)
		exit;
	draw_set_mask_begin()
	pattern_draw_on_colors(_palette, _colors_index, _index)
	draw_sprite_ext(_sprite, _ix, _x, _y, _xsc, _ysc, _angle, c_white, 1)
	shader_reset()
	draw_set_mask_end(false)
	draw_sprite_tiled_ext(_patt, 0, _x, _y, 1, 1, _color, _alpha)
	draw_reset_mask()				
}