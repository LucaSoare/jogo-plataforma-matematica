timer++;

// Posicoes dos botoes (espelham o Draw_64)
var _cx  = display_get_gui_width()  / 2;
var _bw  = 260;
var _bh  = 54;
var _b1y = 286; // _py(170) + 116
var _b2y = 364; // _py(170) + 194
var _mx  = device_mouse_x_to_gui(0);
var _my  = device_mouse_y_to_gui(0);

// Hover do mouse seleciona o botao
if (_mx >= _cx - _bw/2 && _mx <= _cx + _bw/2) {
    if (_my >= _b1y && _my <= _b1y + _bh) opcao = 0;
    if (_my >= _b2y && _my <= _b2y + _bh) opcao = 1;
}

// Teclado
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) opcao = (opcao - 1 + 2) mod 2;
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) opcao = (opcao + 1)     mod 2;

// Clique do mouse so confirma se estiver sobre um botao
var _sobre_botao = (_mx >= _cx - _bw/2 && _mx <= _cx + _bw/2)
                && ((_my >= _b1y && _my <= _b1y + _bh)
                ||  (_my >= _b2y && _my <= _b2y + _bh));

var _confirmar = keyboard_check_pressed(vk_enter)
              || keyboard_check_pressed(vk_space)
              || (mouse_check_button_pressed(mb_left) && _sobre_botao);

if (_confirmar) {
    if (opcao == 0) {
        transicao_simples(Room1);
    } else {
        game_end();
    }
}
