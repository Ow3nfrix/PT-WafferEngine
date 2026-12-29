if canEnter() {
	if uparrowID == noone 
		uparrowID = scr_create_uparrowhitbox();
} else if instance_exists(uparrowID) {
	instance_destroy(uparrowID);
	uparrowID = noone
}

if room != treasureroom {
	with instance_place(x, y, par_doorpoint)
		 other.targetDoor = object_index
} else {
	targetRoom = global.roombeforetreasure
}