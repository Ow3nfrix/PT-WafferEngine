for (var i = 0; i < ds_list_size(global.afterimages); i++) {
	with global.afterimages[| i]{
		if update() {
			ds_list_delete(global.afterimages, i)
			i--
			continue;
		}
	}
}