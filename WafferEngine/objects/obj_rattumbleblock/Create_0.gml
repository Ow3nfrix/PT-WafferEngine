event_inherited();
image_speed = 0.35
spr_normal = spr_rattumbleblock_big
spr_bump = spr_rattumbleblock_big_bump
spr_dead = spr_rattumbleblock_big_dead
sniffsnd = fmod_instance_create("event:/SFX/misc/ratblocksniff")
var use_sound = true
if place_meeting(x + 1, y, object_index) && place_meeting(x - 1, y, object_index)
	use_sound = false;
if use_sound && place_meeting(x + 1, y, object_index) && !place_meeting(x - 1, y, object_index)
	use_sound = false;
if !use_sound
	exit;
fmod_instance_move(sniffsnd)
fmod_instance_play(sniffsnd)	
