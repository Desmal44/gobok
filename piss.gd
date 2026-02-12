extends Area2D

func _process(delta: float) -> void:
	position += transform.x * 300 * delta
