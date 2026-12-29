with other {
	if (grounded && (x > (other.x - 160) && x < (other.x + 160)) && up.held && 
	canenterdoor() && global.escape.active == true ) {
		stop_music();
		global.points = max(global.points, 10);
		scr_do_rank();
	}
	if anim_is(spr.walkfront) && animationEnd() {
		/*
		GamepadSetVibration(0, 1, 1, 0.9);
		GamepadSetVibration(1, 1, 1, 0.9);
		*/
		addToSaveroom(other.id)
		fmod_play_quick3D("event:/SFX/player/groundpound/hit")
		mediumCamShake
		other.image_index++	
		anim_set(spr.timesup)
		states.set(animState)
	}
}
