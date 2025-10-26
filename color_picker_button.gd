extends ColorPickerButton

@export var targetTex : TextureRect;

func _on_color_changed(color: Color) -> void:
	targetTex.material.set_shader_parameter("setColor", color);
