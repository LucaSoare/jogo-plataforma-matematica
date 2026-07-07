proximo_player = false;

if (!aberto && instance_exists(obj_player)) {
    var _dist = point_distance(x, y, obj_player.x, obj_player.y);
    if (_dist < distancia_interacao) {
        proximo_player = true;
        if (keyboard_check_pressed(ord("E")) && !obj_player.bloqueado) {
            obj_player.bloqueado = true;
            keyboard_string = "";
            var _q = instance_create_layer(x, y, "Instances", obj_questao);
            _q.bau_ref = id;
            _q.questao_texto = questao_texto;
            _q.questao_resposta = questao_resposta;
            _q.alternativas = alternativas;
            _q.alternativa_correta = alternativa_correta;
        }
    }
}

if (aberto) {
    animacao_timer++;
}
