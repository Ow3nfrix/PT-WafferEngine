queue = []
tasks = []
unique = false
currentScene = noone
waitingForRoomstart = false
add_scene = function(_func) {
	array_insert(queue, 0, method(id, _func))
}
draw = noone
canPause = false