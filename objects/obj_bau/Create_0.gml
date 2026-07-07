aberto = false;
proximo_player = false;
distancia_interacao = 64;
animacao_timer = 0;
questao_texto = "";
questao_resposta = 0;
alternativas = array_create(4, 0);
alternativa_correta = 0;

if (!variable_global_exists("questoes_usadas")) {
    global.questoes_usadas = [];
}

function gerar_questao() {
    var _tentativas = 0;
    var _texto = "";
    var _resp  = 0;

    do {
        var _op = irandom(3);
        var _a, _b;
        switch (_op) {
            case 0: // adicao
                _a = irandom_range(1, 20);
                _b = irandom_range(1, 20);
                _texto = string(_a) + " + " + string(_b) + " = ?";
                _resp  = _a + _b;
                break;
            case 1: // subtracao (resultado sempre positivo)
                _a = irandom_range(6, 20);
                _b = irandom_range(1, _a - 1);
                _texto = string(_a) + " - " + string(_b) + " = ?";
                _resp  = _a - _b;
                break;
            case 2: // multiplicacao
                _a = irandom_range(1, 10);
                _b = irandom_range(1, 10);
                _texto = string(_a) + " x " + string(_b) + " = ?";
                _resp  = _a * _b;
                break;
            case 3: // divisao (sempre inteira, sem resto)
                _b    = irandom_range(2, 10);
                _resp = irandom_range(1, 10);
                _a    = _b * _resp;
                _texto = string(_a) + " / " + string(_b) + " = ?";
                break;
        }
        _tentativas++;
    } until (!array_contains(global.questoes_usadas, _texto) || _tentativas > 30);

    array_push(global.questoes_usadas, _texto);

    questao_texto  = _texto;
    questao_resposta = _resp;

    // Gerar 3 alternativas erradas plausíveis
    alternativa_correta = irandom(3);
    var _usados = [_resp];

    for (var _i = 0; _i < 4; _i++) {
        if (_i == alternativa_correta) {
            alternativas[_i] = _resp;
            continue;
        }
        var _errada;
        var _j = 0;
        do {
            var _delta = irandom_range(1, 5);
            if (irandom(1) == 0) _delta = -_delta;
            _errada = _resp + _delta;
            if (_errada < 0) _errada = _resp + abs(_delta);
            _j++;
        } until (!array_contains(_usados, _errada) || _j > 40);
        array_push(_usados, _errada);
        alternativas[_i] = _errada;
    }
}

gerar_questao();
