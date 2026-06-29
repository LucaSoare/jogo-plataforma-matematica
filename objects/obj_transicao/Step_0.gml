/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if(alpha < 1 && !level_start){
	alpha += 0.02;
}else{
	alpha -= 0.02;
}

if(alpha >= 1 && !level_start){
	room_goto(room_destino);
	level_start = true;
}

if(level_start && alpha <=0){
	instance_destroy();
}