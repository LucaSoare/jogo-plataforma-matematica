if (sprite_index == spr_end && !desafio_ativo) {
	desafio_ativo = true;

	var _destino = Room1;
	if (room == Room1) {
		_destino = Room2;
	} else if (room == Room2) {
		_destino = Room3;
	} else if (room == Room3) {
		_destino = rm_fim;
	}

	if (instance_exists(obj_player)) {
		obj_player.bloqueado = true;
	}

	var _q = instance_create_layer(0, 0, "Instances", obj_questao_final);
	_q.proxima_room = _destino;
}
