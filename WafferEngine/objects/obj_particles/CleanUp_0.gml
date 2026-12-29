part_emitter_destroy(global.particles, global.particleEmitter)
part_emitter_destroy(global.particlesFront, global.particleEmitterFront)
var i = PARTICLE.FIRST + 1;
while (i < PARTICLE.LAST) {
	var k = ds_map_find_value(global.particlesMap, i);
	if !is_undefined(k)
		part_type_destroy(k);
	i++;
}
part_system_destroy(global.particles);
part_system_destroy(global.particlesFront);