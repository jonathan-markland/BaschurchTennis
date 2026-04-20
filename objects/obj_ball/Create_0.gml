vx = 0;
vy = 0;
already_intersecting_bat = false;
rally_count = 0;

m_trail_len = 10;
m_trail_x   = array_create(m_trail_len, -1000);
m_trail_y   = array_create(m_trail_len, -1000);
m_trail_idx = 0;

var _layer    = layer_get_id("BouncingArea");
var _elements = layer_get_all_elements(_layer);
var _el       = _elements[0];
var _spr      = layer_sprite_get_sprite(_el);
var _ey       = layer_sprite_get_y(_el);
var _eys      = layer_sprite_get_yscale(_el);

m_area_top    = _ey;
m_area_bottom = _ey + sprite_get_height(_spr) * _eys;

function BallIntersectsTopOrBottomTenPercentOfBat(_side_mult)
{
    var _bat  = (_side_mult == 1) ? obj_bat_player : obj_bat_computer;
    var _zone = (_bat.bbox_bottom - _bat.bbox_top) * 0.1;
    return (y < _bat.bbox_top + _zone) || (y > _bat.bbox_bottom - _zone);
}

function HandleBatIntersection(_side_mult, _adjust)
{
    if (BallIntersectsTopOrBottomTenPercentOfBat(_side_mult))
    {
        vx = vx / 2;
        vy = vy * 2;
    }
    else
    {
        vx  = -vx;
        x  += (_adjust + 1) * _side_mult;

        rally_count++;
        var _spd = min(abs(vx) + rally_count * 0.4, 15);
        vx = sign(vx) * _spd;
    }

    audio_play_sound(snd_bat_hit, 0, false);
}
