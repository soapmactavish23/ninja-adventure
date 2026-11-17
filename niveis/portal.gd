extends Area2D
class_name Portal

@export var _cena_alvo: String = ""

func _quando_entrar_portal(body: Node2D) -> void:
	if body is PersonagemBase:
		get_tree().call_deferred("change_scene_to_file", _cena_alvo)
