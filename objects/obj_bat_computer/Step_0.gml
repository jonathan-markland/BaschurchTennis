var _layer    = layer_get_id("BouncingArea");
var _elements = layer_get_all_elements(_layer);
var _el       = _elements[0];
var _spr      = layer_sprite_get_sprite(_el);
var _ey       = layer_sprite_get_y(_el);
var _eys      = layer_sprite_get_yscale(_el);

var _area_top    = _ey;
var _area_bottom = _ey + sprite_get_height(_spr) * _eys;
var _area_centre = (_area_top + _area_bottom) / 2;

var _max_speed = 4;

var _target_y = (obj_game_controller.state == GameState.BALL_IN_FLIGHT && obj_ball.vx > 0)
              ? obj_ball.y
              : _area_centre;

var _diff = _target_y - y;
y += clamp(_diff, -_max_speed, _max_speed);

if (bbox_top    < _area_top)    y += (_area_top    - bbox_top);
if (bbox_bottom > _area_bottom) y -= (bbox_bottom  - _area_bottom);
