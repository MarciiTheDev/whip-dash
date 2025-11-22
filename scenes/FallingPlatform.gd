extends Node2D

export(NodePath) var targetPath

func _ready():
	var target = get_node_or_null(targetPath)
	if target:
		target.connect("body_entered", self, "_on_button_body_entered")

func _on_button_body_entered(body: Node) -> void:
	print("Pressed by player")
