if !active {
	fmod_play_quick("event:/SFX/misc/checkpoint")
	active = true;
	sprite_index = spr_checkpoint_activating;
	image_index = 0;
	with obj_player {
		roomstartPos.x = other.x + 6;
		roomstartPos.y = other.y - 46;
	}
}
