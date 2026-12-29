create_debris(x + 32, y - 32 + 32, spr_cagedebris).image_index = 0
create_debris(x + 32, y + 32 + 32, spr_cagedebris).image_index = 1
create_debris(x - 10 + 32, y, spr_cagedebris).image_index = 2
create_debris(x + 32, y + 32, spr_cagedebris).image_index = 3
create_debris(x + 10 + 32, y + 32, spr_cagedebris).image_index = 4
addToSaveroom()
instance_destroy()
follower_add(x + 32, y + 13, "toppin" + toppin)
fmod_play_quick("event:/SFX/misc/toppincollect")
global.points += 1000
global.combo.time = 60
var _bit = noone
switch toppin {
	case "shroom": _bit = TOPPINS.A break;
	case "cheese": _bit = TOPPINS.B break;
	case "tomato": _bit = TOPPINS.C break;
	case "sausage": _bit = TOPPINS.D break;
	case "pineapple": _bit = TOPPINS.E break;
}
if _bit != noone
	global.toppins = add_bit(global.toppins, _bit)