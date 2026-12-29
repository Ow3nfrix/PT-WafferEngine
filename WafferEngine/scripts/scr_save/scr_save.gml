function options_write(_entry, _value) { obj_save.options.write(_entry, _value) }
function options_save() { obj_save.options.save() }
function options_read(_entry, _Default) { return obj_save.options.read(_entry, _Default) }

function savefile_read(_entry, _Default) { return global.savefile.read(_entry, _Default) }
function savefile_write(_entry, _value) { global.savefile.write(_entry, _value) }
function savefile_save() {
	with global.savefile {
		info.time = global.filetime
		save()
	}
}
