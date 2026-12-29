enum PARTICLE {
	FIRST,
	LANDCLOUD,
	HIGHJUMP,
	POOFEFFECT,
	CLOUDEFFECT,
	BANG,
	PARRY,
	TOWERBLOCKSMOKE,
	PILEDRIVER,
	JUMPDUST,
	DASHCLOUD,
	DASHCLOUD2,
	SUPERDASHCLOUD,
	SUPERTAUNT1,
	SUPERTAUNT2,
	SUPERTAUNT3,
	SUPERTAUNT4,
	SUPERTAUNT5,
	BREAKDANCE_NOTE,
	TINYTAUNT,
	GROUNDPOUNDEFFECT,
	EXPLOSION,
	BLACKOUT1,
	BLACKOUT2,
	KEY,
	STOMP,
	SHINE,
	CRAZYRUN,
	FLAME,
	SUPERJUMP,
	SPIKEHURT,
	HURTSTARS,
	BOSSHIT,
	PIZZABLOCKDEAD_SMALL,
	PIZZABLOCKDEAD_BIG,
	LAST,
}
global.particlesMap = ds_map_create()

global.particles = part_system_create();
global.particleEmitter = part_emitter_create(global.particles)
part_system_depth(global.particles, 5);

global.particlesFront = part_system_create();
global.particleEmitterFront = part_emitter_create(global.particlesFront)
part_system_depth(global.particlesFront, -20);

var _particles = [
	[PARTICLE.LANDCLOUD, spr_landcloud],
	[PARTICLE.HIGHJUMP, spr_highjumpcloud2],
	[PARTICLE.POOFEFFECT, spr_genericpoofeffect],
	[PARTICLE.CLOUDEFFECT, spr_cloudeffect, 0.6],
	[PARTICLE.BANG, spr_bangeffect, 0.4],
	[PARTICLE.PARRY, spr_parryeffect],
	[PARTICLE.TOWERBLOCKSMOKE, spr_towerblocksmoke],
	[PARTICLE.PILEDRIVER, spr_piledrivereffect],
	[PARTICLE.JUMPDUST, spr_jumpdust],
	[PARTICLE.DASHCLOUD, spr_dashcloud, 0.4],
	[PARTICLE.SUPERDASHCLOUD, spr_superdashcloud, 0.4],
	[PARTICLE.SUPERTAUNT1, spr_supertaunteffect1],
	[PARTICLE.SUPERTAUNT2, spr_supertaunteffect2],
	[PARTICLE.SUPERTAUNT3, spr_supertaunteffect3],
	[PARTICLE.SUPERTAUNT4, spr_supertaunteffect4],
	[PARTICLE.SUPERTAUNT5, spr_supertaunteffect5],
	[PARTICLE.BREAKDANCE_NOTE, spr_breakdancenotes, 0],
	[PARTICLE.TINYTAUNT, spr_tinytaunt],
	[PARTICLE.GROUNDPOUNDEFFECT, spr_groundpoundeffect],
	[PARTICLE.EXPLOSION, spr_bombexplosion, 0.4],
	[PARTICLE.BLACKOUT1, spr_bossfight_blackoutpunch1, 0.3],
	[PARTICLE.BLACKOUT2, spr_bossfight_blackoutpunch2, 0.3],
	[PARTICLE.KEY, spr_keyparticles, 0.35],
	[PARTICLE.STOMP, spr_stompeffect],
	[PARTICLE.SHINE, spr_shineeffect, 0.4],
	[PARTICLE.CRAZYRUN, spr_crazyrunothereffect, 0.5],
	[PARTICLE.FLAME, spr_flamecloud, 0.4],
	[PARTICLE.SUPERJUMP, spr_explosioneffect, 0.5],
	[PARTICLE.DASHCLOUD2, spr_dashcloud2, 0.4],
	[PARTICLE.SPIKEHURT, spr_spikehurteffect, 0.5],
	[PARTICLE.HURTSTARS, spr_slapstar, 0],	
	[PARTICLE.BOSSHIT, spr_bosshiteffect, 0.4],	
	[PARTICLE.PIZZABLOCKDEAD_SMALL, spr_smallPizzablock_dead],
	[PARTICLE.PIZZABLOCKDEAD_BIG, spr_bigpizzablockdead]
]
for (var i = 0; i < array_length(_particles); i++) {
	var _type = _particles[i][0]
	var _sprite = _particles[i][1]
	var _speed = 0.35
	if array_length(_particles[i]) > 2
		_speed =  _particles[i][2]
	var _ptype1 = part_type_create();
	
	switch _type {
		case PARTICLE.HURTSTARS:
			part_type_sprite(_ptype1, _sprite, false, true, true)
			part_type_speed(_ptype1, 3, 8, 0, 0)
			part_type_direction(_ptype1, 0, 360, 0, 0)
			part_type_life(_ptype1, 30, 30)
			break;		
		case PARTICLE.BREAKDANCE_NOTE:
			part_type_sprite(_ptype1, _sprite, false, true, true)
			part_type_alpha2(_ptype1, 1, 0)
			part_type_speed(_ptype1, 1, 1, 0, 0)
			part_type_direction(_ptype1, 90, 90, 0, 0)
			part_type_life(_ptype1, 100, 100)
			break;
		default:
			part_type_sprite(_ptype1, _sprite, true, true, false)
			part_type_speed(_ptype1, 0, 0, 0, 0)
		    var t = sprite_get_number(_sprite) / _speed;
		    part_type_life(_ptype1, t, t);		
			break;	
	}
	ds_map_set(global.particlesMap, _type, _ptype1)		
}
function create_particle(_x, _y, _type, _xscale = 1) {
	part_type_scale( global.particlesMap[? _type], _xscale, 1)
	part_emitter_region(global.particles, global.particleEmitter, _x, _x, _y, _y, ps_shape_rectangle, ps_distr_linear)
	part_emitter_burst(global.particles, global.particleEmitter, global.particlesMap[? _type], 1)
}
function create_particle_ranged(_x, _y, _type, _range_x, _range_y = _range_x) {
	part_emitter_region(global.particles, global.particleEmitter, _x - (_range_x * 0.5), _x + (_range_x * 0.5), _y - (_range_y * 0.5), _y + (_range_y * 0.5), ps_shape_rectangle, ps_distr_linear)
	part_emitter_burst(global.particles, global.particleEmitter, global.particlesMap[? _type], 1)
}
function create_particle_front(_x, _y, _type, _xscale = 1, _yscale = 1, _angle = 0) {
	part_type_scale( global.particlesMap[? _type], _xscale, _yscale)
	part_type_orientation( global.particlesMap[? _type], _angle, _angle, 0, 0, false)
	part_emitter_region(global.particlesFront, global.particleEmitterFront, _x, _x, _y, _y, ps_shape_rectangle, ps_distr_linear)
	part_emitter_burst(global.particlesFront, global.particleEmitterFront, global.particlesMap[? _type], 1)
}
function create_particle_front_ranged(_x, _y, _type, _range_x, _range_y = _range_x) {
	part_emitter_region(global.particlesFront, global.particleEmitterFront, _x - (_range_x * 0.5), _x + (_range_x * 0.5), _y - (_range_y * 0.5), _y + (_range_y * 0.5), ps_shape_rectangle, ps_distr_linear)
	part_emitter_burst(global.particlesFront, global.particleEmitterFront, global.particlesMap[? _type], 1)
}