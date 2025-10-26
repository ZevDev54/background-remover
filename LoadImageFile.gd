extends Button

@export var captureViewport : CaptureViewport;

func _on_filepicker_pressed() -> void:
	var dialog = FileDialog.new()

	dialog.set_file_mode(FileDialog.FILE_MODE_OPEN_FILE)
	dialog.set_access(FileDialog.ACCESS_FILESYSTEM)

	dialog.add_filter("*.png", "PNG Images");
	dialog.add_filter("*.jpg","JPG Images");
	dialog.add_filter("*.jpeg", "JPEG Images");

	dialog.set_use_native_dialog(true) ## This is what you want
	dialog.connect("file_selected", _on_file_selected)

	add_child(dialog)
	dialog.popup_centered_ratio()
	print("dialogue open")

func _on_file_selected(path):
	print(path);
	var selected_path = path
	captureViewport.loadExternalImage(path);
