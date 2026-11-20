extends Area2D
class_name Portal

@export var _cena_alvo: String = ""
@export var posicao_alvo: Vector2

func _quando_entrar_portal(body: Node2D) -> void:
	if body is PersonagemBase:
		gerenciador_portais.posicao_alvo = posicao_alvo
		get_tree().call_deferred("change_scene_to_file", _cena_alvo)
