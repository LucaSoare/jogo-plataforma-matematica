/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if(sprite_index == spr_end){
	if (room == Room1) {
		transicao_simples(Room2);
	} else if (room == Room2) {
		transicao_simples(Room3);
	} else {
		transicao_simples(Room1);
	}
}