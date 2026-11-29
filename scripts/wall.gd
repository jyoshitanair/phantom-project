extends Area2D
signal wolf_on_wall(DIR)

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.is_in_group("wolf_area"):
		print("HIT0")
		match local_shape_index: 
			0: 
				#UP
				wolf_on_wall.emit(Vector2.DOWN)
			1: 
				#DOWN
				wolf_on_wall.emit(Vector2.UP)
			2: 
				#LEFT
				wolf_on_wall.emit(Vector2.RIGHT)
			3: 
				#RIGHT
				wolf_on_wall.emit(Vector2.LEFT)
