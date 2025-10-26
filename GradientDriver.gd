
@tool
extends TextureRect
class_name GradientDriver;

@export var gradientTex :  GradientTexture1D;
@export var previewTex : TextureRect;
@export var opaquePoint = 0.0;
@export var transparentPoint = 1.0;

@export_tool_button("refresh gradient", "Callable")
var refresh = refreshGradient;


func _ready():
	refreshGradient();

func setThreshold(point:int, value:float):
	#TODO more points or a cleaner system
	if point == 0:
		opaquePoint = value;
	else:
		transparentPoint = value;
	refreshGradient();
	

func refreshGradient():
	# gradientTex = GradientTexture1D.new();
	var newGradient = Gradient.new();


	newGradient.add_point(opaquePoint, Color(0.0, 0.0, 0.0, 1.0));
	newGradient.add_point(transparentPoint, Color(0.0, 0.0, 0.0, 0));

	newGradient.remove_point(0);
	newGradient.remove_point(0);

	gradientTex.gradient = newGradient;
	previewTex.texture = gradientTex;

	# print("set gradient")   
	material.set_shader_parameter("gradient", gradientTex);


func toggleOpaqueHilight(toggle:bool):
	material.set_shader_parameter("hiliteFullOpaque", toggle);

func toggleTransparentHilight(toggle:bool):
	material.set_shader_parameter("hiliteFullTransparent", toggle);

func toggleOriginal(toggle:bool):
	material.set_shader_parameter("bypass", toggle);