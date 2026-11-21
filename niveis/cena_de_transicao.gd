extends CanvasLayer
class_name CenaDeTransicao

var _path_cena_alvo: String = ""

@export var animador: AnimationPlayer

func mudar_de_cena(_cena_alvo: String) -> void:
	_path_cena_alvo = _cena_alvo
	animador.play("iniciando_transicao")


func quando_animacao_terminar(_anim_name: StringName) -> void:
	if _anim_name == "encerrando_transicao":
		get_tree().call_group("personagem", "congelar", false)
	
	if _anim_name == "iniciando_transicao":
		get_tree().change_scene_to_file(_path_cena_alvo)
		animador.play("encerrando_transicao")
