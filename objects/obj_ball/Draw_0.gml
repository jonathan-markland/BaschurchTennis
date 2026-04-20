for (var _i = 0; _i < m_trail_len; _i++) {
    var _alpha = (_i / m_trail_len) * 0.5;
    var _idx   = (m_trail_idx + _i) % m_trail_len;
    draw_sprite_ext(sprite_index, image_index,
                    m_trail_x[_idx], m_trail_y[_idx],
                    image_xscale, image_yscale, image_angle,
                    c_white, _alpha);
}

draw_self();
