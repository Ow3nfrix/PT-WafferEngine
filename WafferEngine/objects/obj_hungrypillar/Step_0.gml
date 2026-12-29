var player = obj_player.id;
if (player.x > (x - 400) && player.x < (x + 400) && player.y > (y - 300) && player.y < (y + 300))
&&  (player.states.state == player.mach3State || player.sprite_index == player.spr.swingding) {
    sprite_index = spr_hungrypillar_angry;
}
else
{
    sprite_index = spr_hungrypillar;
}