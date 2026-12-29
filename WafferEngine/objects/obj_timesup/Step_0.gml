if !grounded {
	image_speed = 0;
} else {
	if animationEnd() {
		image_speed = 0
		image_index = image_number - 1
	} else {
		image_speed = 0.35;
	}
}
collision_update()