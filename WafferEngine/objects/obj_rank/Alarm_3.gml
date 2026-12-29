if text_pos >= array_length(text) {
	alarm[0] = 150;
	exit;
}
shake_cam(2, 0.5)
fmod_play_quick3D("event:/SFX/enemy/killingblow", room_width / 2, room_height / 2);
text[text_pos][0] = true;
text_pos++;
alarm[3] = 40;

