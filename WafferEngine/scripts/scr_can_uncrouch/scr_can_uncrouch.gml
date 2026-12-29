function scr_can_uncrouch(_normal_mask = spr_player_mask) {
	var _old_mask = mask_index
	mask_index = _normal_mask
	var _can_uncrouch = !scr_solid(x, y)
	mask_index = _old_mask
	return _can_uncrouch;
}