event_inherited();
velocidade = 5;
gravidade = .3;
bloqueado = false;
if (!variable_global_exists("pontuacao")) {
    global.pontuacao = 0;
}
pontuacao = global.pontuacao;

forca_pulo = -7;

quantidade_pulos = 0;
max_pulos = 2;

sprite_correr =  spr_player_correndo;
sprite_pulo_dublo = spr_player_double_pulo;
sprite_fall = spr_player_fall;
sprite_pulo = spr_player_pulando;
sprite_parado = spr_player_parado;
sprite_wall_jump = spr_player_wall_jump;

move_checkpoint = false;

function input_player()
{
	var _esquerda, _direita, _pulo, _xDirecao;
	
	_esquerda = keyboard_check(ord("A"));
	_direita = keyboard_check(ord("D"));
	
	_pulo = keyboard_check_pressed(vk_space);
	
	_xDirecao =  _direita - _esquerda;
	
	var _vel_h =( _direita - _esquerda) * velocidade;
	
	var _no_chao = place_meeting(x,y+1,obj_bloco);
	var _na_parede = place_meeting(x+(_xDirecao),y,obj_bloco);
	
	if(_xDirecao != 0){
		image_xscale = _xDirecao;
	}
	
	if(_no_chao){
		if(_xDirecao != 0){
			sprite_index = sprite_correr;
		}
		else{
			sprite_index = sprite_parado;
		}
	}
	else if(_na_parede){
		sprite_index = sprite_wall_jump;
	}
	else{
		if(quantidade_pulos == (max_pulos-1)){
			sprite_index = sprite_pulo;
		}
		else{
			sprite_index = sprite_pulo_dublo;
		}
		if(vel_v > 0){
			var _inimigo = instance_place(x,y,obj_inimigo_pai);
			
			if(_inimigo){
				_inimigo.levou_dano = true;
				vel_v = forca_pulo;
			}
			sprite_index = sprite_fall;
		}
	}
	
	if(_no_chao)
	{
		quantidade_pulos = max_pulos;
		if(_pulo)
		{
			vel_v = forca_pulo;
			quantidade_pulos--;
			audio_play_sound(snd_cartoon_jump,2,false)
		}
	}
	else
	{
		if(_pulo && (quantidade_pulos == 1 || quantidade_pulos == 2))
		{
			quantidade_pulos = 1;
			vel_v = forca_pulo;
			quantidade_pulos--;
		}
		vel_v += gravidade;
		
		//Wall jump
		if(_na_parede){
			vel_v = 1;
			if(_pulo){
				vel_v = forca_pulo;
				vel_h = (10*_xDirecao)*-1;
				audio_play_sound(snd_cartoon_jump,2,false)
			}
		}
	}
	vel_h = lerp(vel_h, _vel_h, .1);
}