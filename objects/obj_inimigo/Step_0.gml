/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if(instance_exists(mus_hit)){
	mus_hit.x = x;
	mus_hit.y = y-4;
	
}

if(inimigo_morto){
	instance_destroy(mus_hit);
	if(image_index >= image_number-1){
		instance_destroy();
	}
	exit;
}

var _chao = place_meeting(x,y+1,obj_bloco);
var _parede = place_meeting(x+vel_h,y,obj_bloco);
var _xDirection = vel_h * 1;

if(_xDirection != 0){
	if(_xDirection >= 1){
		image_xscale = 1;
	}else if(_xDirection <= 1){
		image_xscale = -1;
	}
}

if(_chao){
	tempo_para_andar -= 1;
	
	if(tempo_para_andar <= 0){
		if(andando){
			virar_inimigo = true;
			vel_h = velocidade;
			andando = false;
		}else{
			vel_h = 0;
			
			if(virar_inimigo){
				velocidade *= -1;
				virar_inimigo = false;
			}
			andando = true;
		}
		tempo_para_andar = room_speed *2;
	}
	if(vel_h != 0 && !levou_dano){
		sprite_index = spr_inimigo_correndo;
	}
	else{
		if(image_index >= image_number-1)
			sprite_index = spr_inimigo_parado;
	}
	if(_parede){
		vel_h *= -1;
	}
	if(!pode_cair){
		if(!place_meeting(x+(vel_h*10),y+1,obj_bloco)){
			vel_h *= -1;
		}
		
	}
}else{
	vel_h = 0;
	vel_v += gravidade;
}

if(levou_dano && !invencivel){
	invencivel = true;
	vel_h = 0;
	inimigo_vida--;
	
	if(inimigo_vida <= 0){
		inimigo_morto = true;
		muda_sprite(Spr_inimigo_die)
	}else{
		alarm[0] = room_speed;
		sprite_index = spr_inimigo_hit;
	}
}