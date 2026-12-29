switch (state) {
	case 0:
		y += vsp;
		if (vsp < 20) {
			vsp += grav;
		}
		if (y >= y_to) {
			if (touchedground) {
				fmod_play_quick3D("event:/SFX/player/groundpound/hit");
				y = y_to;
				state = 1;
				smallCamShake
				create_particle(x, bbox_bottom, PARTICLE.GROUNDPOUNDEFFECT)
			} else {
				fmod_play_quick3D("event:/SFX/player/groundpound/hit");
				vsp = -8;
				touchedground = true;
				y = y_to;
				smallCamShake
				create_particle(x, bbox_bottom, PARTICLE.HIGHJUMP)
			}
		}
		break;
	case 2:

		break;
}
