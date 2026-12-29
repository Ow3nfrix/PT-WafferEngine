index += 0.35;
if x != obj_player.x
	image_xscale = sign(obj_player.x - x);

switch state {
	case 0:
		sprite_index = idlespr;
		if !instance_exists(collectID) {
			state++;
			sprite_index = throwspr;
			image_index = 0;
			showtext = true;
			alarm[0] = 50;
		}
		break;
	case 1:
		if animationEnd()
			image_index = image_number - 1;
		if floor(image_index) >= 3 {
			if onebyoneID == noone {
				global.points -= 150;
				onebyoneID = instance_create_depth(x, y - 30, 0, obj_pizzasona_points);
			} else if !instance_exists(onebyoneID) {
				state++
				sprite_index = transitionspr;
				image_index = 0;
			}
		}
		break;
	case 2:
		if animationEnd() {
			state++;
			sprite_index = idlespr;
			movespeed = 4;
			showtext = false;
			scr_ghostcollectible(true);
		}
		break;
	case 3:
		movespeed += 0.25;
		y -= movespeed;
		if (y < -500)
			instance_destroy();
		break;
}
