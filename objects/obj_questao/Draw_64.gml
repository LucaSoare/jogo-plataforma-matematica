var cx = display_get_gui_width()  / 2;
var cy = display_get_gui_height() / 2;

var largura = 520;
var altura   = 220;

var x1 = cx - largura / 2;
var y1 = cy - altura  / 2;
var x2 = cx + largura / 2;
var y2 = cy + altura  / 2;

// --- Overlay escuro suave -------------------------------------------------
draw_set_alpha(0.35);
draw_set_color(make_color_rgb(50, 25, 20));
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);

// --- Sombra da caixa ------------------------------------------------------
draw_set_color(make_color_rgb(80, 45, 35));
draw_set_alpha(0.45);
draw_roundrect(x1 + 8, y1 + 8, x2 + 8, y2 + 8, false);
draw_set_alpha(1);

// --- Fundo da caixa (bege) ------------------------------------------------
draw_set_color(make_color_rgb(218, 184, 139));
draw_roundrect(x1, y1, x2, y2, false);

// --- Borda marrom escura --------------------------------------------------
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(x1, y1, x2, y2, true);
draw_roundrect(x1 + 2, y1 + 2, x2 - 2, y2 - 2, true);

// --- Barra superior laranja -----------------------------------------------
draw_set_color(make_color_rgb(197, 91, 54));
draw_rectangle(x1 + 3, y1 + 3, x2 - 3, y1 + 46, false);

// --- Titulo ---------------------------------------------------------------
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// sombra do titulo
draw_set_color(make_color_rgb(120, 45, 20));
draw_text_transformed(cx + 2, y1 + 24, "DESAFIO MATEMATICO", 1, 1, 0);
// texto do titulo
draw_set_color(make_color_rgb(255, 220, 95));
draw_text_transformed(cx, y1 + 22, "DESAFIO MATEMATICO", 1, 1, 0);

// --- Linha separadora -----------------------------------------------------
draw_set_color(make_color_rgb(91, 49, 43));
draw_line(x1 + 16, y1 + 48, x2 - 16, y1 + 48);

// --- Questao --------------------------------------------------------------
// sombra
draw_set_color(make_color_rgb(150, 90, 60));
draw_text_transformed(cx + 2, cy - 22, questao_texto, 1.5, 1.5, 0);
// texto
draw_set_color(make_color_rgb(72, 37, 35));
draw_text_transformed(cx, cy - 24, questao_texto, 1.5, 1.5, 0);

// --- Caixa de resposta ----------------------------------------------------
var bx1 = cx - 80;
var by1 = cy + 18;
var bx2 = cx + 80;
var by2 = cy + 52;

// fundo da caixa de input (marrom escuro)
draw_set_color(make_color_rgb(91, 49, 43));
draw_roundrect(bx1 - 2, by1 - 2, bx2 + 2, by2 + 2, false);
// interior bege claro
draw_set_color(make_color_rgb(245, 225, 185));
draw_roundrect(bx1, by1, bx2, by2, false);

// cursor piscante
var _cursor = (current_time mod 700 < 350) ? "|" : "";
draw_set_color(make_color_rgb(91, 49, 43));
draw_text_transformed(cx, by1 + 6, keyboard_string + _cursor, 1.1, 1.1, 0);

// --- Feedback (errado) ----------------------------------------------------
if (feedback_timer > 0) {
    feedback_timer--;
    draw_set_color(make_color_rgb(180, 55, 40));
    draw_text_transformed(cx, by2 + 16, "Resposta errada! Tente novamente.", 0.9, 0.9, 0);
}

// --- Instrucao inferior ---------------------------------------------------
draw_set_color(make_color_rgb(130, 80, 60));
draw_text_transformed(cx, y2 - 18, "ENTER = confirmar     ESC = cancelar", 0.8, 0.8, 0);

// --- Reset de estados -----------------------------------------------------
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
