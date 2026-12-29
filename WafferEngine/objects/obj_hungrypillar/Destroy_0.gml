fmod_play_quick("event:/SFX/enemy/johndead");
var combototal = 10 + floor(global.combo.count * 0.5);
global.points += combototal;
global.combo.score += combototal;
global.combo.count += 1;
global.combo.time = 60;
global.escape.active = true;
global.escape.time = get_level(global.currentLevel).escapeTime
global.escape.maxTime = global.escape.time
global.enemykills++
instance_create_depth(x, y, -999, obj_flyingEnemy).sprite_index = spr_hungrypillar_dead

notification_push(NOTIF.PILLAR_DEAD, room);
create_particle(x, y, PARTICLE.BANG)
repeat 3 {
	create_debris(x, y, spr_slapstar)
	create_debris(x, y, spr_baddiegibs)
}
shake_cam(3, 0.4)
smallCamShake
instance_destroy();
fmod_play_quick3D("event:/SFX/enemy/kill");

addToSaveroom()
