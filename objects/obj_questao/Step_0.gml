// Permitir apenas digitos e sinal de menos
var _clean = "";
for (var _i = 1; _i <= string_length(keyboard_string); _i++) {
    var _c = string_char_at(keyboard_string, _i);
    var _n = ord(_c);
    if ((_n >= 48 && _n <= 57) || (_n == 45 && _i == 1 && string_length(keyboard_string) > 1)) {
        _clean += _c;
    }
}
if (string_length(_clean) > 5) {
    _clean = string_copy(_clean, 1, 5);
}
keyboard_string = _clean;

if (keyboard_check_pressed(vk_enter) && keyboard_string != "") {
    var _resp = real(keyboard_string);
    if (_resp == questao_resposta) {
        if (instance_exists(bau_ref)) {
            bau_ref.aberto = true;
        }
        if (instance_exists(obj_player)) {
            obj_player.pontuacao += 10;
            obj_player.bloqueado = false;
        }
        instance_destroy();
    } else {
        feedback = "errado";
        feedback_timer = 90;
        keyboard_string = "";
        if (instance_exists(bau_ref)) {
            bau_ref.gerar_questao();
            questao_texto = bau_ref.questao_texto;
            questao_resposta = bau_ref.questao_resposta;
        }
    }
}

if (keyboard_check_pressed(vk_escape)) {
    if (instance_exists(obj_player)) {
        obj_player.bloqueado = false;
    }
    instance_destroy();
}
