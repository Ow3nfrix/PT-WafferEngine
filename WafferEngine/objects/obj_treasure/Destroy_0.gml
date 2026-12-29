var _old_collect = global.points
global.points += 3000;
global.combo.time = 60;
with instance_create_depth(x + 16, y, -100, obj_smallnumber)
	number = string(global.points - _old_collect)
if instance_exists(effectid)
	instance_destroy(effectid)
addToSaveroom()