if global.gotkey
	exit;
with other {
	if inTransfo 
		exit;
	vsp = 0
	addToSaveroom(other.id)
	instance_destroy(other.id)
	global.gotkey = true
	fmod_play_quick("event:/SFX/misc/toppincollect");
	states.set(animState)
	anim_set(spr.keyget)
	global.combo.time = 60
}
