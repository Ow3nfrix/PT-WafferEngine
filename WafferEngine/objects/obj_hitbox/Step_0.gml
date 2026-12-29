if !instance_exists(owner) {
	instance_destroy()
	exit;
}
visible = global.showcollisions
x = owner.x
y = owner.y
image_alpha = 0.1
image_xscale = getXscale()
if !condition()
	exit;
image_alpha = 1
for (var i = 0; i < array_length(targets); i++) {
	if !place_meeting(x, y, targets[i][0])
		continue;
	var _inst = instance_place(x, y, targets[i][0])
	if _inst.object_index == object_index
		_inst = _inst.owner
	targets[i][1] = method(owner, targets[i][1])
	targets[i][1](_inst)
}