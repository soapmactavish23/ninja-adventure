extends Area2D
class_name Portal

@export var _cena_alvo: String = ""
@export var _titulo_alvo: String = "Vilarejo   Inicial"
@export var _direcao_alvo: String = ""

@export var posicao_alvo: Vector2

func _quando_entrar_portal(_body: Node2D) -> void:
	if _body is PersonagemBase:
		gerenciador_portais.posicao_alvo = posicao_alvo
		gerenciador_portais.direcao_alvo = _direcao_alvo
		cena_de_transicao.mudar_de_cena(_cena_alvo, _titulo_alvo)
		_body.congelar(true)
