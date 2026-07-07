 if (!instance_exists(obj_player)) exit;

var _pontos = obj_player.pontuacao;

draw_set_font(fnt_arial);

// Sombra
draw_set_color(c_black);
draw_set_halign(fa_left);
draw_text_transformed(16, 16, "Pontuação: " + string(_pontos), 1.1, 1.1, 0);
// Texto principal
draw_set_color(c_yellow);
draw_text_transformed(15, 15, "Pontuação: " + string(_pontos), 1.1, 1.1, 0);

// Contador de macas (com sprite)
var _macas = variable_global_exists("maca") ? global.maca : 0;
var _frame_maca = (get_timer() / 1000000) * 10;
draw_sprite_ext(spr_maca, _frame_maca, 26, 78, 1.3, 1.3, 0, c_white, 1);

draw_set_color(c_black);
draw_text_transformed(45, 68, "x " + string(_macas), 1.1, 1.1, 0);
draw_set_color(make_color_rgb(255, 110, 90));
draw_text_transformed(44, 67, "x " + string(_macas), 1.1, 1.1, 0);

// Contador de baus
var _total = 0;
var _abertos = 0;
with (obj_bau) {
    _total++;
    if (aberto) _abertos++;
}
if (_total > 0) {
    draw_set_color(c_black);
    draw_text_transformed(16, 42, "Baús: " + string(_abertos) + "/" + string(_total), 1.1, 1.1, 0);
    draw_set_color(make_color_rgb(210, 160, 50));
    draw_text_transformed(15, 41, "Baús: " + string(_abertos) + "/" + string(_total), 1.1, 1.1, 0);

    if (_abertos == _total) {
        draw_set_color(c_black);
        draw_set_halign(fa_center);
        draw_text_transformed(display_get_gui_width() * 0.5 + 1, 16, "Todos os baús abertos! Parabéns!", 1, 1, 0);
        draw_set_color(make_color_rgb(80, 255, 100));
        draw_text_transformed(display_get_gui_width() * 0.5, 15, "Todos os baús abertos! Parabéns!", 1, 1, 0);
        draw_set_halign(fa_left);
    }
}

draw_set_font(-1);
draw_set_color(c_white);
