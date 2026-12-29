if !bbox_in_camera(view_camera[0], 32)
	exit;
if !surface_exists(surf) {
	surf = surface_create(sprite_width, sprite_height)
	surface_set_target(surf)
	draw_clear_alpha(c_black, 0)
	array_foreach(tiles, function(val) { draw_tilemap(layer_tilemap_get_id(val), -x, -y) })
	surface_reset_target()
}
draw_surface_ext(surf, x, y, 1, 1, 0, c_white, alpha)
