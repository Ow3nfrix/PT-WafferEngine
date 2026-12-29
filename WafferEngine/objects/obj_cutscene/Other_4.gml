if waitingForRoomstart {
	if currentScene() {
		if array_length(queue) > 0 {
			currentScene = array_pop(queue)
		} else {
			instance_destroy()	
		}
	}
	waitingForRoomstart = false
}