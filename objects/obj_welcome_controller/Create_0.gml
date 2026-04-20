var _layer = layer_get_id("layer_background");
var _elements = layer_get_all_elements(_layer);
bg_element = _elements[0];

var _scale = 600 / sprite_get_height(spr_background3);
layer_sprite_xscale(bg_element, _scale);
layer_sprite_yscale(bg_element, _scale);

pan_max   = sprite_get_width(spr_background3) * _scale - 800;
pan_x     = 0;
pan_speed = 0.25;