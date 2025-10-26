@tool
class_name CaptureViewport
extends SubViewportContainer

@export var targetTextureRect : TextureRect;
# @export var camera:CamController;s
@onready var viewCapture : SubViewport = $SubViewport;

@export_tool_button("match image size", "Callable")
var matchImgSizeFunc = matchImageSize;

@export_tool_button("capture image", "Callable")
var captureImgFunc = captureViewport;


@export var background : ColorRect;

var imageName : String;


func matchImageSize():
	viewCapture.size = targetTextureRect.get_texture().get_size();
	targetTextureRect.size = targetTextureRect.get_texture().get_size();
	print(viewCapture.size)
	print(targetTextureRect.get_texture().get_size());

	viewCapture.transparent_bg=true
	# camera.focusCameraOnSubject(targetTextureRect);s
	
	
	
func captureViewport():
	matchImageSize();
	background.visible = false;

	await RenderingServer.frame_post_draw

	var capture = viewCapture.get_texture().get_image()

	saveImage(capture);

	# var filename = "user://Screenshot-{0}.png"

	# capture.save_png(filename)


func loadExternalImage(path : String):
	var tex_file = FileAccess.open(path, FileAccess.READ)
	var bytes = tex_file.get_buffer(tex_file.get_length())
	var img = Image.new()

	imageName = path.get_file().get_basename()

	if path.ends_with(".png"):
		var data = img.load_png_from_buffer(bytes)
		print("loading png")
	elif path.ends_with(".jpeg") || path.ends_with(".jpg"):
		var data = img.load_jpg_from_buffer(bytes)
		print("loading jpeg")




	var imgtex = ImageTexture.create_from_image(img)
	tex_file.close()
	targetTextureRect.texture = imgtex;
	call_deferred("matchImageSize");
	# return imgtex


func saveImage(image:Image):
	var image_name = imageName + "-removeBG"
	var img = image
	var base_path = "user://"
	var final_path = base_path + image_name + ".png";

	if FileAccess.file_exists(final_path):
		var file_index = 1;
		while FileAccess.file_exists(base_path + image_name + str(file_index) + ".png"):
			file_index += 1;
		
		final_path = base_path + image_name + str(file_index) + ".png";

	img.save_png(final_path);
	OS.shell_open(OS.get_user_data_dir());
	background.visible = true;
