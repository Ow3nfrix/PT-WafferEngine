if place_meeting(x + 1, y, obj_solid)
	draw_sprite(spr_32x32cutoff, ix[0], x + 16, y + 16)
if place_meeting(x - 1, y, obj_solid)
	draw_sprite_ext(spr_32x32cutoff, ix[1], x + 16, y + 16, 1, 1, 180, c_white, 1)
if place_meeting(x, y + 1, obj_solid)
	draw_sprite_ext(spr_32x32cutoff, ix[2], x + 16, y + 16, 1, 1, 270, c_white, 1)
if place_meeting(x, y - 1, obj_solid)
	draw_sprite_ext(spr_32x32cutoff, ix[3], x + 16, y + 16, 1, 1, 90, c_white, 1)


