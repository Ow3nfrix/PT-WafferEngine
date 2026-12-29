if expand {
	radius += 15;
	if radius > point_distance(0, 0, 960, 540)
		instance_destroy();
}
if !instance_exists(objectID)
	instance_destroy();
