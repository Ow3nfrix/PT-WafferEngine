for (var i = 0; i < array_length(tasks); i++) {
	if tasks[i].func() {
		array_delete(tasks, i, 1)
		i--
		continue;
	}
}
if !waitingForRoomstart {
	if currentScene() {
		if array_length(queue) > 0 {
			currentScene = array_pop(queue)
		} else {
			instance_destroy()	
		}
		
	}
}