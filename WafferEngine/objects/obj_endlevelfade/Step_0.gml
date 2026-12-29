var accel = 2;
with obj_player {
	if room == rank_room {
		var tx = CX + (960 / 2);
		var ty = CY + (540 / 2);
		var dir = point_direction(x, y, tx, ty);
		var lx = lengthdir_x(accel, dir);
		var ly = lengthdir_y(accel, dir);
		x = approach(x, tx, abs(lx));
		y = approach(y, ty, abs(ly));
	}
}
if fadealpha > 1 {
	fadein = true;
	if room != rank_room
		room = rank_room;
}
if fadein == false
	fadealpha += 0.1;
else if fadein == true
	fadealpha -= 0.1;