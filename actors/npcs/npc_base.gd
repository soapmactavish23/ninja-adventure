extends PersonagemBase
class_name NpcBase

enum Npcs {
	boy = 0, inspector = 1, mask_frog = 2,
	master = 3, noble = 4, old_man = 5,
	princess = 6, samurai = 7, shaman = 8,
	spirit = 9, villager = 10, woman = 11
}

var _direcao: Vector2 = Vector2.ZERO

@export var _npc_selecionado: Npcs
@export var _tempo_direcao: Timer

func _ready():
	_prefixo_animacao = gerenciador_portais.direcao_alvo
	_textura.texture = load(
		'res://actors/npcs/' + _codigo_personagem[_npc_selecionado] + '/spritesheet.png'
	)
	
	_tempo_direcao.start(3.0)

func _physics_process(delta: float) -> void:
	velocity = _direcao * 64
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		_direcao = velocity.bounce(get_slide_collision(0).get_normal()).normalized()
	
	if _direcao.x < 0:
		_prefixo_animacao = "_e"
		
	if _direcao.x > 0:
		_prefixo_animacao = "_d"
		
	if _direcao.y > 0:
		_prefixo_animacao = "_b"
		
	if _direcao.y < 0:
		_prefixo_animacao = "_c"
	
	_animar()

func _quando_tempo_direcao_terminar() -> void:
	if _direcao == Vector2.ZERO:
		_direcao = Vector2(
			randi_range(-1, 1), randi_range(-1, 1)
		).normalized()
		
	else:
		_direcao = Vector2.ZERO
	
	_tempo_direcao.start(3.0)
