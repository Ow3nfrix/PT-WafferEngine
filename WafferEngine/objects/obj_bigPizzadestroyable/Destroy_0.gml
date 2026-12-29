	create_particle_front(x, y, PARTICLE.PIZZABLOCKDEAD_BIG)

fmod_play_multiple("event:/SFX/misc/collect", x, y);
global.combo.time += 50;
global.combo.time = clamp(global.combo.time, 0, 60);
	
var val = 50
global.points += val;
with instance_create_depth(x + 16, y, -100, obj_smallnumber)
	number = string(val);
	
fmod_play_multiple("event:/SFX/misc/destroyblock", x + 8, y + 8)

addToSaveroom()