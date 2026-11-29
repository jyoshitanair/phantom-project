extends CharacterBody2D
#wolves are agressive and chase after you 
@onready var normaltimer: Timer = $normaltimer
const SPEED = 170.0
const JUMP_VELOCITY = -400.0
var random_dir = Vector2.ZERO
@onready var raycast: RayCast2D = $RayCast2D
var state = "normal" #normal,chase,attack
func _ready() -> void:
	_on_normaltimer_timeout()
	var walls = get_tree().get_first_node_in_group("walls_area")
	print(walls)
	walls.wolf_on_wall.connect(wall_hit)
func _physics_process(delta: float) -> void:
	match state: 
		"normal":
			#moves in a random direction every 2 seconds
			velocity = random_dir* SPEED
			pass
		"chase": 
			#
			pass 
		"attack": 
			pass 
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and raycast.can_see: 
		state = "chase"

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") and raycast.can_see: 
		state = "normal"


func _on_attack_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and raycast.can_see: 
		state = "attack"

func _on_attack_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") and raycast.can_see: 
		state = "chase"

func _on_normaltimer_timeout() -> void:
	random_dir = Vector2(randi_range(-1,0),randi_range(-1,0))
func wall_hit(dir) -> void: 
	print("wall_hit")
	if state == "normal": 
		random_dir.x *= -1 if dir.x != 0 else 1
		random_dir.y *= -1 if dir.y != 0 else 1
		
