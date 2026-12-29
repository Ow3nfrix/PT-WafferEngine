event_inherited()
canEnter = function() { return global.janitor; }
atEnter = function() {
	global.roombeforetreasure = room
	if image_index != 0 
		exit;
	fmod_play_quick3D("event:/SFX/misc/doorunlock")
	fmod_play_quick("event:/SFX/misc/cheers")
	with par_follower {
		if identifier == "gerome"
			instance_destroy()
	}
	with instance_create_depth(obj_player.x - 30, obj_player.y, obj_player.depth + 1, obj_geromeanim) {
		anim_set(spr_gerome_opendoor)
		image_speed = 0.35;
	}
	image_index++
}