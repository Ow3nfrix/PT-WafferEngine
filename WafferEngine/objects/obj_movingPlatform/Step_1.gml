switch state {
	case 0:
		if movespeed != mainMovespeed
			movespeed = min(movespeed + movespeedAccel, mainMovespeed)
		var _trigger = instance_place(x, y, obj_movingPlatformTrigger)
		if instance_exists(_trigger) && (!instance_exists(triggerID) || _trigger.id != triggerID.id) {
			state++
			triggerID = _trigger
		}
		break;
	case 1:
		if movespeed != 0
			movespeed = max(movespeed - movespeedDeccel, 0)
		if movespeed == 0 {
			state = 0
			angle = getTriggerAngle(triggerID)
		}
		break;
}
x += lengthdir_x(movespeed, angle)
y += lengthdir_y(movespeed, angle)
