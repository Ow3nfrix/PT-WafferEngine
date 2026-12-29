collision_init()
vsp = -11;
snd = fmod_instance_create("event:/SFX/player/breakdancemusic");
fmod_instance_move(snd);
fmod_instance_play(snd);
fmod_play_quick3D("event:/SFX/player/breakdance", x, y);