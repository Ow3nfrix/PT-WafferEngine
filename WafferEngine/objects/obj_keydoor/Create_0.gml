event_inherited();
canEnter = function() {
	return global.gotkey || image_index == 1
}
atEnter = function() {
	if image_index != 0 
		exit;
	global.gotkey = false
	fmod_play_quick3D("event:/SFX/misc/doorunlock")
	image_index++
	with create_debris(x, y - (sprite_width * 0.5), spr_lock) {
		vsp = random_range(-5, 0)
		hsp = random_range(-3, 3)
		grav = 0.4
	}
}