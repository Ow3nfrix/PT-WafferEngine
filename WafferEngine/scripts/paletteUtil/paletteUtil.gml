function createPalette(_character, _name, _index, _pattern = noone) constructor {

	if !struct_exists(global.achievements, "palette_" + _name)
		new paletteUnlock(_character, _name)
	
	if !struct_exists(global.characterPalettes, _character)
		struct_set(global.characterPalettes, _character, [])
	character = _character
	name = _name
	index = _index
	pattern = _pattern
	unlocked = FORCE_UNLOCK_PALETTES ? true : false
	array_push(global.characterPalettes[$ _character], self);
	return self;
}
function getPalette(_character, _name) {
	for (var i = 0; i < array_length(global.characterPalettes[$ _character]); i++) {
		if global.characterPalettes[$ _character][i].name == _name	|| "palette_" + global.characterPalettes[$ _character][i].name == _name
			return global.characterPalettes[$ _character][i];
	}
	return noone;
}