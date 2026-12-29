function draw_parallax(_spr, _ix, _parallax_x, _parallax_y) {
	draw_sprite_tiled(_spr, _ix, CX * _parallax_x, CY * _parallax_y)	
}
function draw_parallax_scroll(_spr, _ix, _scroll_x, _scroll_y) {
	draw_sprite_tiled(_spr, _ix, cycle * _scroll_x, cycle * _scroll_y)	
}
function draw_parallax_htiled(_spr, _ix, _parallax_x, _parallax_y) {
	for (var xx = 0; xx < floor(room_width / sprite_get_width(_spr)); xx++)
		draw_sprite(_spr, _ix, (xx * sprite_get_width(_spr)) + (CX * _parallax_x), CY * _parallax_y)
}
function draw_parallax_ext(_spr, _ix, _parallax_x, _parallax_y) {
	draw_sprite_tiled(_spr, _ix, CX * _parallax_x, CY * _parallax_y)	
}