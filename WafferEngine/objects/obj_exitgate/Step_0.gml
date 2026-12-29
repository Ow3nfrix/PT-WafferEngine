if global.escape.active {
	image_index = 0;
	if (uparrowID == noone)
		uparrowID = scr_create_uparrowhitbox();
} else if instance_exists(uparrowID) {
	image_index = 1;	
	instance_destroy(uparrowID);
	uparrowID = noone;
}