 aberto = false;
proximo_player = false;
distancia_interacao = 64;
animacao_timer = 0;
questao_texto = "";
questao_resposta = 0;

function gerar_questao() {
    var _op = irandom(3); 
    var _a, _b;
    switch (_op) {
        case 0:
            _a = irandom_range(1, 20);
            _b = irandom_range(1, 20);
            questao_texto = string(_a) + " + " + string(_b) + " = ?";
            questao_resposta = _a + _b;
            break;
        case 1:
            _a = irandom_range(5, 20);
            _b = irandom_range(1, _a);
            questao_texto = string(_a) + " - " + string(_b) + " = ?";
            questao_resposta = _a - _b;
            break;
        case 2:
            _a = irandom_range(1, 10);
            _b = irandom_range(1, 10);
            questao_texto = string(_a) + " x " + string(_b) + " = ?";
            questao_resposta = _a * _b;
            break;
        case 3:
            _b = irandom_range(2, 10);
            questao_resposta = irandom_range(1, 10);
            _a = _b * questao_resposta;
            questao_texto = string(_a) + " / " + string(_b) + " = ?";
            break;
    }
}

gerar_questao();
