function attachHitbox(_mask, _func) {
	if !sprite_exists(_mask)
		return noone;
	with instance_create_depth(x, y, depth - 1, obj_hitbox) {
		owner = other.id
		sprite_index = _mask
		mask_index = _mask
		condition = method(owner, _func)
		return id;
	}
}