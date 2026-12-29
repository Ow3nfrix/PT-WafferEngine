for (var i = 0; i < ds_list_size(global.debrisList); i++) {
	with global.debrisList[| i] {
		x += hsp
		y += vsp
		image_index += image_speed
		image_index %= sprite_get_number(sprite_index)
		vsp = min(vsp + grav, 20)
		var _top = y - sprite_get_yoffset(sprite_index) + sprite_get_bbox_top(sprite_index)
		var _bottom = y - sprite_get_yoffset(sprite_index) + sprite_get_bbox_bottom(sprite_index)
		var _left = x - sprite_get_xoffset(sprite_index) + sprite_get_bbox_left(sprite_index)
		var _right = x - sprite_get_xoffset(sprite_index) + sprite_get_bbox_right(sprite_index)
		var _remove = (_top > room_height) || (_bottom < 0) || (_left > room_width) || (_right < 0)
		if _remove {
			ds_list_delete(global.debrisList, i)
			i--
			continue;
		}
	}

}