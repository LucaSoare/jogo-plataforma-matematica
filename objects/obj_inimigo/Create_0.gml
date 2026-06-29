/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Inherit the parent event
event_inherited();

inimigo_morto = false;
levou_dano = false;
inimigo_vida = 2;

velocidade = choose(1,-1);
virar_inimigo = true;

invencivel = false;
andando = true; 
tempo_para_andar = room_speed;

mus_hit = instance_create_layer(x,y,layer,Obj_hit);
mus_hit.image_yscale = mus_hit.image_yscale * 0.7;
mus_hit.image_xscale = mus_hit.image_xscale * 1.5;