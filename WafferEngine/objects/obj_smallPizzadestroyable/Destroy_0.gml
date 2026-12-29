repeat 6
	create_debris(x + 16, y, spr_debris)
		
create_particle_front(x, y, PARTICLE.PIZZABLOCKDEAD_SMALL)

fmod_play_multiple("event:/SFX/misc/collect", x, y);
global.combo.time += 10;
global.combo.time = clamp(global.combo.time, 0, 60);
	
var val = 10
global.points += val;
with instance_create_depth(x + 16, y + 16, -100, obj_smallnumber)
	number = string(val);
	
fmod_play_multiple("event:/SFX/misc/destroyblock", x + 16, y + 16)

addToSaveroom()