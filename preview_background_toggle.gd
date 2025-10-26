extends CheckButton

@export var backgroundToHide : ColorRect;
@export var previewColorPicker : Control;

func _ready():
    _on_toggled(true);

func _on_toggled(toggled_on: bool) -> void:
    backgroundToHide.visible = toggled_on;
    previewColorPicker.visible = toggled_on;

	
