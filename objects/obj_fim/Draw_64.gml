var _sw = display_get_gui_width();
var _sh = display_get_gui_height();
var _cx = _sw / 2;

draw_set_font(fnt_arial);

// === FUNDO BEGE ===
draw_set_color(make_color_rgb(242, 221, 183));
draw_rectangle(0, 0, _sw, _sh, false);

// Padrao chevron simplificado
draw_set_color(make_color_rgb(228, 207, 165));
draw_set_alpha(0.6);
var _step = 64;
for (var _i = -_sh; _i < _sw + _sh; _i += _step) {
    draw_line_width(_i,        0, _i + _sh/2, _sh/2, 1.5);
    draw_line_width(_i + _sh/2, _sh/2, _i + _sh, 0,   1.5);
    draw_line_width(_i,        _sh, _i + _sh/2, _sh/2, 1.5);
    draw_line_width(_i + _sh/2, _sh/2, _i + _sh, _sh,  1.5);
}
draw_set_alpha(1);

// === NUVENS ===
draw_set_color(make_color_rgb(255, 250, 238));
draw_roundrect(90,  60, 270, 110, false);
draw_roundrect(160, 42, 310, 92,  false);
draw_roundrect(950, 80, 1130, 130, false);
draw_roundrect(1020, 58, 1180, 108, false);
draw_roundrect(430, 35, 580, 80,  false);
draw_roundrect(490, 22, 600, 68,  false);

// === CHAO COM BAUS ABERTOS (celebracao) ===
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(0, _sh - 90, _sw, _sh - 66, false);
draw_set_color(make_color_rgb(150, 75, 40));
draw_rectangle(0, _sh - 66, _sw, _sh, false);
draw_set_color(make_color_rgb(120, 55, 25));
for (var _x = 0; _x < _sw; _x += 32) {
    draw_line(_x, _sh - 61, _x + 16, _sh - 51);
    draw_line(_x + 16, _sh - 51, _x + 32, _sh - 61);
}
draw_set_color(make_color_rgb(230, 130, 60));
for (var _x = 8; _x < _sw; _x += 20) {
    draw_triangle(_x, _sh - 90, _x + 8, _sh - 105, _x + 16, _sh - 90, false);
}

// Bauzinhos todos abertos e brilhando
var _bau_positions = [150, 400, 700, 980, 1200];
for (var _b = 0; _b < array_length(_bau_positions); _b++) {
    var _bx = _bau_positions[_b];
    var _by = _sh - 122;
    var _glow = 0.2 + 0.15 * sin(timer * 0.06 + _b);
    draw_set_alpha(_glow);
    draw_set_color(c_yellow);
    draw_circle(_bx, _by - 4, 18, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(210, 170, 50));
    draw_rectangle(_bx - 12, _by - 4, _bx + 12, _by + 10, false);
    draw_set_color(make_color_rgb(160, 120, 30));
    draw_rectangle(_bx - 12, _by - 16, _bx + 12, _by - 4, false);
    draw_set_color(c_black);
    draw_rectangle(_bx - 12, _by - 16, _bx + 12, _by + 10, true);
}

// === PAINEL CENTRAL ===
var _pw = 560;
var _ph = 480;
var _px = _cx - _pw / 2;
var _py = 110;

draw_set_color(make_color_rgb(80, 40, 20));
draw_set_alpha(0.3);
draw_roundrect(_px + 6, _py + 6, _px + _pw + 6, _py + _ph + 6, false);
draw_set_alpha(1);

draw_set_color(make_color_rgb(218, 184, 139));
draw_roundrect(_px, _py, _px + _pw, _py + _ph, false);
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(_px, _py, _px + _pw, _py + _ph, true);
draw_roundrect(_px + 2, _py + 2, _px + _pw - 2, _py + _ph - 2, true);

// Barra laranja no topo
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(_px + 3, _py + 3, _px + _pw - 3, _py + 56, false);

// === TITULO ===
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _pulso_titulo = 1 + 0.04 * sin(timer * 0.05);
draw_set_color(make_color_rgb(100, 45, 15));
draw_text_transformed(_cx + 2, _py + 30, "PARABÉNS!", 1.6 * _pulso_titulo, 1.6 * _pulso_titulo, 0);
draw_set_color(make_color_rgb(255, 220, 80));
draw_text_transformed(_cx, _py + 28, "PARABÉNS!", 1.6 * _pulso_titulo, 1.6 * _pulso_titulo, 0);

// Subtitulo
draw_set_color(make_color_rgb(91, 49, 43));
draw_text_ext_transformed(_cx, _py + 100, "Você completou a Aventura Matemática e dominou as quatro operações básicas!", 22, _pw - 70, 0.95, 0.95, 0);

// === ESTATISTICAS (Pontos / Maças / Baús) ===
var _stat_w = 150;
var _stat_h = 108;
var _stat_gap = 15;
var _stat_y = _py + 168;
var _stat_cx = [_cx - _stat_w - _stat_gap, _cx, _cx + _stat_w + _stat_gap];
var _stat_labels = ["PONTOS", "MAÇÃS", "BAÚS"];
var _stat_values = [pontuacao_final, macas_final, baus_final];
var _stat_colors = [make_color_rgb(255, 220, 80), make_color_rgb(255, 120, 90), make_color_rgb(210, 170, 50)];

for (var _s = 0; _s < 3; _s++) {
    var _sx = _stat_cx[_s] - _stat_w / 2;
    var _sy = _stat_y;

    draw_set_color(make_color_rgb(190, 155, 110));
    draw_roundrect(_sx, _sy, _sx + _stat_w, _sy + _stat_h, false);
    draw_set_color(make_color_rgb(91, 49, 43));
    draw_roundrect(_sx, _sy, _sx + _stat_w, _sy + _stat_h, true);

    draw_set_color(make_color_rgb(91, 49, 43));
    draw_text_transformed(_stat_cx[_s], _sy + 26, _stat_labels[_s], 0.85, 0.85, 0);

    draw_set_color(make_color_rgb(60, 30, 20));
    draw_text_transformed(_stat_cx[_s] + 2, _sy + 70, string(_stat_values[_s]), 1.7, 1.7, 0);
    draw_set_color(_stat_colors[_s]);
    draw_text_transformed(_stat_cx[_s], _sy + 68, string(_stat_values[_s]), 1.7, 1.7, 0);
}

// === BOTOES ===
var _bw = 260;
var _bh = 54;
var _b1y = _py + 306;
var _b2y = _py + 384;
var _pulse = 0.85 + 0.15 * sin(timer * 0.08);

// -- JOGAR NOVAMENTE --
var _sel1 = (opcao == 0);
if (_sel1) {
    draw_set_color(make_color_rgb(80, 40, 20));
    draw_set_alpha(0.35);
    draw_roundrect(_cx - _bw/2 + 4, _b1y + 4, _cx + _bw/2 + 4, _b1y + _bh + 4, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(230, 110, 50));
} else {
    draw_set_color(make_color_rgb(160, 72, 32));
}
draw_roundrect(_cx - _bw/2, _b1y, _cx + _bw/2, _b1y + _bh, false);
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(_cx - _bw/2, _b1y, _cx + _bw/2, _b1y + _bh, true);
if (_sel1) {
    draw_set_color(c_white);
    draw_text_transformed(_cx, _b1y + _bh/2, "> JOGAR NOVAMENTE <", 1.05 * _pulse, 1.05 * _pulse, 0);
} else {
    draw_set_color(make_color_rgb(218, 184, 139));
    draw_text_transformed(_cx, _b1y + _bh/2, "JOGAR NOVAMENTE", 0.95, 0.95, 0);
}

// -- SAIR --
var _sel2 = (opcao == 1);
if (_sel2) {
    draw_set_color(make_color_rgb(80, 40, 20));
    draw_set_alpha(0.35);
    draw_roundrect(_cx - _bw/2 + 4, _b2y + 4, _cx + _bw/2 + 4, _b2y + _bh + 4, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(230, 110, 50));
} else {
    draw_set_color(make_color_rgb(100, 52, 22));
}
draw_roundrect(_cx - _bw/2, _b2y, _cx + _bw/2, _b2y + _bh, false);
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(_cx - _bw/2, _b2y, _cx + _bw/2, _b2y + _bh, true);
if (_sel2) {
    draw_set_color(c_white);
    draw_text_transformed(_cx, _b2y + _bh/2, "> SAIR <", 1.3 * _pulse, 1.3 * _pulse, 0);
} else {
    draw_set_color(make_color_rgb(218, 184, 139));
    draw_text_transformed(_cx, _b2y + _bh/2, "SAIR", 1.1, 1.1, 0);
}

// Instrucao
draw_set_color(make_color_rgb(120, 70, 40));
draw_text_transformed(_cx, _b2y + 76, "Setas / WASD para navegar     ENTER para confirmar", 0.8, 0.8, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(-1);
