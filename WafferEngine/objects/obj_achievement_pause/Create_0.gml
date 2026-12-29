achievements = array_create(0);
ach_select = 0
scroll = 0
switch global.currentLevel {
	default:
		achievements = []
		break;
	case "testlevel":
		achievements = ["ach_testlevel1", "ach_testlevel2"]
		break;
}
