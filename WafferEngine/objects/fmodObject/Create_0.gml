listenerAttributes = {}
listenerAttributes.position = {
	x: 0,
	y : 0,
	z : 0,
}
listenerAttributes.velocity = {
	x: 0,
	y : 0,
	z : 0,
}
listenerAttributes.forward = {
	x: 0,
	y : 0,
	z : 1,
}
listenerAttributes.up = {
	x: 0,
	y : 1,
	z : 0,
}

fmod_studio_system_create()
fmod_print_last_result("FMOD system create")
fmod_studio_system_init(1024, FMOD_INIT.NORMAL, FMOD_STUDIO_INIT.LIVEUPDATE)
fmod_print_last_result("FMOD system init")
fmod_main_system = fmod_studio_system_get_core_system();

var _where = "Audio/Desktop/"
var _bank = file_find_first(_where + "*.bank", fa_none);
while _bank != "" {
	fmod_studio_system_load_bank_file(fmod_path_bundle(_where + _bank), FMOD_STUDIO_LOAD_BANK.NORMAL)
	_bank = file_find_next()
}
global.snd_rankup = fmod_instance_create("event:/SFX/ui/rankup")
global.snd_rankdown = fmod_instance_create("event:/SFX/ui/rankdown")
global.snd_escaperumble = fmod_instance_create("event:/SFX/misc/escaperumble")
global.music_rank = fmod_instance_create("event:/Music/rank")
global.music_bossbeaten = fmod_instance_create("event:/Music/bossbeaten")