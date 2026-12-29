draw_set_props(1, 1, global.bigfont, c_white, 1)
var _revert = lang_replace_values("options_video_revert", timer)
var _midW = 960 / 2;
var _midH = 540 / 2;
draw_text(_midW, _midH - 70, lang_get("options_confirm"));
draw_text(_midW, _midH - 30, _revert);
var c1 = (select == 0) ? c_white : c_gray;
var c2 = (select == 1) ? c_white : c_gray;
draw_text_color(_midW - 100, _midH + 30, lang_get("options_yes"), c1, c1, c1, c1, 1);
draw_text_color(_midW + 100, _midH + 30, lang_get("options_no"), c2, c2, c2, c2, 1);
