with instance_create_depth(x, y, -999, obj_flyingEnemy) {
	image_xscale = other.image_xscale;
	sprite_index = other.spr_dead;
}
fmod_play_quick3D("event:/SFX/enemy/kill");
fmod_play_quick3D("event:/SFX/misc/ratblockdead");
var x1 = (x - sprite_xoffset) + (sprite_width / 2);
var y1 = (y - sprite_yoffset) + (sprite_height / 2);
repeat 3 {
	with create_debris(x1, y1, spr_slapstar) {
		hsp = random_range(-5, 5);
		vsp = random_range(-10, 10);
	}
}
create_particle(x1, y1, PARTICLE.BANG);
var combototal = 10 + floor(global.combo.count * 0.5)
global.points += combototal
global.combo.score += combototal
global.combo.count++
global.enemykills++
global.combo.time = 60
notification_push(NOTIF.RATBLOCK, room);
smallCamShake
obj_player.superchargecount++;
addToSaveroom()

