var _rm = targetRoom
with other {
	if !instance_exists(obj_roomTrans) {		
		roomstartInfo = {
			type : "hallway_h",
			door : other.door,
			direction : sign(other.image_xscale),
		}
		with instance_create_depth(0, 0, -998, obj_roomTrans) 
			targetRoom = _rm
	}
}