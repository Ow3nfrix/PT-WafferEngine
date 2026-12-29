subimg += 0.35;
fmod_instance_move(snd)
if subimg > sprite_get_number(spr_toppinhelp) - 1 {
	subimg = frac(subimg);
	fmod_instance_play(snd);
}
