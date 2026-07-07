// Posicoes dos botoes (devem espelhar o Draw_64)
var _cx = display_get_gui_width()  / 2;
var _cy = display_get_gui_height() / 2;
var _bw = 240;
var _bh = 50;
var _gap = 16;

var _bx_esq = _cx - _bw - (_gap / 2);
var _bx_dir = _cx + (_gap / 2);
var _by_top = _cy - 10;
var _by_bot = _cy + _bh + _gap - 10;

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

// Teclado: 1, 2, 3, 4
if (keyboard_check_pressed(ord("1"))) _escolha = 0;
if (keyboard_check_pressed(ord("2"))) _escolha = 1;
if (keyboard_check_pressed(ord("3"))) _escolha = 2;
if (keyboard_check_pressed(ord("4"))) _escolha = 3;

// Mouse: clique sobre um botao
if (mouse_check_button_pressed(mb_left) && opcao_hover != -1) {
    _escolha = opcao_hover;
}

if (_escolha != -1) {
    if (_escolha == alternativa_correta) {
        if (instance_exists(bau_ref)) {
            bau_ref.aberto = true;
        }
        if (instance_exists(obj_player)) {
            obj_player.pontuacao += 10;
            obj_player.bloqueado = false;
        }
        global.pontuacao += 10;
        global.baus_abertos++;
        instance_destroy();
    } else {
        feedback = "errado";
        feedback_timer = 90;
        if (instance_exists(bau_ref)) {
            bau_ref.gerar_questao();
            questao_texto = bau_ref.questao_texto;
            questao_resposta = bau_ref.questao_resposta;
            alternativas = bau_ref.alternativas;
            alternativa_correta = bau_ref.alternativa_correta;
        }
    }
}

if (keyboard_check_pressed(vk_escape)) {
    if (instance_exists(obj_player)) {
        obj_player.bloqueado = false;
    }
    instance_destroy();
}
