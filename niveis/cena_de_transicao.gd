extends CanvasLayer
class_name CenaDeTransicao

var _path_cena_alvo: String = ""
var _titulo_cena_alvo: String = "Vilarejo   Inicial"
@export var animador: AnimationPlayer

@export var titulo: Label
@export var animador_titulo: AnimationPlayer

func mudar_de_cena(_cena_alvo: String, _titulo_cena: String) -> void:
	_path_cena_alvo = _cena_alvo
	_titulo_cena_alvo = _titulo_cena
	animador.play("iniciando_transicao")


func quando_animacao_terminar(_anim_name: StringName) -> void:
	if _anim_name == "encerrando_transicao":
		get_tree().call_group("personagem", "congelar", false)
		
		titulo.text = _titulo_cena_alvo
		animador_titulo.play("exibir_titulo")
	
	if _anim_name == "iniciando_transicao":
		get_tree().change_scene_to_file(_path_cena_alvo)
		animador.play("encerrando_transicao")
