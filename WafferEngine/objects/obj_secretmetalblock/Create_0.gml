event_inherited();
destroyTiles = function() {
	for (var xx = bbox_left; xx < bbox_right; xx += 32) {
		for (var yy = bbox_top; yy < bbox_bottom; yy += 32)
			instance_create_depth(xx, yy, 0, obj_cutoff)
	}
	scr_destroy_tile_arr(32, targettiles);
	scr_destroy_nearby_tiles();	
}