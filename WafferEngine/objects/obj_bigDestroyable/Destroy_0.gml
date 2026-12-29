create_particle(x + (sprite_width * 0.5), y + (sprite_height * 0.5), PARTICLE.TOWERBLOCKSMOKE)
repeat 4 
	create_debris(bbox_left + irandom(bbox_right - bbox_left), bbox_top + irandom(bbox_bottom - bbox_top), spr_towerblockdebris)
addToSaveroom()
fmod_play_multiple("event:/SFX/misc/destroyblock", x + 32, y + 32)