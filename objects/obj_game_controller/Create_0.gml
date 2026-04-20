enum GameState {
    START,
    PRE_SERVE,
    PLAYER_SERVING,
    COMPUTER_SERVING,
    BALL_IN_FLIGHT,
    BALL_LOST,
    GAME_OVER,
}

state      = GameState.START;
who_serves = GameState.PLAYER_SERVING;
ball_inst  = noone;

score_player   = 0;
score_computer = 0;

lives_player   = 5;
lives_computer = 5;

scr_draw_number_module_init();

if (!variable_global_exists("bg_index")) {
    global.bg_index = irandom_range(1, 3);
} else {
    global.bg_index = (global.bg_index % 3) + 1;
}

var _bg_sprites = [spr_background1, spr_background2, spr_background3];
m_bg_spr = _bg_sprites[global.bg_index - 1];

m_bg_el = -1;
var _els = layer_get_all_elements(layer_get_id("Floor"));
for (var _i = 0; _i < array_length(_els); _i++) {
    if (layer_get_element_type(_els[_i]) == layerelementtype_sprite) {
        if (layer_sprite_get_sprite(_els[_i]) == spr_background1) {
            m_bg_el = _els[_i];
            break;
        }
    }
}

if (m_bg_el != -1) {
    layer_sprite_change(m_bg_el, m_bg_spr);
}
