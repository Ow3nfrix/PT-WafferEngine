function cutscene_create(_cs, _info = {}) {
	with instance_create_depth(0, 0, -990, obj_cutscene) {
		scr = method(id, _cs)
		variables = _info
		scr()
		currentScene = array_pop(queue)
	}
}
function cutscene_exists() {
	if !instance_exists(obj_cutscene)
		return false;
	return obj_cutscene.canPause;
}
function cutsceneAddTask(_identifier, _func) {
	array_push(obj_cutscene.tasks, {
		identifier : _identifier,
		func : _func,
	})
}
function cutsceneRemoveTask(_identifier) {
	for (var i = 0; i < array_length(obj_cutscene.tasks); i++) {
		if obj_cutscene.tasks[i].identifier == _identifier {
			array_delete(obj_cutscene.tasks, i, 1)
			break;
		}
	}
}