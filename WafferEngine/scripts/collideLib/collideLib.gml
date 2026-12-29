function destroy_blocks(_xoff, _yoff, _obj = obj_destroyable) { 
	if !place_meeting(x + _xoff, y + _yoff, _obj)
		return false;
	static collisionList = ds_list_create()
	var found = 0
	var num = instance_place_list(x + _xoff, y + _yoff, _obj, collisionList, false)
	for (var i = 0; i < num; i++) {
		var _instance = collisionList[| i]
		if instance_exists(_instance) {
			instance_destroy(_instance)
			found++
		}
	}
	ds_list_clear(collisionList)
	return found
}
