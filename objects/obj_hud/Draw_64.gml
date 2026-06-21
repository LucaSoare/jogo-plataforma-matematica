 if (!instance_exists(obj_player)) exit;

var _pontos = obj_player.pontuacao;

// Sombra
draw_set_color(c_black);
draw_set_halign(fa_left);
draw_text_transformed(16, 16, "Pontuacao: " + string(_pontos), 1.1, 1.1, 0);
// Texto principal
draw_set_color(c_yellow);
draw_text_transformed(15, 15, "Pontuacao: " + string(_pontos), 1.1, 1.1, 0);

// Contador de baus
var _total = 0;
var _abertos = 0;
with (obj_bau) {
    _total++;
    if (aberto) _abertos++;
}
if (_total > 0) {
    draw_set_color(c_black);
    draw_text_transformed(16, 42, "Baus: " + string(_abertos) + "/" + string(_total), 1.1, 1.1, 0);
    draw_set_color(make_color_rgb(210, 160, 50));
    draw_text_transformed(15, 41, "Baus: " + string(_abertos) + "/" + string(_total), 1.1, 1.1, 0);

    if (_abertos == _total) {
        draw_set_color(c_black);
        draw_set_halign(fa_center);
        draw_text_transformed(display_get_gui_width() * 0.5 + 1, 16, "Todos os baus abertos! Parabens!", 1, 1, 0);
        draw_set_color(make_color_rgb(80, 255, 100));
        draw_text_transformed(display_get_gui_width() * 0.5, 15, "Todos os baus abertos! Parabens!", 1, 1, 0);
        draw_set_halign(fa_left);
    }
}

draw_set_color(c_white);
