proxima_room = room;
historia = "";
questao_texto = "";
questao_resposta = 0;
alternativas = array_create(4, 0);
alternativa_correta = 0;
opcao_hover = -1;
feedback = "";
feedback_timer = 0;

if (!variable_global_exists("questoes_finais_usadas")) {
    global.questoes_finais_usadas = [];
}

function gerar_questao_final() {
    var _tentativas = 0;
    var _historia = "";
    var _texto = "";
    var _resp = 0;

    do {
        var _op = irandom(3);
        var _a, _b;
        switch (_op) {
            case 0: // adicao
                _a = irandom_range(10, 40);
                _b = irandom_range(5, 30);
                _historia = "Durante a aventura você coletou " + string(_a) + " moedas no início da fase e encontrou mais " + string(_b) + " moedas escondidas dentro de um baú secreto.";
                _texto = "Quantas moedas você tem ao todo?";
                _resp = _a + _b;
                break;
            case 1: // subtracao
                _a = irandom_range(20, 50);
                _b = irandom_range(5, _a - 5);
                _historia = "Você começou a fase com " + string(_a) + " pontos de energia, mas enfrentou obstáculos perigosos e perdeu " + string(_b) + " pontos ao longo do caminho.";
                _texto = "Quantos pontos de energia restaram?";
                _resp = _a - _b;
                break;
            case 2: // multiplicacao
                _a = irandom_range(3, 9);
                _b = irandom_range(3, 9);
                _historia = "Cada baú encontrado na fase guarda " + string(_b) + " moedas de ouro. Você conseguiu abrir " + string(_a) + " baús ao longo da jornada.";
                _texto = "Quantas moedas de ouro você conseguiu no total?";
                _resp = _a * _b;
                break;
            case 3: // divisao (sempre inteira)
                _b = irandom_range(2, 8);
                _resp = irandom_range(2, 10);
                _a = _b * _resp;
                _historia = "Você encontrou " + string(_a) + " gemas raras e decidiu dividi-las igualmente entre " + string(_b) + " amigos que te ajudaram durante a fase.";
                _texto = "Quantas gemas cada amigo vai receber?";
                break;
        }
        _tentativas++;
    } until (!array_contains(global.questoes_finais_usadas, _historia) || _tentativas > 30);

    array_push(global.questoes_finais_usadas, _historia);

    historia = _historia;
    questao_texto = _texto;
    questao_resposta = _resp;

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
            var _delta = irandom_range(1, 6);
            if (irandom(1) == 0) _delta = -_delta;
            _errada = _resp + _delta;
            if (_errada < 0) _errada = _resp + abs(_delta);
            _j++;
        } until (!array_contains(_usados, _errada) || _j > 40);
        array_push(_usados, _errada);
        alternativas[_i] = _errada;
    }
}

gerar_questao_final();
