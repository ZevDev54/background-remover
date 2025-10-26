extends ColorPickerButton

@export var background : ColorRect;

func _on_color_changed(color: Color) -> void:
	background.color = color;
	
