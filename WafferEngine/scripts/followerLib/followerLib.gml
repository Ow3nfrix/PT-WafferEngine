function follower_add(_x, _y, _identifier, _intro = "intro", _run = "run", _panic = "panic", _taunt = "taunt") {
	var _follow_id
	with global
		_follow_id = ds_list_size(followerlist) > 0 ? followerlist[| ds_list_size(followerlist) - 1] : obj_player
	with instance_create_depth(_x, _y, 	-6, par_follower) {
		followID = _follow_id
		identifier = _identifier
		spr_idle = asset_get_index("spr_" + _identifier)
		spr_intro = asset_get_index("spr_" + _identifier + "_" +_intro)
		spr_move = asset_get_index("spr_" + _identifier + "_" + _run)
		spr_panic = asset_get_index("spr_" + _identifier + "_" + _panic)
		spr_taunt = asset_get_index("spr_" + _identifier + "_" + _taunt)
		ds_list_add(global.followerlist, id)
		anim_set(spr_intro)
		lock = true
		return id;
	}
}
function hasFollower(_ident) {
	for (var i = 0; i < ds_list_size(global.followerlist); i++) {
		if global.followerlist[| i].identifier == _ident
			return true
	}
	return false;
}
function deleteFollower(_ident) {
	for (var i = 0; i < ds_list_size(global.followerlist); i++) {
		if global.followerlist[| i].identifier == _ident {
			ds_list_delete(global.followerlist, i)
			instance_destroy(global.followerlist[| i])
		}
	}
}
