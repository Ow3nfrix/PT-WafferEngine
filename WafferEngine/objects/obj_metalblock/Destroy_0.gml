create_particle(x + (sprite_width * 0.5), y + (sprite_height * 0.5), PARTICLE.BANG)
repeat 6 {
	with create_debris(x + irandom(sprite_width), y + irandom(sprite_height), spr_metalblockdebris) {
        hsp = random_range(-5, 5);
        vsp = random_range(-10, 10);	
	}
}
fmod_play_quick3D("event:/SFX/misc/destroymetal", x + 32, y + 32)
addToSaveroom()
bigCamShake
