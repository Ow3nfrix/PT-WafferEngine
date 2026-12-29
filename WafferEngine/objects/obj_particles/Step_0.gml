if instance_exists(obj_pause) {
	part_system_automatic_update(global.particles, !obj_pause.pause)
	part_system_automatic_update(global.particlesFront, !obj_pause.pause)
} else {
	part_system_automatic_update(global.particles, false)
	part_system_automatic_update(global.particlesFront, false)
}