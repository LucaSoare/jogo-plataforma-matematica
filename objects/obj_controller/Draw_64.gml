/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

draw_sprite_ext(spr_maca,(get_timer()/1000000)*10,30,85,2,2,0,c_yellow,1);

draw_set_font(fnt_arial);

draw_set_color(c_white);

draw_text(50,63,"x"+string(global.maca));

draw_set_color(c_white);
draw_set_font(-1);

