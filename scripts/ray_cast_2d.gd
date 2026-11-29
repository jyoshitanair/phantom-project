extends RayCast2D
var can_see
var player 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not player: 
		print("noplayer")
		return
	target_position = player.global_position - global_position
	print(target_position)
	force_raycast_update()
	if is_colliding(): 
		var target = get_collider()
		if target == player: 
			can_see = true
		else:
			print("CAN NOT SeE YOU")
			can_see = false
	else: 
		can_see = false
