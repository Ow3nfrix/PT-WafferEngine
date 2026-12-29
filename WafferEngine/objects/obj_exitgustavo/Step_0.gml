image_speed = 0.35;
depth = 20;
switch state {
	case -1:
		x = camera_get_view_x(view_camera[0]) - 100;
		y = camera_get_view_y(view_camera[0]) - 100;
		var dx = 350;
		var dy = 400;
		if global.escape.active && distance_to_pos(xstart, ystart, obj_player.x, obj_player.y, dx, dy) {
			state++;
			vsp = 20;
			x = xstart;
			y = camera_get_view_y(view_camera[0]) - 100;
			sprite_index = spr_fall;
		}
		break;
	case 0:
		y += vsp;
		if vsp < 20
			vsp += 0.5;
		with instance_place(x, y, par_enemy)
			instance_destroy();
		if (y >= ystart) {
			y = ystart;
			create_particle(x, bbox_bottom, PARTICLE.LANDCLOUD);
			state = 1;
			atLand()
			anim_set(spr_idle)
		}
		break;
}
visible = state != -1;
