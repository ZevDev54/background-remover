extends HSlider

@export var gradientDriver : GradientDriver;
@export var pointIndex : int = 0;

# func _ready():
    # value = gradientDriver.get

func _on_value_changed(value: float) -> void:
    gradientDriver.setThreshold(pointIndex, value);
    
