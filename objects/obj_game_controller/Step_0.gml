if (keyboard_check_pressed(vk_escape)) {
    room_goto(rm_welcome);
}

if (m_bg_el != -1) {
    var _scroll = 0.1;
    var _x = layer_sprite_get_x(m_bg_el) - _scroll;
    if (_x < -(sprite_get_width(m_bg_spr) - room_width)) _x = 0;
    layer_sprite_x(m_bg_el, _x);
}

switch (state) {

    case GameState.START:
        timer                = 180;
        var _cd              = instance_create_layer(400, 300, "Instances", obj_countdown);
        _cd.m_frameCountdown = timer;
        ball_inst            = noone;
        state                = GameState.PRE_SERVE;
        break;

    case GameState.PRE_SERVE:
        timer--;
        if (timer <= 0) {
            ball_inst               = instance_create_layer(0, 0, "Ball", obj_ball);
            ball_inst.image_xscale  = 0.06;
            ball_inst.image_yscale  = 0.06;
            state                   = who_serves;
            if (who_serves == GameState.COMPUTER_SERVING) {
                timer = 60;
            }
        }
        break;

    case GameState.PLAYER_SERVING: {
        var _bat     = obj_bat_player;
        var _lmargin = ball_inst.x - ball_inst.bbox_left;
        ball_inst.x  = _bat.bbox_right + 1 + _lmargin;
        ball_inst.y  = _bat.y;
        if (keyboard_check_pressed(vk_space)) {
            ball_inst.vx = 6;
            ball_inst.vy = choose(-3, -2, 2, 3);
            state        = GameState.BALL_IN_FLIGHT;
        }
        break;
    }

    case GameState.COMPUTER_SERVING: {
        var _bat     = obj_bat_computer;
        var _rmargin = ball_inst.bbox_right - ball_inst.x;
        ball_inst.x  = _bat.bbox_left - 1 - _rmargin;
        ball_inst.y  = _bat.y;
        timer--;
        if (timer <= 0) {
            ball_inst.vx = -6;
            ball_inst.vy = choose(-3, -2, 2, 3);
            state        = GameState.BALL_IN_FLIGHT;
        }
        break;
    }

    case GameState.BALL_IN_FLIGHT:
        if (ball_inst.bbox_right < obj_bat_player.bbox_left) {
            score_computer++;
            lives_player = max(0, lives_player - 1);
            who_serves   = GameState.COMPUTER_SERVING;
            instance_destroy(ball_inst);
            ball_inst = noone;
            state     = GameState.BALL_LOST;
        }
        else if (ball_inst.bbox_left > obj_bat_computer.bbox_right) {
            score_player++;
            lives_computer = max(0, lives_computer - 1);
            who_serves     = GameState.PLAYER_SERVING;
            instance_destroy(ball_inst);
            ball_inst = noone;
            state     = GameState.BALL_LOST;
        }
        break;

    case GameState.BALL_LOST:
        if (lives_player == 0 || lives_computer == 0) {
            timer = 180;
            state = GameState.GAME_OVER;
        } else {
            timer = 120;
            state = GameState.START;
        }
        break;

    case GameState.GAME_OVER:
        timer--;
        if (timer <= 0) {
            room_goto(lives_player == 0 ? rm_lose : rm_win);
        }
        break;
}
