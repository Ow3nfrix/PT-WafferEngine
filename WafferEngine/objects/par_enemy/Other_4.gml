if !ds_list_find_index(global.escaperoom, id) && escape {
	with instance_create_depth(x, y, depth + 2, obj_escapespawn)
		baddieID = other.id;
	instance_deactivate_object(id);
}