var r = -1;
collectiblelist = ds_list_create();
with instance_nearest(obj_secretportal.x, obj_secretportal.y, obj_bigcollect) {
	visible = false;
	pizzasona = true
	value = 150;
	with instance_create_depth(x, y - 42, 0, obj_pizzasonacollect)
		collectID = other.id;
}
