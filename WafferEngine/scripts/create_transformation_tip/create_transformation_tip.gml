function create_transformation_tip(arg0, _saveentry = -4) {
    if (_saveentry != -4 && savefile_read("tip_" + _saveentry, false))
        exit;
    instance_destroy(obj_transfotip);
    var b = -4;
    with (instance_create_depth(0, 0, -499, obj_transfotip)) {
        text = new dynamicTextElement(arg0, global.creditsfont);
		if _saveentry != -4
		   savefile_write("tip_" + _saveentry, false)
		return id;
    }
}
