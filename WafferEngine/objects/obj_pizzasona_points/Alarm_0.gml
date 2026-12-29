collect -= 10;
global.points += 10;
fmod_play_multiple("event:/sfx/misc/collect", x, y);
create_collect(x + irandom_range(-40, 40), y + irandom_range(-40, 40), choose(spr_shroomcollect, spr_tomatocollect, spr_cheesecollect, spr_sausagecollect, spr_pineapplecollect), 0);
if collect > 0 {
	alarm[0] = 5;
} else {
	instance_destroy();
}
