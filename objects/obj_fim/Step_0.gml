timer++;

var _cx  = display_get_gui_width()  / 2;
var _bw  = 260;
var _bh  = 54;
var _b1y = 416; // _py(110) + 306
var _b2y = 494; // _py(110) + 384
var _mx  = device_mouse_x_to_gui(0);
var _my  = device_mouse_y_to_gui(0);

if (_mx >= _cx - _bw/2 && _mx <= _cx + _bw/2) {
    if (_my >= _b1y && _my <= _b1y + _bh) opcao = 0;
    if (_my >= _b2y && _my <= _b2y + _bh) opcao = 1;
}

if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) opcao = (opcao - 1 + 2) mod 2;
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) opcao = (opcao + 1)     mod 2;

var _sobre_botao = (_mx >= _cx - _bw/2 && _mx <= _cx + _bw/2)
                && ((_my >= _b1y && _my <= _b1y + _bh)
                ||  (_my >= _b2y && _my <= _b2y + _bh));

var _confirmar = keyboard_check_pressed(vk_enter)
              || keyboard_check_pressed(vk_space)
              || (mouse_check_button_pressed(mb_left) && _sobre_botao);

if (_confirmar) {
    if (opcao == 0) {
        // Jogar novamente: zera progresso e volta para a fase 1
        global.pontuacao = 0;
        global.maca = 0;
        global.baus_abertos = 0;
        global.questoes_usadas = [];
        global.questoes_finais_usadas = [];
        transicao_simples(Room1);
    } else {
        game_end();
    }
}
