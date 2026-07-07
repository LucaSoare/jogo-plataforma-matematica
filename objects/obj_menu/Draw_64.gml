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

// === PLATAFORMAS DECORATIVAS LATERAIS ===
// Esquerda
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(60, 430, 300, 452, false);
draw_set_color(make_color_rgb(150, 75, 40));
draw_rectangle(60, 452, 300, 500, false);
draw_set_color(make_color_rgb(120, 55, 25));
for (var _x = 76; _x < 300; _x += 32) {
    draw_line(_x, 457, _x + 16, 467);
    draw_line(_x + 16, 467, _x + 32, 457);
}

// Direita
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(_sw - 300, 390, _sw - 60, 412, false);
draw_set_color(make_color_rgb(150, 75, 40));
draw_rectangle(_sw - 300, 412, _sw - 60, 460, false);
draw_set_color(make_color_rgb(120, 55, 25));
for (var _x = _sw - 284; _x < _sw - 60; _x += 32) {
    draw_line(_x, 417, _x + 16, 427);
    draw_line(_x + 16, 427, _x + 32, 417);
}

// === CHAO DO FUNDO ===
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(0, _sh - 90, _sw, _sh - 66, false);
draw_set_color(make_color_rgb(150, 75, 40));
draw_rectangle(0, _sh - 66, _sw, _sh, false);
draw_set_color(make_color_rgb(120, 55, 25));
for (var _x = 0; _x < _sw; _x += 32) {
    draw_line(_x, _sh - 61, _x + 16, _sh - 51);
    draw_line(_x + 16, _sh - 51, _x + 32, _sh - 61);
}

// Grama (dentinhos laranja claro)
draw_set_color(make_color_rgb(230, 130, 60));
for (var _x = 8; _x < _sw; _x += 20) {
    draw_triangle(_x, _sh - 90, _x + 8, _sh - 105, _x + 16, _sh - 90, false);
}

// === BAUZINHOS DECORATIVOS no chao ===
var _bau_positions = [150, 400, 700, 980, 1200];
for (var _b = 0; _b < array_length(_bau_positions); _b++) {
    var _bx = _bau_positions[_b];
    var _by = _sh - 118;
    draw_set_color(make_color_rgb(139, 90, 43));
    draw_rectangle(_bx - 12, _by - 10, _bx + 12, _by + 10, false);
    draw_set_color(make_color_rgb(200, 170, 60));
    draw_rectangle(_bx - 4, _by - 3, _bx + 4, _by + 2, false);
    draw_set_color(c_black);
    draw_rectangle(_bx - 12, _by - 10, _bx + 12, _by + 10, true);
    draw_line(_bx - 12, _by, _bx + 12, _by);
}

// === PAINEL CENTRAL ===
var _pw = 480;
var _ph = 320;
var _px = _cx - _pw / 2;
var _py = 170;

draw_set_color(make_color_rgb(80, 40, 20));
draw_set_alpha(0.3);
draw_roundrect(_px + 6, _py + 6, _px + _pw + 6, _py + _ph + 6, false);
draw_set_alpha(1);

draw_set_color(make_color_rgb(218, 184, 139));
draw_roundrect(_px, _py, _px + _pw, _py + _ph, false);
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(_px, _py, _px + _pw, _py + _ph, true);
draw_roundrect(_px + 2, _py + 2, _px + _pw - 2, _py + _ph - 2, true);

// Barra laranja no topo do painel
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(_px + 3, _py + 3, _px + _pw - 3, _py + 50, false);

// === TITULO ===
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(100, 45, 15));
draw_text_transformed(_cx + 2, _py + 28, "AVENTURA MATEMÁTICA", 1.2, 1.2, 0);
draw_set_color(make_color_rgb(255, 220, 80));
draw_text_transformed(_cx, _py + 26, "AVENTURA MATEMÁTICA", 1.2, 1.2, 0);

// Subtitulo
draw_set_color(make_color_rgb(91, 49, 43));
draw_text_transformed(_cx, _py + 80, "Aprenda as 4 operações básicas!", 0.95, 0.95, 0);

// === BOTOES ===
var _bw = 260;
var _bh = 54;
var _b1y = _py + 116;
var _b2y = _py + 194;

// -- JOGAR --
var _sel1 = (opcao == 0);
var _pulse = 0.85 + 0.15 * sin(timer * 0.08);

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
    draw_text_transformed(_cx, _b1y + _bh/2, "> JOGAR <", 1.3 * _pulse, 1.3 * _pulse, 0);
} else {
    draw_set_color(make_color_rgb(218, 184, 139));
    draw_text_transformed(_cx, _b1y + _bh/2, "JOGAR", 1.1, 1.1, 0);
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
