if animationEnd() {
	image_index = image_number - 1
	image_speed = 0;
}


if (brown) {
	brownfade = approach(brownfade, 1, 0.07);
	switch toppin_state {
		case 0:
			if brownfade < 1
				break;
			var spd = 20;
			var yy = 540 - 62;
			toppin_y[toppin_index] -= spd;
			toppin_yscale[toppin_index] = 1.2;
			if (toppin_y[toppin_index] <= yy) {
				if (toppin[toppin_index] == 1) {
					createmoney[toppin_index] = true;
					if toppinvisible
						fmod_play_quick("event:/SFX/ui/combokashing")
				}
				if toppinvisible
					fmod_play_quick("event:/SFX/misc/toppingot")
				toppin_y[toppin_index] = yy;
				toppin_state = 1;
				brown = true;
			}
			break;
		case 1:
			toppin_yscale[toppin_index] = approach(toppin_yscale[toppin_index], 1, 0.1);
			if (toppin_yscale[toppin_index] == 1)
			{
				toppin_index++;
				if (toppin_index >= array_length(toppin))
				{
					toppin_state = -1;
					alarm[3] = 40;
				}
				else
				{
					toppin_state = 0;
				}
			}
			break;
	}
}