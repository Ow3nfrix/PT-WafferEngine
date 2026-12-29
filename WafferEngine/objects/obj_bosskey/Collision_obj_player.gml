if state != 1
	exit;
with other {
	//fmod_play_quick("event:/SFX/misc/bosskey")
	states.set(actorState)
	anim_set(spr.gottreasure);
}
state = 2;
x = other.x;
y = other.y - 50;
if !instance_exists(obj_bosscontroller)
	alarm[0] = 150;
depth = -20;
with obj_bosscontroller
	state = 1
	
//ini_open_from_string(obj_savesystem.ini_str);
//ini_write_real(save, "bosskey", true);
//obj_savesystem.ini_str = ini_close();
