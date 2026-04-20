if (obj_game_controller.state != GameState.BALL_IN_FLIGHT) exit;

x += vx;
y += vy;

m_trail_x[m_trail_idx] = x;
m_trail_y[m_trail_idx] = y;
m_trail_idx = (m_trail_idx + 1) % m_trail_len;

if (bbox_bottom >= m_area_bottom) {
    y  -= (bbox_bottom - m_area_bottom);
    vy  = -vy;
}

if (bbox_top <= m_area_top) {
    y  += (m_area_top - bbox_top);
    vy  = -vy;
}

if (place_meeting(x, y, obj_bat_player))
{
    if (!already_intersecting_bat)
        HandleBatIntersection(+1, obj_bat_player.bbox_right - bbox_left);

    already_intersecting_bat = true;
}
else if (place_meeting(x, y, obj_bat_computer))
{
    if (!already_intersecting_bat)
        HandleBatIntersection(-1, bbox_right - obj_bat_computer.bbox_left);

    already_intersecting_bat = true;
}
else already_intersecting_bat = false;
