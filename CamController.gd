extends Camera2D
class_name CamController;

@export var pan_speed = 1.0;
@export var zoom_speed = 0.05;
@export var max_zoom = 10.0;
@export var min_zoom = 0.01;
@export var lerpSpeed = 0.1;

var currentZoom : float;
var targetZoom :float = 1.0;

func _process(delta):
    var hPanIn = Input.get_axis("pan_left", "pan_right");
    var vPanIn = -Input.get_axis("pan_down", "pan_up");
    # print(hPanIn);
    # print(vPanIn);


    # var zoomIn = Input.get_axis("zoom_out", "zoom_in");
    var zoomIn = 0.0;
    if Input.is_action_just_pressed("zoom_in"):
        zoomIn = 1.0;
    elif Input.is_action_just_pressed("zoom_out"):
        zoomIn = -1.0;
    # print(zoomIn);
    currentZoom = zoom.x;
    # zoomLevel = clampf(zoomLevel+zoomIn*zoom_speed, min_zoom, max_zoom);

    targetZoom = clampf(targetZoom + zoomIn * zoom_speed, min_zoom, max_zoom)
    currentZoom = lerp(currentZoom, targetZoom, lerpSpeed*delta);


    zoom.x = currentZoom;
    zoom.y = currentZoom;


    global_position.x += hPanIn *pan_speed *1/currentZoom * delta;
    global_position.y += vPanIn*pan_speed *1/currentZoom* delta;


