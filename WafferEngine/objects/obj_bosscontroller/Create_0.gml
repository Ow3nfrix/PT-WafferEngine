bossID = noone
state = 0
hp_effects = []
playerhits = 0
finisheralpha = 0
depth = 0

victory_buffer = 0
hp_struct = function(_maxhp, _rows) {
	return {
		queue : ds_list_create(),
		effect_queue : ds_list_create(),
		pickupQueue : [],
		
		image_index : 0,
	
		hp : 0, prevhp : 0, realhp : 0, hpbuffer : 0, maxhp : _maxhp,
		xpadding : 44, ypadding : 42,
	
		poofs : [], debris : [],
		rows :  _rows,
		
		update : function() {
			hpbuffer = max(hpbuffer - 1, 0)
			if floor(prevhp) != floor(realhp) && hpbuffer == 0 {
				if (prevhp > realhp) {		
					ds_list_add(queue, hp)
					prevhp--
					hp--;
					if instance_exists(ID) {
						if object_get_parent(ID.object_index) == par_boss {
							other.playerhits++
							if other.playerhits >= 3 {
								other.playerhits = 0
								instance_create_depth(obj_player.x, -15, 0, obj_hppickup)
							}	
							
						}
					}
				} else {
					ds_list_add(effect_queue, hp)
					hpbuffer = 10;
					prevhp++
					hp++;
				}
			}	
		}
	}
}
draw_health = function(_hp_struct, _spr, xx, yy, _palspr = noone, _palindex = noone, _paltexture = noone) {
	
	with _hp_struct {
		var _is_player = false
		with ID
			_is_player = object_index == obj_player
		image_index += 0.35
		image_index %= sprite_get_number(_spr)
		var i = 0 
		var _xstart = xx
		while i < maxhp {
			
			var _list_index = ds_list_find_index(queue, i + 1)
			if _list_index != -1 {
				if other.state == 1 && _is_player {
					array_push(other.hp_effects, {
						x : xx,
						y : yy,
						xto : obj_player.x,
						yto : obj_player.y,
						hp : -1,
						spd : 16,
					})	
				} else {
					array_push(debris, {
						x : xx,
						y : yy,
						hsp: _is_player ? 8 :  -8,
						vsp: -6,
					})
				}
				ds_list_delete(queue, _list_index)
			}
			_list_index = ds_list_find_index(effect_queue,  i + 1)
			if _list_index != -1 {
				array_push(poofs, {
					x : xx,
					y : yy,
					ix : 0,
				})
				ds_list_delete(effect_queue, _list_index)
			}
			if _is_player {
				for (var j = 0; j < array_length(pickupQueue); j++) {
					if pickupQueue[j].hp == i + 1 {
						array_push(other.hp_effects, {
							x : pickupQueue[j].x,
							y : pickupQueue[j].y,
							xto : xx,
							yto : yy,
							hp : i + 1,
							spd : other.state == 1 ? 16 : 10,
						})
						array_delete(pickupQueue, j, 1)
						j--
						continue;
					}
				}
			}
			var c = i + 1 > hp ? c_black : c_white
			if sprite_exists(_paltexture)
				draw_pattern(_palspr, 1, _palindex, _paltexture, 0, _spr, image_index, xx, yy, 1, 1, 0, c, 1)
			if sprite_exists(_palspr)
				pal_swap_set(_palspr, _palindex, false);
			draw_sprite_ext(_spr, image_index, xx, yy, 1, 1, 0, c, 1);
			pal_swap_reset()
			xx += xpadding
			if i == rows - 1 {
				yy += ypadding
				xx = _xstart
			}
			i++
		}
		var _realhp = realhp
		var _self = self
		with other {
			if !_is_player
				continue;
			for (var i = 0; i < array_length(hp_effects); i++) {
				with hp_effects[i] {
					var _dir = point_direction(x, y, xto, yto);
					hsp = lengthdir_x(spd, _dir);
					vsp = lengthdir_y(spd, _dir);
					x = approach(x, xto, abs(hsp));
					y = approach(y, yto, abs(vsp));
					if global.hp < hp {
						array_push(_self.debris, {
							x : self.x,
							y : self.y,
							hsp: 8,
							vsp: -6,
						})	
						array_delete(other.hp_effects, i, 1)
						i--
						continue;
					}
					
					if sprite_exists(_paltexture)
						draw_pattern(_palspr, 1, _palindex, _paltexture, 0, _spr, 0, x, y, 1, 1, 0, c_white, 1)
					if sprite_exists(_palspr)
						pal_swap_set(_palspr, _palindex, false);
					draw_sprite_ext(_spr, 0, x, y, 1, 1, 0, c_white, 1);
					pal_swap_reset()
					
					if (abs(x - xto) <= 18 && abs(y - yto) <= 18) {
						x = xto
						y = yto
						if x == obj_player.x && y == obj_player.y && other.state == 1
							fmod_play_quick("event:/SFX/boss/hppickup")
						array_delete(other.hp_effects, i, 1)
						i--
						continue;
							
					}
				}
			}
		}

		for (i = 0; i < array_length(poofs); i++) {
			with poofs[i] {
				ix += 0.4
				draw_sprite_ext(spr_genericpoofeffect, ix, x, y, 1, 1, 0, c_white, 1);
				if animationEnd(ix, 0.4, spr_genericpoofeffect) {
					array_delete(other.poofs, i, 1)
					i--
					continue
				}
			}
		}
		
		for (i = 0; i < array_length(debris); i++) {
			with debris[i] {
				if vsp < 20
					vsp += 0.5
				y += vsp
				x += hsp
				if sprite_exists(_paltexture)
					draw_pattern(_palspr, 1, _palindex, _paltexture, 0, _spr, other.image_index, x, y, 1, 1, 0, c_white, 1)
				if sprite_exists(_palspr)
					pal_swap_set(_palspr, _palindex, false);
				draw_sprite_ext(_spr, other.image_index, x, y, 1, 1, 0, c_white, 1);
				pal_swap_reset()
				if y > 540 {
					array_delete(other.debris, i, 1)
					i--
					continue
				}
			}
		}	
		
	}
	


}