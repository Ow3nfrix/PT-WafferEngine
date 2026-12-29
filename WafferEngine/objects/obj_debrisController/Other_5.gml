if ds_list_empty(global.debrisList)
	exit;
for (var i = 0; i < ds_list_size(global.debrisList); i++) {
	var q = ds_list_find_value(global.debrisList, i);
	q = undefined
	ds_list_delete(global.debrisList, i)
	i--
	continue;
}