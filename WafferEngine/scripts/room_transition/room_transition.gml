function room_transition(_room, _door_obj, _load_texture = noone, _offload_texture = noone) {
	obj_player.targetDoor = _door_obj
	with instance_create_depth(0, 0, -998, obj_roomTrans) {
		offload_arr = is_string(_offload_texture) ? [_offload_texture] : _offload_texture
		load_arr = is_string(_load_texture) ? [_load_texture] : _load_texture
		targetRoom = _room	
	}
}
