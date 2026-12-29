depth = 5
carryArray = []
movespeed = mainMovespeed
triggerID = noone
angle = 0
state = 0
getTriggerAngle = function(_instance) {
	if !instance_exists(_instance)
		return 0;
	with _instance.id {
		var _angle_output = _instance.image_angle
		if sign(image_xscale) == -1
			_angle_output += 180
		return _angle_output;		
	}
}
triggerID = instance_place(x, y, obj_movingPlatformTrigger)
angle = getTriggerAngle(triggerID)