collision = place_meeting(x, y, obj_player);
alpha = approach(alpha, real(collision), 0.1);

var d = distance_to_object(obj_player);
with (obj_achievementviewer) {
	if (id != other.id && collision && distance_to_object(obj_player) <= d)
		other.collision = false;
}