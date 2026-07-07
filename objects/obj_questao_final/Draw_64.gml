var cx = display_get_gui_width()  / 2;
var cy = display_get_gui_height() / 2;

var largura = 640;
var altura   = 440;

var x1 = cx - largura / 2;
var y1 = cy - altura  / 2;
var x2 = cx + largura / 2;
var y2 = cy + altura  / 2;

draw_set_font(fnt_arial);

// --- Overlay escuro ---------------------------------------------------------
draw_set_alpha(0.45);
draw_set_color(make_color_rgb(50, 25, 20));
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);

// --- Sombra da caixa ---------------------------------------------------------
draw_set_color(make_color_rgb(80, 45, 35));
draw_set_alpha(0.45);
draw_roundrect(x1 + 8, y1 + 8, x2 + 8, y2 + 8, false);
draw_set_alpha(1);

// --- Fundo da caixa (bege) ----------------------------------------------------
draw_set_color(make_color_rgb(218, 184, 139));
draw_roundrect(x1, y1, x2, y2, false);

// --- Borda marrom escura --------------------------------------------------
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(x1, y1, x2, y2, true);
draw_roundrect(x1 + 2, y1 + 2, x2 - 2, y2 - 2, true);

// --- Barra superior laranja -----------------------------------------------
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(x1 + 3, y1 + 3, x2 - 3, y1 + 50, false);

// --- Titulo ---------------------------------------------------------------
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(120, 45, 20));
draw_text_transformed(cx + 2, y1 + 26, "DESAFIO FINAL DA FASE", 1.1, 1.1, 0);
draw_set_color(make_color_rgb(255, 220, 95));
draw_text_transformed(cx, y1 + 24, "DESAFIO FINAL DA FASE", 1.1, 1.1, 0);

// --- Linha separadora -------------------------------------------------------
draw_set_color(make_color_rgb(91, 49, 43));
draw_line(x1 + 16, y1 + 52, x2 - 16, y1 + 52);

// --- Historia (texto narrativo, com quebra de linha) -------------------------
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(72, 37, 35));
draw_text_ext_transformed(cx, y1 + 68, historia, 22, largura - 70, 1, 1, 0);

// --- Pergunta -----------------------------------------------------------------
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(150, 90, 60));
draw_text_transformed(cx + 2, y1 + 188, questao_texto, 1.15, 1.15, 0);
draw_set_color(make_color_rgb(72, 37, 35));
draw_text_transformed(cx, y1 + 186, questao_texto, 1.15, 1.15, 0);

// --- Botoes de alternativa (2x2) ----------------------------------------------
var _bw = 240;
var _bh = 50;
var _gap = 16;

var _bx_esq = cx - _bw - (_gap / 2);
var _bx_dir = cx + (_gap / 2);
var _by_top = y1 + 228;
var _by_bot = _by_top + _bh + _gap;

var _pos_x = [_bx_esq, _bx_dir, _bx_esq, _bx_dir];
var _pos_y = [_by_top, _by_top, _by_bot, _by_bot];
var _letras = ["A", "B", "C", "D"];

for (var _i = 0; _i < 4; _i++) {
    var _bx = _pos_x[_i];
    var _by = _pos_y[_i];
    var _hover = (_i == opcao_hover);

    if (_hover) {
        draw_set_color(make_color_rgb(80, 40, 20));
        draw_set_alpha(0.35);
        draw_roundrect(_bx + 4, _by + 4, _bx + _bw + 4, _by + _bh + 4, false);
        draw_set_alpha(1);
        draw_set_color(make_color_rgb(230, 110, 50));
    } else {
        draw_set_color(make_color_rgb(160, 72, 32));
    }
    draw_roundrect(_bx, _by, _bx + _bw, _by + _bh, false);
    draw_set_color(make_color_rgb(91, 49, 43));
    draw_roundrect(_bx, _by, _bx + _bw, _by + _bh, true);

    var _texto_btn = _letras[_i] + ")  " + string(alternativas[_i]);
    draw_set_color(_hover ? c_white : make_color_rgb(245, 230, 210));
    draw_text_transformed(_bx + _bw / 2, _by + _bh / 2, _texto_btn, 1.1, 1.1, 0);
}

// --- Feedback (errado) -------------------------------------------------------
if (feedback_timer > 0) {
    feedback_timer--;
    draw_set_color(make_color_rgb(180, 55, 40));
    draw_text_transformed(cx, _by_bot + _bh + 18, "Resposta errada! Pense com calma e tente de novo.", 0.85, 0.85, 0);
}

// --- Instrucao inferior -------------------------------------------------------
draw_set_color(make_color_rgb(130, 80, 60));
draw_text_transformed(cx, y2 - 16, "1-4 ou clique para responder", 0.8, 0.8, 0);

// --- Reset de estados -----------------------------------------------------
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(-1);
