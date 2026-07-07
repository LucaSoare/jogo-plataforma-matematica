var _cx = display_get_gui_width()  / 2;
var _cy = display_get_gui_height() / 2;
var _altura = 440;
var _y1 = _cy - _altura / 2;

var _bw = 240;
var _bh = 50;
var _gap = 16;

var _bx_esq = _cx - _bw - (_gap / 2);
var _bx_dir = _cx + (_gap / 2);
var _by_top = _y1 + 228;
var _by_bot = _by_top + _bh + _gap;

var _pos_x = [_bx_esq, _bx_dir, _bx_esq, _bx_dir];
var _pos_y = [_by_top, _by_top, _by_bot, _by_bot];

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

opcao_hover = -1;
for (var _i = 0; _i < 4; _i++) {
    if (_mx >= _pos_x[_i] && _mx <= _pos_x[_i] + _bw && _my >= _pos_y[_i] && _my <= _pos_y[_i] + _bh) {
        opcao_hover = _i;
    }
}

var _escolha = -1;
if (keyboard_check_pressed(ord("1"))) _escolha = 0;
if (keyboard_check_pressed(ord("2"))) _escolha = 1;
if (keyboard_check_pressed(ord("3"))) _escolha = 2;
if (keyboard_check_pressed(ord("4"))) _escolha = 3;
if (mouse_check_button_pressed(mb_left) && opcao_hover != -1) _escolha = opcao_hover;

if (_escolha != -1) {
    if (_escolha == alternativa_correta) {
        if (instance_exists(obj_player)) {
            obj_player.pontuacao += 25;
            obj_player.bloqueado = false;
        }
        global.pontuacao += 25;
        transicao_simples(proxima_room);
        instance_destroy();
    } else {
        feedback = "errado";
        feedback_timer = 90;
        gerar_questao_final();
    }
}
