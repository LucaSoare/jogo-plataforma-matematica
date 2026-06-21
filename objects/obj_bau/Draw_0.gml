 if (aberto) {
    draw_set_color(make_color_rgb(210, 170, 50));
    draw_rectangle(x - 16, y - 6, x + 16, y + 12, false);
    draw_set_color(make_color_rgb(160, 120, 30));
    draw_rectangle(x - 16, y - 20, x + 16, y - 6, false);
    var _glow = 0.25 + 0.15 * sin(animacao_timer * 0.08);
    draw_set_alpha(_glow);
    draw_set_color(c_yellow);
    draw_circle(x, y - 2, 24, false);
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(x - 16, y - 20, x + 16, y + 12, true);
} else {
    draw_set_color(make_color_rgb(139, 90, 43));
    draw_rectangle(x - 16, y - 12, x + 16, y + 12, false);
    draw_set_color(make_color_rgb(100, 60, 20));
    draw_line(x - 16, y - 2, x + 16, y - 2);
    draw_set_color(make_color_rgb(220, 190, 60));
    draw_rectangle(x - 5, y - 5, x + 5, y + 3, false);
    draw_set_color(c_black);
    draw_rectangle(x - 16, y - 12, x + 16, y + 12, true);

    if (proximo_player) {
        draw_set_alpha(0.7 + 0.3 * sin(current_time * 0.005));
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_bottom);
        draw_text(x, y - 18, "[E] Abrir");
        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}
draw_set_color(c_white);
